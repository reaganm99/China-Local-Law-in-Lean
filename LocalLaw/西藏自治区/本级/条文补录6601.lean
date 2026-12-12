import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第四十六条（节选）　自治区人民代表大会常务委员会组成人员、专门委员会组成人员的自治区人民代表大会代表职务被原选举单位罢免的，其自治区人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应撤销，由自治区人民代表大会主席团或者自治区人民代表大会常务委员会予以公告。
机关承办候选逐项核对
-/
def check_e0f536742ce6_46 : Rule :=
  ⟨"自治区人民代表大会常务委员会组成人员、专门委员会组成人员的自治区人民代表大会代表职务被原选举单位罢免的，其自治区人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应撤销，", "自治区人民代表大会主席团", "自治区人民代表大会常务委员会", "予以公告"⟩
theorem rule_e0f536742ce6_46 (e : Evidence) :
    review check_e0f536742ce6_46 e = .found ↔ (e check_e0f536742ce6_46).applicable = .yes ∧
      (documented check_e0f536742ce6_46 e check_e0f536742ce6_46.first ∨ documented check_e0f536742ce6_46 e check_e0f536742ce6_46.second) :=
  found_iff check_e0f536742ce6_46 e
example : tests check_e0f536742ce6_46 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文节选
第九条（节选）　具体名额由所在地的人民政府或它的派出机关根据居民委员会的规模大小、工作任务和经济状况确定。
机关承办候选逐项核对
-/
def check_67c994c5df06_9 : Rule :=
  ⟨"具体名额", "所在地的人民政府", "它的派出机关", "根据居民委员会的规模大小、工作任务和经济状况确定"⟩
theorem rule_67c994c5df06_9 (e : Evidence) :
    review check_67c994c5df06_9 e = .found ↔ (e check_67c994c5df06_9).applicable = .yes ∧
      (documented check_67c994c5df06_9 e check_67c994c5df06_9.first ∨ documented check_67c994c5df06_9 e check_67c994c5df06_9.second) :=
  found_iff check_67c994c5df06_9 e
example : tests check_67c994c5df06_9 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文节选
第二十七条（节选）　村务监督委员会成员实行误工补贴，补贴标准由村民会议或者村民代表会议决定，
会议承办候选逐项核对
-/
def check_d25459ebc595_27 : Rule :=
  ⟨"村务监督委员会成员实行误工补贴，补贴标准", "村民会议", "村民代表会议", "决定"⟩
theorem rule_d25459ebc595_27 (e : Evidence) :
    review check_d25459ebc595_27 e = .found ↔ (e check_d25459ebc595_27).applicable = .yes ∧
      (documented check_d25459ebc595_27 e check_d25459ebc595_27.first ∨ documented check_d25459ebc595_27 e check_d25459ebc595_27.second) :=
  found_iff check_d25459ebc595_27 e
example : tests check_d25459ebc595_27 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第三十七条（节选）　本办法规定的行政处罚，由县级以上人民政府渔业行政主管部门或者其所属的渔政监督管理机构作出。
机关承办候选逐项核对
-/
def check_aa2f8c3a4e9c_37 : Rule :=
  ⟨"本办法规定的行政处罚，", "县级以上人民政府渔业行政主管部门", "其所属的渔政监督管理机构", "作出"⟩
theorem rule_aa2f8c3a4e9c_37 (e : Evidence) :
    review check_aa2f8c3a4e9c_37 e = .found ↔ (e check_aa2f8c3a4e9c_37).applicable = .yes ∧
      (documented check_aa2f8c3a4e9c_37 e check_aa2f8c3a4e9c_37.first ∨ documented check_aa2f8c3a4e9c_37 e check_aa2f8c3a4e9c_37.second) :=
  found_iff check_aa2f8c3a4e9c_37 e
example : tests check_aa2f8c3a4e9c_37 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第三十七条（节选）　统计执法人员由自治区人民政府统计机构或者政府法制部门统一培训，
机关承办候选逐项核对
-/
def check_e43192586c54_37 : Rule :=
  ⟨"统计执法人员", "自治区人民政府统计机构", "政府法制部门", "统一培训"⟩
theorem rule_e43192586c54_37 (e : Evidence) :
    review check_e43192586c54_37 e = .found ↔ (e check_e43192586c54_37).applicable = .yes ∧
      (documented check_e43192586c54_37 e check_e43192586c54_37.first ∨ documented check_e43192586c54_37 e check_e43192586c54_37.second) :=
  found_iff check_e43192586c54_37 e
example : tests check_e43192586c54_37 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
