import Std

/- 《宜春市爱国卫生条例》
宜春市人民代表大会常务委员会 · 索引公布日 2025-03-31，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
-/

namespace LocalLaw.«江西省».«宜春市».«宜春市爱国卫生条例»

/- 原文
第三条　爱国卫生工作坚持以人民健康为中心，遵循党委领导、政府主导、部门协作、属地管理、全民参与、预防为主、群防群控、社会监督、共建共享的原则。
-/

/- 爱国卫生工作的治理原则。部门协作、全民参与及社会监督均为治理原则 -/
def governancePrinciples (cooperation participation oversight : Bool) : Bool :=
  cooperation && participation && oversight

theorem socialOversightRequired (c p : Bool) : governancePrinciples c p false = false := by
  cases c <;> cases p <;> decide

example : governancePrinciples true true true = true := by decide
example : governancePrinciples true true false = false := by decide

/- 原文
第十二条　新闻媒体应当开展健康知识宣传，开设健康教育栏目；在发生重大传染病疫情等突发公共卫生事件、自然灾害时，依法及时发布相关信息，正确引导健康防疫舆论导向，配合做好健康教育工作。
机场、车站、码头、图书馆、影剧院、宾馆、商场超市、商业街区、广场、公园、旅游景区等公共场所，以及公共交通工具的经营管理单位，应当按照有关规定利用其设置或者管理的广告牌、宣传栏、公共视听载体等设施，开展健康知识宣传。
-/

/- 公共场所及公共交通运营管理方宣传责任。公共场所和公共交通的经营管理单位都应开展健康知识宣传 -/
def publicityDuty (publicVenue publicTransit : Bool) : Bool :=
  publicVenue || publicTransit

theorem transitOperatorHasPublicityDuty (venue : Bool) : publicityDuty venue true = true := by
  cases venue <;> decide

example : publicityDuty false true = true := by decide
example : publicityDuty false false = false := by decide

/- 原文
第十五条　发生重大传染病等突发公共卫生事件、自然灾害时，公民应当遵守政府及其有关部门依法采取的预防控制措施，做好个人防护，主动参与群防群控。
-/

/- 自然灾害期间公民遵守依法采取的行政措施。发生自然灾害时公民应遵守政府及有关部门依法采取的预防控制措施 -/
def disasterComplianceDuty (naturalDisaster lawfulMeasure : Bool) : Bool :=
  naturalDisaster && lawfulMeasure

theorem lawfulMeasureRequired (d : Bool) : disasterComplianceDuty d false = false := by
  cases d <;> decide

example : disasterComplianceDuty true true = true := by decide
example : disasterComplianceDuty true false = false := by decide

/- 原文
第二十一条　市、县（市、区）人民政府卫生健康主管部门应当组织开展以环境治理为主、药物防制为辅的病媒生物预防控制工作，每年至少开展两次病媒生物杀灭活动，将病媒生物的密度控制在国家规定的标准范围内，防止病媒生物传播疾病的发生和流行。
-/

/- 组织工作主管层级。市、县级人民政府卫生健康主管部门承担组织工作责任 -/
def organizationDuty (cityHealthAuthority countyHealthAuthority : Bool) : Bool :=
  cityHealthAuthority || countyHealthAuthority

theorem countyHealthAuthorityOrganizes (city : Bool) : organizationDuty city true = true := by
  cases city <;> decide

example : organizationDuty false true = true := by decide
example : organizationDuty false false = false := by decide

/- 原文
第二十四条　医疗卫生机构、学校、住宅小区、旅游景区、游乐场、宾馆、商场超市、机场、车站、港口、公园等人员聚集场所，粮库、农贸市场、食品生产经营场所、建筑工地、禽畜养殖场、市政管井、下水道系统、公共厕所、废品收购站、垃圾中转站等易孳生病媒生物的场所，其经营者或者管理者应当经常性开展病媒生物杀灭活动。
-/

/- 场所经营者、管理者责任范围。条文所列场所的经营者或者管理者为义务主体 -/
def venueResponsibility (listedVenue operator manager : Bool) : Bool :=
  listedVenue && (operator || manager)

theorem managerHasResponsibility (operator : Bool) : venueResponsibility true operator true = true := by
  cases operator <;> decide

example : venueResponsibility true false true = true := by decide
example : venueResponsibility false false true = false := by decide

/- 原文
第二十五条　从事病媒生物预防控制的作业人员应当具备专业知识和技能。
病媒生物预防控制应当使用符合国家有关规定的药物、器械，禁止使用违禁或者伪劣药物，保证用药安全合理，减少对人体健康和自然环境的影响。
-/

/- 作业人员资质的一般条件。作业人员须同时具备专业知识和技能 -/
def workerQualification (knowledge skill : Bool) : Bool :=
  knowledge && skill

theorem professionalSkillRequired (knowledge : Bool) : workerQualification knowledge false = false := by
  cases knowledge <;> decide

example : workerQualification true true = true := by decide
example : workerQualification true false = false := by decide

end LocalLaw.«江西省».«宜春市».«宜春市爱国卫生条例»


/- 《宜春市爱国卫生条例》
宜春市人民代表大会常务委员会 · 索引公布日 2025-03-31，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
-/

namespace LocalLaw.«江西省».«宜春市».«宜春市爱国卫生条例».Extra31

/- 原文
第三十一条　本条例所称病媒生物，指能够将病原体从人或者其他动物传播给人的生物，如鼠、蝇、蚊、蟑螂等。
-/

/- 全文。法定病媒生物定义要求将病原体由人或其他动物传播给人。 -/
def vectorDefinition31 (biologicalOrganism sourceHuman sourceOtherAnimal transmitsPathogen targetHuman : Bool) : Bool := biologicalOrganism && (sourceHuman || sourceOtherAnimal) && transmitsPathogen && targetHuman
theorem vectorDefinition31Positive : vectorDefinition31 true false true true true = true := rfl
example : vectorDefinition31 true false true true true = true := rfl
example : vectorDefinition31 true false true true false = false := rfl

end LocalLaw.«江西省».«宜春市».«宜春市爱国卫生条例».Extra31
