import Std

/-!
《兰州牛肉拉面产业促进条例》 · 2026年6月23日通过，2026年9月23日甘肃省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a

第23条第二款　兰州牛肉拉面生产经营者应依法检验自产产品。经检验不符合食品安全标准的产品不得销售，并应依法处置。

以本市行政区域内生产经营者自产的兰州牛肉拉面产品为对象。
检验结论和是否依法处置由外部核定。
-/

namespace LocalLaw.«甘肃省».«兰州市».«牛肉拉面»

/- 原文 · 第二十三条（全文）
第二十三条　市、县（区）人民政府市场监管部门应当对兰州牛肉拉面产品进行定期或者不定期的抽样检验，向社会公布检验结果。
兰州牛肉拉面生产经营者应当依法对其生产的兰州牛肉拉面产品开展食品检验，经检验不符合食品安全标准的，不得销售，并依法处置。
-/
inductive Inspection where
  | notInspected
  | meetsStandard
  | failsStandard

def meetsInspectionRule (result : Inspection) (sold lawfullyDisposed : Bool) : Prop :=
  match result with
  | .notInspected => False
  | .meetsStandard => True
  | .failsStandard => sold = false ∧ lawfullyDisposed = true

theorem failed_inspection_iff (sold lawfullyDisposed : Bool) :
    meetsInspectionRule .failsStandard sold lawfullyDisposed ↔
      sold = false ∧ lawfullyDisposed = true := by
  rfl

example : ¬ meetsInspectionRule .notInspected false false := by
  unfold meetsInspectionRule
  decide

example : meetsInspectionRule .meetsStandard true false := by
  unfold meetsInspectionRule
  decide

example : meetsInspectionRule .failsStandard false true := by
  unfold meetsInspectionRule
  decide

example : ¬ meetsInspectionRule .failsStandard true true := by
  unfold meetsInspectionRule
  decide

example : ¬ meetsInspectionRule .failsStandard false false := by
  unfold meetsInspectionRule
  decide

end LocalLaw.«甘肃省».«兰州市».«牛肉拉面»
