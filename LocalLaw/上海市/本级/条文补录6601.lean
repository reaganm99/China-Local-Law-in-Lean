import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第四十三条（节选）　违反本条例第二十条第二款规定，知道或者应当知道属于本条例规定禁止生产、销售的产品而为其提供运输、保管、仓储等便利条件的，由质量技术监督部门或者工商行政管理部门按照各自职责范围予以没收违法所得，
机关承办候选逐项核对
-/
def check_2515c7d45b79_43 : Rule :=
  ⟨"违反本条例第二十条第二款规定，知道或者应当知道属于本条例规定禁止生产、销售的产品而为其提供运输、保管、仓储等便利条件的，", "质量技术监督部门", "工商行政管理部门", "按照各自职责范围予以没收违法所得"⟩
theorem rule_2515c7d45b79_43 (e : Evidence) :
    review check_2515c7d45b79_43 e = .found ↔ (e check_2515c7d45b79_43).applicable = .yes ∧
      (documented check_2515c7d45b79_43 e check_2515c7d45b79_43.first ∨ documented check_2515c7d45b79_43 e check_2515c7d45b79_43.second) :=
  found_iff check_2515c7d45b79_43 e
example : tests check_2515c7d45b79_43 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第五十八条（节选）　市人民代表大会常务委员会组成人员、专门委员会成员的市人民代表大会代表职务被原选举单位罢免的，其市人民代表大会常务委员会组成人员、专门委员会成员的职务相应撤销，由主席团或者市人民代表大会常务委员会予以公告。
机关承办候选逐项核对
-/
def check_7de648ef3620_58 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员、专门委员会成员的市人民代表大会代表职务被原选举单位罢免的，其市人民代表大会常务委员会组成人员、专门委员会成员的职务相应撤销，", "主席团", "市人民代表大会常务委员会", "予以公告"⟩
theorem rule_7de648ef3620_58 (e : Evidence) :
    review check_7de648ef3620_58 e = .found ↔ (e check_7de648ef3620_58).applicable = .yes ∧
      (documented check_7de648ef3620_58 e check_7de648ef3620_58.first ∨ documented check_7de648ef3620_58 e check_7de648ef3620_58.second) :=
  found_iff check_7de648ef3620_58 e
example : tests check_7de648ef3620_58 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第二十六条（节选）　代表资格有效的代表，由本级人民代表大会常务委员会或者乡镇人民代表大会主席团予以公告，
机关承办候选逐项核对
-/
def check_a0cea540447a_26 : Rule :=
  ⟨"代表资格有效的代表，", "本级人民代表大会常务委员会", "乡镇人民代表大会主席团", "予以公告"⟩
theorem rule_a0cea540447a_26 (e : Evidence) :
    review check_a0cea540447a_26 e = .found ↔ (e check_a0cea540447a_26).applicable = .yes ∧
      (documented check_a0cea540447a_26 e check_a0cea540447a_26.first ∨ documented check_a0cea540447a_26 e check_a0cea540447a_26.second) :=
  found_iff check_a0cea540447a_26 e
example : tests check_a0cea540447a_26 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
