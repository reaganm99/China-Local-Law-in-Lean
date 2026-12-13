import Std

/- 《海口市城市管理综合行政执法条例》
海口市人民代表大会常务委员会 · 索引公布日 2021-12-13，施行日 2021-12-13
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
-/

namespace LocalLaw.«海南省».«海口市».«海口市城市管理综合行政执法条例»

/- 原文
第一条　为规范城市管理综合行政执法行为，促进依法行政，保护公民、法人和其他组织的合法权益，根据《中华人民共和国行政处罚法》、《中华人民共和国行政强制法》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 所列行政规则。根据有关法律法规并结合本地实际，制定条例以规范综合执法、促进依法行政并保护合法权益 -/
def enforcementOrdinancePurpose (statutoryBasis localCircumstances regulatesEnforcement lawfulAdministration protectsRights : Bool) : Bool := statutoryBasis && localCircumstances && regulatesEnforcement && lawfulAdministration && protectsRights

theorem enforcementOrdinancePurposeDecision (statutoryBasis localCircumstances regulatesEnforcement lawfulAdministration protectsRights : Bool) :
    enforcementOrdinancePurpose statutoryBasis localCircumstances regulatesEnforcement lawfulAdministration protectsRights = (statutoryBasis && localCircumstances && regulatesEnforcement && lawfulAdministration && protectsRights) := rfl

example : enforcementOrdinancePurpose true true true true true = true := by decide
example : enforcementOrdinancePurpose true true true true false = false := by decide

/- 原文
第四条　市城市管理综合行政执法部门（以下简称市综合执法部门）负责本条例的组织实施，统筹、协调、指导、监督、考核全市综合执法工作。
区城市管理综合行政执法部门（以下简称区综合执法部门）负责本辖区内综合执法工作，并可以根据省人民政府的有关规定和辖区工作需要在镇、街道派驻综合执法机构，履行综合执法的具体职责。
-/

/- 所列行政规则。区综合执法部门可根据省政府规定和辖区工作需要在镇街派驻执法机构 -/
def districtMayAssignEnforcementOffice (underProvincialRules districtWorkRequires townOrSubdistrict : Bool) : Bool := underProvincialRules && districtWorkRequires && townOrSubdistrict

theorem districtMayAssignEnforcementOfficeDecision (underProvincialRules districtWorkRequires townOrSubdistrict : Bool) :
    districtMayAssignEnforcementOffice underProvincialRules districtWorkRequires townOrSubdistrict = (underProvincialRules && districtWorkRequires && townOrSubdistrict) := rfl

example : districtMayAssignEnforcementOffice true true true = true := by decide
example : districtMayAssignEnforcementOffice true false true = false := by decide

/- 原文
第九条　鼓励社会公众参与城市管理，及时发现和报告各类城市管理违法行为，倡导城市管理志愿服务。
-/

/- 所列行政规则。鼓励公众参与城市管理、及时报告违法行为，倡导志愿服务 -/
def encouragedPublicParticipation (participates promptlyReports volunteers : Bool) : Bool := participates || promptlyReports || volunteers

theorem encouragedPublicParticipationDecision (participates promptlyReports volunteers : Bool) :
    encouragedPublicParticipation participates promptlyReports volunteers = (participates || promptlyReports || volunteers) := rfl

example : encouragedPublicParticipation false true false = true := by decide
example : encouragedPublicParticipation false false false = false := by decide

/- 原文
第十一条　在综合执法范围内的行政处罚权及相关的行政强制措施，有关行政管理部门不再行使；有关行政管理部门法定的其他行政管理和监督职责，应当继续履行。
-/

/- 所列行政规则。原主管部门继续履行综合执法权划转之外的法定管理及监督职责 -/
def departmentRetainsOtherLegalDuty (transferredEnforcementPower otherStatutoryDuty : Bool) : Bool := !transferredEnforcementPower && otherStatutoryDuty

