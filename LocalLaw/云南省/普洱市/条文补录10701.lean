import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第十六条（节选）　起草地方性法规草案，应当就法规的调整范围、权利义务关系、涉及的主要问题和解决办法、同有关法律法规的衔接等方面进行调研、论证或者听证，听取市人大代表、相关部门、基层单位、行政相对人、有关专家及社会公众的意见。
主语或事项与履行记录
-/
def check_d7c735d0cee7_16 : Rule :=
  ⟨"起草地方性法规草案，", .subject, "应当就法规的调整范围、权利义务关系、涉及的主要问题和解决办法、同有关法律法规的衔接等方面进行调研、论证或者听证，听取市人大代表、相关部门、基层单位、行政相对人、有关专家及社会公众的意见"⟩
theorem rule_d7c735d0cee7_16 (e : Evidence) :
    review check_d7c735d0cee7_16 e = .supports ↔ e.scope check_d7c735d0cee7_16.lead = .yes ∧
      e.subject check_d7c735d0cee7_16.lead = .yes ∧ frameMatches check_d7c735d0cee7_16 e = .yes ∧ e.excepted = .no ∧
      found check_d7c735d0cee7_16 e true = true ∧ found check_d7c735d0cee7_16 e false = false :=
  support_iff check_d7c735d0cee7_16 e
example : tests check_d7c735d0cee7_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第四十六条（节选）　主任会议、市人民政府、市人民代表大会各专门委员会拟提出地方性法规案，应当分别经主任会议、市人民政府常务会议或者全体会议、市人民代表大会各专门委员会会议讨论通过。
主语或事项与履行记录
-/
def check_d7c735d0cee7_46 : Rule :=
  ⟨"主任会议、市人民政府、市人民代表大会各专门委员会拟提出地方性法规案，", .subject, "应当分别经主任会议、市人民政府常务会议或者全体会议、市人民代表大会各专门委员会会议讨论通过"⟩
theorem rule_d7c735d0cee7_46 (e : Evidence) :
    review check_d7c735d0cee7_46 e = .supports ↔ e.scope check_d7c735d0cee7_46.lead = .yes ∧
      e.subject check_d7c735d0cee7_46.lead = .yes ∧ frameMatches check_d7c735d0cee7_46 e = .yes ∧ e.excepted = .no ∧
      found check_d7c735d0cee7_46 e true = true ∧ found check_d7c735d0cee7_46 e false = false :=
  support_iff check_d7c735d0cee7_46 e
example : tests check_d7c735d0cee7_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第二十七条（节选）　市、县（区）人民政府或者有关部门应当利用报纸、广播、电视、网络等媒体，以及公共场所广告设施和公共交通工具广告媒介，宣传文明行为规范、文明礼仪，刊播公益广告，倡导文明理念，宣传褒扬文明行为和模范人物。
主语或事项与履行记录
-/
def check_0e8aec98c0c4_27 : Rule :=
  ⟨"市、县（区）人民政府或者有关部门", .subject, "应当利用报纸、广播、电视、网络等媒体，以及公共场所广告设施和公共交通工具广告媒介，宣传文明行为规范、文明礼仪，刊播公益广告，倡导文明理念，宣传褒扬文明行为和模范人物"⟩
theorem rule_0e8aec98c0c4_27 (e : Evidence) :
    review check_0e8aec98c0c4_27 e = .supports ↔ e.scope check_0e8aec98c0c4_27.lead = .yes ∧
      e.subject check_0e8aec98c0c4_27.lead = .yes ∧ frameMatches check_0e8aec98c0c4_27 e = .yes ∧ e.excepted = .no ∧
      found check_0e8aec98c0c4_27 e true = true ∧ found check_0e8aec98c0c4_27 e false = false :=
  support_iff check_0e8aec98c0c4_27 e
example : tests check_0e8aec98c0c4_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《普洱市茶马古道文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b07090ef031ee
原文节选
第五条（节选）　鼓励开展茶马古道文化遗产保护志愿服务活动，市、县（区）人民政府及其有关部门应当为志愿者开展志愿服务提供便利。
主语或事项与履行记录
-/
def check_a6f9c0e63912_5 : Rule :=
  ⟨"鼓励开展茶马古道文化遗产保护志愿服务活动，市、县（区）人民政府及其有关部门", .subject, "应当为志愿者开展志愿服务提供便利"⟩
theorem rule_a6f9c0e63912_5 (e : Evidence) :
    review check_a6f9c0e63912_5 e = .supports ↔ e.scope check_a6f9c0e63912_5.lead = .yes ∧
      e.subject check_a6f9c0e63912_5.lead = .yes ∧ frameMatches check_a6f9c0e63912_5 e = .yes ∧ e.excepted = .no ∧
      found check_a6f9c0e63912_5 e true = true ∧ found check_a6f9c0e63912_5 e false = false :=
  support_iff check_a6f9c0e63912_5 e
example : tests check_a6f9c0e63912_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
