import Std

/- 《日喀则市人民代表大会常务委员会执法检查办法》
日喀则市人民代表大会常务委员会 · 索引公布日 2025-05-30，施行日 2025-05-30
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
-/

namespace LocalLaw.«西藏自治区».«日喀则市».«日喀则市人民代表大会常务委员会执法检查办法»

/- 原文
第三条　执法检查对象主要是本行政区域内的法律、法规实施机关。
本行政区域内法律、法规实施机关，是指市人民政府、市监察委员会、市中级人民法院、市人民检察院以及承担政府职责范围内社会管理职能的部门或者机构。
-/

/- 执法检查的主要对象。以机关所在行政区域及其法定类型识别主要检查对象。 -/
inductive ImplementingBody where
  | cityGovernment
  | citySupervisoryCommission
  | cityIntermediateCourt
  | cityProcuratorate
  | governmentSocialManagementBody
  | other

def primaryInspectionTarget (withinArea : Bool) (body : ImplementingBody) : Bool :=
  withinArea && (match body with
    | .other => false
    | _ => true)

theorem local_procuratorate_is_primary_inspection_target :
    primaryInspectionTarget true .cityProcuratorate = true := rfl

example : primaryInspectionTarget true .cityIntermediateCourt = true := rfl
example : primaryInspectionTarget false .cityGovernment = false := rfl
example : primaryInspectionTarget true .other = false := rfl

end LocalLaw.«西藏自治区».«日喀则市».«日喀则市人民代表大会常务委员会执法检查办法»
