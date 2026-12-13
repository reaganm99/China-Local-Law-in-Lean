import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第五十一条（节选）　对临时救助对象通过发放临时救助金、配发实物等方式给予救助。
列明手段与对应事项核对
-/
def check_719fa6e5c2d3_51 : Rule :=
  ⟨"对临时救助对象通过", ["发放临时救助金", "配发实物"], "方式", "给予救助"⟩
theorem rule_719fa6e5c2d3_51 (e : Evidence) :
    review check_719fa6e5c2d3_51 e = .listed ↔ matched check_719fa6e5c2d3_51 e :=
  listed_iff check_719fa6e5c2d3_51 e
example : tests check_719fa6e5c2d3_51 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
