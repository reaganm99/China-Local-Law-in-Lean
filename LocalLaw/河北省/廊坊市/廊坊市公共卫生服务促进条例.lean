import Std

/- 《廊坊市公共卫生服务促进条例》
廊坊市人民代表大会常务委员会 · 索引公布日 2023-10-12，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
-/

namespace LocalLaw.«河北省».«廊坊市».«廊坊市公共卫生服务促进条例»

/- 原文
第八条　国家、省规定的基本公共卫生服务项目由市、县（市、区）人民政府及其卫生健康主管部门组织实施，通过举办专业公共卫生机构、基层医疗卫生机构和医院，或者从其他医疗机构购买服务的方式提供基本公共卫生服务。
提供基本公共卫生服务的单位应当按照国家基本公共卫生服务规范要求面向城乡居民免费提供。
市、县（市、区）人民政府可以根据本地经济发展水平和重大疾病发生情况、突发公共卫生事件预防处置需要等突出的公共卫生问题，在国家、省规定服务项目的基础上增加公共卫生服务内容并组织实施。
公共卫生服务内容应当向社会公布。
-/

/- 第二款的免费提供义务。基本公共卫生服务提供单位应面向城乡居民按国家基本公共卫生服务规范免费提供 -/
def article8FreeServiceSatisfied (basicService resident chargesFee : Bool) : Bool :=
  !(basicService && resident) || !chargesFee

theorem article8_charged_service_fails :
    article8FreeServiceSatisfied true true true = false := rfl

example : article8FreeServiceSatisfied true true false = true := rfl
example : article8FreeServiceSatisfied true true true = false := rfl

/- 原文
第五十一条　市、县（市、区）人民政府及其有关部门、专业公共卫生机构、医疗机构应当加强对参加从事传染病防治、精神卫生工作、突发事件应急处理卫生医疗等人员的职业保护，给予补助和津贴；对因工作致病、致残或者死亡的，应当保障救治、康复、抚恤等费用和待遇；对在公共卫生服务工作中做出突出贡献的人员给予表彰、奖励。
-/

/- 因工致病、致残或者死亡的费用和待遇保障。本条所涉人员因工作致病、致残或者死亡的，应保障相应费用和待遇 -/
def article51BenefitsRequired
    (coveredWorker workIllness workDisability workDeath : Bool) : Bool :=
  coveredWorker && (workIllness || workDisability || workDeath)

theorem article51_work_disability_triggers_benefits (workIllness workDeath : Bool) :
    article51BenefitsRequired true workIllness true workDeath = true := by
  cases workIllness <;> rfl

example : article51BenefitsRequired true false false true = true := rfl
example : article51BenefitsRequired true false false false = false := rfl

end LocalLaw.«河北省».«廊坊市».«廊坊市公共卫生服务促进条例»


/- 《廊坊市公共卫生服务促进条例》
廊坊市人民代表大会常务委员会 · 索引公布日 2023-10-12，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
-/

namespace LocalLaw.«河北省».«廊坊市».«廊坊市公共卫生服务促进条例».Extra48

/- 原文
第四十八条　根据重大突发公共卫生事件应急处置需要，市、县（市、区）人民政府可以在不与宪法、法律、法规相抵触的前提下，在医疗卫生、防疫管理、隔离观察、道路管理、交通运输、社区管理、市场管理、场所管理、生产经营、劳动保障、市容环境和野生动物管理等方面，实行临时性应急处置措施，通过新闻发布会、政府网站等途径向社会公布。
-/

/- 临时应急措施的权限及公布。依重大突发公共卫生事件应急处置需要，市、县（市、区）政府可在法定事项范围内采取临时措施，前提是不抵触宪法、法律和法规，并应向社会公布。以已判定属于法定范围作为输入。 -/
inductive EmergencyGovernment where
  | city | countyLevel | township
def article48Authorization (government : EmergencyGovernment)
    (majorEmergencyNeed withinListedScope compatibleWithHigherLaw temporary : Bool) : Bool :=
  match government with
  | .city | .countyLevel =>
    majorEmergencyNeed && withinListedScope && compatibleWithHigherLaw && temporary
  | .township => false
def article48MustPublish (measureAdoptedUnderArticle : Bool) (government : EmergencyGovernment)
    (majorEmergencyNeed withinListedScope compatibleWithHigherLaw temporary : Bool) : Bool :=
  measureAdoptedUnderArticle &&
    article48Authorization government majorEmergencyNeed withinListedScope compatibleWithHigherLaw temporary
theorem conflictingMeasureNotAuthorized :
    article48Authorization .city true true false true = false := rfl
example : article48MustPublish true .countyLevel true true true true = true := rfl
example : article48MustPublish false .countyLevel true true true true = false := rfl
example : article48Authorization .township true true true true = false := rfl

end LocalLaw.«河北省».«廊坊市».«廊坊市公共卫生服务促进条例».Extra48
