import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文节选
第二十七条（节选）　从事土壤污染风险管控和修复活动的单位或者个人，应当在建设用地土壤污染风险管控和修复从业单位和个人执业情况信用记录系统中记录本单位和从业个人基本情况信息、业绩情况信息等，并对相关信息的真实性、准确性和完整性负责。
明示并列义务同案核对
-/
def check_f521d3dd0251_27 : Rule :=
  ⟨"从事土壤污染风险管控和修复活动的单位或者个人，应当", "在建设用地土壤污染风险管控和修复从业单位和个人执业情况信用记录系统中记录本单位和从业个人基本情况信息、业绩情况信息等", "对相关信息的真实性、准确性和完整性负责"⟩
theorem rule_f521d3dd0251_27 (e : Evidence) :
    review check_f521d3dd0251_27 e = .both ↔ e.scope = .yes ∧ e.record check_f521d3dd0251_27.first = .yes ∧
    e.record check_f521d3dd0251_27.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_f521d3dd0251_27 e
example : tests check_f521d3dd0251_27 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
