import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第三十三条（节选）　常务委员会组成人员在常务委员会会议上，对各方面工作提出的建议、批评和意见，由常务委员会办公室交有关机关和组织研究办理，有关机关和组织应及时将办理情况报告常务委员会。
单字义务词与主语或事项与履行记录
-/
def check_1e6d29cf4ee6_33 : Rule :=
  ⟨"常务委员会组成人员在常务委员会会议上，对各方面工作提出的建议、批评和意见，由常务委员会办公室交有关机关和组织研究办理，有关机关和组织", .subject, "应及时将办理情况报告常务委员会"⟩
theorem rule_1e6d29cf4ee6_33 (e : Evidence) :
    review check_1e6d29cf4ee6_33 e = .supports ↔ e.scope check_1e6d29cf4ee6_33.lead = .yes ∧
      e.subject check_1e6d29cf4ee6_33.lead = .yes ∧ frameMatches check_1e6d29cf4ee6_33 e = .yes ∧ e.excepted = .no ∧
      found check_1e6d29cf4ee6_33 e true = true ∧ found check_1e6d29cf4ee6_33 e false = false :=
  support_iff check_1e6d29cf4ee6_33 e
example : tests check_1e6d29cf4ee6_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第四十三条（节选）　选出的市人民检察院检察长，须报经自治区人民检察院检察长提请自治区人民代表大会常务委员会批准。
单字义务词与主语或事项与履行记录
-/
def check_c55ad1cb84af_43 : Rule :=
  ⟨"选出的市人民检察院检察长，", .subject, "须报经自治区人民检察院检察长提请自治区人民代表大会常务委员会批准"⟩
theorem rule_c55ad1cb84af_43 (e : Evidence) :
    review check_c55ad1cb84af_43 e = .supports ↔ e.scope check_c55ad1cb84af_43.lead = .yes ∧
      e.subject check_c55ad1cb84af_43.lead = .yes ∧ frameMatches check_c55ad1cb84af_43 e = .yes ∧ e.excepted = .no ∧
      found check_c55ad1cb84af_43 e true = true ∧ found check_c55ad1cb84af_43 e false = false :=
  support_iff check_c55ad1cb84af_43 e
example : tests check_c55ad1cb84af_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第二条（节选）　本市城市规划区内从事供热专项规划、设计、建设、经营、管理的单位、个人和热用户，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_56ef24c27cfe_2 : Rule :=
  ⟨"本市城市规划区内从事供热专项规划、设计、建设、经营、管理的单位、个人和热用户，均", .subject, "应遵守本条例"⟩
theorem rule_56ef24c27cfe_2 (e : Evidence) :
    review check_56ef24c27cfe_2 e = .supports ↔ e.scope check_56ef24c27cfe_2.lead = .yes ∧
      e.subject check_56ef24c27cfe_2.lead = .yes ∧ frameMatches check_56ef24c27cfe_2 e = .yes ∧ e.excepted = .no ∧
      found check_56ef24c27cfe_2 e true = true ∧ found check_56ef24c27cfe_2 e false = false :=
  support_iff check_56ef24c27cfe_2 e
example : tests check_56ef24c27cfe_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
