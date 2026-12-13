import Std

/- 《辽宁省测绘地理信息条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2020-09-27，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省测绘地理信息条例»

/- 原文
第四条　省、市、县人民政府自然资源主管部门（以下统称自然资源主管部门），负责本行政区域内测绘地理信息工作的统一监督管理。
发展改革、财政、民政、生态环境、住房城乡建设、交通运输、水利、保密等有关部门，按照各自职责，负责本部门有关的测绘地理信息工作。
-/

/- 自然资源主管部门统一监督管理。省、市、县人民政府自然资源主管部门负责本行政区域内的统一监督管理 -/
inductive LocalLevel where
  | province | city | county

def unifiedOversight (_level : LocalLevel) (naturalResources inJurisdiction : Bool) :
    Bool := naturalResources && inJurisdiction

theorem outsideJurisdictionExcludesUnifiedOversight (level : LocalLevel)
    (naturalResources : Bool) : unifiedOversight level naturalResources false = false := by
  simp [unifiedOversight]

example : unifiedOversight .city true true = true := rfl
example : unifiedOversight .county false true = false := rfl

/- 原文
第十三条　市、县自然资源主管部门在本行政区域内负责组织实施以下基础测绘项目：
（一）加密全省统一的大地控制网和高程控制网及其复测，建立、复测经批准的相对独立的平面坐标系统；
（二）组织实施基础航空摄影，统筹获取和分发基础地理信息的遥感影像资料；
（三）测制和更新1:2000至1:500国家基本比例尺地图、影像图和数字化产品；
（四）建立、维护和更新基础地理信息数据库和系统；
（五）组织编制公益性地图；
（六）省、市人民政府确定的其他基础测绘项目。
-/

/- 第五项公益性地图编制。市、县自然资源主管部门在本行政区域内负责组织编制公益性地图 -/
def publicInterestMapDuty (level : LocalLevel)
    (naturalResources inJurisdiction publicInterestMap : Bool) : Bool :=
  match level with
  | .province => false
  | .city | .county => naturalResources && inJurisdiction && publicInterestMap

theorem provinceOutsideArticleThirteen (naturalResources inJurisdiction publicInterestMap : Bool) :
    publicInterestMapDuty .province naturalResources inJurisdiction publicInterestMap = false := rfl

example : publicInterestMapDuty .city true true true = true := rfl
example : publicInterestMapDuty .county true false true = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省测绘地理信息条例»
