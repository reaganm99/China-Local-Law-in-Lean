import Std

/- 《张家界市古树名木保护条例》
张家界市人民代表大会常务委员会 · 索引公布日 2020-12-25，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b
-/

namespace LocalLaw.«湖南省».«张家界市».«张家界市古树名木保护条例»

/- 原文
第三条　本条例保护对象为古树、名木、大树和古树后续资源（以下统称为古树名木）。古树是指树龄在100年以上的树木；名木是指稀有、珍贵树木或者具有重要历史、文化、观赏、科研价值以及重要纪念意义的树木；大树是指胸径在1米以上的树木；古树后续资源是指树龄在80年以上100年以下的树木。
-/

/- 古树和古树后续资源的年龄条件。以整年数衡量，古树须满100年，古树后续资源须满80年且不足100年。 -/
def reserveAgeBoundaryRule (age : Nat) : Bool :=
  decide (80 ≤ age ∧ age < 100)
theorem reserveAgeBoundary  : reserveAgeBoundaryRule 100 = false := by
  decide
example : reserveAgeBoundaryRule 80 = true := by decide
example : reserveAgeBoundaryRule 100 = false := by decide

/- 原文
第四条　古树名木的保护坚持政府主导、社会参与、属地管理、全面保护、科学管护的原则。
-/

/- 保护工作的原则。保护工作坚持政府主导、社会参与、属地管理、全面保护和科学管护。本模型检查前两项。 -/
def treeProtectionParticipationRule (governmentLeadership publicParticipation : Bool) : Bool :=
  governmentLeadership && publicParticipation
theorem treeProtectionParticipation (governmentLeadership : Bool) : treeProtectionParticipationRule governmentLeadership false = false := by
  cases governmentLeadership <;> rfl
example : treeProtectionParticipationRule true true = true := by decide
example : treeProtectionParticipationRule true false = false := by decide

/- 原文
第十三条　古树名木实行养护责任制，市、县（区）林业主管部门应当按照下列规定确定古树名木的养护责任单位或者责任人:
（一）在机关、部队、学校、团体、企业、事业单位和文物保护单位、寺庙等用地范围内的古树名木，由所在单位负责养护；
（二）在机场、铁路、公路、江河、水库、沟渠等设施用地范围内的古树名木，由管理单位负责养护；
（三）在现有和新建自然保护地（国家公园、自然保护区以及森林公园、湿地公园、地质公园、石漠公园、草原公园等自然公园、风景名胜区）和国有林范围内的古树名木，由管理单位负责养护；
（四）在城市道路、街巷、广场、公园、绿地以及其他公共设施用地范围内的古树名木，由城市园林绿化管理单位负责养护；
（五）在农村集体所有土地范围内和城乡居民房前屋后已明确权属的古树名木，由所有权人负责养护。所有权人无能力养护的，经其同意，由县（区）林业主管部门另行确定养护责任单位或者养护责任人；古树名木未明确权属的，由所在村（居）民委员会或者村民小组负责养护；
（六）城镇居民小区范围内的古树名木，由所有权人负责养护；
（七）被认养的古树名木，认养期间由认养单位或者认养人，同属地养护责任人共同负责养护；
（八）建设项目范围内的古树名木，建设期间由建设单位负责养护；
（九）其它权属不明的古树名木，由县（区）林业主管部门确定养护责任单位或者责任人。
-/

/- 建设期间养护责任。建设项目范围内的古树名木在建设期间由建设单位养护。 -/
def constructionTreeCareRule (withinProject duringConstruction : Bool) : Bool :=
  withinProject && duringConstruction
theorem constructionTreeCare (withinProject : Bool) : constructionTreeCareRule withinProject false = false := by
  cases withinProject <;> rfl
example : constructionTreeCareRule true true = true := by decide
example : constructionTreeCareRule true false = false := by decide

end LocalLaw.«湖南省».«张家界市».«张家界市古树名木保护条例»
