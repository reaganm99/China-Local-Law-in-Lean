import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第四十八条（节选）　违反本条例规定，区人民政府和市、区人民政府有关部门有以下情形之一的，由市人民政府依法责令改正；对直接负责的主管人员和其他直接责任人员，依法给予处分：
处分对象与直接责任核对
-/
def check_998ca2410280_48 : Rule :=
  ⟨"违反本条例规定，区人民政府和市、区人民政府有关部门有以下情形之一的，由市人民政府依法责令改正；", none, "依法给予处分"⟩
theorem rule_998ca2410280_48 (e : Evidence) :
    (review check_998ca2410280_48 e = .supervisorBranch ∨ review check_998ca2410280_48 e = .otherBranch) ↔
      identified check_998ca2410280_48 e :=
  identified_iff check_998ca2410280_48 e
example : tests check_998ca2410280_48 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《佛山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210420189334a
原文节选
第二十五条（节选）　生态环境主管部门或者其他负有工业固体废物污染环境防治监督管理职责的部门及其工作人员，未依法履行本条例规定职责的，由有权机关依法责令改正；对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_db5909ecc6ec_25 : Rule :=
  ⟨"生态环境主管部门或者其他负有工业固体废物污染环境防治监督管理职责的部门及其工作人员，未依法履行本条例规定职责的，由有权机关依法责令改正；", none, "依法给予处分"⟩
theorem rule_db5909ecc6ec_25 (e : Evidence) :
    (review check_db5909ecc6ec_25 e = .supervisorBranch ∨ review check_db5909ecc6ec_25 e = .otherBranch) ↔
      identified check_db5909ecc6ec_25 e :=
  identified_iff check_db5909ecc6ec_25 e
example : tests check_db5909ecc6ec_25 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
