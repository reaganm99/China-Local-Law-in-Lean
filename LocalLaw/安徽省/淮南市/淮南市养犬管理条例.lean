import Std

/- 《淮南市养犬管理条例》
淮南市人民代表大会常务委员会 · 索引公布日 2020-01-08，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
-/

namespace LocalLaw.«安徽省».«淮南市».«淮南市养犬管理条例»

/- 原文
第七条　公安机关、城市管理行政执法部门应当向社会公布违法养犬、流浪犬收留的举报电话;接到举报后应当及时处理，并将处理结果告知举报人。
-/

/- 养犬举报的行政处理。公安机关和城市管理行政执法部门公布举报电话，接报后及时处理并告知举报人。 -/
def complaintProcedureMet (hotlinePublished received handledTimely notifiedReporter : Bool) :
    Bool :=
  hotlinePublished && (!received || (handledTimely && notifiedReporter))

theorem timely_handling_does_not_replace_notice (hotlinePublished : Bool) :
    complaintProcedureMet hotlinePublished true true false = false := by
  simp [complaintProcedureMet]

example : complaintProcedureMet true true true true = true := by decide
example : complaintProcedureMet true true true false = false := by decide

/- 原文
第九条　养犬人应当通过养犬管理服务窗口或者在线服务平台，向公安机关申请办理养犬登记。符合准养登记条件的，由公安机关办理养犬登记，核发犬牌，植入电子标识；不符合准养登记条件的，不予登记并书面说明理由。
犬牌的费用由财政承担，电子标识的费用由养犬人承担。
-/

/- 不符合准养登记条件的申请。对不符合准养登记条件的申请不予登记并书面说明理由。 -/
def ineligibleRegistrationRuleMet (eligible registered writtenReasons : Bool) : Bool :=
  eligible || (!registered && writtenReasons)

theorem ineligible_cannot_be_registered (writtenReasons : Bool) :
    ineligibleRegistrationRuleMet false true writtenReasons = false := by
  simp [ineligibleRegistrationRuleMet]

example : ineligibleRegistrationRuleMet false false true = true := by decide
example : ineligibleRegistrationRuleMet false false false = false := by decide

end LocalLaw.«安徽省».«淮南市».«淮南市养犬管理条例»


/- 《淮南市养犬管理条例》
淮南市人民代表大会常务委员会 · 索引公布日 2020-01-08，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
-/

namespace LocalLaw.«安徽省».«淮南市».«淮南市养犬管理条例».Extra8

/- 原文
第八条　养犬人应当在犬只犬龄满三个月或者免疫间隔期届满前，及时到农业农村（畜牧兽医）部门公布的狂犬病免疫点为犬只接种狂犬病免疫疫苗，领取免疫证明。
-/

/- 领取免疫证明的养犬管理条件。犬龄满三个月或者免疫间隔将届满时，养犬人应到公布点履行免疫义务并领取证明 -/
def dogImmunizationCertificateDuty (keeper dogReachedThreeMonths intervalAboutToExpire officiallyAnnouncedSite certificateObtained : Bool) : Bool :=
  keeper && (dogReachedThreeMonths || intervalAboutToExpire) && officiallyAnnouncedSite && certificateObtained

theorem dogImmunizationCertificateDutyBoundary :
    dogImmunizationCertificateDuty true true true true true = true ∧ dogImmunizationCertificateDuty true true true true false = false := by decide

example : dogImmunizationCertificateDuty true true true true true = true := by decide
example : dogImmunizationCertificateDuty true true true true false = false := by decide

/- 原文
第二十五条　养犬人应当按照动物防疫相关规定处置犬只尸体。
-/

/- 犬只死亡的处置责任。养犬人依动物防疫规定处置犬只尸体 -/
def deceasedDogDisposalCompliance (keeper dogDeceased followsAnimalPreventionRules : Bool) : Bool :=
  keeper && dogDeceased && followsAnimalPreventionRules

theorem deceasedDogDisposalComplianceBoundary :
    deceasedDogDisposalCompliance true true true = true ∧ deceasedDogDisposalCompliance true true false = false := by decide

example : deceasedDogDisposalCompliance true true true = true := by decide
example : deceasedDogDisposalCompliance true true false = false := by decide

end LocalLaw.«安徽省».«淮南市».«淮南市养犬管理条例».Extra8
