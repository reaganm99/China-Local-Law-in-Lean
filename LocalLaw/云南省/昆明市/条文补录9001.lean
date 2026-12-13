import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文节选
第五十一条（节选）　（二）巡游出租汽车是指可以巡游揽客、在指定区域候客，或者通过电话、互联网等方式承揽乘客的出租汽车。
列明手段与对应事项核对
-/
def check_b8e5cba23f30_51 : Rule :=
  ⟨"（二）巡游出租汽车是指可以巡游揽客、在指定区域候客，或者通过", ["电话", "互联网"], "方式", "承揽乘客的出租汽车"⟩
theorem rule_b8e5cba23f30_51 (e : Evidence) :
    review check_b8e5cba23f30_51 e = .listed ↔ matched check_b8e5cba23f30_51 e :=
  listed_iff check_b8e5cba23f30_51 e
example : tests check_b8e5cba23f30_51 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
