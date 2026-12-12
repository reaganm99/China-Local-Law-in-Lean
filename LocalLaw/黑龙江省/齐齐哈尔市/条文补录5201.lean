import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《齐齐哈尔市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85c3f9b81e40
原文节选
第七条（节选）　按照国家规定应当形成档案的机关、团体、企业事业单位和其他组织，应当建立档案工作责任制，依法健全档案管理制度。
单类引用要求核对
-/
def check_a537dee8cf8f_7 : Rule :=
  ⟨"", "按照国家规定", .national, none, "应当形成档案的机关、团体、企业事业单位和其他组织，应当建立档案工作责任制，依法健全档案管理制度"⟩
theorem rule_a537dee8cf8f_7 (e : Evidence) :
    review check_a537dee8cf8f_7 e = .conforms ↔ aligned check_a537dee8cf8f_7 e :=
  aligned_iff check_a537dee8cf8f_7 e
example : tests check_a537dee8cf8f_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
原文节选
第八条（节选）　梅里斯达斡尔族区国家机关应依照法律有关规定设立并开展工作。
单类引用要求核对
-/
def check_9ebc8a4e6165_8 : Rule :=
  ⟨"梅里斯达斡尔族区国家机关应", "依照法律有关规定", .laws, none, "设立并开展工作"⟩
theorem rule_9ebc8a4e6165_8 (e : Evidence) :
    review check_9ebc8a4e6165_8 e = .conforms ↔ aligned check_9ebc8a4e6165_8 e :=
  aligned_iff check_9ebc8a4e6165_8 e
example : tests check_9ebc8a4e6165_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
原文节选
第十七条（节选）　梅里斯达斡尔族区国家机关依照法律规定，管理和保护其境内的自然资源。
单类引用要求核对
-/
def check_9ebc8a4e6165_17 : Rule :=
  ⟨"梅里斯达斡尔族区国家机关", "依照法律规定", .laws, none, "管理和保护其境内的自然资源"⟩
theorem rule_9ebc8a4e6165_17 (e : Evidence) :
    review check_9ebc8a4e6165_17 e = .conforms ↔ aligned check_9ebc8a4e6165_17 e :=
  aligned_iff check_9ebc8a4e6165_17 e
example : tests check_9ebc8a4e6165_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文节选
第二十五条（节选）　殡仪服务机构未明码标价的、超标准、超范围收费以及擅自立项、擅自定价的，由物价部门按照国家有关规定依法予以处罚。
单类引用要求核对
-/
def check_4c6156388635_25 : Rule :=
  ⟨"殡仪服务机构未明码标价的、超标准、超范围收费以及擅自立项、擅自定价的，由物价部门", "按照国家有关规定", .national, none, "依法予以处罚"⟩
theorem rule_4c6156388635_25 (e : Evidence) :
    review check_4c6156388635_25 e = .conforms ↔ aligned check_4c6156388635_25 e :=
  aligned_iff check_4c6156388635_25 e
example : tests check_4c6156388635_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
