import Std

/- 《呼和浩特市大气污染防治条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市大气污染防治条例»

/- 原文
第三十条　企业事业单位和其他生产经营者在生产经营活动中产生恶臭气体的，应当科学选址，设置合理的防护距离，并安装净化装置或者采取其他措施，防止排放恶臭气体。
旗县区的城市建成区、城市新区、开发区和其他依法需要特殊保护的区域内禁止焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
-/

/- 第一款恶臭排放防治措施。产生恶臭气体的经营者须科学选址并留出合理防护距离，且安装净化装置或采取其他防止排放的措施 -/
def odorControls (site distance purifier otherMeasure : Bool) : Bool :=
  site && distance && (purifier || otherMeasure)

theorem odorControlsAtSuitableSite (purifier otherMeasure : Bool) :
    odorControls true true purifier otherMeasure = (purifier || otherMeasure) := rfl

example : odorControls true true false true = true := by decide
example : odorControls true true false false = false := by decide
example : odorControls true false true false = false := by decide

/- 原文
第三十五条　市人民政府会同包头市、鄂尔多斯市、乌兰察布市人民政府，建立重污染天气应急联动机制，及时通报预警和应急响应有关信息，加强区域预警联动，在重污染天气时段同步实施联合应对措施。
-/

/- 重污染天气时段的联合应对。在重污染天气时段，呼和浩特与包头、鄂尔多斯、乌兰察布应同步实施联合应对措施 -/
def jointResponseRequired (heavyPollution : Bool) : Bool := heavyPollution

def jointResponseMet (hohhot baotou ordos ulanqab synchronized : Bool) : Bool :=
  hohhot && baotou && ordos && ulanqab && synchronized

theorem jointResponseNeedsFourthCity (hohhot baotou ordos synchronized : Bool) :
    jointResponseMet hohhot baotou ordos false synchronized = false := by
  simp [jointResponseMet]

example : jointResponseRequired true = true ∧
    jointResponseMet true true true true true = true := by decide
example : jointResponseMet true true true true false = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市大气污染防治条例»


/- 《呼和浩特市大气污染防治条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市大气污染防治条例».Extra36

/- 原文
第三十六条　本市与包头市、鄂尔多斯市、乌兰察布市共同推动呼包鄂乌区域大气污染防治科研合作，组织开展区域大气污染成因、溯源和防治政策、标准、措施等重大问题的联合研究，推动大气污染防治技术成果共享，加强技术交流和联合培训，提高区域大气污染防治水平。
-/

/- 呼包鄂乌科研协作。与包头鄂尔多斯乌兰察布开展污染联合研究、技术共享、交流联合培训。 -/
def regionalAirPollutionResearch (cooperationWithBaotou cooperationWithOrdos cooperationWithUlanqab jointCausalAndSourceResearch jointPolicyStandardAndMeasureResearch sharesTechnologyOutcomes technicalExchangeAndJointTraining : Bool) : Bool :=
  cooperationWithBaotou && cooperationWithOrdos && cooperationWithUlanqab && jointCausalAndSourceResearch && jointPolicyStandardAndMeasureResearch && sharesTechnologyOutcomes && technicalExchangeAndJointTraining

theorem regionalAirPollutionResearchIff (cooperationWithBaotou cooperationWithOrdos cooperationWithUlanqab jointCausalAndSourceResearch jointPolicyStandardAndMeasureResearch sharesTechnologyOutcomes technicalExchangeAndJointTraining : Bool) :
    regionalAirPollutionResearch cooperationWithBaotou cooperationWithOrdos cooperationWithUlanqab jointCausalAndSourceResearch jointPolicyStandardAndMeasureResearch sharesTechnologyOutcomes technicalExchangeAndJointTraining = true ↔ cooperationWithBaotou = true ∧ cooperationWithOrdos = true ∧ cooperationWithUlanqab = true ∧ jointCausalAndSourceResearch = true ∧ jointPolicyStandardAndMeasureResearch = true ∧ sharesTechnologyOutcomes = true ∧ technicalExchangeAndJointTraining = true := by
  simp [regionalAirPollutionResearch, Bool.and_eq_true, and_assoc]

example : regionalAirPollutionResearch true true true true true true true = true := by decide
example : regionalAirPollutionResearch false true true true true true true = false := by decide
example : regionalAirPollutionResearch true false true true true true true = false := by decide
example : regionalAirPollutionResearch true true false true true true true = false := by decide
example : regionalAirPollutionResearch true true true false true true true = false := by decide
example : regionalAirPollutionResearch true true true true false true true = false := by decide
example : regionalAirPollutionResearch true true true true true false true = false := by decide
example : regionalAirPollutionResearch true true true true true true false = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市大气污染防治条例».Extra36
