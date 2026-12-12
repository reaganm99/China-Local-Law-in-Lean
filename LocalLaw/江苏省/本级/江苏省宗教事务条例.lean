import Std

/- 《江苏省宗教事务条例》
江苏省人民代表大会常务委员会 · 索引公布日 2019-11-29，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
-/

namespace LocalLaw.«江苏省».«本级».«江苏省宗教事务条例»

/- 原文
第二十五条　风景名胜区等旅游景区内有宗教活动场所的，景区管理机构或者经营者应当为宗教活动场所开展正常宗教活动提供便利条件，并按照国家有关规定对下列人员免收门票：
（一）该宗教活动场所的宗教教职人员和工作人员；
（二）信仰该宗教活动场所所属宗教的非本场所宗教教职人员；
（三）信仰该宗教活动场所所属宗教，举行过入教仪式并持有效证件的信教公民。
-/

/- 内设宗教活动场所的旅游景区门票。按国家有关规定，免票人员包括本场所教职人员和工作人员、信仰相同宗教的非本场所教职人员，以及信仰相同宗教且举行过入教仪式并持有效证件的信教公民。 -/
def exemptFromAdmission (scenicSiteHasVenue ownClergy ownStaff : Bool)
    (sameFaith outsideClergy believingCitizen initiated validDocument : Bool) : Bool :=
  scenicSiteHasVenue &&
    (ownClergy || ownStaff ||
      (sameFaith && (outsideClergy || (believingCitizen && initiated && validDocument))))

theorem admission_third_category_requires_document :
    exemptFromAdmission true false false true false true true false = false := rfl

example : exemptFromAdmission true false true false false false false false = true := rfl
example : exemptFromAdmission true false false true true false false false = true := rfl
example : exemptFromAdmission true false false true false true true true = true := rfl
example : exemptFromAdmission true false false true false true false true = false := rfl

/- 原文
第四十五条　宗教团体、宗教院校、宗教活动场所应当按照银行结算账户管理规定，向银行业金融机构申请开立单位银行结算账户。各项收入应当存入本单位银行结算账户，禁止存入其他组织和个人的账户。
经批准筹备设立、尚未登记的宗教活动场所，可以向银行业金融机构申请开立临时存款账户。
-/

/- 宗教活动场所申请临时存款账户。经批准筹备设立而尚未登记的宗教活动场所，可以向银行业金融机构申请开立临时存款账户。 -/
def mayApplyForTemporaryAccount (religiousVenue approvedPreparation registered : Bool) :
    Bool :=
  religiousVenue && approvedPreparation && !registered

theorem registered_venue_outside_temporary_account_rule (venue approved : Bool) :
    mayApplyForTemporaryAccount venue approved true = false := by
  cases venue <;> cases approved <;> rfl

example : mayApplyForTemporaryAccount true true false = true := rfl
example : mayApplyForTemporaryAccount true false false = false := rfl
example : mayApplyForTemporaryAccount true true true = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省宗教事务条例»
