import Std

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
巴彦淖尔市人民代表大会常务委员会 · 索引公布日 2019-01-02，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
-/

namespace LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市城市市容和环境卫生管理条例»

/- 原文
第二十五条　携带宠物出户时，应当将宠物放入宠物笼或者束牵引带，主动避让老年人、残疾人、孕妇和儿童，并及时清理排泄的粪便。
禁止携带宠物进入国家机关办公场所、医疗机构诊疗场所、教育机构办学场所、图书馆、体育馆、餐饮店等封闭的公共场所，但是动物医疗机构除外。
-/

/- 携带宠物进入封闭公共场所的禁止规则及例外。适用列举等封闭公共场所，动物医疗机构除外。 -/
def petEntryProhibited (coveredEnclosedPublicPlace animalMedicalFacility : Bool) : Bool :=
  coveredEnclosedPublicPlace && !animalMedicalFacility

theorem animal_medical_facilities_are_exempt (covered : Bool) :
    petEntryProhibited covered true = false := by
  cases covered <;> decide

example : petEntryProhibited true false = true := by decide
example : petEntryProhibited true true = false := by decide

/- 原文
第三十二条　建设工程的施工现场应当按照规定设置车辆清洗设施和摄像头等监控设备，进出口的路面实行硬化处理，防止车辆带泥或者污物上路污染城市道路。
-/

/- 施工现场的车辆清洗设施和进出口路面硬化。仅检验依规定设置车辆清洗设施与硬化进出口路面两项。 -/
def siteWashingAndPaving (washingInstalledAsRequired entrancesPaved : Bool) : Bool :=
  washingInstalledAsRequired && entrancesPaved

theorem vehicle_washing_does_not_suffice :
    siteWashingAndPaving true false = false := by decide

example : siteWashingAndPaving true true = true := by decide
example : siteWashingAndPaving false true = false := by decide

end LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市城市市容和环境卫生管理条例»


/- 《巴彦淖尔市城市市容和环境卫生管理条例》
巴彦淖尔市人民代表大会常务委员会 · 索引公布日 2019-01-02，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
-/

namespace LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市城市市容和环境卫生管理条例».Extra27

/- 原文
第二十七条　工业、医疗、屠宰、生物制品等产生的垃圾不得混入生活垃圾排放。
-/

/- 生活垃圾混排禁令。工业、医疗、屠宰、生物制品等来源的垃圾不得混入生活垃圾排放 -/
def householdWasteMixingProhibited
    (industrial medical slaughter biologicalProducts otherCovered mixedDischarge : Bool) : Bool :=
  (industrial || medical || slaughter || biologicalProducts || otherCovered) && mixedDischarge

theorem industrial_waste_mixing_prohibited (medical slaughter biologicalProducts otherCovered : Bool) :
    householdWasteMixingProhibited true medical slaughter biologicalProducts otherCovered true = true :=
  rfl

example : householdWasteMixingProhibited false true false false false true = true := rfl
example : householdWasteMixingProhibited true false false false false false = false := rfl

end LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市城市市容和环境卫生管理条例».Extra27
