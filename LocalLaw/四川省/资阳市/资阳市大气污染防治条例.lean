import Std

/- 《资阳市大气污染防治条例》
资阳市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
-/

namespace LocalLaw.«四川省».«资阳市».«资阳市大气污染防治条例»

/- 原文
第三条　大气污染防治坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治，强化多污染物控制协同、区域治理协同，加强全过程监督管理，实现减污降碳协同增效，改善生态环境质量，保障公众健康。
-/

/- 防治方针和治理要求。将精准、科学、依法治污与所列治理、协同及全程监管要求作为方案核查输入。 -/
structure Policy where
  precise : Bool
  scientific : Bool
  lawful : Bool
  coordinatedPlanning : Bool
  preventionAtSource : Bool
  classifiedManagement : Bool
  socialParticipation : Bool
  acrossPollutants : Bool
  acrossRegions : Bool
  fullProcess : Bool

def followsPolicy (p : Policy) : Bool :=
  (p.precise && p.scientific && p.lawful && p.coordinatedPlanning &&
    p.preventionAtSource && p.classifiedManagement && p.socialParticipation &&
    p.acrossPollutants && p.acrossRegions) && p.fullProcess

theorem lackingFullProcessFails (p : Policy) (h : p.fullProcess = false) :
    followsPolicy p = false := by
  simp [followsPolicy, h]

example : followsPolicy ⟨true,true,true,true,true,true,true,true,true,true⟩ = true := rfl
example : followsPolicy ⟨true,true,false,true,true,true,true,true,true,true⟩ = false := rfl

/- 原文
第十三条　经济和信息化、公安、自然资源和规划、生态环境、住房和城乡建设、交通运输、水务、城管行政执法等部门在各自职责范围内对扬尘污染防治实施监督管理，具体办法由市人民政府另行制定。
-/

/- 扬尘污染防治监管分工。所列部门须在职责范围内监督扬尘污染防治，市政府另行制定具体办法。 -/
def dustOversight (listedDepartment withinRemit : Bool) : Bool :=
  listedDepartment && withinRemit

theorem outsideRemitExcluded (d : Bool) : dustOversight d false = false := by
  cases d <;> rfl

example : dustOversight true true = true := rfl
example : dustOversight false true = false := rfl

/- 原文
第二十一条　机动车应当按照规定进行排放检验，排放检验不合格的，公安机关交通管理部门不予办理登记注册。
-/

/- 排放检验与机动车登记。排放检验不合格触发公安交通管理部门不予办理登记注册的规则。 -/
inductive Inspection where
  | passed | failed | pending

def blocksRegistrationOnEmissionGround : Inspection → Bool
  | .failed => true
  | _ => false

theorem failedInspectionBlocks : blocksRegistrationOnEmissionGround .failed = true := rfl

example : blocksRegistrationOnEmissionGround .passed = false := rfl
example : blocksRegistrationOnEmissionGround .pending = false := rfl

/- 原文
第二十三条　在不影响正常通行、使用的情况下，生态环境部门和其他负有大气污染防治监督管理职责的部门根据各自职责范围，可以通过现场检查监测、遥感监测、摄像拍照等方式，对在用机动车船和非道路移动机械的大气污染物排放状况进行监督抽测。
-/

/- 在用车辆船舶机械排放抽测。具有监管职责的部门在职责范围内对适用的在用设备进行监督抽测，且不得影响正常通行或使用。 -/
def emissionSampling (competent withinRemit coveredInUse normalPassage normalUse : Bool) : Bool :=
  competent && withinRemit && coveredInUse && normalPassage && normalUse

theorem disruptedPassageExcludesTesting (c r v u : Bool) :
    emissionSampling c r v false u = false := by
  simp [emissionSampling]

example : emissionSampling true true true true true = true := rfl
example : emissionSampling true true true true false = false := rfl

/- 原文
第三十三条　运输矿石、矿渣、煤炭、垃圾、渣土、砂石、土方、灰浆、水泥等散装、流体物料的车辆，应当采取下列措施防治扬尘污染：
（一）出场前对车身及车轮进行清理，车辆经除泥、冲洗干净后方可上路行驶，并保持车容整洁；
（二）上路行驶应当采取密闭、覆盖等措施，不得泄漏遗撒和违规倾倒；
（三）法律法规规定的其他措施。
前款车辆在建成区内通行，应当按照公安机关规定的时间和路线行驶。
-/

