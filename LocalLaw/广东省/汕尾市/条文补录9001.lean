import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第二十九条（节选）　（三）在房屋排列整齐的背街小巷合理采用单侧贴墙、捆扎、套管等方式，减少巷道杆路；
列明手段与对应事项核对
-/
def check_7ff37d4643af_29 : Rule :=
  ⟨"（三）在房屋排列整齐的背街小巷合理采用", ["单侧贴墙", "捆扎", "套管"], "方式", "减少巷道杆路"⟩
theorem rule_7ff37d4643af_29 (e : Evidence) :
    review check_7ff37d4643af_29 e = .listed ↔ matched check_7ff37d4643af_29 e :=
  listed_iff check_7ff37d4643af_29 e
example : tests check_7ff37d4643af_29 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
