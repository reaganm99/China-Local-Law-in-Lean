import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第五十六条（节选）　在乡、村庄规划区内，未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的内容进行建设的，由乡镇人民政府或者区人民政府责令停止建设，
机关承办候选逐项核对
-/
def check_50564963874a_56 : Rule :=
  ⟨"在乡、村庄规划区内，未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的内容进行建设的，", "乡镇人民政府", "区人民政府", "责令停止建设"⟩
theorem rule_50564963874a_56 (e : Evidence) :
    review check_50564963874a_56 e = .found ↔ (e check_50564963874a_56).applicable = .yes ∧
      (documented check_50564963874a_56 e check_50564963874a_56.first ∨ documented check_50564963874a_56 e check_50564963874a_56.second) :=
  found_iff check_50564963874a_56 e
example : tests check_50564963874a_56 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文节选
第二十七条（节选）　殡仪服务人员向死亡者家属索取和收取财物的，由其所在单位或者上级主管部门给予行政处分。
机关承办候选逐项核对
-/
def check_4c6156388635_27 : Rule :=
  ⟨"殡仪服务人员向死亡者家属索取和收取财物的，", "其所在单位", "上级主管部门", "给予行政处分"⟩
theorem rule_4c6156388635_27 (e : Evidence) :
    review check_4c6156388635_27 e = .found ↔ (e check_4c6156388635_27).applicable = .yes ∧
      (documented check_4c6156388635_27 e check_4c6156388635_27.first ∨ documented check_4c6156388635_27 e check_4c6156388635_27.second) :=
  found_iff check_4c6156388635_27 e
example : tests check_4c6156388635_27 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
