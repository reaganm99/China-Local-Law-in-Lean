import Std

/- 《广州市饮用水水源污染防治规定》
广州市人民代表大会常务委员会 · 索引公布日 2023-10-13，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d
-/

namespace LocalLaw.«广东省».«广州市».«广州市饮用水水源污染防治规定»

/- 原文
第十四条　饮用水水源一级保护区内已建成的与供水设施和保护水源无关的建设项目，以及饮用水水源二级保护区内已建成的排放污染物的建设项目，依照《中华人民共和国水污染防治法》《广东省水污染防治条例》的相关规定责令拆除或者关闭。
-/

/- 责令拆除或关闭。已建成项目在一级保护区且与供水设施和保护水源无关，或在二级保护区且排污时，依有关法律法规责令拆除或关闭。 -/
inductive WaterSourceZone where
  | primary | secondary | outside
def waterProjectOrderRequired (zone : WaterSourceZone) (completed relatedWaterSupply
    relatedSourceProtection dischargesPollutants : Bool) : Bool :=
  completed && match zone with
  | .primary => !(relatedWaterSupply || relatedSourceProtection)
  | .secondary => dischargesPollutants
  | .outside => false
theorem secondaryWaterZoneOrderIff (completed relatedWaterSupply relatedSourceProtection dischargesPollutants : Bool) :
    waterProjectOrderRequired .secondary completed relatedWaterSupply relatedSourceProtection dischargesPollutants = true ↔
    completed = true ∧ dischargesPollutants = true := by
  simp [waterProjectOrderRequired, Bool.and_eq_true]
example : waterProjectOrderRequired .primary true false false false = true := by decide
example : waterProjectOrderRequired .secondary true false false false = false := by decide

end LocalLaw.«广东省».«广州市».«广州市饮用水水源污染防治规定»
