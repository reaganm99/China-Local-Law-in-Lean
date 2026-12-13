import Std

/- 《鸡西市文明行为促进条例》
鸡西市人民代表大会常务委员会 · 索引公布日 2023-06-29，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff80818188d322d501894cb8728877cc
-/

namespace LocalLaw.«黑龙江省».«鸡西市».«鸡西市文明行为促进条例»

/- 原文
第十一条　[国家机关及其工作人员在依法履职过程中应当文明执法、文明办事、文明服务。]{.mark}
[窗口服务单位应当加强文明行为引导工作，窗口服务单位工作人员应当在文明行为促进工作中发挥引领示范作用，提高服务质量，树立文明形象。]{.mark}
[有关部门可以聘请文明行为协管员、监督员，协助做好文明行为宣传教育、公共秩序维护和不文明行为制止、纠正等工作。]{.mark}
-/

/- 第三款。按有关部门、受聘岗位及协助事项限定本款授权。 -/
inductive VolunteerRole where
  | assistant | supervisor | other
  deriving DecidableEq
inductive SupportTask where
  | education | publicOrder | stopUncivil | correctUncivil | other
  deriving DecidableEq

def hiringCovered (relevantDepartment : Bool) (role : VolunteerRole)
    (task : SupportTask) : Prop :=
  relevantDepartment = true ∧
    (role = .assistant ∨ role = .supervisor) ∧
    (task = .education ∨ task = .publicOrder ∨ task = .stopUncivil ∨ task = .correctUncivil)

theorem supervisorHiringRequiresRelevantDepartment (agency : Bool)
    (h : hiringCovered agency .supervisor .publicOrder) : agency = true :=
  h.1

example : hiringCovered true .supervisor .publicOrder := by
  unfold hiringCovered
  decide
example : ¬ hiringCovered true .supervisor .other := by
  unfold hiringCovered
  decide

end LocalLaw.«黑龙江省».«鸡西市».«鸡西市文明行为促进条例»


/- 《鸡西市文明行为促进条例》
鸡西市人民代表大会常务委员会 · 索引公布日 2023-06-29，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff80818188d322d501894cb8728877cc
-/

namespace LocalLaw.«黑龙江省».«鸡西市».«鸡西市文明行为促进条例».Extra10

/- 原文
第十条　[市、]{.mark}县（市、区）人民政府及有关部门应当科学规划、合理布局，逐步完善下列公共设施的建设和管理：
[（一）公共交通场站、道路、桥梁、交通标志标线、交通监控系统、非机动车道、人行横道、过街天桥、地下通道等交通设施；]{.mark}
[（二）公共厕所、垃圾分类、雨污分流和污水收集处理系统等环卫设施；]{.mark}
[（三）图书馆、文化馆、博物馆、纪念馆、体育馆、科技馆、影剧院、阅报栏等公共文化设施；]{.mark}
[（四）盲道、坡道、电梯、无障碍停车位、无障碍卫生间等公共场所无障碍设施及引导标识；]{.mark}
[（五）公园、广场、居民区等场所的休闲健身娱乐设施；]{.mark}
[（六）住宅小区、街道、楼宇、门牌等地名标识设施；]{.mark}
[（七）文明宣传教育景观、实践场所和宣传设施；]{.mark}
[（八）绿化照明、停车泊位、充电桩、紧急避难场所等其他与文明行为促进工作相关的设施。]{.mark}
[机场、火车站、汽车站、高速公路服务区、政务大厅、银行、医疗机构、大型商场、公园、景区景点等公共场所，应当设置禁止吸烟、垃圾投放等明显提示标识；有条件的可以配备公共饮水设备、爱心座椅、母婴室、老花镜、急救药品等便民设施和物品。]{.mark}
-/

/- 第一款公共设施建设管理及第二款公共场所提示标识。市、县（市、区）人民政府及有关部门对所列设施履行科学规划、合理布局和逐步完善建设管理的职责；适用公共场所须同时有明显的禁烟及垃圾投放提示。 -/
inductive Art10Facility where
  | transport | sanitation | culture | accessibility | leisure
  | addressSign | civicEducation | other (civicPromotionRelated : Bool)

