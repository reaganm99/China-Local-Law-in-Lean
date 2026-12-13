import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第四十条（节选）　（二）将房屋以柜台、摊位、场地等方式分割提供给他人使用以及以贷抵租，
列明手段与对应事项核对
-/
def check_e25811167d23_40 : Rule :=
  ⟨"（二）将房屋以", ["柜台", "摊位", "场地"], "方式", "分割提供给他人使用以及以贷抵租"⟩
theorem rule_e25811167d23_40 (e : Evidence) :
    review check_e25811167d23_40 e = .listed ↔ matched check_e25811167d23_40 e :=
  listed_iff check_e25811167d23_40 e
example : tests check_e25811167d23_40 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第二十二条（节选）　政府鼓励国内外组织或个人通过捐赠、奖励等方式，资助本市科学研究和技术开发。
列明手段与对应事项核对
-/
def check_7aa0757f96b2_22 : Rule :=
  ⟨"政府鼓励国内外组织或个人通过", ["捐赠", "奖励"], "方式", "资助本市科学研究和技术开发"⟩
theorem rule_7aa0757f96b2_22 (e : Evidence) :
    review check_7aa0757f96b2_22 e = .listed ↔ matched check_7aa0757f96b2_22 e :=
  listed_iff check_7aa0757f96b2_22 e
example : tests check_7aa0757f96b2_22 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
