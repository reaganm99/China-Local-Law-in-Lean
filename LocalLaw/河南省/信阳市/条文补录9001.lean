import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第二十四条（节选）　公共排水设施由市、县排水主管部门通过招标投标、委托等方式确定符合条件的设施运行维护单位负责管理。
列明手段与对应事项核对
-/
def check_667813961dc9_24 : Rule :=
  ⟨"公共排水设施由市、县排水主管部门通过", ["招标投标", "委托"], "方式", "确定符合条件的设施运行维护单位负责管理"⟩
theorem rule_667813961dc9_24 (e : Evidence) :
    review check_667813961dc9_24 e = .listed ↔ matched check_667813961dc9_24 e :=
  listed_iff check_667813961dc9_24 e
example : tests check_667813961dc9_24 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
