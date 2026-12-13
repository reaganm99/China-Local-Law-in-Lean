import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第二十五条（节选）　筹备组负责下列筹备工作：（一）确认业主身份，确定业主在首次业主大会会议上的投票权数；（二）确定首次业主大会会议召开时间、地点、方式和议题；（三）拟订管理规约草案和业主大会议事规则草案；（四）确定业主委员会委员、候补委员候选人产生办法和名单；（五）制定首届业主委员会选举办法；（六）完成首次业主大会会议的其他准备工作。
列举事项的分项归属
-/
def check_72c390d7a7aa_25 : Rule :=
  ⟨"筹备组负责下列筹备工作：", .candidate, ["确认业主身份，确定业主在首次业主大会会议上的投票权数", "确定首次业主大会会议召开时间、地点、方式和议题", "拟订管理规约草案和业主大会议事规则草案", "确定业主委员会委员、候补委员候选人产生办法和名单", "制定首届业主委员会选举办法", "完成首次业主大会会议的其他准备工作"]⟩
theorem rule_72c390d7a7aa_25 (e : Evidence) :
    confirmed check_72c390d7a7aa_25 e = true ↔ e.sameCase = true ∧ e.common check_72c390d7a7aa_25.head = .yes ∧
      (∃ s ∈ check_72c390d7a7aa_25.items, matched check_72c390d7a7aa_25 e s = true) ∧
      (requiresAll check_72c390d7a7aa_25.mode = true → ∀ s ∈ check_72c390d7a7aa_25.items, accounted check_72c390d7a7aa_25 e s = true) :=
  confirmed_iff check_72c390d7a7aa_25 e
set_option maxRecDepth 4096 in
example : tests check_72c390d7a7aa_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第五十四条（节选）　业主自行管理物业服务区域内建筑物及其附属设施的，应当对下列事项作出决定：（一）自行管理的执行机构、管理人；（二）自行管理的内容、标准、费用和期限；（三）聘请专业经营单位的方案；（四）有关自行管理的其他内容。
列举事项的分项归属
-/
def check_72c390d7a7aa_54 : Rule :=
  ⟨"业主自行管理物业服务区域内建筑物及其附属设施的，应当对下列事项作出决定：", .candidate, ["自行管理的执行机构、管理人", "自行管理的内容、标准、费用和期限", "聘请专业经营单位的方案", "有关自行管理的其他内容"]⟩
theorem rule_72c390d7a7aa_54 (e : Evidence) :
    confirmed check_72c390d7a7aa_54 e = true ↔ e.sameCase = true ∧ e.common check_72c390d7a7aa_54.head = .yes ∧
      (∃ s ∈ check_72c390d7a7aa_54.items, matched check_72c390d7a7aa_54 e s = true) ∧
      (requiresAll check_72c390d7a7aa_54.mode = true → ∀ s ∈ check_72c390d7a7aa_54.items, accounted check_72c390d7a7aa_54 e s = true) :=
  confirmed_iff check_72c390d7a7aa_54 e
set_option maxRecDepth 4096 in
example : tests check_72c390d7a7aa_54 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
