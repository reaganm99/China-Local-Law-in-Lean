import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第十八条（节选）　破损山体修复治理竣工验收后，由所在区人民政府或者相关权属单位负责已修复山体的管护。
机关承办候选逐项核对
-/
def check_3672ba66ac04_18 : Rule :=
  ⟨"破损山体修复治理竣工验收后，", "所在区人民政府", "相关权属单位", "负责已修复山体的管护"⟩
theorem rule_3672ba66ac04_18 (e : Evidence) :
    review check_3672ba66ac04_18 e = .found ↔ (e check_3672ba66ac04_18).applicable = .yes ∧
      (documented check_3672ba66ac04_18 e check_3672ba66ac04_18.first ∨ documented check_3672ba66ac04_18 e check_3672ba66ac04_18.second) :=
  found_iff check_3672ba66ac04_18 e
example : tests check_3672ba66ac04_18 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第二十七条（节选）　不具备专业化物业管理条件的，由街道办事处或乡（镇）人民政府组织社区居委会、原房屋管理单位及业主委员会共同组建物业服务站（所），
机关承办候选逐项核对
-/
def check_aebbb4524b01_27 : Rule :=
  ⟨"不具备专业化物业管理条件的，", "街道办事处", "乡（镇）人民政府", "组织社区居委会、原房屋管理单位及业主委员会共同组建物业服务站（所）"⟩
theorem rule_aebbb4524b01_27 (e : Evidence) :
    review check_aebbb4524b01_27 e = .found ↔ (e check_aebbb4524b01_27).applicable = .yes ∧
      (documented check_aebbb4524b01_27 e check_aebbb4524b01_27.first ∨ documented check_aebbb4524b01_27 e check_aebbb4524b01_27.second) :=
  found_iff check_aebbb4524b01_27 e
example : tests check_aebbb4524b01_27 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
