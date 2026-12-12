import Std

/- 《杭州市燃气管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2021-12-03，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市燃气管理条例»

/- 原文
第十三条　燃气经营者应当按照国家、省、市燃气服务标准和燃气规范向燃气用户提供服务，建立健全用户服务制度，规范服务行为，并遵守下列规定：
（一）建立健全燃气质量检测制度，确保供应的管道燃气的质量、压力和瓶装燃气的充装重量符合规定的标准；
（二）在经营场所公示业务流程、服务项目、服务时间和服务受理内容，向社会公开服务受理以及报修电话;
（三）规范价格公示制度，方便燃气用户查询，不得强制燃气用户以预缴预存燃气费用的方式购买燃气；
（四）对燃气用户申请用气、增加用气量、暂停用气、终止用气等事项，优化办理流程，简化材料，缩短承诺办理时限;
（五）为用户安装的燃气计量表具及其附属配件依法需要检定的，应当经授权检定机构检定合格，并采用智慧、安全、便民的产品；
（六）向燃气用户宣传安全用气基本知识，提供安全用气技术指导；
（七）建立健全燃气用户服务档案；销售瓶装燃气的，还应当向燃气用户提供供气使用凭证；
（八）对燃气用户提出的通过技术改造达到安全用气条件的需求提供指导服务；
（九）在确保信息安全的基础上，推广运用互联网技术，为燃气用户提供便利。
-/

/- 第七项用户服务档案和凭证。经营者应建立健全用户服务档案，销售瓶装燃气的还应提供供气使用凭证 -/
def gasServiceDocumentation (keepsRecords sellsBottledGas givesReceipt : Bool) : Bool :=
  keepsRecords && (!sellsBottledGas || givesReceipt)

theorem recordsAloneInsufficientForBottledGas :
    gasServiceDocumentation true true false = false := by decide

example : gasServiceDocumentation true true true = true := by decide
example : gasServiceDocumentation false false true = false := by decide
example : gasServiceDocumentation true false false = true := by decide

/- 原文
第十八条　管道燃气经营者对其供气范围内的市政燃气设施、建筑区划内业主专有部分以外的管道燃气设施，承担运行、维护、抢修和更新改造的责任。
燃气气瓶由所有权人负责维护、更新、检验和管理；除燃气气瓶以外的气瓶调压装置、连接管、燃气燃烧器具等部分由燃气用户负责维护、更新和管理。
-/

/- 第一款管道燃气经营者的设施责任范围。在其供气范围内，经营者承担市政燃气设施和建筑区划内业主专有部分以外的管道燃气设施的运行、维护、抢修和更新改造责任 -/
inductive GasFacilityClass where
  | municipal
  | buildingAreaOutsideExclusivePart
  | other

def pipelineOperatorResponsible (inSupplyArea : Bool) (facility : GasFacilityClass) : Bool :=
  inSupplyArea && (match facility with
    | .municipal | .buildingAreaOutsideExclusivePart => true
    | .other => false)

theorem operatorScopeRequiredForFacilityResponsibility (facility : GasFacilityClass) :
    pipelineOperatorResponsible false facility = false := by
  rfl

example : pipelineOperatorResponsible true .buildingAreaOutsideExclusivePart = true := by decide
example : pipelineOperatorResponsible true .other = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市燃气管理条例»