/- 散装、流体物料运输防扬尘。车辆须在出场前清洁并保持整洁，行驶时密闭或覆盖及防止泄漏遗撒和违规倾倒，并遵守其他法定措施。在建成区另须遵守指定时段及路线。 -/
def transportCompliance (clean tidy enclosedOrCovered noSpill noImproperDump otherMeasures
    builtUpArea prescribedTime prescribedRoute : Bool) : Bool :=
  (clean && tidy && enclosedOrCovered && noSpill && noImproperDump && otherMeasures) &&
    (!builtUpArea || (prescribedTime && prescribedRoute))

theorem builtUpAreaRequiresRoute (a b c d e f t : Bool) :
    transportCompliance a b c d e f true t false = false := by
  simp [transportCompliance]

example : transportCompliance true true true true true true false false false = true := rfl
example : transportCompliance true true true true true true true false true = false := rfl

/- 原文
第四十条　建筑装饰装修行业推广使用符合中国环境标志认证的涂料，减少挥发性有机物排放。
民用建筑的内墙外墙涂料推广使用水性涂料，家庭装修倡导使用水性涂料。
-/

/- 涂料推广与倡导。建筑装饰装修行业推广中国环境标志认证涂料，民用建筑内外墙和家庭装修分别推广或倡导水性涂料。 -/
inductive CoatingUse where
  | civilWall | householdRenovation | other

inductive WaterCoatingPolicy where
  | promotion | advocacy | none
  deriving DecidableEq

def waterCoatingPolicy : CoatingUse → WaterCoatingPolicy
  | .civilWall => .promotion
  | .householdRenovation => .advocacy
  | .other => .none

def promotesCertifiedCoating (buildingDecoration certified : Bool) : Bool :=
  buildingDecoration && certified

theorem householdWaterCoatingAdvocated :
    waterCoatingPolicy .householdRenovation = .advocacy := rfl

example : waterCoatingPolicy .civilWall = .promotion := rfl
example : promotesCertifiedCoating true true = true := rfl
example : promotesCertifiedCoating true false = false := rfl

/- 原文
第四十四条　新建、改建、扩建洗染店的，应当使用具有净化回收干洗溶剂功能的全封闭式干洗机。
逐步淘汰开启式干洗机。现有洗染店使用开启式干洗机的，应当进行改装，增加压缩机制冷回收系统，强制回收干洗溶剂；使用开启式石油衍生溶剂干洗机和烘干机的，需配备防火、防爆的安全装置。
-/

/- 洗染店设备纳入要求。新建、改建、扩建洗染店须使用兼具全封闭与干洗溶剂净化回收功能的设备。此处限于第一款的设备合规分类。 -/
inductive Project where
  | newStore | renovation | expansion | existingUnchanged

def newEquipmentCompliance (project : Project) (sealed recovery : Bool) : Bool :=
  match project with
  | .existingUnchanged => true
  | _ => sealed && recovery

theorem sealedWithoutRecoveryInsufficient :
    newEquipmentCompliance .newStore true false = false := rfl

example : newEquipmentCompliance .expansion true true = true := rfl
example : newEquipmentCompliance .renovation false true = false := rfl

/- 原文
第五十七条　本条例自2021年12月1日起施行。
-/

/- 条文所载施行日期。使用有效公历日期的年月日整数编码，按本条原文判断是否达到2021年12月1日。 -/
def onOrAfterCommencement (calendarDate : Nat) : Bool :=
  decide (20211201 ≤ calendarDate)

theorem commencementBoundary :
    onOrAfterCommencement 20211201 = true ∧ onOrAfterCommencement 20211130 = false :=
  ⟨rfl, rfl⟩

example : onOrAfterCommencement 20211201 = true := rfl
example : onOrAfterCommencement 20211130 = false := rfl

end LocalLaw.«四川省».«资阳市».«资阳市大气污染防治条例»
