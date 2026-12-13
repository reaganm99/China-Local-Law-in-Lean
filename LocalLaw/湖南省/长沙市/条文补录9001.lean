import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第九条（节选）　市、区县（市）人民政府采取财政支持、政府采购等措施，推动新能源配套基础设施建设，
列明手段与对应事项核对
-/
def check_007f4facfc71_9 : Rule :=
  ⟨"市、区县（市）人民政府采取", ["财政支持", "政府采购"], "措施", "推动新能源配套基础设施建设"⟩
theorem rule_007f4facfc71_9 (e : Evidence) :
    review check_007f4facfc71_9 e = .listed ↔ matched check_007f4facfc71_9 e :=
  listed_iff check_007f4facfc71_9 e
example : tests check_007f4facfc71_9 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
