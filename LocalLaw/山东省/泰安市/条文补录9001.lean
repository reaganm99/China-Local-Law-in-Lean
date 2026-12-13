import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第三十二条（节选）　市、县（市、区）人民政府行政审批服务部门对与新型工业化项目有关的审批、认定等事项，应当通过设立绿色通道、提供全程帮办代办、开展联审联办等方式，依法办理、简化程序，
办理要求中的列举方式核对
-/
def check_54774c10cd03_32 : Rule :=
  ⟨"市、县（市、区）人民政府行政审批服务部门对与新型工业化项目有关的审批、认定等事项，应当通过", ["设立绿色通道", "提供全程帮办代办", "开展联审联办"], "方式", "依法办理、简化程序"⟩
theorem rule_54774c10cd03_32 (e : Evidence) :
    review check_54774c10cd03_32 e = .listed ↔ matched check_54774c10cd03_32 e :=
  listed_iff check_54774c10cd03_32 e
example : tests check_54774c10cd03_32 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第十二条（节选）　建立生活垃圾分类管理鼓励引导机制，可以通过积分兑换、物质奖励等方式，鼓励、引导单位和个人参与相关工作，
可选手段及所属事项核对
-/
def check_0b36fc171dda_12 : Rule :=
  ⟨"建立生活垃圾分类管理鼓励引导机制，可以通过", ["积分兑换", "物质奖励"], "方式", "鼓励、引导单位和个人参与相关工作"⟩
theorem rule_0b36fc171dda_12 (e : Evidence) :
    review check_0b36fc171dda_12 e = .listed ↔ matched check_0b36fc171dda_12 e :=
  listed_iff check_0b36fc171dda_12 e
example : tests check_0b36fc171dda_12 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
