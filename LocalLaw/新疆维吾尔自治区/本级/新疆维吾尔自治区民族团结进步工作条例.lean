import Std

/- 《新疆维吾尔自治区民族团结进步工作条例》
新疆维吾尔自治区人民代表大会常务委员会 · 施行日 2016-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区民族团结进步工作条例»

/- 原文
第二十六条　语言文字和翻译工作管理机构应当依法推行国家通用语言文字工作，保障各民族使用和发展本民族语言文字，提倡和鼓励各民族互相学习语言文字。
公共场所、公用设施以及公共服务行业的牌匾、广告、告示、标志牌,
宣传类、公益类的标语等，应当同时使用规范的国家通用语言文字和当地通用的少数民族语言文字。
-/

/- 第二款所列公共标识等的用语。公共场所、公用设施及公共服务行业的列举标识等须同时使用规范的国家通用语言文字和当地通用的少数民族语言文字。 -/
def Article26LanguageOK (covered standardNational localMinority : Bool) : Bool :=
  !covered || (standardNational && localMinority)

theorem coveredSignNeedsLocalMinorityLanguage (standardNational : Bool) :
    Article26LanguageOK true standardNational false = false := by
  simp [Article26LanguageOK]

example : Article26LanguageOK true true true = true := by decide
example : Article26LanguageOK true false true = false := by decide

/- 原文
第四十八条　各级人民政府应当定期召开民族团结进步表彰大会，表彰奖励各民族联合创业、扶贫济困、守望相助等方面作出显著成绩和突出贡献的单位和个人。自治区至少每5年，州、市（地）至少每3年，县（市、区）至少每2年召开一次民族团结进步表彰大会。
-/

/- 三类政府两次相邻表彰大会的间隔上限。自治区至少每五年召开一次，州、市（地）至少每三年召开一次，县（市、区）至少每两年召开一次。 -/
inductive Article48Government where
  | region
  | prefecture
  | county

def Article48GapOK (government : Article48Government) (years : Nat) : Prop :=
  years ≤ match government with
    | .region => 5
    | .prefecture => 3
    | .county => 2

theorem countyGapMeetsOtherBounds {years : Nat} (h : Article48GapOK .county years) :
    Article48GapOK .prefecture years ∧ Article48GapOK .region years := by
  exact ⟨Nat.le_trans h (by decide : 2 ≤ 3), Nat.le_trans h (by decide : 2 ≤ 5)⟩

example : Article48GapOK .region 5 := by
  unfold Article48GapOK
  decide
example : ¬ Article48GapOK .prefecture 4 := by
  unfold Article48GapOK
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区民族团结进步工作条例»
