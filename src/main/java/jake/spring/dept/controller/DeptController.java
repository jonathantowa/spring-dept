package jake.spring.dept.controller;

import jake.spring.dept.dto.DeptDTO;
import jake.spring.dept.service.DeptService;
import lombok.RequiredArgsConstructor;
import org.springframework.dao.DataAccessException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.nio.charset.StandardCharsets;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.regex.Pattern;

@Controller
@RequiredArgsConstructor
public class DeptController {
    private static final Pattern DEPTNO_PATTERN = Pattern.compile("^[1-9]\\d?$");
    private static final Pattern TEXT_PATTERN = Pattern.compile("^(?=.*\\S)[\\s\\S]+$");

    private final DeptService deptService;

    @GetMapping("/dept_select")
    public String selectAll(Model model) {
        model.addAttribute("deptList", deptService.selectAll());
        return "dept/dept_select";
    }

    @GetMapping("/dept_select_detail")
    public String selectOne(@RequestParam("deptno") int deptno, Model model) {
        model.addAttribute("dept", deptService.selectOne(deptno));
        return "dept/dept_select_detail_view";
    }

    @GetMapping("/dept_insert")
    public String insertView() {
        return "dept/dept_insert";
    }

    @PostMapping("/dept_insert")
    public String insert(@RequestParam(value = "deptno", defaultValue = "") String deptno,
                         @RequestParam(value = "dname", defaultValue = "") String dname,
                         @RequestParam(value = "loc", defaultValue = "") String loc,
                         Model model) {
        Map<String, String> fieldErrors = validate(deptno, dname, loc);
        if (!fieldErrors.isEmpty()) {
            model.addAttribute("fieldErrors", fieldErrors);
            model.addAttribute("formDeptno", deptno);
            model.addAttribute("formDname", dname);
            model.addAttribute("formLoc", loc);
            return "dept/dept_insert";
        }

        DeptDTO deptDTO = new DeptDTO(Integer.parseInt(deptno), dname, loc);
        model.addAttribute("insertResult", deptService.insert(deptDTO));
        model.addAttribute("dept", deptDTO);
        return "dept/dept_insert_view";
    }

    @GetMapping("/dept_update")
    public String updateView(@RequestParam("deptno") int deptno, Model model) {
        model.addAttribute("dept", deptService.selectOne(deptno));
        return "dept/dept_update";
    }

    @PostMapping("/dept_update")
    public String update(@RequestParam(value = "deptno", defaultValue = "") String deptno,
                         @RequestParam(value = "dname", defaultValue = "") String dname,
                         @RequestParam(value = "loc", defaultValue = "") String loc,
                         Model model) {
        Map<String, String> fieldErrors = validate(deptno, dname, loc);
        int parsedDeptno = DEPTNO_PATTERN.matcher(deptno).matches()
                ? Integer.parseInt(deptno) : 0;
        DeptDTO deptDTO = new DeptDTO(parsedDeptno, dname, loc);

        if (!fieldErrors.isEmpty()) {
            model.addAttribute("fieldErrors", fieldErrors);
            model.addAttribute("dept", deptDTO);
            return "dept/dept_update";
        }

        model.addAttribute("updateResult", deptService.update(deptDTO));
        model.addAttribute("dept", deptDTO);
        return "dept/dept_update_view";
    }

    @GetMapping("/dept_delete")
    public String deleteView(@RequestParam("deptno") int deptno, Model model) {
        model.addAttribute("dept", deptService.selectOne(deptno));
        return "dept/dept_delete";
    }

    @PostMapping("/dept_delete")
    public String delete(@RequestParam("deptno") int deptno, Model model) {
        DeptDTO deptDTO = deptService.selectOne(deptno);
        model.addAttribute("dept", deptDTO);

        if (deptDTO == null) {
            model.addAttribute("deleteResult", 0);
            return "dept/dept_delete_view";
        }

        try {
            model.addAttribute("deleteResult", deptService.delete(deptno));
        } catch (DataAccessException exception) {
            model.addAttribute("deleteResult", -1);
            model.addAttribute("deleteError",
                    "해당 부서를 참조하는 데이터가 있거나 데이터베이스 제약조건으로 삭제할 수 없습니다.");
        }

        return "dept/dept_delete_view";
    }

    private Map<String, String> validate(String deptno, String dname, String loc) {
        Map<String, String> errors = new LinkedHashMap<>();

        if (!DEPTNO_PATTERN.matcher(deptno).matches()) {
            errors.put("deptno", "부서번호는 1부터 99까지의 정수로 입력하세요.");
        }

        validateText(errors, "dname", dname, 14, "부서명");
        validateText(errors, "loc", loc, 13, "지역");
        return errors;
    }

    private void validateText(Map<String, String> errors, String field,
                              String value, int maxBytes, String label) {
        if (!TEXT_PATTERN.matcher(value).matches()) {
            errors.put(field, label + "을(를) 입력하세요.");
            return;
        }

        if (value.getBytes(StandardCharsets.UTF_8).length > maxBytes) {
            errors.put(field, label + "은(는) Oracle 컬럼의 " + maxBytes
                    + "바이트 이내로 입력하세요.");
        }
    }
}
