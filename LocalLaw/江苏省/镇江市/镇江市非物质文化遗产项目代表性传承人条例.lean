import Std

/- 《镇江市非物质文化遗产项目代表性传承人条例》
镇江市人民代表大会常务委员会 · 索引公布日 2017-08-02，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市非物质文化遗产项目代表性传承人条例»

/- 原文
第九条　从事非物质文化遗产项目工作，符合下列条件的，可以申报非遗代表性传承人：
（一）熟练掌握其传承的非物质文化遗产；
（二）在该项目领域内具有代表性，并且在本行政区域内具有较大影响；
（三）积极开展传承、传播活动，培养后继人才。
不直接从事非物质文化遗产项目传承工作和活动的人员不得被认定为代表性传承人。
-/

/- 代表性传承人申报条件及认定限制。从事项目工作并满足技能、代表性、影响和传承培养条件者可以申报，不直接从事传承工作和活动者不得认定。 -/
def mayApply (projectWork mastery representative regionalInfluence transmission
    outreach training : Bool) : Bool :=
  projectWork && mastery && representative && regionalInfluence &&
    transmission && outreach && training

def passesRecognitionRestriction (directTransmission : Bool) : Bool :=
  directTransmission

def passesArticle9 (applicationEligible directTransmission : Bool) : Bool :=
  applicationEligible && passesRecognitionRestriction directTransmission

theorem recognitionRequiresDirectTransmission (eligible direct : Bool)
    (h : passesArticle9 eligible direct = true) : direct = true := by
  cases direct <;> simp_all [passesArticle9, passesRecognitionRestriction]

example : passesArticle9 (mayApply true true true true true true true) true = true := by
  decide

example : passesArticle9 (mayApply true true true true true true true) false = false := by
  decide

example : mayApply true true true false true true true = false := by decide

/- 原文
第二十三条　市、辖市（区）文化主管部门应当负责或者组织有关单位采取文字、图片、录音、录像、数字化多媒体等方式，对非遗代表性传承人及其非物质文化遗产项目，进行真实、系统和全面的记录。
-/

/- 文化主管部门记录职责。市及辖市（区）文化主管部门自行负责或者组织有关单位，以条文所举方式等记录传承人和项目，记录应真实、系统、全面。 -/
inductive RecordingArrangement where
  | departmentResponsible
  | departmentOrganizesRelevantUnits

def meetsRecordRequirements (_arrangement : RecordingArrangement)
    (recordsInheritor recordsProject accurate systematic comprehensive : Bool) : Bool :=
  recordsInheritor && recordsProject && accurate && systematic && comprehensive

theorem unsystematicRecordFails (arrangement : RecordingArrangement)
    (inheritor project accurate comprehensive : Bool) :
    meetsRecordRequirements arrangement inheritor project accurate false comprehensive = false := by
  simp [meetsRecordRequirements]

example : meetsRecordRequirements .departmentResponsible true true true true true = true := by
  decide

example : meetsRecordRequirements .departmentOrganizesRelevantUnits true false true true true = false := by
  decide

end LocalLaw.«江苏省».«镇江市».«镇江市非物质文化遗产项目代表性传承人条例»
