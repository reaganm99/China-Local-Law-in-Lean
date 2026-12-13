import Std

/- 《龙岩市红色文化遗存保护条例》
龙岩市人民代表大会常务委员会 · 索引公布日 2017-11-24，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
-/

namespace LocalLaw.«福建省».«龙岩市».«龙岩市红色文化遗存保护条例»

/- 原文
第三条　本条例所称红色文化遗存，是指新民主主义革命时期，中国共产党团结带领各族人民进行革命活动所遗留的，具有纪念、教育意义或者史料价值的遗址、遗迹和实物。包括：
（一）重要机构、重要会议旧址；
（二）著名人物故居、旧居、活动纪念地、纪念设施及其遗物；
（三）与重要历史事件、革命运动、重要战斗有关的遗址、遗迹和代表性实物；
（四）反映革命历史、革命精神的重要文献资料和代表性实物；
（五）其他与红色文化相关的具有代表性的遗址、遗迹和实物。
-/

/- 定义中的时代与价值条件。遗存须属所述历史时期，并具有纪念、教育意义或史料价值。 -/
def redHeritageTemporalValue (revolutionaryPeriod commemorative educational historical : Bool) : Bool := revolutionaryPeriod && (commemorative || educational || historical)

theorem redHeritageTemporalValuePasses : redHeritageTemporalValue true false false true = true := by decide

example : redHeritageTemporalValue true false false true = true := by decide
example : redHeritageTemporalValue false true true true = false := by decide

/- 原文
第八条　红色文化遗存的所有权和使用权受法律保护。所有权人和使用权人依法参与红色文化遗存保护的相关事务，享有相应的合法权益。
-/

/- 保护事务参与主体。所有权人和使用权人可依法参与保护事务。 -/
def heritageParticipation (owner user lawfullyParticipates : Bool) : Bool := (owner || user) && lawfullyParticipates

theorem heritageParticipationPasses : heritageParticipation false true true = true := by decide

example : heritageParticipation false true true = true := by decide
example : heritageParticipation false false true = false := by decide

/- 原文
第二十条　国有不可移动红色文化遗存由使用权人进行修缮、保养；非国有不可移动红色文化遗存由所有权人负责修缮、保养。非国有不可移动红色文化遗存所有权人不具备修缮能力的，可以向县级人民政府申请修缮资助，县级人民政府应当给予资助，或者通过产权置换、购买等方式予以保护。
-/

/- 不可移动遗存修缮保养责任。国有遗存由使用权人负责，非国有遗存由所有权人负责。 -/
def heritageMaintenanceResponsibility (stateOwned user owner : Bool) : Bool := (stateOwned && user) || (!stateOwned && owner)

theorem heritageMaintenanceResponsibilityPasses : heritageMaintenanceResponsibility false false true = true := by decide

example : heritageMaintenanceResponsibility false false true = true := by decide
example : heritageMaintenanceResponsibility true false true = false := by decide

end LocalLaw.«福建省».«龙岩市».«龙岩市红色文化遗存保护条例»
