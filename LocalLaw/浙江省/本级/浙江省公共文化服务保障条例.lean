import Std

/- 《浙江省公共文化服务保障条例》
浙江省人民代表大会常务委员会 · 索引公布日 2017-11-30，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c7cde6f98
-/

namespace LocalLaw.«浙江省».«本级».«浙江省公共文化服务保障条例»

/- 原文
第十条　各级人民政府应当按照国家和省有关规定、标准，建设下列公共文化设施：
（一）设区的市应当建有公共图书馆、文化馆、博物馆、美术馆、非物质文化遗产展示馆、综合档案馆、青少年宫、老年人活动中心、妇女儿童活动中心、科技馆、体育场馆、工人文化宫、广播电视播出传输覆盖设施等公共文化设施；
（二）县(市)应当建有公共图书馆、文化馆、博物馆、非物质文化遗产展示场所（馆）、综合档案馆、体育场馆、公共阅报栏（屏）、广播电视播出传输覆盖设施等公共文化设施；
（三）市辖区应当建有公共图书馆、文化馆、非物质文化遗产展示场所（馆），根据实际需要建有综合档案馆、体育场馆、公共阅报栏（屏）、广播电视播出传输覆盖设施等公共文化设施；
（四）乡（镇）、街道应当依托综合文化站建设基层综合性文化服务中心，并建有体育健身设施。省级中心镇、常住人口五万以上的乡（镇）、街道应当设立图书馆分馆、文化馆分馆；
（五）村（社区）应当依托文化礼堂、文化活动室等建设基层综合性文化服务中心，并建有体育健身设施。
车站、机场、城市广场、农村集贸市场等人员流动量较大的公共场所和开发区（园区）等务工人员较为集中的区域，应当配备必要的设施，采取多种形式，提供便利可及的公共文化服务。
-/

/- 第一款第四项的图书馆、文化馆分馆。省级中心镇或者常住人口五万以上的乡镇、街道应设立两馆分馆 -/
inductive LocalUnit where
  | township | town (provincialCenter : Bool) | subdistrict

def branchesRequired (unit : LocalUnit) (residentPopulation : Nat) : Bool :=
  match unit with
  | .town provincialCenter => provincialCenter || decide (50000 ≤ residentPopulation)
  | .township | .subdistrict => decide (50000 ≤ residentPopulation)

theorem fiftyThousandMeetsBranchThreshold (unit : LocalUnit) :
    branchesRequired unit 50000 = true := by
  cases unit with
  | township => decide
  | town provincialCenter => cases provincialCenter <;> decide
  | subdistrict => decide

example : branchesRequired (.town true) 49999 = true := by decide
example : branchesRequired .subdistrict 49999 = false := by decide

/- 原文
第三十三条　公共文化设施管理单位违反本条例规定，未按规定向社会公布公共文化服务开展情况的，由其主管部门责令限期改正；造成严重后果的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
-/

/- 违反服务开展情况公布义务的处理。未按规定公布时责令限期改正；造成严重后果时，依法处分直接负责的主管人员和其他直接责任人员 -/
def correctionRequired (failedToPublish : Bool) : Bool :=
  failedToPublish

def disciplineRequired (failedToPublish seriousConsequence : Bool) : Bool :=
  failedToPublish && seriousConsequence

theorem disciplineRequiresCorrection (failedToPublish seriousConsequence : Bool)
    (discipline : disciplineRequired failedToPublish seriousConsequence = true) :
    correctionRequired failedToPublish = true := by
  cases failedToPublish <;> simp_all [disciplineRequired, correctionRequired]

example : disciplineRequired true true = true := by decide
example : disciplineRequired true false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省公共文化服务保障条例»
