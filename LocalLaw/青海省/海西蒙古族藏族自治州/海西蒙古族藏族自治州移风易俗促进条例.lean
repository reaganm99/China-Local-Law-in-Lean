import Std

/- 《海西蒙古族藏族自治州移风易俗促进条例》
海西蒙古族藏族自治州人民代表大会 · 索引公布日 2024-12-02，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939b1ab17e3280
-/

namespace LocalLaw.«青海省».«海西蒙古族藏族自治州».«海西蒙古族藏族自治州移风易俗促进条例»

/- 原文
第九条　婚事倡导举办文明节俭的家庭婚礼、公益婚礼、集体婚礼等，不收取彩礼或收取礼节性彩礼，不盲目攀比礼金、礼品，抵制铺张浪费、攀比摆阔、低俗婚闹以及收取高价彩礼或变相收取高价彩礼等不良风气。
操办贺岁、剪发礼、乔迁、祝寿等喜事倡导内办、简办，重礼节、轻礼金，树立健康的人情观，自觉抵制大操大办、跟风攀比、人情攀附和借机敛财的不良风气。
-/

/- 婚事办理中明示倡导的彩礼安排。以是否收取彩礼和所收彩礼是否仅属礼节性核对彩礼倡导。 -/
def bridePriceGuidance (collected ceremonial : Bool) : Bool :=
  !collected || ceremonial

theorem nonCeremonialBridePriceOutsideGuidance : bridePriceGuidance true false = false := by
  simp [bridePriceGuidance]

example : bridePriceGuidance true true = true := by decide
example : bridePriceGuidance true false = false := by decide

/- 原文
第十条　孝亲敬老倡导从经济供养、生活照料、精神抚慰等方面弘扬尊老爱老的传统美德。
-/

/- 孝亲敬老倡导中明示的方面。按具体行动所属类别识别经济供养、生活照料和精神抚慰。 -/
inductive ElderCareKind
  | financialSupport | dailyCare | emotionalSupport | unspecified

def expresslyListedCare (kind : ElderCareKind) : Bool :=
  match kind with
  | .financialSupport | .dailyCare | .emotionalSupport => true
  | .unspecified => false

theorem emotionalSupportListed : expresslyListedCare .emotionalSupport = true := rfl

example : expresslyListedCare .dailyCare = true := by decide
example : expresslyListedCare .unspecified = false := by decide

/- 原文
第十二条　丧事简办倡导厚养薄葬，文明治丧，节俭办丧：
（一）鼓励生态葬、火葬及其他文明殡葬形式，抵制散埋乱葬和修建豪华坟墓；
（二）倡导合理控制丧事规模、天数、丧餐、礼金等，抵制大操大办；
（三）群众自愿对照移风易俗促进工作要求办理丧事的，任何组织和个人不得干涉；
（四）倡导采用文明环保的吊唁、祭奠形式，禁止在非指定公共区域内焚烧殡葬祭祀用品和燃放烟花爆竹。
-/

/- 群众自愿依移风易俗促进工作要求办理丧事。自愿且对照工作要求办理时，禁止组织和个人干涉。 -/
def funeralInterferenceProhibited (voluntary followsRequirements : Bool) : Bool :=
  voluntary && followsRequirements

theorem voluntaryCompliantFuneralProtected : funeralInterferenceProhibited true true = true := by
  simp [funeralInterferenceProhibited]

example : funeralInterferenceProhibited true true = true := by decide
example : funeralInterferenceProhibited false true = false := by decide

/- 原文
第十七条　对拒不执行移风易俗促进工作有关规定的，或者以暴力抗拒监督、检查的，或者打击报复监督人、举报人的，依照村规民约、居民公约或者相关法律法规规定处理。
-/

/- 违反移风易俗促进工作相关规定的处理触发。以拒不执行、暴力抗拒监督检查或打击报复为并列触发条件。 -/
def handlingTriggered (refusal violentResistance retaliation : Bool) : Bool :=
  refusal || violentResistance || retaliation

theorem retaliationTriggersHandling (refusal resistance : Bool) : handlingTriggered refusal resistance true = true := by
  simp [handlingTriggered]

example : handlingTriggered false true false = true := by decide
example : handlingTriggered false false false = false := by decide

/- 原文
第十八条　自治州各级人民政府有关部门及其工作人员在移风易俗促进工作中有滥用职权、玩忽职守、徇私舞弊和其他不履行职责行为的，对直接负责的主管人员和其他责任人员依法给予处分，构成犯罪的，依法追究刑事责任。
-/

/- 移风易俗促进工作中有关部门及其工作人员失职的处分。核对不履职等违法情形及人员是否属于直接负责的主管人员或其他责任人员。 -/
def disciplineRequired (misconduct directSupervisor otherResponsible : Bool) : Bool :=
  misconduct && (directSupervisor || otherResponsible)

theorem responsibleSupervisorSubjectToDiscipline (other : Bool) : disciplineRequired true true other = true := by
  simp [disciplineRequired]

example : disciplineRequired true false true = true := by decide
example : disciplineRequired true false false = false := by decide

end LocalLaw.«青海省».«海西蒙古族藏族自治州».«海西蒙古族藏族自治州移风易俗促进条例»
