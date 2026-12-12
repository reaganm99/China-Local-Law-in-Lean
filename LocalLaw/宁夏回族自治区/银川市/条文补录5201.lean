import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《银川市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02b100939be
原文节选
第十四条（节选）　采伐、更新，变更义务栽植的林木，改造义务建造的绿地，按照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_dee6175aa738_14 : Rule :=
  ⟨"采伐、更新，变更义务栽植的林木，改造义务建造的绿地，", "按照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_dee6175aa738_14 (e : Evidence) :
    review check_dee6175aa738_14 e = .conforms ↔ aligned check_dee6175aa738_14 e :=
  aligned_iff check_dee6175aa738_14 e
example : tests check_dee6175aa738_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第三十二条（节选）　市、县（市）区体育主管部门按照国家、自治区有关规定培训、管理、考核社会体育指导员。
两类引用要求核对
-/
def check_4e84499d2e10_32 : Rule :=
  ⟨"市、县（市）区体育主管部门", "按照国家、自治区有关规定", .national, (some .regional), "培训、管理、考核社会体育指导员"⟩
theorem rule_4e84499d2e10_32 (e : Evidence) :
    review check_4e84499d2e10_32 e = .conforms ↔ aligned check_4e84499d2e10_32 e :=
  aligned_iff check_4e84499d2e10_32 e
example : tests check_4e84499d2e10_32 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第十七条（节选）　传统村落保护发展规划的编制、审批和实施，按照国家、自治区有关规定执行。
两类引用要求核对
-/
def check_c0619fd4103b_17 : Rule :=
  ⟨"传统村落保护发展规划的编制、审批和实施，", "按照国家、自治区有关规定", .national, (some .regional), "执行"⟩
theorem rule_c0619fd4103b_17 (e : Evidence) :
    review check_c0619fd4103b_17 e = .conforms ↔ aligned check_c0619fd4103b_17 e :=
  aligned_iff check_c0619fd4103b_17 e
example : tests check_c0619fd4103b_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《银川市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc
原文节选
第十条（节选）　市、县（市、区）人民政府及其有关主管部门可以依法通过购买服务等方式，支持志愿服务运营管理，并按照国家有关规定向社会公开购买服务的项目目录、服务标准、资金预算等相关情况。
单类引用要求核对
-/
def check_ce6b0e3ee5d8_10 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关主管部门可以依法通过购买服务等方式，支持志愿服务运营管理，并", "按照国家有关规定", .national, none, "向社会公开购买服务的项目目录、服务标准、资金预算等相关情况"⟩
theorem rule_ce6b0e3ee5d8_10 (e : Evidence) :
    review check_ce6b0e3ee5d8_10 e = .conforms ↔ aligned check_ce6b0e3ee5d8_10 e :=
  aligned_iff check_ce6b0e3ee5d8_10 e
example : tests check_ce6b0e3ee5d8_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《银川市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc
原文节选
第二十一条（节选）　对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织，按照国家有关规定给予表彰、奖励。
单类引用要求核对
-/
def check_ce6b0e3ee5d8_21 : Rule :=
  ⟨"对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织，", "按照国家有关规定", .national, none, "给予表彰、奖励"⟩
theorem rule_ce6b0e3ee5d8_21 (e : Evidence) :
    review check_ce6b0e3ee5d8_21 e = .conforms ↔ aligned check_ce6b0e3ee5d8_21 e :=
  aligned_iff check_ce6b0e3ee5d8_21 e
example : tests check_ce6b0e3ee5d8_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第六十条（节选）　住宅物业、住宅小区内的非住宅物业或者与单幢住宅楼结构相连的非住宅物业的业主和建设单位，应当按照国家有关规定交纳专项维修资金。
单类引用要求核对
-/
def check_c722dd296872_60 : Rule :=
  ⟨"住宅物业、住宅小区内的非住宅物业或者与单幢住宅楼结构相连的非住宅物业的业主和建设单位，应当", "按照国家有关规定", .national, none, "交纳专项维修资金"⟩
theorem rule_c722dd296872_60 (e : Evidence) :
    review check_c722dd296872_60 e = .conforms ↔ aligned check_c722dd296872_60 e :=
  aligned_iff check_c722dd296872_60 e
example : tests check_c722dd296872_60 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
