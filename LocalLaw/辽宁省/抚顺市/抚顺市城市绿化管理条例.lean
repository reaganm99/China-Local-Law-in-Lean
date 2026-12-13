import Std

/- 《抚顺市城市绿化管理条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2017-09-28，施行日 2017-09-28
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市城市绿化管理条例»

/- 原文
第二十三条　公园内不得擅自设置临时商业服务设施和摊点。确需设置的，由管理单位提出方案，报市城市绿化行政主管部门按照规划方案批准。
第4章　 法律责任
-/

/- 确需在公园设置临时商业服务设施和摊点的程序。确有设置需要时，由管理单位提出方案，由市城市绿化行政主管部门依规划方案批准 -/
def parkStallProcedureMet (necessary managementProposal planningApproval : Bool) : Bool :=
  necessary && managementProposal && planningApproval

theorem parkStallProposalAloneInsufficient (necessary : Bool) :
    parkStallProcedureMet necessary true false = false := by
  cases necessary <;> rfl

example : parkStallProcedureMet true true true = true := rfl
example : parkStallProcedureMet true false true = false := rfl

/- 原文
第二十八条　违反本条例规定，在城市绿地内建设永久性建筑物或者未经批准擅自在城市绿地内进行临时建设的，由市城市规划行政主管部门依照有关法律、法规的规定予以处罚。
-/

/- 城市绿地内建筑物和临时建设的处罚触发情形。违反条例在城市绿地内建设永久性建筑物、或未经批准开展临时建设，属于该条列举的处罚情形 -/
inductive GreenSpaceConstruction where
  | permanentBuilding | temporaryConstruction

def violatesGreenSpaceConstructionRule
    (kind : GreenSpaceConstruction) (inUrbanGreenSpace approved : Bool) : Bool :=
  inUrbanGreenSpace && (match kind with
    | .permanentBuilding => true
    | .temporaryConstruction => !approved)

theorem temporaryGreenSpaceConstructionApproval (approved : Bool) :
    violatesGreenSpaceConstructionRule .temporaryConstruction true approved = !approved := rfl

example : violatesGreenSpaceConstructionRule .permanentBuilding true false = true := rfl
example : violatesGreenSpaceConstructionRule .temporaryConstruction true true = false := rfl

end LocalLaw.«辽宁省».«抚顺市».«抚顺市城市绿化管理条例»
