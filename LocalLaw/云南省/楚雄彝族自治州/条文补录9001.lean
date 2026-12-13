import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文节选
第十五条（节选）　对拟定的法规草案稿，提案人或者起草单位应当通过媒体、信函、召开座谈会、论证会等方式，征求、听取有关专家学者、基层群众及其他方面的意见建议；
办理要求中的列举方式核对
-/
def check_8758a9f61eb9_15 : Rule :=
  ⟨"对拟定的法规草案稿，提案人或者起草单位应当通过", ["媒体", "信函", "召开座谈会", "论证会"], "方式", "征求、听取有关专家学者、基层群众及其他方面的意见建议"⟩
theorem rule_8758a9f61eb9_15 (e : Evidence) :
    review check_8758a9f61eb9_15 e = .listed ↔ matched check_8758a9f61eb9_15 e :=
  listed_iff check_8758a9f61eb9_15 e
example : tests check_8758a9f61eb9_15 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