def art10Covered : Art10Facility → Bool
  | .other related => related
  | _ => true

def art10PlanningDuty (cityOrCountyGovernmentOrRelevantDepartment : Bool)
    (facility : Art10Facility) : Bool :=
  cityOrCountyGovernmentOrRelevantDepartment && art10Covered facility

def art10SignsSatisfied (coveredPublicPlace clearNoSmoking clearWasteDisposal : Bool) :
    Bool :=
  !coveredPublicPlace || (clearNoSmoking && clearWasteDisposal)

theorem art10_other_facilities_require_relation (responsible related : Bool) :
    art10PlanningDuty responsible (.other related) = (responsible && related) := rfl

example : art10PlanningDuty true .accessibility = true := rfl
example : art10PlanningDuty true (.other false) = false := rfl
example : art10SignsSatisfied true true true = true := rfl
example : art10SignsSatisfied true true false = false := rfl

/- 原文
第十二条　[市、县（市、区）人民政府及有关部门应当加强文明行为宣传教育，普及文明行为规范，引导全社会增强文明意识。]{.mark}
[广播、电视、报刊、网络新媒体以及户外广告设施管理单位应当通过刊播公益广告、开设专题栏目等方式，宣传文明行为规范，传播文明行为先进事迹，营造促进文明行为的社会舆论氛围。]{.mark}
[青少年活动中心、爱国主义教育基地、国防教育基地等公共文化设施管理单位，应当根据各自功能特点开展德育教育和文明行为宣传引导活动，促进公民文明素质的提升和文明习惯的养成。]{.mark}
-/

/- 第十二条三个主体各自的宣传教育职责。政府及有关部门负宣传教育、规范普及和意识引导职责；列明媒体及户外广告设施管理单位通过公益广告、专题栏目等方式宣传规范、传播先进事迹；有关公共文化设施管理单位依功能开展德育和文明行为宣传引导。 -/
inductive Art12Actor where
  | governmentOrRelevantDepartment | mediaOrOutdoorAdManager
  | publicCulturalFacilityManager | other

structure Art12Effort where
  strengthensCivicEducation : Bool := false
  popularizesStandards : Bool := false
  promotesPublicAwareness : Bool := false
  usesOutreachChannels : Bool := false
  publicizesStandards : Bool := false
  sharesExemplaryDeeds : Bool := false
  supportsCivicPublicOpinion : Bool := false
  fitsFacilityFunction : Bool := false
  conductsMoralEducation : Bool := false
  conductsCivicOutreach : Bool := false

def art12DutySatisfied (actor : Art12Actor) (effort : Art12Effort) : Bool :=
  match actor with
  | .governmentOrRelevantDepartment =>
      effort.strengthensCivicEducation && effort.popularizesStandards &&
        effort.promotesPublicAwareness
  | .mediaOrOutdoorAdManager =>
      effort.usesOutreachChannels && effort.publicizesStandards &&
        effort.sharesExemplaryDeeds && effort.supportsCivicPublicOpinion
  | .publicCulturalFacilityManager =>
      effort.fitsFacilityFunction && effort.conductsMoralEducation &&
        effort.conductsCivicOutreach
  | .other => true

theorem art12_cultural_program_requires_function_fit (effort : Art12Effort)
    (h : effort.fitsFacilityFunction = false) :
    art12DutySatisfied .publicCulturalFacilityManager effort = false := by
  simp [art12DutySatisfied, h]

example : art12DutySatisfied .publicCulturalFacilityManager
    { fitsFacilityFunction := true, conductsMoralEducation := true,
      conductsCivicOutreach := true } = true := rfl
example : art12DutySatisfied .publicCulturalFacilityManager
    { fitsFacilityFunction := true, conductsMoralEducation := true } = false := rfl

end LocalLaw.«黑龙江省».«鸡西市».«鸡西市文明行为促进条例».Extra10
