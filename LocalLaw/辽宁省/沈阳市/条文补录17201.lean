import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第四十条（节选）　在依法设立的开发区、新区和其他有条件的区域实施区域评估制度，由市人民政府按照国家有关规定统一组织对一定区域内压覆重要矿产资源、环境影响评价、水土保持、地质灾害危险性、文物考古、节能评价、雷击风险、地震安全性评价等事项实行评估，不再对区域内的市场主体单独提出评估要求，评估结果应当向社会公布。
明确要求的主语或事项与履行记录
-/
def check_1374f146715e_40 : Rule :=
  ⟨"在依法设立的开发区、新区和其他有条件的区域实施区域评估制度，由市人民政府按照国家有关规定统一组织对一定区域内压覆重要矿产资源、环境影响评价、水土保持、地质灾害危险性、文物考古、节能评价、雷击风险、地震安全性评价等事项实行评估，不再对区域内的市场主体单独提出评估要求，评估结果", .subject, "应当向社会公布"⟩
theorem rule_1374f146715e_40 (e : Evidence) :
    review check_1374f146715e_40 e = .supports ↔ e.scope check_1374f146715e_40.lead = .yes ∧
      e.subject check_1374f146715e_40.lead = .yes ∧ frameMatches check_1374f146715e_40 e = .yes ∧ e.excepted = .no ∧
      found check_1374f146715e_40 e true = true ∧ found check_1374f146715e_40 e false = false :=
  support_iff check_1374f146715e_40 e
example : tests check_1374f146715e_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edb0da2d6f
原文节选
第十七条（节选）　教育督导结果应当作为考核、奖惩被督导单位和奖惩、任免其主要负责人的重要依据之一。
明确要求的主语或事项与履行记录
-/
def check_93e1e9685eff_17 : Rule :=
  ⟨"教育督导结果", .subject, "应当作为考核、奖惩被督导单位和奖惩、任免其主要负责人的重要依据之一"⟩
theorem rule_93e1e9685eff_17 (e : Evidence) :
    review check_93e1e9685eff_17 e = .supports ↔ e.scope check_93e1e9685eff_17.lead = .yes ∧
      e.subject check_93e1e9685eff_17.lead = .yes ∧ frameMatches check_93e1e9685eff_17 e = .yes ∧ e.excepted = .no ∧
      found check_93e1e9685eff_17 e true = true ∧ found check_93e1e9685eff_17 e false = false :=
  support_iff check_93e1e9685eff_17 e
example : tests check_93e1e9685eff_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第五十五条（节选）　市和区、县（市）人民政府农业农村主管部门和其他有关主管部门应当推广优质、高效化肥和低毒低残留农药，控制化肥和农药的过量使用，防止其对水体造成污染。
明确要求的主语或事项与履行记录
-/
def check_f52b376657da_55 : Rule :=
  ⟨"市和区、县（市）人民政府农业农村主管部门和其他有关主管部门", .subject, "应当推广优质、高效化肥和低毒低残留农药，控制化肥和农药的过量使用，防止其对水体造成污染"⟩
theorem rule_f52b376657da_55 (e : Evidence) :
    review check_f52b376657da_55 e = .supports ↔ e.scope check_f52b376657da_55.lead = .yes ∧
      e.subject check_f52b376657da_55.lead = .yes ∧ frameMatches check_f52b376657da_55 e = .yes ∧ e.excepted = .no ∧
      found check_f52b376657da_55 e true = true ∧ found check_f52b376657da_55 e false = false :=
  support_iff check_f52b376657da_55 e
example : tests check_f52b376657da_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第二十二条（节选）　从事接触职业病危害作业的新录用劳动者和从事有特殊健康要求作业的劳动者，包括转岗到该作业岗位的劳动者，在上岗前，用人单位应当委托依法取得相应资质的医疗卫生机构根据劳动者从事的工种和工作岗位，确定特定的健康检查项目，进行职业健康检查。
明确要求的办理场合与履行记录
-/
def check_2510e7210ace_22 : Rule :=
  ⟨"从事接触职业病危害作业的新录用劳动者和从事有特殊健康要求作业的劳动者，包括转岗到该作业岗位的劳动者，在上岗前，用人单位", .event, "应当委托依法取得相应资质的医疗卫生机构根据劳动者从事的工种和工作岗位，确定特定的健康检查项目，进行职业健康检查"⟩
theorem rule_2510e7210ace_22 (e : Evidence) :
    review check_2510e7210ace_22 e = .supports ↔ e.scope check_2510e7210ace_22.lead = .yes ∧
      e.subject check_2510e7210ace_22.lead = .yes ∧ frameMatches check_2510e7210ace_22 e = .yes ∧ e.excepted = .no ∧
      found check_2510e7210ace_22 e true = true ∧ found check_2510e7210ace_22 e false = false :=
  support_iff check_2510e7210ace_22 e
example : tests check_2510e7210ace_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《沈阳市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69e68a875745
原文节选
第三条（节选）　院前医疗急救是公益性事业，是公共卫生事业的重要组成部分，应当坚持政府举办、社会参与，科学规划、持续发展，属地管理、分级负责，资源共享、安全高效的原则。
明确要求的主语或事项与履行记录
-/
def check_12142d42b192_3 : Rule :=
  ⟨"院前医疗急救是公益性事业，是公共卫生事业的重要组成部分，", .subject, "应当坚持政府举办、社会参与，科学规划、持续发展，属地管理、分级负责，资源共享、安全高效的原则"⟩
theorem rule_12142d42b192_3 (e : Evidence) :
    review check_12142d42b192_3 e = .supports ↔ e.scope check_12142d42b192_3.lead = .yes ∧
      e.subject check_12142d42b192_3.lead = .yes ∧ frameMatches check_12142d42b192_3 e = .yes ∧ e.excepted = .no ∧
      found check_12142d42b192_3 e true = true ∧ found check_12142d42b192_3 e false = false :=
  support_iff check_12142d42b192_3 e
example : tests check_12142d42b192_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
