import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第三十二条（节选）　常务委员会通过的地方性法规和决议、决定，应分别交自治区人民政府、监察委员会、高级人民法院、人民检察院等国家机关组织实施。
单字义务词与主语或事项与履行记录
-/
def check_3f6593e7d9cb_32 : Rule :=
  ⟨"常务委员会通过的地方性法规和决议、决定，", .subject, "应分别交自治区人民政府、监察委员会、高级人民法院、人民检察院等国家机关组织实施"⟩
theorem rule_3f6593e7d9cb_32 (e : Evidence) :
    review check_3f6593e7d9cb_32 e = .supports ↔ e.scope check_3f6593e7d9cb_32.lead = .yes ∧
      e.subject check_3f6593e7d9cb_32.lead = .yes ∧ frameMatches check_3f6593e7d9cb_32 e = .yes ∧ e.excepted = .no ∧
      found check_3f6593e7d9cb_32 e true = true ∧ found check_3f6593e7d9cb_32 e false = false :=
  support_iff check_3f6593e7d9cb_32 e
example : tests check_3f6593e7d9cb_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第四十四条（节选）　选出的自治区人民检察院检察长，须报经最高人民检察院检察长提请全国人民代表大会常务委员会批准。
单字义务词与主语或事项与履行记录
-/
def check_f3c0ede61e6b_44 : Rule :=
  ⟨"选出的自治区人民检察院检察长，", .subject, "须报经最高人民检察院检察长提请全国人民代表大会常务委员会批准"⟩
theorem rule_f3c0ede61e6b_44 (e : Evidence) :
    review check_f3c0ede61e6b_44 e = .supports ↔ e.scope check_f3c0ede61e6b_44.lead = .yes ∧
      e.subject check_f3c0ede61e6b_44.lead = .yes ∧ frameMatches check_f3c0ede61e6b_44 e = .yes ∧ e.excepted = .no ∧
      found check_f3c0ede61e6b_44 e true = true ∧ found check_f3c0ede61e6b_44 e false = false :=
  support_iff check_f3c0ede61e6b_44 e
example : tests check_f3c0ede61e6b_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第二十三条（节选）　旗县级和苏木乡级人民代表大会代表同时进行换届选举时，选区应分别划分。
单字义务词与办理场合与履行记录
-/
def check_7af522fa468a_23 : Rule :=
  ⟨"旗县级和苏木乡级人民代表大会代表同时进行换届选举时，选区", .event, "应分别划分"⟩
theorem rule_7af522fa468a_23 (e : Evidence) :
    review check_7af522fa468a_23 e = .supports ↔ e.scope check_7af522fa468a_23.lead = .yes ∧
      e.subject check_7af522fa468a_23.lead = .yes ∧ frameMatches check_7af522fa468a_23 e = .yes ∧ e.excepted = .no ∧
      found check_7af522fa468a_23 e true = true ∧ found check_7af522fa468a_23 e false = false :=
  support_iff check_7af522fa468a_23 e
example : tests check_7af522fa468a_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第五十二条（节选）　常务委员会举行会议的情况或者重大活动，应通过代表小组向代表通报，接受代表监督。
单字义务词与主语或事项与履行记录
-/
def check_af4a7468d5b3_52 : Rule :=
  ⟨"常务委员会举行会议的情况或者重大活动，", .subject, "应通过代表小组向代表通报，接受代表监督"⟩
theorem rule_af4a7468d5b3_52 (e : Evidence) :
    review check_af4a7468d5b3_52 e = .supports ↔ e.scope check_af4a7468d5b3_52.lead = .yes ∧
      e.subject check_af4a7468d5b3_52.lead = .yes ∧ frameMatches check_af4a7468d5b3_52 e = .yes ∧ e.excepted = .no ∧
      found check_af4a7468d5b3_52 e true = true ∧ found check_af4a7468d5b3_52 e false = false :=
  support_iff check_af4a7468d5b3_52 e
example : tests check_af4a7468d5b3_52 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第五十四条（节选）　常务委员会组成人员在进行视察和调查研究时，应听取所在地的本级人民代表大会代表的意见和要求。
单字义务词与办理场合与履行记录
-/
def check_af4a7468d5b3_54 : Rule :=
  ⟨"常务委员会组成人员在进行视察和调查研究时，", .event, "应听取所在地的本级人民代表大会代表的意见和要求"⟩
theorem rule_af4a7468d5b3_54 (e : Evidence) :
    review check_af4a7468d5b3_54 e = .supports ↔ e.scope check_af4a7468d5b3_54.lead = .yes ∧
      e.subject check_af4a7468d5b3_54.lead = .yes ∧ frameMatches check_af4a7468d5b3_54 e = .yes ∧ e.excepted = .no ∧
      found check_af4a7468d5b3_54 e true = true ∧ found check_af4a7468d5b3_54 e false = false :=
  support_iff check_af4a7468d5b3_54 e
example : tests check_af4a7468d5b3_54 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第四十三条（节选）　人民检察院检察长的辞职，须报经上一级人民检察院检察长提请该级人民代表大会常务委员会批准。
单字义务词与主语或事项与履行记录
-/
def check_b0bcb7d13d80_43 : Rule :=
  ⟨"人民检察院检察长的辞职，", .subject, "须报经上一级人民检察院检察长提请该级人民代表大会常务委员会批准"⟩
theorem rule_b0bcb7d13d80_43 (e : Evidence) :
    review check_b0bcb7d13d80_43 e = .supports ↔ e.scope check_b0bcb7d13d80_43.lead = .yes ∧
      e.subject check_b0bcb7d13d80_43.lead = .yes ∧ frameMatches check_b0bcb7d13d80_43 e = .yes ∧ e.excepted = .no ∧
      found check_b0bcb7d13d80_43 e true = true ∧ found check_b0bcb7d13d80_43 e false = false :=
  support_iff check_b0bcb7d13d80_43 e
example : tests check_b0bcb7d13d80_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
