import Std

/- 《襄阳市农村生活垃圾治理条例》
襄阳市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-10
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe
-/

namespace LocalLaw.«湖北省».«襄阳市».«襄阳市农村生活垃圾治理条例»

/- 原文
第二条　本条例适用于本市实行城市化管理区域以外的村（社区）生活垃圾的清扫、分类、投放、收集、运输、处置及监督管理等活动。
本条例所称农村生活垃圾，是指村（居）民、驻在农村的单位与个人（以下统一简称为“驻村单位与个人”），日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、法规规定视为生活垃圾的固体废物。
法律、法规对危险废物、医疗废物、建筑垃圾等固体废物的管理已有规定的，从其规定。
-/

/- 农村生活垃圾治理的地域与活动。村或社区在城市化管理区域以外时，覆盖列举的活动。 -/
inductive WasteActivity where
  | sweep | sort | deposit | collect | transport | dispose | supervise | unrelated
  deriving DecidableEq
def ruralScope (villageOrCommunity urbanized : Bool) (activity : WasteActivity) : Bool :=
  villageOrCommunity && !urbanized && activity != .unrelated
theorem urbanizedVillageExcluded (village : Bool) (act : WasteActivity) :
    ruralScope village true act = false := by cases village <;> rfl
example : ruralScope true false .supervise = true := rfl
example : ruralScope false false .collect = false := rfl

/- 原文
第三条　农村生活垃圾治理遵循政府主导、社会参与、城乡统筹、属地管理、源头治理、分类处理的原则，促进农村生活垃圾的减量化、资源化、无害化。
-/

/- 农村生活垃圾治理原则。核对治理方案是否同时具备六项原则。 -/
def ruralPrinciples (led participation coordination localControl sourceControl sorting : Bool) : Bool :=
  led && participation && coordination && localControl && sourceControl && sorting
theorem sortingRequired (a b c d e : Bool) : ruralPrinciples a b c d e false = false := by
  simp [ruralPrinciples]
example : ruralPrinciples true true true true true true = true := rfl
example : ruralPrinciples true false true true true true = false := rfl

/- 原文
第十四条　本市农村生活垃圾应当分类收集、运输、处置，由村（居）民、驻村单位与个人初步分类，村（社区）保洁员进行二次分类，具体按照以下方式进行：
（一）可回收物，如废弃纸类、塑料、金属、玻璃、织物等，由村（居）民、驻村单位与个人自行售卖，或者投放至对应垃圾收集容器，由村（社区）保洁员收集、集中暂存，交相关企业回收利用；
（二）有机可堆肥垃圾，如厨余垃圾、植物枝叶、散养畜禽粪便等，由村（居）民、驻村单位与个人以堆肥、还田等方式自行处理，或者投放至对应垃圾收集容器，由村（社区）保洁员收集、清运至有机垃圾集中堆肥点，进行资源化利用；
（三）有害垃圾，如废弃农药包装物等，由村（居）民、驻村单位与个人自行或者交村（社区）保洁员投放至对应垃圾收集容器，由所在乡镇分别转运至县（市、区）人民政府农业农村主管部门指定的专用场所，由县（市、区）人民政府农业农村主管部门交由具有相应资质的企业处理；
（四）其他垃圾，如已污染、细碎、难分类的纸类、塑料、玻璃、织物等，由村（居）民、驻村单位与个人直接投放至生活垃圾收集转运房（点），或者投放至对应垃圾收集容器，由村（社区）保洁员收集、清运至生活垃圾收集转运房（点）。
市人民政府可以根据前款规定制定公布农村生活垃圾分类细化目录，并根据情势变化适时予以调整。
-/

/- 初步分类与二次分类。初分由村居民和驻村单位与个人承担，二次分类由保洁员承担。 -/
inductive RuralActor where
  | resident | stationedUnit | stationedPerson | cleaner
inductive SortingStage where
  | initial | secondary
  deriving DecidableEq
def prescribedStage : RuralActor → SortingStage
  | .cleaner => .secondary
  | .resident | .stationedUnit | .stationedPerson => .initial
theorem sortingStagesAssigned : prescribedStage .cleaner = .secondary ∧
    prescribedStage .stationedPerson = .initial := ⟨rfl, rfl⟩
example : prescribedStage .stationedUnit = .initial := rfl
example : prescribedStage .resident ≠ .secondary := by decide

end LocalLaw.«湖北省».«襄阳市».«襄阳市农村生活垃圾治理条例»
