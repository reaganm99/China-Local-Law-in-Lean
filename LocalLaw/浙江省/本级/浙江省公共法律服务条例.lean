import Std

/- 《浙江省公共法律服务条例》
浙江省人民代表大会常务委员会 · 索引公布日 2024-05-31，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
-/

namespace LocalLaw.«浙江省».«本级».«浙江省公共法律服务条例»

/- 原文
第十七条　县（市、区）人民政府及其司法行政部门应当为本行政区域内的村（社区）配备村（社区）法律顾问，村（社区）自行聘请法律顾问的除外。
村（社区）法律顾问应当服务村（社区）依法治理，为村（居）民提供法治宣传教育、法律咨询、法律服务指引以及参与纠纷调解等服务。
县（市、区）司法行政部门应当会同有关部门，在村（居）民中培养具有一定法律知识和较好法治素养的人员，引导和支持其参与法治宣传教育、纠纷调解等服务。
-/

/- 县级机关配备村（社区）法律顾问。法定配备义务限于本行政区域，村（社区）自行聘请的除外。 -/
def mustProvideAdviser (withinJurisdiction independentlyHired : Bool) : Bool :=
  withinJurisdiction && !independentlyHired

theorem localVillageWithoutAdviser :
    mustProvideAdviser true false = true := by decide

example : mustProvideAdviser true true = false := by decide
example : mustProvideAdviser false false = false := by decide

/- 原文
第十八条　各级人民政府应当优先向残疾人、老年人、未成年人、低收入群体、进城务工人员等特定群体和军人军属、退役军人等优抚对象提供基本公共法律服务，并可以通过设立专门窗口、简化办事流程、实施跟踪回访等方式，提供与其特点和需求相适应的个性化服务。
-/

/- 基本公共法律服务的优先对象。政府应当向特定群体或优抚对象优先提供基本公共法律服务。 -/
def mustPrioritizeService (isBasicService specifiedGroup preferentialTreatmentGroup : Bool) : Bool :=
  isBasicService && (specifiedGroup || preferentialTreatmentGroup)

theorem eitherEligibleGroupHasPriority (specified preferential : Bool)
    (eligible : specified = true ∨ preferential = true) :
    mustPrioritizeService true specified preferential = true := by
  rcases eligible with h | h
  · cases h
    cases preferential <;> decide
  · cases h
    cases specified <;> decide

example : mustPrioritizeService true false true = true := by decide
example : mustPrioritizeService true false false = false := by decide
example : mustPrioritizeService false true true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省公共法律服务条例»
