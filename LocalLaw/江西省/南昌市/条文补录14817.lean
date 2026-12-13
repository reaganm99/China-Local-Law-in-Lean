import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第六十五条（节选）　限制其他地区的个人或者企业到本市从事生产经营、提供服务或者限制其他地区商品进入本市市场的，由其上级主管机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_f9422a839238_65 : Rule :=
  ⟨"限制其他地区的个人或者企业到本市从事生产经营、提供服务或者限制其他地区商品进入本市市场的，由其上级主管机关或者监察机关责令改正，", none, "依法给予行政处分"⟩
theorem rule_f9422a839238_65 (e : Evidence) :
    (review check_f9422a839238_65 e = .supervisorBranch ∨ review check_f9422a839238_65 e = .otherBranch) ↔
      identified check_f9422a839238_65 e :=
  identified_iff check_f9422a839238_65 e
example : tests check_f9422a839238_65 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
