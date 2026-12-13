import Std

/- 《铜仁市非物质文化遗产保护条例》
铜仁市人民代表大会常务委员会 · 索引公布日 2020-09-28，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017843385a455d51
-/

namespace LocalLaw.«贵州省».«铜仁市».«铜仁市非物质文化遗产保护条例»

/- 原文
第二条　本市行政区域内非物质文化遗产的保护、传承、利用及其相关管理活动，适用本条例。
本条例所称非物质文化遗产，是指本市各族人民世代相传，并视为其文化遗产组成部分的各种传统文化表现形式，以及与之相关的实物和场所。包括：
（一）苗族婚嫁礼辞、唱夜郎、苗族巴狄熊口传经典等民间文学类项目； 
（二）土家族民歌、龙灯钹、船工号子、侗家祝酒歌等传统音乐类项目；
（三）松桃瓦窑四面花鼓、土家族摆手舞、金钱杆、莲花十八响等传统舞蹈类项目；
（四）傩戏、花灯戏、木偶戏、苗族高台戏、采茶调等传统戏剧与曲艺类项目；
（五）赛龙舟、德江土家舞龙、思南僰牌、苗族斜走大刀等传统体育、游艺与杂技类项目；
（六）苗绣、土家刺绣、思南土家族剪纸、侗族刺绣等传统美术类项目；
（七）玉屏箫笛制作技艺、石阡苔茶制作技艺、苗族银饰锻造技艺、油纸伞制作技艺等传统技艺类项目；
（八）苗医药挑痧疗法、土家族医药、仡佬民间治疗鼻窦炎等传统医药类项目； 
（九）石阡说春、仡佬毛龙节、鼟锣、羌历年、红棺葬等民俗类项目；
（十）其他非物质文化遗产。 
-/

/- 地域与事项适用。本市行政区域内非物质文化遗产保护、传承、利用及相关管理活动适用 -/
def intangibleHeritageActivityInScope (inCity protection transmission utilization relatedManagement : Bool) : Bool :=
  inCity && (protection || transmission || utilization || relatedManagement)

theorem localRelatedManagementIsCovered : intangibleHeritageActivityInScope true false false false true = true := by rfl

example : intangibleHeritageActivityInScope true false true false false = true := by decide
example : intangibleHeritageActivityInScope false true true true true = false := by decide

/- 原文
第三条　非物质文化遗产保护应当坚持政府主导、分级保护、社会参与、传承发展的原则。 
-/

/- 保护原则。列明政府主导、分级保护、社会参与与传承发展 -/
inductive PublicParticipationIsProtectionPrincipleItem where
  | governmentLeadership | tieredProtection | publicParticipation | transmissionAndDevelopment | marketPricing
  deriving DecidableEq

def publicParticipationIsProtectionPrincipleListed (item : PublicParticipationIsProtectionPrincipleItem) : Prop :=
  item ∈ ([.governmentLeadership, .tieredProtection, .publicParticipation, .transmissionAndDevelopment] : List PublicParticipationIsProtectionPrincipleItem)

theorem publicParticipationIsProtectionPrinciple : publicParticipationIsProtectionPrincipleListed .publicParticipation ∧ ¬ publicParticipationIsProtectionPrincipleListed .marketPricing := by
  unfold publicParticipationIsProtectionPrincipleListed
  decide

example : publicParticipationIsProtectionPrincipleListed .publicParticipation := by unfold publicParticipationIsProtectionPrincipleListed; decide
example : ¬ publicParticipationIsProtectionPrincipleListed .marketPricing := by unfold publicParticipationIsProtectionPrincipleListed; decide

end LocalLaw.«贵州省».«铜仁市».«铜仁市非物质文化遗产保护条例»
