import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第六条（节选）　消防、物业管理等行业协会应当发挥行业自律作用，通过建立信用评价机制、制定行业公约等方式，促进相关行业单位诚信经营、公平竞争，
列明手段与对应事项核对
-/
def check_245a87d91a38_6 : Rule :=
  ⟨"消防、物业管理等行业协会应当发挥行业自律作用，通过", ["建立信用评价机制", "制定行业公约"], "方式", "促进相关行业单位诚信经营、公平竞争"⟩
theorem rule_245a87d91a38_6 (e : Evidence) :
    review check_245a87d91a38_6 e = .listed ↔ matched check_245a87d91a38_6 e :=
  listed_iff check_245a87d91a38_6 e
example : tests check_245a87d91a38_6 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
