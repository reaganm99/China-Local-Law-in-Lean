import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第十二条（节选）　（四）对存续状态较好、具有市场需求和开发潜力的项目，通过生产、流通、销售等手段，将其转化为产品，
列明手段与对应事项核对
-/
def check_c1217b4f2188_12 : Rule :=
  ⟨"（四）对存续状态较好、具有市场需求和开发潜力的项目，通过", ["生产", "流通", "销售"], "手段", "将其转化为产品"⟩
theorem rule_c1217b4f2188_12 (e : Evidence) :
    review check_c1217b4f2188_12 e = .listed ↔ matched check_c1217b4f2188_12 e :=
  listed_iff check_c1217b4f2188_12 e
example : tests check_c1217b4f2188_12 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
