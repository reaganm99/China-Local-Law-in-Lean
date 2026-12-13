import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第十八条（节选）　下列事项由业主共同决定：（一）制定和修改业主大会议事规则、管理规约；（二）选举或者更换业主委员会委员；（三）选聘和解聘物业服务人，确定或者调整物业服务事项、服务标准和服务价格；（四）使用住宅专项维修资金；（五）筹集住宅专项维修资金；（六）改建、重建建（构）筑物及附属设施；（七）改变共有部分的用途或者利用共有部分从事经营活动；（八）共有部分经营收益的使用、分配；（九）业主大会、业主委员会工作经费的筹集、管理和使用；（十）审议业主委员会任期、换届经济责任审计报告；（十一）有关共有和共同管理权利的其他重大事项。
列举事项的分项归属
-/
def check_704841aea4cf_18 : Rule :=
  ⟨"下列事项由业主共同决定：", .candidate, ["制定和修改业主大会议事规则、管理规约", "选举或者更换业主委员会委员", "选聘和解聘物业服务人，确定或者调整物业服务事项、服务标准和服务价格", "使用住宅专项维修资金", "筹集住宅专项维修资金", "改建、重建建（构）筑物及附属设施", "改变共有部分的用途或者利用共有部分从事经营活动", "共有部分经营收益的使用、分配", "业主大会、业主委员会工作经费的筹集、管理和使用", "审议业主委员会任期、换届经济责任审计报告", "有关共有和共同管理权利的其他重大事项"]⟩
theorem rule_704841aea4cf_18 (e : Evidence) :
    confirmed check_704841aea4cf_18 e = true ↔ e.sameCase = true ∧ e.common check_704841aea4cf_18.head = .yes ∧
      (∃ s ∈ check_704841aea4cf_18.items, matched check_704841aea4cf_18 e s = true) ∧
      (requiresAll check_704841aea4cf_18.mode = true → ∀ s ∈ check_704841aea4cf_18.items, accounted check_704841aea4cf_18 e s = true) :=
  confirmed_iff check_704841aea4cf_18 e
set_option maxRecDepth 4096 in
example : tests check_704841aea4cf_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
