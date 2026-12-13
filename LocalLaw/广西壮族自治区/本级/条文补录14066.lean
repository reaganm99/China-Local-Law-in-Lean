import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第五十二条（节选）　对答复不满意的，承办单位应当听取相关设区的市人民代表大会常务委员会意见，并在一个月内重新答复。
明示并列义务同案核对
-/
def check_0dc394c97bb9_52 : Rule :=
  ⟨"对答复不满意的，承办单位应当", "听取相关设区的市人民代表大会常务委员会意见", "在一个月内重新答复"⟩
theorem rule_0dc394c97bb9_52 (e : Evidence) :
    review check_0dc394c97bb9_52 e = .both ↔ e.scope = .yes ∧ e.record check_0dc394c97bb9_52.first = .yes ∧
    e.record check_0dc394c97bb9_52.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_0dc394c97bb9_52 e
example : tests check_0dc394c97bb9_52 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第十七条（节选）　村民选举委员会应当向村民介绍候选人的基本情况，并组织候选人与村民见面，
明示并列义务同案核对
-/
def check_94fa0fd9c1e6_17 : Rule :=
  ⟨"村民选举委员会应当", "向村民介绍候选人的基本情况", "组织候选人与村民见面"⟩
theorem rule_94fa0fd9c1e6_17 (e : Evidence) :
    review check_94fa0fd9c1e6_17 e = .both ↔ e.scope = .yes ∧ e.record check_94fa0fd9c1e6_17.first = .yes ∧
    e.record check_94fa0fd9c1e6_17.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_94fa0fd9c1e6_17 e
example : tests check_94fa0fd9c1e6_17 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第十五条（节选）　探矿权人应当按照勘查许可证规定的勘查区块范围和勘查项目进行勘查，并按照批准的勘查设计施工，
明示并列义务同案核对
-/
def check_965f39e06827_15 : Rule :=
  ⟨"探矿权人应当", "按照勘查许可证规定的勘查区块范围和勘查项目进行勘查", "按照批准的勘查设计施工"⟩
theorem rule_965f39e06827_15 (e : Evidence) :
    review check_965f39e06827_15 e = .both ↔ e.scope = .yes ∧ e.record check_965f39e06827_15.first = .yes ∧
    e.record check_965f39e06827_15.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_965f39e06827_15 e
example : tests check_965f39e06827_15 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
