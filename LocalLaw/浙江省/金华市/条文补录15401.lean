import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《金华双龙风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce
原文节选
第十四条（节选）　在金华双龙风景名胜区内进行下列活动，应当经金华双龙风景名胜区管理机构审核，并依照有关法律、法规的规定办理相关手续：（一）设置、张贴户外商业广告；（二）举办大型游乐、演艺、游园等活动；（三）改变水资源、水环境自然状态的活动；（四）引入外来生物物种；（五）空中观光、滑翔、跳伞等活动；（六）其他影响生态和景观的活动。
连续编号分项核对·列举事项的分项归属
-/
def check_acbe2022b5f8_14 : Rule :=
  ⟨"在金华双龙风景名胜区内进行下列活动，应当经金华双龙风景名胜区管理机构审核，并依照有关法律、法规的规定办理相关手续：", .candidate, ["设置、张贴户外商业广告", "举办大型游乐、演艺、游园等活动", "改变水资源、水环境自然状态的活动", "引入外来生物物种", "空中观光、滑翔、跳伞等活动", "其他影响生态和景观的活动"]⟩
theorem rule_acbe2022b5f8_14 (e : Evidence) :
    confirmed check_acbe2022b5f8_14 e = true ↔ e.sameCase = true ∧ e.common check_acbe2022b5f8_14.head = .yes ∧
      (∃ s ∈ check_acbe2022b5f8_14.items, matched check_acbe2022b5f8_14 e s = true) ∧
      (requiresAll check_acbe2022b5f8_14.mode = true → ∀ s ∈ check_acbe2022b5f8_14.items, accounted check_acbe2022b5f8_14 e s = true) :=
  confirmed_iff check_acbe2022b5f8_14 e
set_option maxRecDepth 4096 in
example : tests check_acbe2022b5f8_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
