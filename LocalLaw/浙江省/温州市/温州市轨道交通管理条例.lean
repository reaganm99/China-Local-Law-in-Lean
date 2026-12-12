import Std

/- 《温州市轨道交通管理条例》
温州市人民代表大会常务委员会 · 索引公布日 2026-06-04，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
-/

namespace LocalLaw.«浙江省».«温州市».«温州市轨道交通管理条例»

/- 原文
第九条　轨道交通建设规划由市人民政府确定的单位组织编制，并按照规定程序报批。
编制轨道交通建设规划应当根据轨道交通线网规划和其他相关规划、客流需求、城市发展需要等情况，合理选择轨道交通系统制式、敷设方式，科学确定建设规模、项目时序、资金筹措方案。
-/

/- 第一款。由市人民政府确定的单位组织编制，并按规定程序报批 -/
def planningProcedureMet (organizerDesignated submittedAsRequired : Bool) : Bool :=
  organizerDesignated && submittedAsRequired

theorem planningProcedureIff (organizerDesignated submittedAsRequired : Bool) :
    planningProcedureMet organizerDesignated submittedAsRequired = true ↔
      organizerDesignated = true ∧ submittedAsRequired = true := by
  cases organizerDesignated <;> cases submittedAsRequired <;> decide

example : planningProcedureMet true true = true := by decide
example : planningProcedureMet true false = false := by decide

/- 原文
第四十一条　轨道交通特别保护区内禁止进行建设活动，但是下列建设活动除外：
（一）交通、市政公用、水利、城市绿化、环卫、人防等公共工程的新建、改建、扩建及相关养护作业，其他已有建（构）筑物的原拆原建工程，以及应急抢修工程；
（二）轨道交通相关物业建设工程和连通工程；
（三）高架线路桥下空间保护性利用项目；
（四）轨道交通线路建设规划批复前已经取得规划许可的建设工程。
-/

/- 首句及第二至第四项。特别保护区内的轨道交通相关物业建设工程和连通工程、高架线路桥下空间保护性利用项目及规划批复前已获规划许可的建设工程属于该条列举的例外 -/
def selectedProtectionZoneException
    (inSpecialZone railProperty railConnection protectiveUse previouslyPermitted : Bool) : Bool :=
  inSpecialZone && (railProperty || railConnection || protectiveUse || previouslyPermitted)

theorem selectedProtectionZoneExceptionsIff
    (inSpecialZone railProperty railConnection protectiveUse previouslyPermitted : Bool) :
    selectedProtectionZoneException inSpecialZone railProperty railConnection
        protectiveUse previouslyPermitted = true ↔
      inSpecialZone = true ∧
        (railProperty = true ∨ railConnection = true ∨ protectiveUse = true ∨
          previouslyPermitted = true) := by
  cases inSpecialZone <;> cases railProperty <;> cases railConnection <;>
    cases protectiveUse <;> cases previouslyPermitted <;> decide

example : selectedProtectionZoneException true false false false true = true := by decide
example : selectedProtectionZoneException true false false false false = false := by decide

end LocalLaw.«浙江省».«温州市».«温州市轨道交通管理条例»
