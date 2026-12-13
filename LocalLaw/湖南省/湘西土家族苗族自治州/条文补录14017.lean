import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第十一条（节选）　鼓励单位和个人通过捐助、投资等方式参与浦市历史文化名镇保护。
列明手段与对应事项核对
-/
def check_e88c8f675ce4_11 : Rule :=
  ⟨"鼓励单位和个人通过", ["捐助", "投资"], "方式", "参与浦市历史文化名镇保护"⟩
theorem rule_e88c8f675ce4_11 (e : Evidence) :
    review check_e88c8f675ce4_11 e = .listed ↔ matched check_e88c8f675ce4_11 e :=
  listed_iff check_e88c8f675ce4_11 e
example : tests check_e88c8f675ce4_11 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
