package jake.spring.dept.dao;

import jake.spring.dept.dto.DeptDTO;

import java.util.List;

public interface DeptDAO {
    List<DeptDTO> selectAll();

    DeptDTO selectOne(int deptno);

    int insert(DeptDTO deptDTO);

    int update(DeptDTO deptDTO);

    int delete(int deptno);
}
