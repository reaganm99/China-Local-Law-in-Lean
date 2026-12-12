import Std

/- 《宁波市爱国卫生条例》
宁波市人民代表大会常务委员会 · 索引公布日 2012-04-09
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市爱国卫生条例»

/- 原文
第二十二条　市和县（市）、区爱卫会可以聘任志愿者担任爱国卫生监督员，开展所在区域的社会卫生监督，对违法行为进行制止并协助有关部门查处。
爱国卫生监督员在执行监督检查时应当佩带标志并出示证件。
-/

/- 爱国卫生监督员检查要求。获聘志愿者担任爱国卫生监督员，在执行监督检查时须同时佩带标志和出示证件。 -/
def inspectionCredentialsCompliant (inspecting wearingBadge showingCredentials : Bool) : Bool :=
  !inspecting || (wearingBadge && showingCredentials)

theorem badgeAloneInsufficientDuringInspection :
    inspectionCredentialsCompliant true true false = false := by decide

example : inspectionCredentialsCompliant true true true = true := by decide
example : inspectionCredentialsCompliant true false true = false := by decide

/- 原文
第二十七条　违反本条例，其他法律、法规已有规定的，由有关部门依照其规定处理。有关部门未处理的，市和县（市）、区爱卫会应当督促其及时处理；有关部门拒不处理的，由同级人民政府通报批评并责令处理。
-/

/- 其他法律法规已有规定时的处理顺序。已有其他法律法规规定时，有关部门依其规定处理；未处理则由爱卫会督促，拒不处理则由同级政府通报批评并责令处理。模型以部门处理状态表示本条中的监督措施触发条件。 -/
inductive DepartmentHandling where
  | handled | unresolved | refused
  deriving DecidableEq

inductive SupervisoryAction where
  | urgeTimelyHandling | reprimandAndOrderHandling
  deriving DecidableEq

def supervisoryActions (otherLawApplies : Bool) (status : DepartmentHandling) :
    List SupervisoryAction :=
  if otherLawApplies then
    match status with
    | .handled => []
    | .unresolved => [.urgeTimelyHandling]
    | .refused => [.urgeTimelyHandling, .reprimandAndOrderHandling]
  else []

theorem refusalTriggersReprimandAndOrder :
    SupervisoryAction.reprimandAndOrderHandling ∈ supervisoryActions true .refused := by
  decide

example : SupervisoryAction.urgeTimelyHandling ∈ supervisoryActions true .unresolved := by
  decide
example : SupervisoryAction.reprimandAndOrderHandling ∉ supervisoryActions true .unresolved := by
  decide

end LocalLaw.«浙江省».«宁波市».«宁波市爱国卫生条例»
