package jake.spring.dept.service;

import jake.spring.dept.dao.DeptDAO;
import jake.spring.dept.dto.DeptDTO;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class DeptServiceImp implements DeptService {
    private final DeptDAO deptDAO;

    @Override
    public List<DeptDTO> selectAll() {
        return deptDAO.selectAll();
    }

    @Override
    public DeptDTO selectOne(int deptno) {
        return deptDAO.selectOne(deptno);
    }

    @Override
    public int insert(DeptDTO deptDTO) {
        return deptDAO.insert(deptDTO);
    }

    @Override
    public int update(DeptDTO deptDTO) {
        return deptDAO.update(deptDTO);
    }

    @Override
    public int delete(int deptno) {
        return deptDAO.delete(deptno);
    }
}
