import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第十九条（节选）　在确保业主意思表示真实、有效的前提下，也可以采用手机信息、电子邮件等方式实名投票。
可选手段及所属事项核对
-/
def check_1e496df3e292_19 : Rule :=
  ⟨"在确保业主意思表示真实、有效的前提下，也可以采用", ["手机信息", "电子邮件"], "方式", "实名投票"⟩
theorem rule_1e496df3e292_19 (e : Evidence) :
    review check_1e496df3e292_19 e = .listed ↔ matched check_1e496df3e292_19 e :=
  listed_iff check_1e496df3e292_19 e
example : tests check_1e496df3e292_19 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
