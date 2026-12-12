import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《包头市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5cf4c14ce
原文节选
第十九条（节选）　国家机关、企业事业单位及其工作人员在继续教育管理工作中，不履行职责或者徇私舞弊、弄虚作假的，由其所在单位或者上级主管部门责令改正；
机关承办候选逐项核对
-/
def check_5b2e5c24f544_19 : Rule :=
  ⟨"国家机关、企业事业单位及其工作人员在继续教育管理工作中，不履行职责或者徇私舞弊、弄虚作假的，", "其所在单位", "上级主管部门", "责令改正"⟩
theorem rule_5b2e5c24f544_19 (e : Evidence) :
    review check_5b2e5c24f544_19 e = .found ↔ (e check_5b2e5c24f544_19).applicable = .yes ∧
      (documented check_5b2e5c24f544_19 e check_5b2e5c24f544_19.first ∨ documented check_5b2e5c24f544_19 e check_5b2e5c24f544_19.second) :=
  found_iff check_5b2e5c24f544_19 e
example : tests check_5b2e5c24f544_19 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第五十六条（节选）　市人民代表大会常务委员会组成人员、市人民代表大会专门委员会成员的代表职务被原选举单位罢免的，其市人民代表大会常务委员会组成人员、市人民代表大会专门委员会成员的职务相应撤销，由主席团或者市人民代表大会常务委员会予以公告。
机关承办候选逐项核对
-/
def check_d46332588422_56 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员、市人民代表大会专门委员会成员的代表职务被原选举单位罢免的，其市人民代表大会常务委员会组成人员、市人民代表大会专门委员会成员的职务相应撤销，", "主席团", "市人民代表大会常务委员会", "予以公告"⟩
theorem rule_d46332588422_56 (e : Evidence) :
    review check_d46332588422_56 e = .found ↔ (e check_d46332588422_56).applicable = .yes ∧
      (documented check_d46332588422_56 e check_d46332588422_56.first ∨ documented check_d46332588422_56 e check_d46332588422_56.second) :=
  found_iff check_d46332588422_56 e
example : tests check_d46332588422_56 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
