import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第十九条（节选）　自治州、县（市）人民政府应当制定政策措施，支持文化旅游企业通过整合资源、募集资金、品牌输出、兼并重组等方式发展壮大；
列明手段与对应事项核对
-/
def check_8d5572ddccb9_19 : Rule :=
  ⟨"自治州、县（市）人民政府应当制定政策措施，支持文化旅游企业通过", ["整合资源", "募集资金", "品牌输出", "兼并重组"], "方式", "发展壮大"⟩
theorem rule_8d5572ddccb9_19 (e : Evidence) :
    review check_8d5572ddccb9_19 e = .listed ↔ matched check_8d5572ddccb9_19 e :=
  listed_iff check_8d5572ddccb9_19 e
example : tests check_8d5572ddccb9_19 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
