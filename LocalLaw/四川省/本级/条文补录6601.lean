import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第三十九条（节选）　县级和乡级人民代表大会代表的选举日，在一个县级行政区域内，由县级人民代表大会常务委员会或者选举委员会统一确定。
机关承办候选逐项核对
-/
def check_9dd5f7b353fc_39 : Rule :=
  ⟨"县级和乡级人民代表大会代表的选举日，在一个县级行政区域内，", "县级人民代表大会常务委员会", "选举委员会", "统一确定"⟩
theorem rule_9dd5f7b353fc_39 (e : Evidence) :
    review check_9dd5f7b353fc_39 e = .found ↔ (e check_9dd5f7b353fc_39).applicable = .yes ∧
      (documented check_9dd5f7b353fc_39 e check_9dd5f7b353fc_39.first ∨ documented check_9dd5f7b353fc_39 e check_9dd5f7b353fc_39.second) :=
  found_iff check_9dd5f7b353fc_39 e
example : tests check_9dd5f7b353fc_39 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第五十条（节选）　当选代表名单由选举委员会或者人民代表大会主席团予以公布。
机关承办候选逐项核对
-/
def check_9dd5f7b353fc_50 : Rule :=
  ⟨"当选代表名单", "选举委员会", "人民代表大会主席团", "予以公布"⟩
theorem rule_9dd5f7b353fc_50 (e : Evidence) :
    review check_9dd5f7b353fc_50 e = .found ↔ (e check_9dd5f7b353fc_50).applicable = .yes ∧
      (documented check_9dd5f7b353fc_50 e check_9dd5f7b353fc_50.first ∨ documented check_9dd5f7b353fc_50 e check_9dd5f7b353fc_50.second) :=
  found_iff check_9dd5f7b353fc_50 e
example : tests check_9dd5f7b353fc_50 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第四十八条（节选）　执法检查方案由有关专门委员会或者常务委员会有关工作机构拟定，
机关承办候选逐项核对
-/
def check_c8f68368cb0a_48 : Rule :=
  ⟨"执法检查方案", "有关专门委员会", "常务委员会有关工作机构", "拟定"⟩
theorem rule_c8f68368cb0a_48 (e : Evidence) :
    review check_c8f68368cb0a_48 e = .found ↔ (e check_c8f68368cb0a_48).applicable = .yes ∧
      (documented check_c8f68368cb0a_48 e check_c8f68368cb0a_48.first ∨ documented check_c8f68368cb0a_48 e check_c8f68368cb0a_48.second) :=
  found_iff check_c8f68368cb0a_48 e
example : tests check_c8f68368cb0a_48 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第二十九条（节选）　违反本实施办法第四条第二款规定的，或者行政机关不履行文物保护和管理职责的，由当地人民政府或者上级人民政府责令改正。
机关承办候选逐项核对
-/
def check_3c5f79f45f1b_29 : Rule :=
  ⟨"违反本实施办法第四条第二款规定的，或者行政机关不履行文物保护和管理职责的，", "当地人民政府", "上级人民政府", "责令改正"⟩
theorem rule_3c5f79f45f1b_29 (e : Evidence) :
    review check_3c5f79f45f1b_29 e = .found ↔ (e check_3c5f79f45f1b_29).applicable = .yes ∧
      (documented check_3c5f79f45f1b_29 e check_3c5f79f45f1b_29.first ∨ documented check_3c5f79f45f1b_29 e check_3c5f79f45f1b_29.second) :=
  found_iff check_3c5f79f45f1b_29 e
example : tests check_3c5f79f45f1b_29 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第四十五条（节选）　本办法规定的行政处罚，由县级以上水行政主管部门或流域管理机构依照职权决定。
机关承办候选逐项核对
-/
def check_86573cdf3649_45 : Rule :=
  ⟨"本办法规定的行政处罚，", "县级以上水行政主管部门", "流域管理机构", "依照职权决定"⟩
theorem rule_86573cdf3649_45 (e : Evidence) :
    review check_86573cdf3649_45 e = .found ↔ (e check_86573cdf3649_45).applicable = .yes ∧
      (documented check_86573cdf3649_45 e check_86573cdf3649_45.first ∨ documented check_86573cdf3649_45 e check_86573cdf3649_45.second) :=
  found_iff check_86573cdf3649_45 e
