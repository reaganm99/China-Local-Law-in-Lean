import Std

/- 《长春市预防和制止家庭暴力条例》
长春市人民代表大会常务委员会 · 索引公布日 2021-06-03，施行日 2021-06-03
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
-/

namespace LocalLaw.«吉林省».«长春市».«长春市预防和制止家庭暴力条例»

/- 原文
第十一条　公安派出所、司法所、居民委员会、村民委员会、基层妇女联合会，应当依法做好家庭纠纷的调解工作，及时疏导和化解家庭纠纷，预防和减少家庭暴力行为的发生。
-/

/- 全文。基层五类单位依法及时调解疏导家庭纠纷。 -/
def familyDisputeMediation11 (policeStation judicialOffice residentsCommittee villageCommittee womensFederation familyDispute : Bool) : Bool := (policeStation || judicialOffice || residentsCommittee || villageCommittee || womensFederation) && familyDispute
theorem familyDisputeMediation11Positive : familyDisputeMediation11 false true false false false true = true := rfl
example : familyDisputeMediation11 false true false false false true = true := rfl
example : familyDisputeMediation11 false false false false false true = false := rfl

/- 原文
第十四条　家庭暴力受害人及其法定代理人、近亲属可以向加害人或者受害人所在单位、居民委员会、村民委员会、工会、共产主义青年团、妇女联合会、残疾人联合会、老龄工作委员会投诉、反映或者求助。
家庭暴力受害人及其法定代理人、近亲属也可以向公安机关报案或者依法向人民法院起诉。
单位、个人发现正在发生的家庭暴力行为，有权及时劝阻，也可以向公安机关报案。
-/

/- 受害人及当事人程序。家庭暴力受害人、法定代理人或近亲属可向列举组织求助、向公安报案或依法起诉。 -/
def victimProtectionChannels14 (victim legalAgent closeRelative helpOrganization policeReport courtClaim : Bool) : Bool := (victim || legalAgent || closeRelative) && (helpOrganization || policeReport || courtClaim)
theorem victimProtectionChannels14Positive : victimProtectionChannels14 false false true false false true = true := rfl
example : victimProtectionChannels14 false false true false false true = true := rfl
example : victimProtectionChannels14 false false false true true true = false := rfl
def witnessMayAct14 (unit individual ongoingViolence dissuade reportPolice : Bool) : Bool :=
  (unit || individual) && ongoingViolence && (dissuade || reportPolice)
example : witnessMayAct14 false true true false true = true := rfl
example : witnessMayAct14 false true false false true = false := rfl

/- 原文
第二十三条　加害人经告诫后拒不改正，再次实施家庭暴力且受害人不同意调解的，公安机关应当依法予以处罚。
-/

/- 全文。告诫后拒改再施家庭暴力且受害人不同意调解，公安机关依法处罚。 -/
def policePenalty23 (warned refusesCorrection repeatedViolence victimObjectsToMediation police : Bool) : Bool := warned && refusesCorrection && repeatedViolence && victimObjectsToMediation && police
theorem policePenalty23Positive : policePenalty23 true true true true true = true := rfl
example : policePenalty23 true true true true true = true := rfl
example : policePenalty23 true true true false true = false := rfl

end LocalLaw.«吉林省».«长春市».«长春市预防和制止家庭暴力条例»
