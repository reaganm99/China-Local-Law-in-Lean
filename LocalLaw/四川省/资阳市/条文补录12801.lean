import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第八条（节选）　下列事项由业主共同决定：（一）制定、修改管理规约和业主大会议事规则、业主委员会工作规则；（二）选举业主委员会或者更换、罢免业主委员会成员；（三）选聘、续聘和解聘物业服务人，或者实施自行管理；（四）筹集、使用建筑物及其附属设施的维修资金；（五）改建、重建建筑物及其附属设施；（六）改变共有部分用途或者利用共有部分从事经营活动；（七）业主大会、业主委员会工作经费的筹集、管理、使用；（八）改变或者撤销业主委员会作出的与业主大会决定抵触的决议；（九）使用业主共有收入或者其他共有资金；（十）物业费调整；（十一）有关共有和共同管理权利的其他重大事项。
列举事项的分项归属
-/
def check_8a1feecfd901_8 : Rule :=
  ⟨"下列事项由业主共同决定：", .candidate, ["制定、修改管理规约和业主大会议事规则、业主委员会工作规则", "选举业主委员会或者更换、罢免业主委员会成员", "选聘、续聘和解聘物业服务人，或者实施自行管理", "筹集、使用建筑物及其附属设施的维修资金", "改建、重建建筑物及其附属设施", "改变共有部分用途或者利用共有部分从事经营活动", "业主大会、业主委员会工作经费的筹集、管理、使用", "改变或者撤销业主委员会作出的与业主大会决定抵触的决议", "使用业主共有收入或者其他共有资金", "物业费调整", "有关共有和共同管理权利的其他重大事项"]⟩
theorem rule_8a1feecfd901_8 (e : Evidence) :
    confirmed check_8a1feecfd901_8 e = true ↔ e.sameCase = true ∧ e.common check_8a1feecfd901_8.head = .yes ∧
      (∃ s ∈ check_8a1feecfd901_8.items, matched check_8a1feecfd901_8 e s = true) ∧
      (requiresAll check_8a1feecfd901_8.mode = true → ∀ s ∈ check_8a1feecfd901_8.items, accounted check_8a1feecfd901_8 e s = true) :=
  confirmed_iff check_8a1feecfd901_8 e
set_option maxRecDepth 4096 in
example : tests check_8a1feecfd901_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