example : tests check_86573cdf3649_45 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第五十条（节选）　省人民代表大会常务委员会组成人员和专门委员会组成人员的省人民代表大会代表职务被原选举单位罢免的，其常务委员会组成人员或者专门委员会组成人员的职务相应撤销，由主席团或者省人民代表大会常务委员会予以公告。
机关承办候选逐项核对
-/
def check_9e9f764b8b56_50 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员和专门委员会组成人员的省人民代表大会代表职务被原选举单位罢免的，其常务委员会组成人员或者专门委员会组成人员的职务相应撤销，", "主席团", "省人民代表大会常务委员会", "予以公告"⟩
theorem rule_9e9f764b8b56_50 (e : Evidence) :
    review check_9e9f764b8b56_50 e = .found ↔ (e check_9e9f764b8b56_50).applicable = .yes ∧
      (documented check_9e9f764b8b56_50 e check_9e9f764b8b56_50.first ∨ documented check_9e9f764b8b56_50 e check_9e9f764b8b56_50.second) :=
  found_iff check_9e9f764b8b56_50 e
example : tests check_9e9f764b8b56_50 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第四十五条（节选）　违反本条例规定进行居民委员会选举的，居民有权向街道办事处举报，也可以向县级人民代表大会常务委员会、县级人民政府及其有关部门举报，由街道办事处或者县级人民政府负责调查并依法处理。
机关承办候选逐项核对
-/
def check_460ad363fe79_45 : Rule :=
  ⟨"违反本条例规定进行居民委员会选举的，居民有权向街道办事处举报，也可以向县级人民代表大会常务委员会、县级人民政府及其有关部门举报，", "街道办事处", "县级人民政府", "负责调查并依法处理"⟩
theorem rule_460ad363fe79_45 (e : Evidence) :
    review check_460ad363fe79_45 e = .found ↔ (e check_460ad363fe79_45).applicable = .yes ∧
      (documented check_460ad363fe79_45 e check_460ad363fe79_45.first ∨ documented check_460ad363fe79_45 e check_460ad363fe79_45.second) :=
  found_iff check_460ad363fe79_45 e
example : tests check_460ad363fe79_45 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《四川省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e4f8660b
原文节选
第十一条（节选）　村民民主理财小组成员由村民会议或者村民代表会议确定职数，
会议承办候选逐项核对
-/
def check_818dbe345820_11 : Rule :=
  ⟨"村民民主理财小组成员", "村民会议", "村民代表会议", "确定职数"⟩
theorem rule_818dbe345820_11 (e : Evidence) :
    review check_818dbe345820_11 e = .found ↔ (e check_818dbe345820_11).applicable = .yes ∧
      (documented check_818dbe345820_11 e check_818dbe345820_11.first ∨ documented check_818dbe345820_11 e check_818dbe345820_11.second) :=
  found_iff check_818dbe345820_11 e
example : tests check_818dbe345820_11 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第四十八条（节选）　气象灾害防御重点单位未履行气象灾害防御职责的，由县级以上地方各级气象主管机构或者有关部门责令改正；
机关承办候选逐项核对
-/
def check_4be96bf117c6_48 : Rule :=
  ⟨"气象灾害防御重点单位未履行气象灾害防御职责的，", "县级以上地方各级气象主管机构", "有关部门", "责令改正"⟩
theorem rule_4be96bf117c6_48 (e : Evidence) :
    review check_4be96bf117c6_48 e = .found ↔ (e check_4be96bf117c6_48).applicable = .yes ∧
      (documented check_4be96bf117c6_48 e check_4be96bf117c6_48.first ∨ documented check_4be96bf117c6_48 e check_4be96bf117c6_48.second) :=
  found_iff check_4be96bf117c6_48 e
example : tests check_4be96bf117c6_48 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第三十五条（节选）　环境保护行政主管部门、自然保护区行政主管部门、自然保护区管理机构的管理人员滥用职权、玩忽职守、徇私舞弊，由其所在单位或者上级机关依法给予处理。
机关承办候选逐项核对
-/
def check_b90efb018fd0_35 : Rule :=
  ⟨"环境保护行政主管部门、自然保护区行政主管部门、自然保护区管理机构的管理人员滥用职权、玩忽职守、徇私舞弊，", "其所在单位", "上级机关", "依法给予处理"⟩
theorem rule_b90efb018fd0_35 (e : Evidence) :
    review check_b90efb018fd0_35 e = .found ↔ (e check_b90efb018fd0_35).applicable = .yes ∧
      (documented check_b90efb018fd0_35 e check_b90efb018fd0_35.first ∨ documented check_b90efb018fd0_35 e check_b90efb018fd0_35.second) :=
  found_iff check_b90efb018fd0_35 e
example : tests check_b90efb018fd0_35 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
