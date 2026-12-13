import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《株洲市农村村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b
原文节选
第二十五条（节选）　农村村庄规划建设管理人员滥用职权、玩忽职守、徇私舞弊，致使资源与环境遭受破坏、危害公共利益、侵犯村民合法权益的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_ae0edef0af31_25 : Rule :=
  ⟨"农村村庄规划建设管理人员滥用职权、玩忽职守、徇私舞弊，致使资源与环境遭受破坏、危害公共利益、侵犯村民合法权益的，", none, "依法给予处分"⟩
theorem rule_ae0edef0af31_25 (e : Evidence) :
    (review check_ae0edef0af31_25 e = .supervisorBranch ∨ review check_ae0edef0af31_25 e = .otherBranch) ↔
      identified check_ae0edef0af31_25 e :=
  identified_iff check_ae0edef0af31_25 e
example : tests check_ae0edef0af31_25 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
