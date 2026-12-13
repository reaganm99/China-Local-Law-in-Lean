import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第五十一条（节选）　市、县（区）精神文明建设工作机构可以从人大代表、政协委员、道德模范、志愿者等群体中聘请责任心强、热心公益事业的人员组成市民巡访团，采取巡查巡访、文明劝导、收集情况、听取意见等方式，记录巡访中发现的问题，
列明手段与对应事项核对
-/
def check_24ab4220355f_51 : Rule :=
  ⟨"市、县（区）精神文明建设工作机构可以从人大代表、政协委员、道德模范、志愿者等群体中聘请责任心强、热心公益事业的人员组成市民巡访团，采取", ["巡查巡访", "文明劝导", "收集情况", "听取意见"], "方式", "记录巡访中发现的问题"⟩
theorem rule_24ab4220355f_51 (e : Evidence) :
    review check_24ab4220355f_51 e = .listed ↔ matched check_24ab4220355f_51 e :=
  listed_iff check_24ab4220355f_51 e
example : tests check_24ab4220355f_51 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
