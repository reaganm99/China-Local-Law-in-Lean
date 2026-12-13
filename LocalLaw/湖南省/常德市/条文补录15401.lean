import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文节选
第十条（节选）　禁止在下列区域规划建设农村住房：（一）生态保护红线范围和永久基本农田区域；（二）河流、湖泊和水利工程管理范围；（三）公路两侧建筑控制区和铁路建筑限界区域；（四）文物保护范围及控制区、历史文化名镇（村）核心保护区和历史文化街管控区域；（五）地质灾害易发区域；（六）需修复的有土壤污染或者有环境污染风险的区域；（七）法律、法规、规章规定禁止住房建设的其他区域。
连续编号分项核对·列举禁令的行为命中
-/
def check_b4cd5f3e43f3_10 : Rule :=
  ⟨"禁止在下列区域规划建设农村住房：", .prohibited, ["生态保护红线范围和永久基本农田区域", "河流、湖泊和水利工程管理范围", "公路两侧建筑控制区和铁路建筑限界区域", "文物保护范围及控制区、历史文化名镇（村）核心保护区和历史文化街管控区域", "地质灾害易发区域", "需修复的有土壤污染或者有环境污染风险的区域", "法律、法规、规章规定禁止住房建设的其他区域"]⟩
theorem rule_b4cd5f3e43f3_10 (e : Evidence) :
    confirmed check_b4cd5f3e43f3_10 e = true ↔ e.sameCase = true ∧ e.common check_b4cd5f3e43f3_10.head = .yes ∧
      (∃ s ∈ check_b4cd5f3e43f3_10.items, matched check_b4cd5f3e43f3_10 e s = true) ∧
      (requiresAll check_b4cd5f3e43f3_10.mode = true → ∀ s ∈ check_b4cd5f3e43f3_10.items, accounted check_b4cd5f3e43f3_10 e s = true) :=
  confirmed_iff check_b4cd5f3e43f3_10 e
set_option maxRecDepth 4096 in
example : tests check_b4cd5f3e43f3_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
