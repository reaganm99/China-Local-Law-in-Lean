import Std

/- 《石家庄市窨井盖安全管理规定》
石家庄市人民代表大会常务委员会 · 索引公布日 2026-07-28，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d034380e59
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市窨井盖安全管理规定»

/- 原文
第四条　窨井盖维护管理责任主体按照下列规定确定：
（一）窨井盖所有权人或者管理人是维护管理责任主体；
（二）存在多个所有权人或者管理人的，应当协商约定一个所有权人或者管理人为维护管理责任主体，其他所有权人或者管理人共同承担维护管理责任。
属于前款第二项情形未能确定维护管理责任主体，或者窨井盖权属不明的，由窨井盖所在地的城市管理综合行政执法主管部门或者镇人民政府、街道办事处组织协调，确定维护管理职责分工。
窨井盖所有权人或者管理人可以委托第三方专业机构履行具体维护管理职责，但不能免除依法应当由其承担的责任。
新建、改建、扩建项目未办理移交管理手续的，由建设单位承担窨井盖维护管理责任。
-/

/- 第二款的职责分工协调。多主体协商未能确定责任主体或窨井盖权属不明时，由属地所列机关组织协调 -/
def coordinationRequired (multipleOwnersOrManagers responsiblePartyDetermined ownershipUnclear : Bool) : Bool :=
  (multipleOwnersOrManagers && !responsiblePartyDetermined) || ownershipUnclear

theorem coordination_when_ownership_unclear (multiple determined : Bool) :
    coordinationRequired multiple determined true = true := by
  simp [coordinationRequired]

example : coordinationRequired true false false = true := by decide
example : coordinationRequired true true false = false := by decide

/- 原文
第十五条　任何单位和个人可以通过12345政务服务热线等途径举报盗窃、损毁、侵占窨井盖的行为，相关部门和单位应当及时受理举报并调查处理。
-/

/- 窨井盖违法行为的举报处理。相关部门和单位应及时受理举报并调查处理 -/
def reportHandlingComplete (acceptedTimely investigatedAndHandled : Bool) : Bool :=
  acceptedTimely && investigatedAndHandled

theorem timely_acceptance_alone_insufficient :
    reportHandlingComplete true false = false := by decide

example : reportHandlingComplete true true = true := by decide
example : reportHandlingComplete false true = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市窨井盖安全管理规定»
