import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文节选
第十八条（节选）　探索传统村落传统建筑产权制度改革，通过置换、租赁、政府收购—出让等方式利用传统建筑开办民宿，
列明手段与对应事项核对
-/
def check_2b9aee0fd7bf_18 : Rule :=
  ⟨"探索传统村落传统建筑产权制度改革，通过", ["置换", "租赁", "政府收购—出让"], "方式", "利用传统建筑开办民宿"⟩
theorem rule_2b9aee0fd7bf_18 (e : Evidence) :
    review check_2b9aee0fd7bf_18 e = .listed ↔ matched check_2b9aee0fd7bf_18 e :=
  listed_iff check_2b9aee0fd7bf_18 e
example : tests check_2b9aee0fd7bf_18 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
