import Std

/- 《无锡市外送快餐卫生管理规定》
无锡市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612884de373cdf
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市外送快餐卫生管理规定»

/- 原文
第五条　外送快餐生产经营实行卫生责任告知与承诺制度。
食品药品监督管理部门应当在外送快餐生产经营者申请集体用餐配送食品经营许可时，以书面形式告知其在生产经营活动中必须遵守的相关法律法规；外送快餐生产经营者应当对其所供外送快餐的卫生安全向食品药品监督管理部门作出书面承诺。
-/

/- 集体用餐配送食品经营许可申请阶段的书面告知。外送快餐生产经营者申请集体用餐配送食品经营许可时，食品药品监督管理部门应书面告知生产经营中必须遵守的相关法律法规。 -/
def noticeRequirementMet
    (deliveryOperator appliesForGroupMealLicence written coversApplicableRules : Bool) : Bool :=
  !(deliveryOperator && appliesForGroupMealLicence) || (written && coversApplicableRules)

theorem oralNoticeInsufficientForCoveredApplication :
    noticeRequirementMet true true false true = false := by decide

example : noticeRequirementMet true true true true = true := by decide
example : noticeRequirementMet true true true false = false := by decide

/- 原文
第十五条　外送快餐必须在其运输包装的显著位置标出品名、生产单位及地址、生产日期及时间、保质期限、保存条件和食用方法等，不得含有虚假内容。
-/

/- 外送快餐运输包装标识。运输包装须在显著位置标出条文列示的信息，且标识不得含有虚假内容。 -/
def meetsListedPackageLabelRequirements
    (prominent name producerAndAddress productionDateAndTime shelfLife
      storageConditions consumptionInstructions containsFalseContent : Bool) : Bool :=
  prominent && name && producerAndAddress && productionDateAndTime && shelfLife &&
    storageConditions && consumptionInstructions && !containsFalseContent

theorem falseContentDefeatsPackageLabelCompliance :
    meetsListedPackageLabelRequirements true true true true true true true true = false := by decide

example :
    meetsListedPackageLabelRequirements true true true true true true true false = true := by decide
example :
    meetsListedPackageLabelRequirements false true true true true true true false = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市外送快餐卫生管理规定»


/- 《无锡市外送快餐卫生管理规定》
无锡市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612884de373cdf
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市外送快餐卫生管理规定».Extra10

/- 原文
第十条　外送快餐生产加工场所及其设备设施应当符合下列卫生要求：
（一）有与供应方式、品种、数量相适应的粗加工、切配、烹饪、分装、快餐贮存、餐具和食品容器清洗消毒以及主副食原料、杂物存放等场所，场所的设计布局符合生进熟出的单一流向要求；
（二）荤食品与蔬菜的粗加工场所分间或者分区布局；
（三）快餐分装间、贮存间必须配有降温设施、温度计、清洗消毒水池和空气消毒设施，室内温度不得高于摄氏二十五度；
（四）有与供应方式、品种、数量相适应的食品用工具、设备和设施；
（五）用于生熟食品的工具、容器有明显区分标志，做到分区存放、分开使用、用后洗净、保持清洁；
（六）肉类、水产品、蔬菜的清洗水池分设专用，并配有专用货架、操作台;
（七）餐具和食品容器清洗消毒间的水池不少于三只，配有与餐具、容器数量和大小相适应的消毒设施，有专用密闭餐具保洁柜和食品容器保洁柜或者货架。
-/

/- 场所行政卫生条件。快餐分装及贮存间不得超过25摄氏度，餐具和食品容器清洗消毒间至少设三个池。 -/
def hygieneMeasurements10 (packingCelsius storageCelsius : Int) (washBasins : Nat) : Bool :=
  decide (packingCelsius ≤ 25 ∧ storageCelsius ≤ 25 ∧ 3 ≤ washBasins)

theorem foodPremisesMinimum10 : hygieneMeasurements10 25 25 3 = true := by decide
example : hygieneMeasurements10 24 25 3 = true := by decide
example : hygieneMeasurements10 25 26 3 = false := by decide
example : hygieneMeasurements10 25 25 2 = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市外送快餐卫生管理规定».Extra10
