import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第十九条（节选）　（二）采取收徒、培训等方式开展传承活动，
列明手段与对应事项核对
-/
def check_9cd403870e4a_19 : Rule :=
  ⟨"（二）采取", ["收徒", "培训"], "方式", "开展传承活动"⟩
theorem rule_9cd403870e4a_19 (e : Evidence) :
    review check_9cd403870e4a_19 e = .listed ↔ matched check_9cd403870e4a_19 e :=
  listed_iff check_9cd403870e4a_19 e
example : tests check_9cd403870e4a_19 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
