import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第三十八条（节选）　历史建筑可以在保持外观风貌、典型构件以及确保建筑安全的基础上活化利用，通过修缮、改造等方式融入现代生产生活。
列明手段与对应事项核对
-/
def check_8710586137b1_38 : Rule :=
  ⟨"历史建筑可以在保持外观风貌、典型构件以及确保建筑安全的基础上活化利用，通过", ["修缮", "改造"], "方式", "融入现代生产生活"⟩
theorem rule_8710586137b1_38 (e : Evidence) :
    review check_8710586137b1_38 e = .listed ↔ matched check_8710586137b1_38 e :=
  listed_iff check_8710586137b1_38 e
example : tests check_8710586137b1_38 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