theorem departmentRetainsOtherLegalDutyDecision (transferredEnforcementPower otherStatutoryDuty : Bool) :
    departmentRetainsOtherLegalDuty transferredEnforcementPower otherStatutoryDuty = (!transferredEnforcementPower && otherStatutoryDuty) := rfl

example : departmentRetainsOtherLegalDuty false true = true := by decide
example : departmentRetainsOtherLegalDuty true true = false := by decide

/- 原文
第二十八条　当事人未按照规定履行行政处罚决定的，综合执法部门可以依法采取下列措施：
（一）逾期不缴纳罚款的，每日按罚款数额的百分之三加处罚款，加处罚款的数额不得超出原罚款数额；
（二）根据法律规定，将查封、扣押的财物拍卖或者依法处理抵缴罚款；
（三）当事人确有经济困难无法缴纳罚款的，经当事人申请和综合执法部门批准，可以暂缓或者分期缴纳；
（四）通知社会保险、保障性住房、市场监管、金融监管、公共征信等机构将当事人违法信息录入公共信用信息服务平台；
（五）根据法律规定，采取其他行政强制执行方式；
（六）依照《中华人民共和国行政强制法》的规定申请人民法院强制执行。
综合执法部门批准延期、分期缴纳罚款的，申请人民法院强制执行的期限，自暂缓或者分期缴纳罚款期限结束之日起计算。
-/

/- 定量条件。罚款逾期每日加收原罚款的百分之三，以原额为上限，结果用分计 -/
def lateFineInHundredthsOfYuan (originalYuan lateDays surchargeFen : Nat) : Prop := 0 < lateDays ∧ surchargeFen = min (100 * originalYuan) (3 * originalYuan * lateDays)

theorem lateFineInHundredthsOfYuanConditions (originalYuan lateDays surchargeFen : Nat) :
    lateFineInHundredthsOfYuan originalYuan lateDays surchargeFen ↔ 0 < lateDays ∧ surchargeFen = min (100 * originalYuan) (3 * originalYuan * lateDays) := Iff.rfl

example : lateFineInHundredthsOfYuan 100 40 10000 := by unfold lateFineInHundredthsOfYuan; decide
example : ¬ lateFineInHundredthsOfYuan 100 40 12000 := by unfold lateFineInHundredthsOfYuan; decide

/- 原文
第三十八条　市综合执法部门发现区综合执法部门有不当或者违法的具体行政行为，应当责令改正或者撤销，发现其不履行执法职责的，应当责令改正或者依法查处。
-/

/- 所列行政规则。区执法行为不当、违法或未履行执法职责，市级执法部门有纠正职责 -/
def cityMustRespondToDistrictFault (improperAct illegalAct omittedDuty : Bool) : Bool := improperAct || illegalAct || omittedDuty

theorem cityMustRespondToDistrictFaultDecision (improperAct illegalAct omittedDuty : Bool) :
    cityMustRespondToDistrictFault improperAct illegalAct omittedDuty = (improperAct || illegalAct || omittedDuty) := rfl

example : cityMustRespondToDistrictFault false false true = true := by decide
example : cityMustRespondToDistrictFault false false false = false := by decide

/- 原文
第三十九条　有关行政管理部门发现同级综合执法部门有违法、不履行法定职责等行为，或者综合执法部门发现同级有关行政管理部门有不配合综合执法、不履行法定职责等行为，应当向对方提出书面改正建议，提请同级人民政府或者上级行政管理部门予以纠正。
-/

/- 所列行政规则。同级部门发现条例列举的违法、欠缺配合或不履责时提出书面改正建议并提请纠正 -/
def peerCorrectionRequestRequired (sameLevel oversightTrigger : Bool) : Bool := sameLevel && oversightTrigger

theorem peerCorrectionRequestRequiredDecision (sameLevel oversightTrigger : Bool) :
    peerCorrectionRequestRequired sameLevel oversightTrigger = (sameLevel && oversightTrigger) := rfl

example : peerCorrectionRequestRequired true true = true := by decide
example : peerCorrectionRequestRequired false true = false := by decide

end LocalLaw.«海南省».«海口市».«海口市城市管理综合行政执法条例»
