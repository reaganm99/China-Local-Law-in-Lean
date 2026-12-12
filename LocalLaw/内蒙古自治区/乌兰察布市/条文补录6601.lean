import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第十三条（节选）　立法规划和立法计划在执行中需要调整的，由有关机关或者部门提出报告，
机关承办候选逐项核对
-/
def check_0250b44c6cf1_13 : Rule :=
  ⟨"立法规划和立法计划在执行中需要调整的，", "有关机关", "部门", "提出报告"⟩
theorem rule_0250b44c6cf1_13 (e : Evidence) :
    review check_0250b44c6cf1_13 e = .found ↔ (e check_0250b44c6cf1_13).applicable = .yes ∧
      (documented check_0250b44c6cf1_13 e check_0250b44c6cf1_13.first ∨ documented check_0250b44c6cf1_13 e check_0250b44c6cf1_13.second) :=
  found_iff check_0250b44c6cf1_13 e
example : tests check_0250b44c6cf1_13 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《乌兰察布市岱海黄旗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
原文节选
第三十六条（节选）　在两湖流域禁牧区放牧的，由所在苏木乡镇人民政府或者街道办事处责令改正，
机关承办候选逐项核对
-/
def check_2eef9ef52d6b_36 : Rule :=
  ⟨"在两湖流域禁牧区放牧的，", "所在苏木乡镇人民政府", "街道办事处", "责令改正"⟩
theorem rule_2eef9ef52d6b_36 (e : Evidence) :
    review check_2eef9ef52d6b_36 e = .found ↔ (e check_2eef9ef52d6b_36).applicable = .yes ∧
      (documented check_2eef9ef52d6b_36 e check_2eef9ef52d6b_36.first ∨ documented check_2eef9ef52d6b_36 e check_2eef9ef52d6b_36.second) :=
  found_iff check_2eef9ef52d6b_36 e
example : tests check_2eef9ef52d6b_36 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
