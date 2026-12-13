import Std

/- 《呼伦贝尔市乡村人居环境建设管理条例》
呼伦贝尔市人民代表大会常务委员会 · 索引公布日 2023-01-03，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
-/

namespace LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市乡村人居环境建设管理条例»

/- 原文
第三十一条　苏木乡镇、嘎查村域内工业企业生产过程中产生的废水、废气、固体废物等污染物应当达标排放，防止、控制噪声污染。
-/

/- 工业企业生产污染防治。对适用企业结合污染物达标排放以及噪声污染防止、控制判断条款落实情况。 -/
def satisfiesIndustrialPollutionClause
    (localIndustrialOperation emissionsMeetStandards noisePreventedAndControlled : Bool) : Bool :=
  !localIndustrialOperation || (emissionsMeetStandards && noisePreventedAndControlled)

theorem industrialPollutionRequiresBothControls (emissionsMeetStandards noisePreventedAndControlled : Bool) :
    satisfiesIndustrialPollutionClause true emissionsMeetStandards noisePreventedAndControlled = true ↔
      emissionsMeetStandards = true ∧ noisePreventedAndControlled = true := by
  simp [satisfiesIndustrialPollutionClause]

example : satisfiesIndustrialPollutionClause true true true = true := rfl
example : satisfiesIndustrialPollutionClause true true false = false := rfl

/- 原文
第四十二条　旗（市、区）人民政府及其有关部门应当根据本地区地理环境、气候特点、环境保护和经济社会发展水平，选择简易适用、成本适中、技术成熟、群众接受的厕所改造模式，推广户用卫生厕所。乡村新建住房应当同步配套建设户用卫生厕所。
-/

/- 末句新建住房配套户用卫生厕所。乡村新建住房应同步配套建设户用卫生厕所。 -/
def satisfiesRuralToiletClause (rural newHousing sanitaryToiletBuiltTogether : Bool) : Bool :=
  !(rural && newHousing) || sanitaryToiletBuiltTogether

theorem newRuralHousingRequiresSynchronousToilet (sanitaryToiletBuiltTogether : Bool) :
    satisfiesRuralToiletClause true true sanitaryToiletBuiltTogether =
      sanitaryToiletBuiltTogether := rfl

example : satisfiesRuralToiletClause true true true = true := rfl
example : satisfiesRuralToiletClause true true false = false := rfl
example : satisfiesRuralToiletClause true false false = true := rfl

end LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市乡村人居环境建设管理条例»
