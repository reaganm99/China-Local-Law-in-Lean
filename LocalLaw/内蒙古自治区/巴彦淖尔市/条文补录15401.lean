import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文节选
第十一条（节选）　农药经营者不得经营下列农药：（一）假农药、劣质农药；（二）未依法取得农药登记证、农药登记证有效期限届满未办理延续登记的农药；（三）未附具标签或者包装、标签不符合规定的农药；（四）检验不合格、无产品质量检验合格证或者无产品质量标准的农药；（五）超过质量保证期的农药；（六）国家禁止生产、使用的农药；（七）法律法规禁止经营的其他农药。
连续编号分项核对·列举禁令的行为命中
-/
def check_96e963d41a3b_11 : Rule :=
  ⟨"农药经营者不得经营下列农药：", .prohibited, ["假农药、劣质农药", "未依法取得农药登记证、农药登记证有效期限届满未办理延续登记的农药", "未附具标签或者包装、标签不符合规定的农药", "检验不合格、无产品质量检验合格证或者无产品质量标准的农药", "超过质量保证期的农药", "国家禁止生产、使用的农药", "法律法规禁止经营的其他农药"]⟩
theorem rule_96e963d41a3b_11 (e : Evidence) :
    confirmed check_96e963d41a3b_11 e = true ↔ e.sameCase = true ∧ e.common check_96e963d41a3b_11.head = .yes ∧
      (∃ s ∈ check_96e963d41a3b_11.items, matched check_96e963d41a3b_11 e s = true) ∧
      (requiresAll check_96e963d41a3b_11.mode = true → ∀ s ∈ check_96e963d41a3b_11.items, accounted check_96e963d41a3b_11 e s = true) :=
  confirmed_iff check_96e963d41a3b_11 e
set_option maxRecDepth 4096 in
example : tests check_96e963d41a3b_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文节选
第十三条（节选）　下列区域不得使用限用农药：（一）天赋河套系列农产品生产区域等特定农产品生产区域；（二）乌梁素海自治区级湿地水禽自然保护区；（三）法律法规规定的其他区域。
连续编号分项核对·列举禁令的行为命中
-/
def check_96e963d41a3b_13 : Rule :=
  ⟨"下列区域不得使用限用农药：", .prohibited, ["天赋河套系列农产品生产区域等特定农产品生产区域", "乌梁素海自治区级湿地水禽自然保护区", "法律法规规定的其他区域"]⟩
theorem rule_96e963d41a3b_13 (e : Evidence) :
    confirmed check_96e963d41a3b_13 e = true ↔ e.sameCase = true ∧ e.common check_96e963d41a3b_13.head = .yes ∧
      (∃ s ∈ check_96e963d41a3b_13.items, matched check_96e963d41a3b_13 e s = true) ∧
      (requiresAll check_96e963d41a3b_13.mode = true → ∀ s ∈ check_96e963d41a3b_13.items, accounted check_96e963d41a3b_13 e s = true) :=
  confirmed_iff check_96e963d41a3b_13 e
set_option maxRecDepth 4096 in
example : tests check_96e963d41a3b_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
