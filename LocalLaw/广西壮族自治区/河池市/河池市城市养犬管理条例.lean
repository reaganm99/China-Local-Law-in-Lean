import Std

/- 《河池市城市养犬管理条例》
河池市人民代表大会常务委员会 · 索引公布日 2022-08-12，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c75f25b00af
-/

namespace LocalLaw.«广西壮族自治区».«河池市».«河池市城市养犬管理条例»

/- 原文
第一条　为了规范城市养犬行为，保障公民人身安全和健康，维护城市市容环境卫生和社会公共秩序，促进城市文明建设，根据《中华人民共和国动物防疫法》《中华人民共和国治安管理处罚法》等有关法律法规的规定，结合本市实际，制定本条例。
-/

/- 立法目的。分别列举养犬规范、人身安全健康、市容卫生、公共秩序和城市文明五项目标 -/
inductive DogPolicyObjective where
  | ownership | safetyAndHealth | sanitation | publicOrder | civility | registrationRevenue
  deriving DecidableEq
def dogPolicyObjectives : List DogPolicyObjective :=
  [.ownership, .safetyAndHealth, .sanitation, .publicOrder, .civility]
theorem order_and_civility_are_objectives : DogPolicyObjective.publicOrder ∈ dogPolicyObjectives ∧ DogPolicyObjective.civility ∈ dogPolicyObjectives := by decide
example : DogPolicyObjective.sanitation ∈ dogPolicyObjectives := by decide
example : DogPolicyObjective.registrationRevenue ∉ dogPolicyObjectives := by decide

/- 原文
第三条　公安机关是养犬管理工作的主管部门，负责养犬登记、发放犬牌、捕杀狂犬等工作，查处无证养犬、犬只伤人、犬吠扰民、禁养区养犬等行为。
城市管理主管部门负责查处违法携犬出户、因养犬破坏市容环境卫生等行为。
农业农村主管部门负责狂犬病疫苗接种、疫情监测、发放免疫证明等工作。
-/

/- 部门分工。区分普通养犬登记、犬牌、扰民和市容事项 -/
inductive DogAdministrationMatter where
  | registration | tag | unregisteredOwnership | bite | noise | prohibitedArea | unlawfulOuting | sanitation
inductive DogDepartment where
  | police | cityManagement
  deriving DecidableEq
def dogDepartment : DogAdministrationMatter → DogDepartment
  | .unlawfulOuting | .sanitation => .cityManagement
  | _ => .police
theorem noise_and_outing_have_distinct_departments : dogDepartment .noise ≠ dogDepartment .unlawfulOuting := by decide
example : dogDepartment .tag = .police := by decide
example : dogDepartment .sanitation ≠ .police := by decide

/- 原文
第四条　犬只出生三个月内或者免疫间隔期满的，养犬人应当携犬只到当地农业农村主管部门确定的狂犬病定点免疫机构接种狂犬病疫苗并领取免疫证明，相关费用由养犬人承担。
农业农村主管部门应当将确定的狂犬病免疫点向社会公布。
-/

/- 免疫点信息公开。农业农村主管部门须将已确定的免疫点向社会公开 -/
inductive SiteNoticeAuthority where
  | agricultureAndRuralAffairs
  deriving DecidableEq
def sitePublicationAuthority (designated : Bool) : Option SiteNoticeAuthority :=
  if designated then some .agricultureAndRuralAffairs else none
theorem designated_site_requires_publication : sitePublicationAuthority true = some .agricultureAndRuralAffairs := by decide
example : sitePublicationAuthority true ≠ none := by decide
example : sitePublicationAuthority false = none := by decide

end LocalLaw.«广西壮族自治区».«河池市».«河池市城市养犬管理条例»
