package jake.spring.dept.dao;

import jake.spring.dept.dto.DeptDTO;
import lombok.RequiredArgsConstructor;
import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
@RequiredArgsConstructor
public class DeptDAOImp implements DeptDAO {
    private static final String NAMESPACE = "jake.spring.dept.";

    private final SqlSessionTemplate sqlSessionTemplate;

    @Override
    public List<DeptDTO> selectAll() {
        return sqlSessionTemplate.selectList(NAMESPACE + "selectAll");
    }

    @Override
    public DeptDTO selectOne(int deptno) {
        return sqlSessionTemplate.selectOne(NAMESPACE + "selectOne", deptno);
    }

    @Override
    public int insert(DeptDTO deptDTO) {
        return sqlSessionTemplate.insert(NAMESPACE + "insert", deptDTO);
    }

    @Override
    public int update(DeptDTO deptDTO) {
        return sqlSessionTemplate.update(NAMESPACE + "update", deptDTO);
    }

    @Override
    public int delete(int deptno) {
        return sqlSessionTemplate.delete(NAMESPACE + "delete", deptno);
    }
}
