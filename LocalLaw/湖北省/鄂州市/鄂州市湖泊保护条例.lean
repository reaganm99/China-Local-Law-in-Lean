import Std

/- 《鄂州市湖泊保护条例》
鄂州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
-/

namespace LocalLaw.«湖北省».«鄂州市».«鄂州市湖泊保护条例»

/- 原文
第十五条　湖泊保护区和湖泊控制区内已有的不符合湖泊保护规划的建筑物、构筑物和设施，不得改建和扩建，市、区人民政府应当建立逐步退出机制；影响湖泊保护的，由市、区人民政府责成有关部门依照有关法律法规予以处理；属违法建设的，依法予以拆除。
-/

/- 湖泊保护区与控制区既有设施。两类区域内已有的不符合湖泊保护规划的建筑物、构筑物和设施均不得改建、扩建。 -/
def lakeAlterationBarred
    (inProtection inControl existingCoveredWork conformsToPlan : Bool) : Bool :=
  (inProtection || inControl) && existingCoveredWork && !conformsToPlan

theorem protectionZone_noExpansion (inControl : Bool) :
    lakeAlterationBarred true inControl true false = true := by
  simp [lakeAlterationBarred]

example : lakeAlterationBarred false true true false = true := by decide
example : lakeAlterationBarred true false true true = false := by decide
example : lakeAlterationBarred false false true false = false := by decide

end LocalLaw.«湖北省».«鄂州市».«鄂州市湖泊保护条例»


/- 《鄂州市湖泊保护条例》
鄂州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
-/

namespace LocalLaw.«湖北省».«鄂州市».«鄂州市湖泊保护条例».Extra21

/- 原文
第二十一条　剧毒、放射性等有毒、有害废弃物，应当按照国家有关规定，由具备危险化学品废弃物处置资质部门集中处理。
-/

/- 全条的集中处理与部门资质要求。对本条所列有毒有害废弃物，集中处理、处置部门具备资质和符合国家有关规定须同时满足 -/
def disposalComplies (centralized qualified followsNationalRules : Bool) : Bool :=
  centralized && qualified && followsNationalRules

theorem unqualified_department_fails (centralized followsNationalRules : Bool) :
    disposalComplies centralized false followsNationalRules = false := by
  cases centralized <;> rfl

example : disposalComplies true true true = true := by decide
example : disposalComplies true true false = false := by decide
example : disposalComplies false true true = false := by decide

/- 原文
第二十二条　禁止未按规定采取防护性措施，在无防渗漏措施的入湖港，运输、存储有毒、含病原体的废污水和废弃物。
禁止向湖泊、入湖港排放油类、酸液、碱液以及剧毒废液、放射性废水和可溶性剧毒废渣、放射性固体废物等，或者直接埋入地下。
禁止在湖泊、入湖港清洗装贮过油类或者有毒有害污染物的车辆和容器等。
-/

/- 第二款的油类、酸液和碱液排放及直接掩埋禁令，第三款的容器和车辆清洗禁令。对油类、酸液或碱液，向湖泊、入湖港排放或直接埋入地下受禁止。禁止在湖泊、入湖港清洗曾装贮油类或有毒有害污染物的车辆和容器 -/
inductive Place where
  | lake | inlet | elsewhere

inductive DischargeMaterial where
  | oil | acid | alkali

def protectedWater : Place → Bool
  | .lake | .inlet => true
  | .elsewhere => false

def dischargeProhibited (_material : DischargeMaterial) (place : Place) : Bool :=
  protectedWater place

def directBurialProhibited (material : DischargeMaterial) : Bool :=
  match material with
  | .oil | .acid | .alkali => true

def washingProhibited (place : Place)
    (vehicleOrContainer previouslyHeldOilOrHarmfulPollutant : Bool) : Bool :=
  protectedWater place && vehicleOrContainer && previouslyHeldOilOrHarmfulPollutant

theorem lake_and_inlet_same_prohibitions (material : DischargeMaterial)
    (vehicleOrContainer previouslyHeldOilOrHarmfulPollutant : Bool) :
    dischargeProhibited material .lake = dischargeProhibited material .inlet ∧
    washingProhibited .lake vehicleOrContainer previouslyHeldOilOrHarmfulPollutant =
      washingProhibited .inlet vehicleOrContainer previouslyHeldOilOrHarmfulPollutant :=
  ⟨rfl, rfl⟩

example : dischargeProhibited .alkali .inlet = true := by decide
example : dischargeProhibited .oil .elsewhere = false := by decide
example : directBurialProhibited .acid = true := by decide
example : washingProhibited .inlet true true = true := by decide
example : washingProhibited .lake true false = false := by decide

end LocalLaw.«湖北省».«鄂州市».«鄂州市湖泊保护条例».Extra21
