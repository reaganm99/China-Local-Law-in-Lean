import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第三十条（节选）　对具有国家级水产种质资源保护功能的梁子湖、花马湖，市、区人民政府应当结合全面推进环梁子湖湖泊治理国家示范区建设和梁子湖区国家生态文明示范区建设，采取扩大畜禽禁养范围、扩大山体保护区域、限制工业发展等措施，实施更加严格的生态保护。
列明手段与对应事项核对
-/
def check_2def3514f422_30 : Rule :=
  ⟨"对具有国家级水产种质资源保护功能的梁子湖、花马湖，市、区人民政府应当结合全面推进环梁子湖湖泊治理国家示范区建设和梁子湖区国家生态文明示范区建设，采取", ["扩大畜禽禁养范围", "扩大山体保护区域", "限制工业发展"], "措施", "实施更加严格的生态保护"⟩
theorem rule_2def3514f422_30 (e : Evidence) :
    review check_2def3514f422_30 e = .listed ↔ matched check_2def3514f422_30 e :=
  listed_iff check_2def3514f422_30 e
example : tests check_2def3514f422_30 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
