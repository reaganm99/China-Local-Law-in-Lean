import Std

/- 《合肥市市直机关公务员转任办法》
合肥市人民代表大会常务委员会 · 施行日 2010-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce3f81bab
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市市直机关公务员转任办法»

/- 原文
第二条　本市市级直属机关科级及科级以下公务员的转任，适用本办法。
-/

/- 适用范围。本市市级直属机关科级及以下公务员的转任 -/
def transferScope (municipalDirect civilServant transfer : Bool) (levelsAboveSection : Nat) : Bool :=
  municipalDirect && civilServant && transfer && (levelsAboveSection == 0)
theorem higherRankOutsideScope (higher : Nat) :
    transferScope true true true (higher + 1) = false := rfl
example : transferScope true true true 0 = true := by decide
example : transferScope false true true 0 = false := by decide

/- 原文
第四条　公务员转任遵循公开、公平、公正，德才素质与职位要求相适应，尊重个人意愿与服从组织安排相结合的原则。
-/

/- 转任原则。遵守公开公平公正、德才与岗位相适应，并结合个人意愿和组织安排 -/
def transferPrinciples (transparent fair impartial fit balancesPreferences : Bool) : Bool :=
  transparent && fair && impartial && fit && balancesPreferences
theorem positionFitRequired : transferPrinciples true true true false true = false := rfl
example : transferPrinciples true true true true true = true := by decide
example : transferPrinciples false true true true true = false := by decide

/- 原文
第十条　不属于本办法第八条、第九条规定应当转任的公务员，可以自愿申请转任。
-/

/- 自愿申请。公务员不属于第八条或第九条所列应当转任情形的，可以自愿申请 -/
def voluntaryApplication (civilServant mandatoryEight mandatoryNine : Bool) : Bool :=
  civilServant && !mandatoryEight && !mandatoryNine
theorem articleNineExcludesVoluntaryRoute (mandatoryEight : Bool) :
    voluntaryApplication true mandatoryEight true = false := by
  cases mandatoryEight <;> rfl
example : voluntaryApplication true false false = true := by decide
example : voluntaryApplication true true false = false := by decide

end LocalLaw.«安徽省».«合肥市».«合肥市市直机关公务员转任办法»
