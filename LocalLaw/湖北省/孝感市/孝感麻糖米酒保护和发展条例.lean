import Std

/- 《孝感麻糖米酒保护和发展条例》
孝感市人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a532861662542
-/

namespace LocalLaw.«湖北省».«孝感市».«孝感麻糖米酒保护和发展条例»

/- 原文
第八条　孝感麻糖应当以孝感糯米、孝感芝麻、白砂糖为主要原料，以大麦芽为糖化剂，经蒸煮、糖化、熬煮浓缩、揉匀、搓条、切片（块）、成型等工艺制成。
孝感米酒（原汁米酒、佬米酒）应当以孝感糯米为主要原料，以孝感蜂窝酒曲为主要糖化发酵剂，经浸泡、蒸煮、冷却、糖化、发酵、调配等工艺制成。
-/

/- 第一款麻糖三项主要原料。主要原料包括孝感糯米、孝感芝麻和白砂糖。 -/
def missingSugarRule (xiaoganRice xiaoganSesame whiteSugar : Bool) : Bool := xiaoganRice && xiaoganSesame && whiteSugar

theorem missingSugar (rice sesame : Bool) : missingSugarRule rice sesame false = false := by
  cases rice <;> cases sesame <;> decide

example : missingSugarRule true true true = true := by decide
example : missingSugarRule true true false = false := by decide

/- 原文
第二十七条　经济和信息化、农业农村、文化和旅游、卫生健康、市场监督管理等部门应当加强执法协作和信息共享，发现有违反本条例规定情形的，应当依法及时作出相应处理。
-/

/- 部门发现违规后的处理义务。相关部门发现违反条例的情形时，应当依法及时作出相应处理。 -/
def detectedViolationRule (detected handledLawfullyAndTimely : Bool) : Bool := !detected || handledLawfullyAndTimely

theorem detectedViolation : detectedViolationRule true false = false := by
  decide

example : detectedViolationRule true true = true := by decide
example : detectedViolationRule true false = false := by decide

/- 原文
第二十九条　有本条例第九条第二款第二项至第四项所列行为的，依照《中华人民共和国食品安全法》的规定处罚。
-/

/- 第九条第二款第二至四项的处罚衔接。被引用的第二至第四项适用食品安全法处罚。 -/
def foodSafetyReferralRule (item : Nat) : Bool := decide (2 ≤ item ∧ item ≤ 4)

theorem foodSafetyReferral : foodSafetyReferralRule 4 = true ∧ foodSafetyReferralRule 5 = false := by
  decide

example : foodSafetyReferralRule 3 = true := by decide
example : foodSafetyReferralRule 1 = false := by decide

/- 原文
第三十条　有本条例第十六条第一项、第二项所列行为的，依照《中华人民共和国商标法》的规定处罚。
有本条例第十六条第三项所列行为的，依照《中华人民共和国产品质量法》的规定处罚。
-/

/- 第十六条三个项次的处罚依据。第一、二项适用商标法，第三项适用产品质量法。 -/
inductive PenaltyBasis where
  | trademarkLaw
  | productQualityLaw
  deriving DecidableEq

def penaltyBasis (item : Nat) : Option PenaltyBasis :=
  match item with
  | 1 | 2 => some .trademarkLaw
  | 3 => some .productQualityLaw
  | _ => none

theorem distinctPenaltyBasis :
    penaltyBasis 1 = penaltyBasis 2 ∧ penaltyBasis 3 = some .productQualityLaw := by
  decide

example : penaltyBasis 2 = some .trademarkLaw := by decide
example : penaltyBasis 4 = none := by decide

end LocalLaw.«湖北省».«孝感市».«孝感麻糖米酒保护和发展条例»
