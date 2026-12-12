import Std

/- 《宁波市建筑垃圾管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2022-03-30，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市建筑垃圾管理条例»

/- 原文
第二十五条　已取得核准文件的建设工程垃圾运输单位，应当按照经备案的建设工程垃圾处理方案，向所在地公安机关交通管理部门申请核定运输时间、路线。
公安机关交通管理部门应当将核定的建设工程垃圾运输时间、路线以及车辆号牌，推送至建筑垃圾管理服务信息平台。
装修垃圾运输单位应当将装修垃圾产生源头、运输时间和资源化利用场所等信息及时在建筑垃圾管理服务信息平台登记。
-/

/- 第一款运输时间、路线核定申请。已取得核准文件的建设工程垃圾运输单位应按备案方案向所在地公安交管部门申请核定时间和路线。 -/
def transportApplicationApplies (constructionWasteCarrier approvalDocument : Bool) : Bool :=
  constructionWasteCarrier && approvalDocument

def transportApplicationMeetsConditions
    (followsFiledPlan localTrafficAuthority seeksTime seeksRoute : Bool) : Bool :=
  followsFiledPlan && localTrafficAuthority && seeksTime && seeksRoute

def transportApplicationObligationMet
    (constructionWasteCarrier approvalDocument followsFiledPlan localTrafficAuthority
      seeksTime seeksRoute : Bool) : Bool :=
  !transportApplicationApplies constructionWasteCarrier approvalDocument ||
    transportApplicationMeetsConditions followsFiledPlan localTrafficAuthority seeksTime seeksRoute

theorem transportApplicationFields
    (plan authority time route : Bool) :
    transportApplicationObligationMet true true plan authority time route = true ↔
      plan = true ∧ authority = true ∧ time = true ∧ route = true := by
  cases plan <;> cases authority <;> cases time <;> cases route <;> decide

example : transportApplicationObligationMet true true true true true true = true := rfl
example : transportApplicationObligationMet true true true true true false = false := rfl
example : transportApplicationObligationMet true true true false true true = false := rfl

/- 原文
第三十九条　市容环境卫生、住房和城乡建设、交通运输、综合行政执法、经济和信息化等部门应当根据公共信用信息管理相关规定，按照各自职责，对施工单位、运输单位、资源化利用企业等单位违反本条例和相关法律、法规等信息依法进行记录，并加强监管，依法实施惩戒。
-/

/- 违反条例或相关法律法规的信息记录与监管。有关部门依公共信用信息规定和职责依法记录所列类型单位的违法信息，并加强监管和依法实施惩戒。 -/
def creditDutiesApply (inDepartmentRemit coveredEntity violation : Bool) : Bool :=
  inDepartmentRemit && coveredEntity && violation

def creditDutiesMet (inDepartmentRemit coveredEntity violation
    lawfulRecord strongerOversight lawfulDiscipline : Bool) : Bool :=
  !creditDutiesApply inDepartmentRemit coveredEntity violation ||
    (lawfulRecord && strongerOversight && lawfulDiscipline)

theorem creditDutiesAllRequired (record oversight discipline : Bool) :
    creditDutiesMet true true true record oversight discipline = true ↔
      record = true ∧ oversight = true ∧ discipline = true := by
  cases record <;> cases oversight <;> cases discipline <;> decide

example : creditDutiesMet true true true true true true = true := rfl
example : creditDutiesMet true true true true false true = false := rfl
example : creditDutiesMet true true true true true false = false := rfl

end LocalLaw.«浙江省».«宁波市».«宁波市建筑垃圾管理条例»
