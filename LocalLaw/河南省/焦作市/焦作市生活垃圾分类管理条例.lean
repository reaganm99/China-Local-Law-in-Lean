import Std

/- 《焦作市生活垃圾分类管理条例》
焦作市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
-/

namespace LocalLaw.«河南省».«焦作市».«焦作市生活垃圾分类管理条例»

/- 原文
第三条　本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
对危险废物、医疗废物、废弃电器电子产品、建筑垃圾等固体废物的管理，法律、法规已有规定的，从其规定。
-/

/- 生活垃圾定义。固体废物由日常生活或其服务活动产生，或依法视为生活垃圾时，属于本条例所称生活垃圾。 -/
def domesticWaste (solidWaste dailyOrigin deemedByLaw : Bool) : Bool :=
  solidWaste && (dailyOrigin || deemedByLaw)
theorem domesticWaste_requires_solidWaste (dailyOrigin deemedByLaw : Bool) : domesticWaste false dailyOrigin deemedByLaw = false := by
  rfl
example : domesticWaste true false true = true := by decide
example : domesticWaste true false false = false := by decide

/- 原文
第四条　生活垃圾分类坚持政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则，实现生活垃圾减量化、资源化、无害化处理。
-/

/- 分类原则。列举政府推动、全民参与、城乡统筹、因地制宜和简便易行五项原则。 -/
inductive Principle where
  | government | participation | urbanRuralCoordination | localAdaptation | simplicity | other
def sortingPrinciple : Principle → Bool
  | .other => false
  | _ => true
theorem local_adaptation_principle : sortingPrinciple .localAdaptation = true := by rfl
example : sortingPrinciple .simplicity = true := by decide
example : sortingPrinciple .other = false := by decide

/- 原文
第十九条　生活垃圾按照以下标准分类：
（一）可回收物，指适宜回收和资源化利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等；
（二）有害垃圾，指对人体健康或者自然环境造成直接或者潜在危害的生活垃圾，包括灯管、家用化学品、电池等；
（三）厨余垃圾，指易腐烂的、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾、其他厨余垃圾等；
（四）其他垃圾，指除可回收物、有害垃圾、厨余垃圾之外的生活垃圾。
-/

/- 四类垃圾分类。对已判断所属法定类别的垃圾确定类别，前三类以外归为其他垃圾。 -/
inductive WasteClass where
  | recyclable | hazardous | kitchen | other
  deriving DecidableEq
def wasteClass (recyclable hazardous kitchen : Bool) : Option WasteClass :=
  match recyclable, hazardous, kitchen with
  | true, false, false => some .recyclable
  | false, true, false => some .hazardous
  | false, false, true => some .kitchen
  | false, false, false => some .other
  | _, _, _ => none
theorem remaining_waste_is_other : wasteClass false false false = some .other := by rfl
example : wasteClass false false true = some .kitchen := by decide
example : wasteClass true false false ≠ some .other := by decide
example : wasteClass true true false = none := by decide

/- 原文
第三十二条　生活垃圾应当按照下列规定分类处理：
（一）可回收物由再生资源回收利用企业进行回收利用；
（二）有害垃圾采取无害化方式处理，其中属于危险废物的，由取得危险废物经营许可的单位进行无害化处理；
（三）厨余垃圾由具备相应资质条件的单位进行资源化、无害化处理；
（四）其他垃圾由生活垃圾处理企业采取焚烧发电、供热等资源化利用的方式处理，或者由生活垃圾填埋场所进行填埋处理。
-/

/- 可回收物处理主体。可回收物由再生资源回收利用企业回收利用。 -/
def recyclingActorMatches (recyclable resourceRecoveryEnterprise : Bool) : Bool :=
  recyclable && resourceRecoveryEnterprise
theorem recyclingActorMatches_requires_recyclable (resourceRecoveryEnterprise : Bool) : recyclingActorMatches false resourceRecoveryEnterprise = false := by
  rfl
example : recyclingActorMatches true true = true := by decide
example : recyclingActorMatches true false = false := by decide

/- 原文
第四十九条　任何单位和个人有权对违反生活垃圾分类管理规定的行为进行举报、投诉，有关部门应当按照规定及时处理。
-/

/- 举报投诉处理。有关部门应按规定及时处理违反生活垃圾分类管理规定行为的举报或投诉。 -/
def timelyComplaintHandling (coveredViolation reportedOrComplained relevantDepartment : Bool) : Bool :=
  coveredViolation && reportedOrComplained && relevantDepartment
theorem timelyComplaintHandling_requires_coveredViolation (reportedOrComplained relevantDepartment : Bool) : timelyComplaintHandling false reportedOrComplained relevantDepartment = false := by
  rfl
example : timelyComplaintHandling true true true = true := by decide
example : timelyComplaintHandling true false true = false := by decide

end LocalLaw.«河南省».«焦作市».«焦作市生活垃圾分类管理条例»
