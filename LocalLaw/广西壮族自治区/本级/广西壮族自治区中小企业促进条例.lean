import Std

/- 《广西壮族自治区中小企业促进条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-07-25，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区中小企业促进条例»

/- 原文
第四十五条　中小企业有关行业组织应当依法反映企业诉求，维护中小企业合法权益，加强行业指导和自律管理，为中小企业提供信息咨询、宣传培训、权益保护、纠纷处理等方面的服务。
除法律法规另有规定外，中小企业有关行业组织应当坚持入会自愿、退会自由的原则，不得强制或者变相强制中小企业入会、阻碍退会，不得以政府名义或者以政府委托事项等为由擅自设立收费项目、提高收费标准。
-/

/- 第二款入会及退会限制。除法律法规另有规定外，中小企业有关行业组织不得强制或变相强制中小企业入会，不得阻碍退会。 -/
def membershipInterferenceRestricted
    (legalException directCoercion indirectCoercion obstructsWithdrawal : Bool) : Bool :=
  !legalException && (directCoercion || indirectCoercion || obstructsWithdrawal)

theorem membershipInterferenceTriggersRestriction
    (directCoercion indirectCoercion obstructsWithdrawal : Bool) :
    membershipInterferenceRestricted false directCoercion indirectCoercion obstructsWithdrawal =
      (directCoercion || indirectCoercion || obstructsWithdrawal) := rfl

example : membershipInterferenceRestricted false false true false = true := rfl
example : membershipInterferenceRestricted true true false false = false := rfl
example : membershipInterferenceRestricted false false false false = false := rfl

/- 原文
第五十一条　县级以上人民政府有关部门在各自职责范围内，对中小企业发展专项资金、中小企业发展基金的管理和使用情况进行监督，对截留、挤占、挪用、侵占、贪污中小企业发展专项资金、中小企业发展基金等行为依法进行查处，并对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
-/

/- 专项资金和发展基金违法行为查处及刑事责任。对条文列举的专项资金或发展基金违法行为依法查处并对直接责任人员依法给予处分。构成犯罪的依法追究刑事责任。 -/
def fundMisuseMeasures
    (isSpecialFund isDevelopmentFund listedMisuse constitutesCrime : Bool) : Bool × Bool :=
  let coveredMisuse := (isSpecialFund || isDevelopmentFund) && listedMisuse
  (coveredMisuse, coveredMisuse && constitutesCrime)

theorem coveredCriminalMisuseTriggersBothMeasures
    (isSpecialFund isDevelopmentFund : Bool)
    (covered : (isSpecialFund || isDevelopmentFund) = true) :
    fundMisuseMeasures isSpecialFund isDevelopmentFund true true = (true, true) := by
  simp [fundMisuseMeasures, covered]

example : fundMisuseMeasures true false true true = (true, true) := rfl
example : fundMisuseMeasures false true true false = (true, false) := rfl
example : fundMisuseMeasures false false true true = (false, false) := rfl

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区中小企业促进条例»
