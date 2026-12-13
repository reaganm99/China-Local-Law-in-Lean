import Std

/- 《日喀则市文明行为促进条例》
日喀则市人民代表大会常务委员会 · 索引公布日 2023-12-01，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc
-/

namespace LocalLaw.«西藏自治区».«日喀则市».«日喀则市文明行为促进条例»

/- 原文
第二十三条　市、县（区）人民政府及有关部门应当科学规划、合理布局、规范设置、建设完善下列公共设施：
（一）人行横道、桥梁、非机动车道、公共交通场站、交通标志标线、交通隔离设施、交通信号灯、交通监控系统等交通设施；
（二）市政道路、过街天桥、地下通道、城市照明、停车泊位等市政设施；
（三）盲道、缘石坡道、轮椅通道、电梯等无障碍设施；
（四）图书馆、文化馆、博物馆、美术馆、科技馆、纪念馆、青少年宫、影剧院、体育场（馆）等公共文化体育设施；
（五）行政区划、自然地理、住宅小区、应急避难场所、公共厕所、街道、楼宇、门牌等地名标识标示设施；
（六）公共厕所和垃圾分类、投放、收集、中转、处理及污水处理等环境卫生设施；
（七）宣传栏、公益广告栏及文明行为标识标志等宣传设施；（八）志愿服务站点等志愿服务设施；
（九）其他与文明行为促进有关的公共设施。
-/

/- 公共设施规划建设的行政职责。市、县（区）人民政府及有关部门对本条所列公共设施承担科学规划、合理布局、规范设置和建设完善职责。设施按法条类别表示。 -/
inductive Article23Facility where
  | transport | municipal | accessibility | cultureAndSports | placeSigns
  | sanitation | publicity | volunteerService | otherRelated | unrelated
  deriving DecidableEq

def article23FacilityDuty (facility : Article23Facility)
    (scientificPlanning reasonableLayout standardInstallation constructionAndImprovement : Bool) : Bool :=
  decide (facility = .unrelated) ||
    (scientificPlanning && reasonableLayout && standardInstallation && constructionAndImprovement)

theorem article23_standard_installation_required (facility : Article23Facility)
    (covered : facility ≠ .unrelated) :
    article23FacilityDuty facility true true false true = false := by
  simp [article23FacilityDuty, covered]

example : article23FacilityDuty .accessibility true true true true = true := by decide
example : article23FacilityDuty .volunteerService false true true true = false := by decide

/- 原文
第二十四条　机场、车站、政务大厅、医疗机构、文化体育场馆、旅游景区景点和大型商场、超市、农贸市场等公共场所，在显著位置设置文明行为提示标识和必要的辅助设施。
-/

/- 公共场所的文明行为提示。本条所列公共场所应在显著位置设置文明行为提示标识，且在需要时设置辅助设施。 -/
def article24PublicVenue (covered prominentSign aidsNeeded prominentAids : Bool) : Bool :=
  !covered || (prominentSign && (!aidsNeeded || prominentAids))

theorem article24_needed_aids_required (prominentSign : Bool) :
    article24PublicVenue true prominentSign true false = false := by
  cases prominentSign <;> rfl

example : article24PublicVenue true true false false = true := rfl
example : article24PublicVenue true false true true = false := rfl

end LocalLaw.«西藏自治区».«日喀则市».«日喀则市文明行为促进条例»
