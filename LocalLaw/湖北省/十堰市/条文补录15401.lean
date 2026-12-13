import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文节选
第十二条（节选）　招牌设置应当遵守本条例第九条和下列规定：（一）不得影响规划审批的建筑物正常间距；（二）不得影响建（构）筑物采光、通风和消防等功能的正常使用；（三）与相邻招牌的高度、形式、色彩等和谐统一；（四）除临街底层经营性用房外，由多个单位共用同一建筑物的，应当统一规划、规范设置；（五）法律法规规定的其他要求。
连续编号分项核对·列举事项的分项归属
-/
def check_cc817380cd62_12 : Rule :=
  ⟨"招牌设置应当遵守本条例第九条和下列规定：", .candidate, ["不得影响规划审批的建筑物正常间距", "不得影响建（构）筑物采光、通风和消防等功能的正常使用", "与相邻招牌的高度、形式、色彩等和谐统一", "除临街底层经营性用房外，由多个单位共用同一建筑物的，应当统一规划、规范设置", "法律法规规定的其他要求"]⟩
theorem rule_cc817380cd62_12 (e : Evidence) :
    confirmed check_cc817380cd62_12 e = true ↔ e.sameCase = true ∧ e.common check_cc817380cd62_12.head = .yes ∧
      (∃ s ∈ check_cc817380cd62_12.items, matched check_cc817380cd62_12 e s = true) ∧
      (requiresAll check_cc817380cd62_12.mode = true → ∀ s ∈ check_cc817380cd62_12.items, accounted check_cc817380cd62_12 e s = true) :=
  confirmed_iff check_cc817380cd62_12 e
set_option maxRecDepth 4096 in
example : tests check_cc817380cd62_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
