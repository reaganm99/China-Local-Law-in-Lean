import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第三十六条（节选）　法律援助人员办理法律援助案件，需要调阅、查询、复制有关材料的，经出具法律援助机构的有关证明，有关单位应当免收相关费用，并提供工作便利。
明示并列义务同案核对
-/
def check_d8f27f9cc890_36 : Rule :=
  ⟨"法律援助人员办理法律援助案件，需要调阅、查询、复制有关材料的，经出具法律援助机构的有关证明，有关单位应当", "免收相关费用", "提供工作便利"⟩
theorem rule_d8f27f9cc890_36 (e : Evidence) :
    review check_d8f27f9cc890_36 e = .both ↔ e.scope = .yes ∧ e.record check_d8f27f9cc890_36.first = .yes ∧
    e.record check_d8f27f9cc890_36.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_d8f27f9cc890_36 e
example : tests check_d8f27f9cc890_36 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
