import Std

/- 《岳阳市文明行为促进条例》
岳阳市人民代表大会常务委员会 · 索引公布日 2025-10-11，施行日 2025-10-11
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
-/

namespace LocalLaw.«湖南省».«岳阳市».«岳阳市文明行为促进条例»

/- 原文
第三十七条　实施本条例第三章规定的不文明行为，拒不改正或者多次违反的，有关行政执法部门可以在法律法规规定的行政处罚幅度范围内从重处罚。
-/

/- 从重处罚裁量。第三章规定的不文明行为存在拒不改正或多次违反情形时，可在法定处罚幅度内从重处罚。 -/
def mayAggravate (chapterThree refuses repeated withinRange : Bool) : Bool :=
  chapterThree && (refuses || repeated) && withinRange

theorem aggravation_alternatives (refuses repeated : Bool) :
    mayAggravate true refuses repeated true = (refuses || repeated) := by
  cases refuses <;> cases repeated <;> rfl

example : mayAggravate true false true true = true := by decide
example : mayAggravate true true true false = false := by decide

/- 原文
第三十九条　因违反本条例规定应当受到行政罚款处罚的，违法行为人自愿参加相关社会服务，有关行政执法部门可以安排其参加相应的社会服务，并根据违法行为人完成社会服务的情况，依法从轻、减轻或者免除对违法行为人的处罚。
-/

/- 自愿社会服务及处罚裁量。对依本条例应受行政罚款且自愿参加相关社会服务的行为人，执法部门可安排服务，并结合完成情况依法裁量。 -/
def mayArrangeService (finedUnderRegulation volunteers : Bool) : Bool :=
  finedUnderRegulation && volunteers

def mayAdjustPenalty (finedUnderRegulation volunteers basedOnCompletion lawful : Bool) : Bool :=
  mayArrangeService finedUnderRegulation volunteers && basedOnCompletion && lawful

theorem service_requires_voluntariness (finedUnderRegulation : Bool) :
    mayArrangeService finedUnderRegulation false = false := by
  cases finedUnderRegulation <;> rfl

example : mayAdjustPenalty true true true true = true := by decide
example : mayAdjustPenalty true true false true = false := by decide

end LocalLaw.«湖南省».«岳阳市».«岳阳市文明行为促进条例»


/- 《岳阳市文明行为促进条例》
岳阳市人民代表大会常务委员会 · 索引公布日 2025-10-11，施行日 2025-10-11
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
-/

namespace LocalLaw.«湖南省».«岳阳市».«岳阳市文明行为促进条例».Extra14

/- 原文
第十四条　维护生态文明，遵守下列文明行为规范：
（一）不非法猎捕、交易、运输、食用野生动物，不非法买卖和食用野生动物制品；
（二）不乱砍伐、移栽、采摘、践踏公共区域花草树木；
（三）不超过国家规定排放噪音，装饰装修作业、工地施工、跳广场舞等不干扰他人正常生活；
（四）不在市、县（市、区）人民政府禁止的时段和区域内燃放烟花爆竹和施放电子礼炮；
（五）不在市、县（市、区）人民政府禁止的时段和区域内露天烧烤食品，焚烧秸秆、落叶、垃圾等产生烟尘污染和刺激性气味的物质；
（六）减少垃圾生成，遵守垃圾分类存放与处置的规定；
（七）其他维护生态文明的行为规范。
-/

/- 第十四条第二、第三、第五、第六项。对公共区域花草树木不得乱砍伐、移栽、采摘或践踏。噪音排放不得超出国家规定，相关活动不得干扰他人正常生活。露天烧烤食品及条文所列露天焚烧行为，适用市、县（市、区）人民政府规定的禁止时段和区域。应减少垃圾生成并遵守分类存放与处置规定。 -/
inductive PublicPlantConduct where
  | improperFelling | improperTransplanting | improperPicking | improperTrampling | other

def publicPlantRuleApplies (inPublicArea : Bool) (conduct : PublicPlantConduct) : Bool :=
  inPublicArea && (match conduct with
    | .other => false
    | _ => true)

theorem outside_public_area_excludes_public_plant_rule (conduct : PublicPlantConduct) :
    publicPlantRuleApplies false conduct = false := rfl

example : publicPlantRuleApplies true .improperPicking = true := by decide
example : publicPlantRuleApplies false .improperPicking = false := by decide
example : publicPlantRuleApplies true .other = false := by decide

inductive OpenAirConduct where
  | barbecueFood | burnPollutingMaterial | other

def openAirRuleApplies (inGovernmentProhibitedPeriod inGovernmentProhibitedArea : Bool)
    (conduct : OpenAirConduct) : Bool :=
  inGovernmentProhibitedPeriod && inGovernmentProhibitedArea && (match conduct with
    | .other => false
    | _ => true)

theorem outside_prohibited_area_excludes_open_air_rule
    (inGovernmentProhibitedPeriod : Bool) (conduct : OpenAirConduct) :
    openAirRuleApplies inGovernmentProhibitedPeriod false conduct = false := by
  cases inGovernmentProhibitedPeriod <;> rfl

example : openAirRuleApplies true true .barbecueFood = true := by decide
example : openAirRuleApplies true true .burnPollutingMaterial = true := by decide
example : openAirRuleApplies true false .barbecueFood = false := by decide
example : openAirRuleApplies false true .burnPollutingMaterial = false := by decide

def noiseRequirementsMet (exceedsNationalLimit interferesWithNormalLife : Bool) : Bool :=
  !exceedsNationalLimit && !interferesWithNormalLife

theorem interference_prevents_noise_compliance (exceedsNationalLimit : Bool) :
    noiseRequirementsMet exceedsNationalLimit true = false := by
  cases exceedsNationalLimit <;> rfl

def wasteRequirementsMet (reducesWaste sortsForStorage sortsForDisposal : Bool) : Bool :=
  reducesWaste && sortsForStorage && sortsForDisposal

theorem improper_disposal_prevents_waste_compliance (reducesWaste sortsForStorage : Bool) :
    wasteRequirementsMet reducesWaste sortsForStorage false = false := by
  cases reducesWaste <;> cases sortsForStorage <;> rfl

example : noiseRequirementsMet false false = true := by decide
example : noiseRequirementsMet false true = false := by decide
example : noiseRequirementsMet true false = false := by decide
example : wasteRequirementsMet true true true = true := by decide
example : wasteRequirementsMet true true false = false := by decide
example : wasteRequirementsMet true false true = false := by decide
example : wasteRequirementsMet false true true = false := by decide

end LocalLaw.«湖南省».«岳阳市».«岳阳市文明行为促进条例».Extra14
