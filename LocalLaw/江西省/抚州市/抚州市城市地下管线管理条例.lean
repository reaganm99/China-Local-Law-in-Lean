import Std

/- 《抚州市城市地下管线管理条例》
抚州市人民代表大会常务委员会 · 索引公布日 2024-06-14，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
-/

namespace LocalLaw.«江西省».«抚州市».«抚州市城市地下管线管理条例»

/- 原文
第十一条　地下管线工程施工前，除依法免予施工许可的外，建设单位应当依法申请办理施工许可证；与主体工程同步建设的地下管线工程，应当依法与主体工程一并办理施工许可证。
地下管线工程施工需要临时占用或者挖掘城市道路的，建设单位应当依法申请办理城市道路临时占用、挖掘审批手续。新建、改建、扩建的城市道路交付使用后五年内，大修的城市道路竣工后三年内，不得挖掘；因特殊情况需要挖掘的，应当经市、县（区）人民政府批准。
地下管线发生故障需要挖掘道路紧急抢修的，可以先行破路抢修，并同时通知城市管理部门和公安机关交通管理部门，在二十四小时内按照规定补办批准手续。
地下管线工程施工可能影响交通安全、环境保护、文物保护、绿化、消防、军事、人民防空、测量标志、航道、河道、城市地表及地下水系、公路等设施的，应当征求相关管理部门意见或者依法办理审批手续。
-/

/- 第一款施工许可申请。地下管线工程除依法免予施工许可外应在施工前申请许可，与主体工程同步建设的应一并办理 -/
inductive PermitApplication where
  | exempt
  | separate
  | joint
  deriving DecidableEq

def applicationBeforeConstruction (lawfullyExempt simultaneous : Bool) : PermitApplication :=
  if lawfullyExempt then .exempt else if simultaneous then .joint else .separate

theorem lawfulExemptionRemovesApplication (simultaneous : Bool) :
    applicationBeforeConstruction true simultaneous = .exempt := by
  rfl

example : applicationBeforeConstruction false true = .joint := by decide
example : applicationBeforeConstruction false false ≠ .joint := by decide

/- 原文
第二十二条　地下管线权属单位应当负责所属地下管线的运行安全，履行下列责任：
（一）按照有关标准和要求设置安全技术防范设施，定期评估地下管线运行状态，严格执行安全技术规程；
（二）建立地下管线监测预警机制，重点监测监控输送有毒有害、易燃易爆等物质以及其他可能产生危险情形的地下管线及其所涉区域；
（三）建立地下管线隐患排查制度，定期排查、及时整治消除安全隐患；
（四）建立地下管线巡护制度，开展日常巡查和定期维护并做好记录，及时修复破损管线、更换老化管线、补充缺失管线，保持地下管线完好、安全；
（五）制定地下管线应急预案和现场处置方案，配备应急物资，定期开展应急演练；
（六）建立地下管线信息档案制度，配合做好地下管线普查工作；
（七）法律、法规规定的其他责任。
-/

/- 第六项信息档案与普查。权属单位应就所属地下管线建立信息档案制度并配合地下管线普查 -/
def meetsRecordAndSurveyDuty (recordsEstablished surveyCooperation : Bool) : Bool :=
  recordsEstablished && surveyCooperation

theorem archivingStillRequiresSurveyCooperation (surveyCooperation : Bool) :
    meetsRecordAndSurveyDuty true surveyCooperation = surveyCooperation := by
  rfl

example : meetsRecordAndSurveyDuty true true = true := by decide
example : meetsRecordAndSurveyDuty true false = false := by decide

end LocalLaw.«江西省».«抚州市».«抚州市城市地下管线管理条例»
