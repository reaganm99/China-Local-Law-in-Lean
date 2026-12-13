import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第四十六条（节选）　公民、法人和其他组织应当增强防灾避险意识，提高自救互救能力，主动获取气象灾害预警信息，在气象灾害红色预警信号生效期间，合理安排出行计划，储备必要的生活用品，采取相应的自救互救措施，配合政府及有关部门做好应急处置和灾情调查工作。
明确要求的主语或事项与履行记录
-/
def check_dd3e8bf2a08b_46 : Rule :=
  ⟨"公民、法人和其他组织", .subject, "应当增强防灾避险意识，提高自救互救能力，主动获取气象灾害预警信息，在气象灾害红色预警信号生效期间，合理安排出行计划，储备必要的生活用品，采取相应的自救互救措施，配合政府及有关部门做好应急处置和灾情调查工作"⟩
theorem rule_dd3e8bf2a08b_46 (e : Evidence) :
    review check_dd3e8bf2a08b_46 e = .supports ↔ e.scope check_dd3e8bf2a08b_46.lead = .yes ∧
      e.subject check_dd3e8bf2a08b_46.lead = .yes ∧ frameMatches check_dd3e8bf2a08b_46 e = .yes ∧ e.excepted = .no ∧
      found check_dd3e8bf2a08b_46 e true = true ∧ found check_dd3e8bf2a08b_46 e false = false :=
  support_iff check_dd3e8bf2a08b_46 e
example : tests check_dd3e8bf2a08b_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《兰州市清真食品管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f86dc93908
原文节选
第六条（节选）　清真肉食品的畜禽屠宰应当符合食用清真食品的少数民族的饮食习俗。
明确要求的主语或事项与履行记录
-/
def check_b7995debe37b_6 : Rule :=
  ⟨"清真肉食品的畜禽屠宰", .subject, "应当符合食用清真食品的少数民族的饮食习俗"⟩
theorem rule_b7995debe37b_6 (e : Evidence) :
    review check_b7995debe37b_6 e = .supports ↔ e.scope check_b7995debe37b_6.lead = .yes ∧
      e.subject check_b7995debe37b_6.lead = .yes ∧ frameMatches check_b7995debe37b_6 e = .yes ∧ e.excepted = .no ∧
      found check_b7995debe37b_6 e true = true ∧ found check_b7995debe37b_6 e false = false :=
  support_iff check_b7995debe37b_6 e
example : tests check_b7995debe37b_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第三十二条（节选）　新闻媒体应当安排健康教育的栏目、节目和频道，经常发布健康公益广告，开展健康知识宣传与教育。
明确要求的主语或事项与履行记录
-/
def check_8633607682b5_32 : Rule :=
  ⟨"新闻媒体", .subject, "应当安排健康教育的栏目、节目和频道，经常发布健康公益广告，开展健康知识宣传与教育"⟩
theorem rule_8633607682b5_32 (e : Evidence) :
    review check_8633607682b5_32 e = .supports ↔ e.scope check_8633607682b5_32.lead = .yes ∧
      e.subject check_8633607682b5_32.lead = .yes ∧ frameMatches check_8633607682b5_32 e = .yes ∧ e.excepted = .no ∧
      found check_8633607682b5_32 e true = true ∧ found check_8633607682b5_32 e false = false :=
  support_iff check_8633607682b5_32 e
example : tests check_8633607682b5_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第十条（节选）　乡镇人民政府（街道办事处）应当创新基层治理方式，依法履行综合管理、统筹协调、行政执法和应急处置等职责，组织落实本辖区基层治理工作。
明确要求的主语或事项与履行记录
-/
def check_a6cc13ee45bf_10 : Rule :=
  ⟨"乡镇人民政府（街道办事处）", .subject, "应当创新基层治理方式，依法履行综合管理、统筹协调、行政执法和应急处置等职责，组织落实本辖区基层治理工作"⟩
theorem rule_a6cc13ee45bf_10 (e : Evidence) :
    review check_a6cc13ee45bf_10 e = .supports ↔ e.scope check_a6cc13ee45bf_10.lead = .yes ∧
      e.subject check_a6cc13ee45bf_10.lead = .yes ∧ frameMatches check_a6cc13ee45bf_10 e = .yes ∧ e.excepted = .no ∧
      found check_a6cc13ee45bf_10 e true = true ∧ found check_a6cc13ee45bf_10 e false = false :=
  support_iff check_a6cc13ee45bf_10 e
example : tests check_a6cc13ee45bf_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第十四条（节选）　依照法律、行政法规的规定，需经其他有关部门审批的，还应当依法办理有关审批手续。
明确要求的前件与履行记录
-/
def check_4f5ac9f18c67_14 : Rule :=
  ⟨"依照法律、行政法规的规定，需经其他有关部门审批的，还", .condition, "应当依法办理有关审批手续"⟩
theorem rule_4f5ac9f18c67_14 (e : Evidence) :
    review check_4f5ac9f18c67_14 e = .supports ↔ e.scope check_4f5ac9f18c67_14.lead = .yes ∧
      e.subject check_4f5ac9f18c67_14.lead = .yes ∧ frameMatches check_4f5ac9f18c67_14 e = .yes ∧ e.excepted = .no ∧
      found check_4f5ac9f18c67_14 e true = true ∧ found check_4f5ac9f18c67_14 e false = false :=
  support_iff check_4f5ac9f18c67_14 e
example : tests check_4f5ac9f18c67_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

end LocalLaw.Supplement
