import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
原文节选
第十二条（节选）　开采坭兴陶土资源应当坚持保护和集约利用的原则，采取总量控制、限量开采、提高利用率等措施，实现资源效益和环境效益的统一。
列明手段与对应事项核对
-/
def check_5dae1cc927b7_12 : Rule :=
  ⟨"开采坭兴陶土资源应当坚持保护和集约利用的原则，采取", ["总量控制", "限量开采", "提高利用率"], "措施", "实现资源效益和环境效益的统一"⟩
theorem rule_5dae1cc927b7_12 (e : Evidence) :
    review check_5dae1cc927b7_12 e = .listed ↔ matched check_5dae1cc927b7_12 e :=
  listed_iff check_5dae1cc927b7_12 e
example : tests check_5dae1cc927b7_12 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
