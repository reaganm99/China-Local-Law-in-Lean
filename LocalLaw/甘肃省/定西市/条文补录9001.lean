import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《定西市马家窑辛店寺洼遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442
原文节选
第十八条（节选）　鼓励单位和个人以捐助、捐赠、志愿服务、信息共享、技术支持、文物出借等方式，参与马家窑遗址、辛店遗址和寺洼遗址及其出土文物的保护、管理和利用。
列明手段与对应事项核对
-/
def check_d193f1f3c781_18 : Rule :=
  ⟨"鼓励单位和个人以", ["捐助", "捐赠", "志愿服务", "信息共享", "技术支持", "文物出借"], "方式", "参与马家窑遗址、辛店遗址和寺洼遗址及其出土文物的保护、管理和利用"⟩
theorem rule_d193f1f3c781_18 (e : Evidence) :
    review check_d193f1f3c781_18 e = .listed ↔ matched check_d193f1f3c781_18 e :=
  listed_iff check_d193f1f3c781_18 e
example : tests check_d193f1f3c781_18 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
