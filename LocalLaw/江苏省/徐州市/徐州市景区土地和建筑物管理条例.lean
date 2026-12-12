import Std

/- 《徐州市景区土地和建筑物管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2016-12-07
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6668f1564
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市景区土地和建筑物管理条例»

/- 原文
第十二条　景区内已建的建筑物及其利用不符合景区规划和本条例规定的，景区所在地人民政府应当制定调整方案，依法进行清理。
凡属污染环境、破坏景观和自然风貌，严重妨碍游览活动的建筑物，应当限期治理或者迁出。
-/

/- 仅核对第一款。nonconforming 由外部对照景区规划和本条例完整判断。
   方案和清理均须由景区所在地人民政府履行，第二款另核。 -/
def adjustmentRequired (inScenicArea alreadyBuilt nonconforming : Bool) : Bool :=
  inScenicArea && alreadyBuilt && nonconforming

def adjustmentComplete (planMade lawfullyCleared : Bool) : Bool :=
  planMade && lawfullyCleared

theorem bothActionsRequired (inScenicArea alreadyBuilt nonconforming planMade lawfullyCleared : Bool) :
    (adjustmentRequired inScenicArea alreadyBuilt nonconforming &&
      adjustmentComplete planMade lawfullyCleared) = true ↔
    inScenicArea = true ∧ alreadyBuilt = true ∧ nonconforming = true ∧
      planMade = true ∧ lawfullyCleared = true := by
  simp [adjustmentRequired, adjustmentComplete, and_assoc]

example : adjustmentRequired true true true = true := by decide
example : adjustmentRequired true false true = false := by decide
example : adjustmentComplete true true = true := by decide
example : adjustmentComplete true false = false := by decide
example : adjustmentComplete false true = false := by decide

/- 原文
第十三条　禁止利用景区国有建设用地和建筑物设立不对外开放的餐饮、健身、娱乐等场所，但单位开办供职工就餐的食堂除外。
-/

/- 景区国有建设用地及建筑物的封闭经营场所。在景区利用国有建设用地和建筑物设立不对外开放的餐饮、健身、娱乐等场所受禁止，单位职工食堂适用例外。 -/
def closedVenueProhibited (usesCoveredLandAndBuildings isCoveredClosedVenue isUnitStaffCanteen : Bool) : Bool :=
  usesCoveredLandAndBuildings && isCoveredClosedVenue && !isUnitStaffCanteen

theorem staffCanteenExemptFromProhibition :
    closedVenueProhibited true true true = false := by decide

example : closedVenueProhibited true true false = true := by decide
example : closedVenueProhibited true false false = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市景区土地和建筑物管理条例»
