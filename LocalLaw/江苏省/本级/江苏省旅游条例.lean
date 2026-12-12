import Std

/- 《江苏省旅游条例》
江苏省人民代表大会常务委员会 · 索引公布日 2015-12-04
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
-/

namespace LocalLaw.«江苏省».«本级».«江苏省旅游条例»

/- 原文
第三十九条　旅游经营者在旅游经营活动中享有下列权利：
（一）自主经营权受法律保护，拒绝违法的检查、收费、集资、摊派等；
（二）知识产权受法律保护，任何单位和个人不得非法获取、使用或者披露旅游经营者尚未公开的旅游路线、营销计划、销售渠道、客户信息以及其他商业秘密；
（三）拒绝旅游者提出的违法或者违反公序良俗的要求；
（四）法律、法规规定的其他权利。
-/

/- 第三项，拒绝旅游者要求。违法或违反公序良俗的旅游者要求，旅游经营者有权拒绝。 -/
def mayRefuseTouristDemand (unlawful violatesPublicOrder : Bool) : Bool :=
  unlawful || violatesPublicOrder

theorem publicOrderViolationSuffices (unlawful : Bool) :
    mayRefuseTouristDemand unlawful true = true := by
  cases unlawful <;> decide

example : mayRefuseTouristDemand true false = true := by decide
example : mayRefuseTouristDemand false false = false := by decide

/- 原文
第五十二条　县级以上地方人民政府旅游主管部门应当通过企业信用信息公示系统等途径向社会公示其在履行职责过程中产生的旅游经营者的下列信息：
（一）行政许可准予、变更、延续信息；
（二）行政处罚信息；
（三）其他依法应当公示的信息。
旅游经营者应当按照国务院《企业信息公示暂行条例》的有关规定，自觉履行法定的信息公示义务，及时、真实公示其有关信息。
-/

/- 第一款，主管部门公示事项。旅游主管部门在履职过程中产生的经营者许可准予、变更、延续和行政处罚信息，以及其他依法应公示的信息，属于公示范围。 -/
inductive OperatorInformation where
  | permitGranted
  | permitChanged
  | permitExtended
  | penalty
  | other

def departmentMustDisclose (producedInOfficialDuties : Bool)
    (information : OperatorInformation) (otherLegallyPublic : Bool) : Bool :=
  producedInOfficialDuties &&
    (match information with
     | .permitGranted | .permitChanged | .permitExtended | .penalty => true
     | .other => otherLegallyPublic)

theorem officialPenaltyMustBeDisclosed (otherLegallyPublic : Bool) :
    departmentMustDisclose true .penalty otherLegallyPublic = true := rfl

example : departmentMustDisclose true .permitExtended false = true := by decide
example : departmentMustDisclose true .other false = false := by decide
example : departmentMustDisclose false .penalty true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省旅游条例»
