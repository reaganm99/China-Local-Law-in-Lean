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


/- 《呼伦贝尔市乡村人居环境建设管理条例》
呼伦贝尔市人民代表大会常务委员会 · 索引公布日 2023-01-03，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
-/

namespace LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市乡村人居环境建设管理条例».Extra15

/- 原文
第十五条　乡村人居环境基础设施的所有权人负责维护人居环境基础设施，确保基础设施良性运转。
-/

/- 基础设施所有权人的维护责任。乡村人居环境基础设施的所有权人承担维护责任并确保设施良性运转 -/
def requiredAction (ruralFacility owner maintenanceOrOperation : Bool) : Bool :=
  ruralFacility && owner && maintenanceOrOperation

theorem owners_have_both_duties (ruralFacility owner : Bool) :
    requiredAction ruralFacility owner true = true ↔
      ruralFacility = true ∧ owner = true := by
  cases ruralFacility <;> cases owner <;> decide

example : requiredAction true true true = true := by decide
example : requiredAction true false true = false := by decide

/- 原文
第三十六条　旗（市、区）、苏木乡镇建筑垃圾、医疗垃圾、危险废弃物以及放射性污染物等应当按照国家规定的标准分类处置，不得混入生活垃圾收集站、收集容器和垃圾消纳处置场。
-/

/- 建筑垃圾分类与生活垃圾设施禁混。适用辖区的建筑垃圾须按国家标准分类处置，禁止混入生活垃圾收集站、收集容器和垃圾消纳处置场 -/
def constructionWasteComplies (classifiedAtNationalStandard mixedAtStation
    mixedInContainer mixedAtDisposalSite : Bool) : Bool :=
  classifiedAtNationalStandard &&
    !(mixedAtStation || mixedInContainer || mixedAtDisposalSite)

theorem constructionWaste_mixing_violates (classified station container disposal : Bool)
    (mixed : (station || container || disposal) = true) :
    constructionWasteComplies classified station container disposal = false := by
  unfold constructionWasteComplies
  rw [mixed]
  cases classified <;> decide

example : constructionWasteComplies true false false false = true := by decide
example : constructionWasteComplies true false true false = false := by decide

end LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市乡村人居环境建设管理条例».Extra15
