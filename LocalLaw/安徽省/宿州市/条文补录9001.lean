import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第二十五条（节选）　广播、电视、报刊、网站、新媒体等应当坚持正确舆论导向，通过新闻报道、专题宣传、发布公益广告等方式，讲好淮海战役红色故事，
列明手段与对应事项核对
-/
def check_194f2de6a466_25 : Rule :=
  ⟨"广播、电视、报刊、网站、新媒体等应当坚持正确舆论导向，通过", ["新闻报道", "专题宣传", "发布公益广告"], "方式", "讲好淮海战役红色故事"⟩
theorem rule_194f2de6a466_25 (e : Evidence) :
    review check_194f2de6a466_25 e = .listed ↔ matched check_194f2de6a466_25 e :=
  listed_iff check_194f2de6a466_25 e
example : tests check_194f2de6a466_25 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
