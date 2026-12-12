import Std

/- 《宁波市城市排水和再生水利用条例》
宁波市人民代表大会常务委员会 · 索引公布日 2021-04-02，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市城市排水和再生水利用条例»

/- 原文
第二十五条　再生水供水管网到达区域内，在再生水水质符合用水标准的前提下，有下列情形的，应当优先使用再生水：
（一）观赏性景观用水、湿地用水等景观环境用水；
（二）冷却用水、洗涤用水、工艺用水等工业用水；
（三）城市绿化、环境卫生、道路清扫、公厕冲洗等城市杂用水；
（四）建筑施工、车辆冲洗等用水；
（五）其他适宜使用再生水的情形。
-/

/- 再生水优先使用。管网到达且水质达标时，列举用途及其他适宜用途应优先使用再生水 -/
inductive WaterUse
  | landscape | industrial | municipal | constructionOrWashing | other (suitable : Bool)

def reclaimedWaterPriority (networkReach meetsStandard : Bool) (use : WaterUse) : Bool :=
  networkReach && meetsStandard &&
    (match use with
    | .other suitable => suitable
    | _ => true)

theorem noPriorityOutsideNetwork (meetsStandard : Bool) (use : WaterUse) :
    reclaimedWaterPriority false meetsStandard use = false := rfl

example : reclaimedWaterPriority true true .industrial = true := rfl
example : reclaimedWaterPriority true false .industrial = false := rfl
example : reclaimedWaterPriority true true (.other false) = false := rfl

/- 原文
第二十七条　排水设施的维护责任主体，按照下列规定确定，法律、法规另有规定的除外：
（一）公共排水设施的维护，由排水主管部门依法确定的维护运营单位负责；
（二）公共排水设施未办理移交手续的由建设单位负责，建设单位因撤销、注销等原因终止的，由承受其权利义务的单位负责，其权利义务无承受单位的，由原建设单位的主管部门依法确定维护责任主体；
（三）专用排水设施的维护，由所有权人或者受其委托的管理人负责；其中，住宅小区的排水设施由业主或者受其委托的管理人负责；
（四）产权不明或者难以确定责任主体的排水设施，由区县（市）排水主管部门会同所在地镇人民政府（街道办事处）确定维护责任主体。
-/

/- 未移交公共排水设施的维护责任。在法律法规没有另作规定且适用未移交情形时，按建设单位存续与权利义务承受情况分配责任 -/
inductive BuilderStatus
  | operating | terminatedWithSuccessor | terminatedWithoutSuccessor

inductive MaintenanceOutcome
  | applyOtherLaw | builder | successor | designationByFormerBuilderAuthority

def untransferredMaintenance (otherLaw : Bool) (status : BuilderStatus) :
    MaintenanceOutcome :=
  if otherLaw then .applyOtherLaw
  else
    match status with
    | .operating => .builder
    | .terminatedWithSuccessor => .successor
    | .terminatedWithoutSuccessor => .designationByFormerBuilderAuthority

theorem noSuccessorRequiresDesignation :
    untransferredMaintenance false .terminatedWithoutSuccessor =
      .designationByFormerBuilderAuthority := rfl

example : untransferredMaintenance false .terminatedWithSuccessor = .successor := rfl
example : untransferredMaintenance true .terminatedWithoutSuccessor = .applyOtherLaw := rfl

end LocalLaw.«浙江省».«宁波市».«宁波市城市排水和再生水利用条例»
