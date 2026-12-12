import Std

/- 《广西壮族自治区实施《中华人民共和国农业技术推广法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2004-06-03
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国农业技术推广法》办法»

/- 原文
第八条　农业技术推广机构应当有计划地吸收大中专毕业生充实农业技术推广队伍。
农业技术推广机构的人员构成，应当以从事农业技术推广的专业科技人员为主，专业科技人员的比例不得低于总人数的80％。
农业技术推广机构的专业科技人员应当具有中等以上有关专业学历，或者经专业考核培训，达到相应的专业技术水平。
农业院校应当按照国家和自治区的有关规定，有计划地为农业技术推广机构的科技人员进行培训。
-/

/- 农业技术推广机构的人员构成和资格。专业科技人员须占总人数至少百分之八十，并各自具备中等以上有关专业学历，或经专业考核培训达到相应专业技术水平。 -/
def staffingRequirements (otherStaff : Nat) (professionals : List (Bool × Bool)) : Prop :=
  5 * professionals.length ≥ 4 * (professionals.length + otherStaff) ∧
    professionals.all (fun qualification => qualification.1 || qualification.2) = true

theorem fourQualifiedProfessionalsSuffice :
    staffingRequirements 1 [(true, false), (false, true), (true, false), (true, true)] := by
  unfold staffingRequirements
  decide

example : staffingRequirements 0 [(false, true)] := by
  unfold staffingRequirements
  decide

example : ¬ staffingRequirements 2 [(true, false), (true, false), (false, true)] := by
  unfold staffingRequirements
  decide

example : ¬ staffingRequirements 0 [(true, false), (false, false)] := by
  unfold staffingRequirements
  decide

/- 原文
第二十二条　对推广农业技术作出突出贡献的单位和个人，由市、县人民政府或者农业技术推广主管部门给予表彰或者奖励。
对推广农业技术社会效益、经济效益、生态效益特别显著的单位和个人，应当推荐参加自治区科技进步奖的评审。
-/

/- 自治区科技进步奖评审的推荐条件。推广农业技术的社会效益、经济效益和生态效益特别显著的单位和个人，应当被推荐参加评审。 -/
def awardReferralRequired (social economic ecological : Bool) : Prop :=
  social = true ∧ economic = true ∧ ecological = true

theorem ecologicalBenefitRequired {social economic ecological : Bool}
    (criteria : awardReferralRequired social economic ecological) : ecological = true :=
  criteria.2.2

example : awardReferralRequired true true true := by
  unfold awardReferralRequired
  decide

example : ¬ awardReferralRequired true true false := by
  unfold awardReferralRequired
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国农业技术推广法》办法»
