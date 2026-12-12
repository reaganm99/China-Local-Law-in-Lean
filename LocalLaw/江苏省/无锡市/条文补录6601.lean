import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第三十三条（节选）　自用排水设施由产权单位或者使用单位负责运行维护。
机关承办候选逐项核对
-/
def check_949201351e5f_33 : Rule :=
  ⟨"自用排水设施", "产权单位", "使用单位", "负责运行维护"⟩
theorem rule_949201351e5f_33 (e : Evidence) :
    review check_949201351e5f_33 e = .found ↔ (e check_949201351e5f_33).applicable = .yes ∧
      (documented check_949201351e5f_33 e check_949201351e5f_33.first ∨ documented check_949201351e5f_33 e check_949201351e5f_33.second) :=
  found_iff check_949201351e5f_33 e
example : tests check_949201351e5f_33 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第五十一条（节选）　有关单位及其工作人员在文明行为促进工作中不作为、弄虚作假、滥用职权、徇私舞弊的，由监察机关或者其所在单位依法处理；
机关承办候选逐项核对
-/
def check_f8e4ccbfedfb_51 : Rule :=
  ⟨"有关单位及其工作人员在文明行为促进工作中不作为、弄虚作假、滥用职权、徇私舞弊的，", "监察机关", "其所在单位", "依法处理"⟩
theorem rule_f8e4ccbfedfb_51 (e : Evidence) :
    review check_f8e4ccbfedfb_51 e = .found ↔ (e check_f8e4ccbfedfb_51).applicable = .yes ∧
      (documented check_f8e4ccbfedfb_51 e check_f8e4ccbfedfb_51.first ∨ documented check_f8e4ccbfedfb_51 e check_f8e4ccbfedfb_51.second) :=
  found_iff check_f8e4ccbfedfb_51 e
example : tests check_f8e4ccbfedfb_51 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
