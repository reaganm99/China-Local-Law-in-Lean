import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第三十三条（节选）　市、县（区）人民政府依法通过购买服务、特许经营等方式，鼓励和引导社会资本参与生活垃圾分类投放、收集、运输、处理以及回收利用。
列明手段与对应事项核对
-/
def check_39147acbc030_33 : Rule :=
  ⟨"市、县（区）人民政府依法通过", ["购买服务", "特许经营"], "方式", "鼓励和引导社会资本参与生活垃圾分类投放、收集、运输、处理以及回收利用"⟩
theorem rule_39147acbc030_33 (e : Evidence) :
    review check_39147acbc030_33 e = .listed ↔ matched check_39147acbc030_33 e :=
  listed_iff check_39147acbc030_33 e
example : tests check_39147acbc030_33 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
