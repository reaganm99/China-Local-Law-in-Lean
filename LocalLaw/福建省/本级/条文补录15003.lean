import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第三十九条（节选）　通过技术交易市场挂牌交易、拍卖等方式确定价格，
列明手段与对应事项核对
-/
def check_36b1793e431f_39 : Rule :=
  ⟨"通过", ["技术交易市场挂牌交易", "拍卖"], "方式", "确定价格"⟩
theorem rule_36b1793e431f_39 (e : Evidence) :
    review check_36b1793e431f_39 e = .listed ↔ matched check_36b1793e431f_39 e :=
  listed_iff check_36b1793e431f_39 e
example : tests check_36b1793e431f_39 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
