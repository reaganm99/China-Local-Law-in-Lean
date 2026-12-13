import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第四十五条（节选）　市、县（区）人民政府应当设立并公布优化营商环境服务热线，及时受理、转办、督办投诉举报。
主语或事项与履行记录
-/
def check_0a599f01b7f1_45 : Rule :=
  ⟨"市、县（区）人民政府", .subject, "应当设立并公布优化营商环境服务热线，及时受理、转办、督办投诉举报"⟩
theorem rule_0a599f01b7f1_45 (e : Evidence) :
    review check_0a599f01b7f1_45 e = .supports ↔ e.scope check_0a599f01b7f1_45.lead = .yes ∧
      e.subject check_0a599f01b7f1_45.lead = .yes ∧ frameMatches check_0a599f01b7f1_45 e = .yes ∧ e.excepted = .no ∧
      found check_0a599f01b7f1_45 e true = true ∧ found check_0a599f01b7f1_45 e false = false :=
  support_iff check_0a599f01b7f1_45 e
example : tests check_0a599f01b7f1_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第六条（节选）　制定地方性法规应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
主语或事项与履行记录
-/
def check_fa0e2ee84748_6 : Rule :=
  ⟨"制定地方性法规", .subject, "应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_fa0e2ee84748_6 (e : Evidence) :
    review check_fa0e2ee84748_6 e = .supports ↔ e.scope check_fa0e2ee84748_6.lead = .yes ∧
      e.subject check_fa0e2ee84748_6.lead = .yes ∧ frameMatches check_fa0e2ee84748_6 e = .yes ∧ e.excepted = .no ∧
      found check_fa0e2ee84748_6 e true = true ∧ found check_fa0e2ee84748_6 e false = false :=
  support_iff check_fa0e2ee84748_6 e
example : tests check_fa0e2ee84748_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第十五条（节选）　起草地方性法规草案，应当深入调查研究，广泛听取意见，总结实践经验，科学论证评估，符合国家和省立法技术规范，提高地方性法规草案质量。
主语或事项与履行记录
-/
def check_fa0e2ee84748_15 : Rule :=
  ⟨"起草地方性法规草案，", .subject, "应当深入调查研究，广泛听取意见，总结实践经验，科学论证评估，符合国家和省立法技术规范，提高地方性法规草案质量"⟩
theorem rule_fa0e2ee84748_15 (e : Evidence) :
    review check_fa0e2ee84748_15 e = .supports ↔ e.scope check_fa0e2ee84748_15.lead = .yes ∧
      e.subject check_fa0e2ee84748_15.lead = .yes ∧ frameMatches check_fa0e2ee84748_15 e = .yes ∧ e.excepted = .no ∧
      found check_fa0e2ee84748_15 e true = true ∧ found check_fa0e2ee84748_15 e false = false :=
  support_iff check_fa0e2ee84748_15 e
example : tests check_fa0e2ee84748_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文节选
第九条（节选）　新建、改建、扩建城市道路、桥梁、隧道和新区建设，应当推广建设地下综合管廊，探索建立经营性管线有偿使用城市地下空间机制。
主语或事项与履行记录
-/
def check_8097b877f607_9 : Rule :=
  ⟨"新建、改建、扩建城市道路、桥梁、隧道和新区建设，", .subject, "应当推广建设地下综合管廊，探索建立经营性管线有偿使用城市地下空间机制"⟩
theorem rule_8097b877f607_9 (e : Evidence) :
    review check_8097b877f607_9 e = .supports ↔ e.scope check_8097b877f607_9.lead = .yes ∧
      e.subject check_8097b877f607_9.lead = .yes ∧ frameMatches check_8097b877f607_9 e = .yes ∧ e.excepted = .no ∧
      found check_8097b877f607_9 e true = true ∧ found check_8097b877f607_9 e false = false :=
  support_iff check_8097b877f607_9 e
example : tests check_8097b877f607_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第十三条（节选）　报送审批菏泽市城市总体规划、县城总体规划、镇总体规划、乡规划和村庄规划，应当将本级人民代表大会常务委员会审议意见、镇（乡）人民代表大会审议意见、村民会议或者村民代表会议讨论意见和根据审议意见、讨论意见修改规划的情况一并报送。
主语或事项与履行记录
-/
def check_9565b474d907_13 : Rule :=
  ⟨"报送审批菏泽市城市总体规划、县城总体规划、镇总体规划、乡规划和村庄规划，", .subject, "应当将本级人民代表大会常务委员会审议意见、镇（乡）人民代表大会审议意见、村民会议或者村民代表会议讨论意见和根据审议意见、讨论意见修改规划的情况一并报送"⟩
theorem rule_9565b474d907_13 (e : Evidence) :
    review check_9565b474d907_13 e = .supports ↔ e.scope check_9565b474d907_13.lead = .yes ∧
      e.subject check_9565b474d907_13.lead = .yes ∧ frameMatches check_9565b474d907_13 e = .yes ∧ e.excepted = .no ∧
      found check_9565b474d907_13 e true = true ∧ found check_9565b474d907_13 e false = false :=
  support_iff check_9565b474d907_13 e
example : tests check_9565b474d907_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第十五条（节选）　工程建设项目的附属绿化工程应当与主体工程同步规划、设计、施工。
主语或事项与履行记录
-/
def check_599dd72c644a_15 : Rule :=
  ⟨"工程建设项目的附属绿化工程", .subject, "应当与主体工程同步规划、设计、施工"⟩
theorem rule_599dd72c644a_15 (e : Evidence) :
    review check_599dd72c644a_15 e = .supports ↔ e.scope check_599dd72c644a_15.lead = .yes ∧
      e.subject check_599dd72c644a_15.lead = .yes ∧ frameMatches check_599dd72c644a_15 e = .yes ∧ e.excepted = .no ∧
      found check_599dd72c644a_15 e true = true ∧ found check_599dd72c644a_15 e false = false :=
  support_iff check_599dd72c644a_15 e
example : tests check_599dd72c644a_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
