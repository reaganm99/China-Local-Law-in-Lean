import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《张家界市生活垃圾分类管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8db2407a60
原文节选
第八条（节选）　（五）家庭和个人将闲置不用的家具、家电、电子产品、儿童玩具、学习用品、废旧衣物等物品，通过捐赠、义卖、旧货交易等形式循环利用。
列明手段与对应事项核对
-/
def check_c0c05191171b_8 : Rule :=
  ⟨"（五）家庭和个人将闲置不用的家具、家电、电子产品、儿童玩具、学习用品、废旧衣物等物品，通过", ["捐赠", "义卖", "旧货交易"], "形式", "循环利用"⟩
theorem rule_c0c05191171b_8 (e : Evidence) :
    review check_c0c05191171b_8 e = .listed ↔ matched check_c0c05191171b_8 e :=
  listed_iff check_c0c05191171b_8 e
example : tests check_c0c05191171b_8 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
