import Std

/- 《荆门市实施《湖北省非物质文化遗产条例》办法》
荆门市人民代表大会常务委员会 · 索引公布日 2022-01-13，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017edc5e3c5a1759
-/

namespace LocalLaw.«湖北省».«荆门市».«荆门市实施《湖北省非物质文化遗产条例》办法»

/- 原文
第一条　为了有效实施《湖北省非物质文化遗产条例》，在本行政区域内做好非物质文化遗产保护、保存工作，结合本市实际，制定本办法。
-/

/- 立法目的。在本行政区域内落实省条例所涉非遗保护和保存两项目的。 -/
def fulfillsLocalHeritageAims (protectsHeritage preservesHeritage : Bool) : Bool :=
  protectsHeritage && preservesHeritage

theorem fulfillsLocalHeritageAimsRequiresPreservesHeritage (protectsHeritage : Bool) :
    fulfillsLocalHeritageAims protectsHeritage false = false := by
  cases protectsHeritage <;> rfl

example : fulfillsLocalHeritageAims true true = true := by decide
example : fulfillsLocalHeritageAims true false = false := by decide

/- 原文
第二条　本办法所称非物质文化遗产，是指各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所。包括：
（一）传统口头文学以及作为其载体的语言；
（二）传统美术、书法、音乐、舞蹈、戏剧、曲艺和杂技；
（三）传统技艺、医药和历法；
（四）传统礼仪、节庆等民俗；
（五）传统体育和游艺；
（六）其他非物质文化遗产。
-/

/- 传统文化表现形式的定义部分。传统表现形式须世代相传，并为相关族群视为其文化遗产的组成部分。 -/
def qualifiesTraditionalExpression (passedDown recognizedAsHeritage : Bool) : Bool :=
  passedDown && recognizedAsHeritage

theorem qualifiesTraditionalExpressionRequiresRecognizedAsHeritage (passedDown : Bool) :
    qualifiesTraditionalExpression passedDown false = false := by
  cases passedDown <;> rfl

example : qualifiesTraditionalExpression true true = true := by decide
example : qualifiesTraditionalExpression true false = false := by decide

/- 原文
第三条　非物质文化遗产保护、保存工作应当坚持以社会主义核心价值观为引领，坚持党委领导、政府负责、部门协同、社会参与，贯彻保护为主、抢救第一、合理利用、传承发展的方针。
-/

/- 工作责任体制。责任体制包括政府负责和部门协同。 -/
def meetsCoordinationRequirements (governmentResponsible departmentsCoordinate : Bool) : Bool :=
  governmentResponsible && departmentsCoordinate

theorem meetsCoordinationRequirementsRequiresDepartmentsCoordinate (governmentResponsible : Bool) :
    meetsCoordinationRequirements governmentResponsible false = false := by
  cases governmentResponsible <;> rfl

example : meetsCoordinationRequirements true true = true := by decide
example : meetsCoordinationRequirements true false = false := by decide

/- 原文
第二十条　对存续状态较好、具有市场需求和开发潜力的传统技艺、传统美术和传统医药药物炮制类的非物质文化遗产代表性项目，县级以上人民政府及其文化主管部门应当采取下列措施实行生产性保护：
（一）制定非物质文化遗产代表性项目生产性保护示范基地管理办法；
（二）指导实施生产性保护的单位和个人挖掘、整理、研究传统工艺和核心技艺；
（三）支持实施生产性保护的单位和个人创新设计，开发适应时代需求的产品和服务；
（四）协助实施生产性保护的单位和个人宣传、展示、推介相关文化产品和文化服务。
-/

/- 生产性保护的行政措施。行政措施包括制定示范基地管理办法及协助宣传展示推介。 -/
def meetsProductiveProtectionMeasures (issuesBaseRules assistsPromotion : Bool) : Bool :=
  issuesBaseRules && assistsPromotion

theorem meetsProductiveProtectionMeasuresRequiresAssistsPromotion (issuesBaseRules : Bool) :
    meetsProductiveProtectionMeasures issuesBaseRules false = false := by
  cases issuesBaseRules <;> rfl

example : meetsProductiveProtectionMeasures true true = true := by decide
example : meetsProductiveProtectionMeasures true false = false := by decide

/- 原文
第二十一条　中医药、药品监督主管部门应当配合文化主管部门做好非物质文化遗产传统医药类代表性项目的认定、保护工作，支持依法使用应用非物质文化遗产传统医药类代表性项目中的传统工艺配制的中药制剂。
-/

/- 主管部门协作。中医药、药品监督主管部门应配合文化主管部门开展认定和保护。 -/
def cooperatesOnHeritageProjects (assistsRecognition assistsProtection : Bool) : Bool :=
  assistsRecognition && assistsProtection

theorem cooperatesOnHeritageProjectsRequiresAssistsProtection (assistsRecognition : Bool) :
    cooperatesOnHeritageProjects assistsRecognition false = false := by
  cases assistsRecognition <;> rfl

example : cooperatesOnHeritageProjects true true = true := by decide
example : cooperatesOnHeritageProjects true false = false := by decide

end LocalLaw.«湖北省».«荆门市».«荆门市实施《湖北省非物质文化遗产条例》办法»
