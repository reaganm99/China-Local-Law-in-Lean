import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第十九条（节选）　业主委员会应当将下列事项在物业管理区域内显著位置公布，可以同时通过电子信息技术的方式告知全体业主：（一）业主大会议事规则、管理规约；（二）物业服务合同；（三）业主大会和业主委员会经费收支情况；（四）业主大会和业主委员会的决定；（五）建筑物及其附属设施的维修资金的筹集、使用情况；（六）物业共有部分的收益、使用；（七）接受经济责任审计情况；（八）其他应当向业主公开的事项。
列举事项的分项归属
-/
def check_4b20664d0edc_19 : Rule :=
  ⟨"业主委员会应当将下列事项在物业管理区域内显著位置公布，可以同时通过电子信息技术的方式告知全体业主：", .candidate, ["业主大会议事规则、管理规约", "物业服务合同", "业主大会和业主委员会经费收支情况", "业主大会和业主委员会的决定", "建筑物及其附属设施的维修资金的筹集、使用情况", "物业共有部分的收益、使用", "接受经济责任审计情况", "其他应当向业主公开的事项"]⟩
theorem rule_4b20664d0edc_19 (e : Evidence) :
    confirmed check_4b20664d0edc_19 e = true ↔ e.sameCase = true ∧ e.common check_4b20664d0edc_19.head = .yes ∧
      (∃ s ∈ check_4b20664d0edc_19.items, matched check_4b20664d0edc_19 e s = true) ∧
      (requiresAll check_4b20664d0edc_19.mode = true → ∀ s ∈ check_4b20664d0edc_19.items, accounted check_4b20664d0edc_19 e s = true) :=
  confirmed_iff check_4b20664d0edc_19 e
set_option maxRecDepth 4096 in
example : tests check_4b20664d0edc_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
