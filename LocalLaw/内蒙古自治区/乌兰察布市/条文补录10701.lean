import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第二十八条（节选）　拟列入常务委员会会议议程的地方性法规案，应当在常务委员会会议举行的一个月前提出。
主语或事项与履行记录
-/
def check_0250b44c6cf1_28 : Rule :=
  ⟨"拟列入常务委员会会议议程的地方性法规案，", .subject, "应当在常务委员会会议举行的一个月前提出"⟩
theorem rule_0250b44c6cf1_28 (e : Evidence) :
    review check_0250b44c6cf1_28 e = .supports ↔ e.scope check_0250b44c6cf1_28.lead = .yes ∧
      e.subject check_0250b44c6cf1_28.lead = .yes ∧ frameMatches check_0250b44c6cf1_28 e = .yes ∧ e.excepted = .no ∧
      found check_0250b44c6cf1_28 e true = true ∧ found check_0250b44c6cf1_28 e false = false :=
  support_iff check_0250b44c6cf1_28 e
example : tests check_0250b44c6cf1_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第十五条（节选）　建设工程项目附属园林绿化工程，应当与建设项目主体工程同步设计、按期施工、同时验收。
主语或事项与履行记录
-/
def check_3b4c1bf9b062_15 : Rule :=
  ⟨"建设工程项目附属园林绿化工程，", .subject, "应当与建设项目主体工程同步设计、按期施工、同时验收"⟩
theorem rule_3b4c1bf9b062_15 (e : Evidence) :
    review check_3b4c1bf9b062_15 e = .supports ↔ e.scope check_3b4c1bf9b062_15.lead = .yes ∧
      e.subject check_3b4c1bf9b062_15.lead = .yes ∧ frameMatches check_3b4c1bf9b062_15 e = .yes ∧ e.excepted = .no ∧
      found check_3b4c1bf9b062_15 e true = true ∧ found check_3b4c1bf9b062_15 e false = false :=
  support_iff check_3b4c1bf9b062_15 e
example : tests check_3b4c1bf9b062_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第十八条（节选）　园林绿化应当选用与当地气候条件相适应的耐旱树木花草，优先使用再生水和雨洪水，推广采用节水灌溉方式。
主语或事项与履行记录
-/
def check_3b4c1bf9b062_18 : Rule :=
  ⟨"园林绿化", .subject, "应当选用与当地气候条件相适应的耐旱树木花草，优先使用再生水和雨洪水，推广采用节水灌溉方式"⟩
theorem rule_3b4c1bf9b062_18 (e : Evidence) :
    review check_3b4c1bf9b062_18 e = .supports ↔ e.scope check_3b4c1bf9b062_18.lead = .yes ∧
      e.subject check_3b4c1bf9b062_18.lead = .yes ∧ frameMatches check_3b4c1bf9b062_18 e = .yes ∧ e.excepted = .no ∧
      found check_3b4c1bf9b062_18 e true = true ∧ found check_3b4c1bf9b062_18 e false = false :=
  support_iff check_3b4c1bf9b062_18 e
example : tests check_3b4c1bf9b062_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文节选
第三条（节选）　生活垃圾分类管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，遵循政府推动，社会协同、全民参与，统筹规划、分步实施，因地制宜、简便易行的原则，实现生活垃圾减量化、资源化、无害化。
主语或事项与履行记录
-/
def check_233a3a071395_3 : Rule :=
  ⟨"生活垃圾分类管理工作", .subject, "应当坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，遵循政府推动，社会协同、全民参与，统筹规划、分步实施，因地制宜、简便易行的原则，实现生活垃圾减量化、资源化、无害化"⟩
theorem rule_233a3a071395_3 (e : Evidence) :
    review check_233a3a071395_3 e = .supports ↔ e.scope check_233a3a071395_3.lead = .yes ∧
      e.subject check_233a3a071395_3.lead = .yes ∧ frameMatches check_233a3a071395_3 e = .yes ∧ e.excepted = .no ∧
      found check_233a3a071395_3 e true = true ∧ found check_233a3a071395_3 e false = false :=
  support_iff check_233a3a071395_3 e
example : tests check_233a3a071395_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
