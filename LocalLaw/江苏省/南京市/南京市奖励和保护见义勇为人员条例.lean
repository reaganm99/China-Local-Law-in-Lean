import Std

/- 《南京市奖励和保护见义勇为人员条例》
南京市人民代表大会常务委员会 · 索引公布日 2016-10-21
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
-/

namespace LocalLaw.«江苏省».«南京市».«南京市奖励和保护见义勇为人员条例»

/- 原文
第十七条　市、区人民政府应当根据见义勇为人员的表现和贡献，给予下列单项或者多项奖励，同时发给一定数额的奖金：
（一）嘉奖；
（二）记功；
（三）授予荣誉称号；
（四）其他奖励。
-/

/- 市、区人民政府给予见义勇为人员的奖励组合。按表现和贡献给予所列奖励中的一项或多项，并同时发给奖金。 -/
def validRewardPackage (commendation merit honoraryTitle otherReward bonus : Bool) : Bool :=
  (commendation || merit || honoraryTitle || otherReward) && bonus

theorem bonusAloneInsufficient (bonus : Bool) :
    validRewardPackage false false false false bonus = false := by
  cases bonus <;> rfl

example : validRewardPackage true false false false true = true := by decide
example : validRewardPackage true false true false false = false := by decide

/- 原文
第三十二条　获得荣誉称号的见义勇为人员，享受免费游览公园、公共景区的优待。
获得市级以上荣誉称号的见义勇为人员，享受免费乘坐公交、地铁、轮渡等公共交通的优待。
获得市级以上荣誉称号的非本市户籍见义勇为人员自愿申请在本市落户的，由公安机关按照落户的有关规定办理。
-/

/- 见义勇为荣誉称号获得者的免费优待和落户办理。获得荣誉称号可免费游览公园和公共景区。市级以上称号另可免费乘公共交通。市级以上称号获得者为非本市户籍且自愿申请时，按有关规定办理落户。 -/
inductive BraveryTitle where
  | none
  | belowCity
  | cityOrHigher

def freeScenicVisits (title : BraveryTitle) : Bool :=
  match title with
  | .none => false
  | _ => true

def freePublicTransit (title : BraveryTitle) : Bool :=
  match title with
  | .cityOrHigher => true
  | _ => false

def settlementProcessing (title : BraveryTitle) (nonlocalHukou voluntaryApplication : Bool) :
    Bool :=
  freePublicTransit title && nonlocalHukou && voluntaryApplication

theorem noSettlementProcessingWithoutCityTitle (nonlocalHukou voluntaryApplication : Bool) :
    settlementProcessing .belowCity nonlocalHukou voluntaryApplication = false := by
  rfl

example : settlementProcessing .cityOrHigher true true = true := by decide
example : settlementProcessing .cityOrHigher false true = false := by decide
example : freeScenicVisits .belowCity = true ∧ freePublicTransit .belowCity = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市奖励和保护见义勇为人员条例»
