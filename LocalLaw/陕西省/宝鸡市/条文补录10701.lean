import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第七十条（节选）　市人民政府规章应当经政府常务会议或者全体会议决定。
主语或事项与履行记录
-/
def check_b74a5cc24ea3_70 : Rule :=
  ⟨"市人民政府规章", .subject, "应当经政府常务会议或者全体会议决定"⟩
theorem rule_b74a5cc24ea3_70 (e : Evidence) :
    review check_b74a5cc24ea3_70 e = .supports ↔ e.scope check_b74a5cc24ea3_70.lead = .yes ∧
      e.subject check_b74a5cc24ea3_70.lead = .yes ∧ frameMatches check_b74a5cc24ea3_70 e = .yes ∧ e.excepted = .no ∧
      found check_b74a5cc24ea3_70 e true = true ∧ found check_b74a5cc24ea3_70 e false = false :=
  support_iff check_b74a5cc24ea3_70 e
example : tests check_b74a5cc24ea3_70 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第十七条（节选）　新建、扩建、改建城市道路应当同步规划建设地下管线、道路景观及公用设施，并在开工前向社会公告。
主语或事项与履行记录
-/
def check_17caea9dfeb5_17 : Rule :=
  ⟨"新建、扩建、改建城市道路", .subject, "应当同步规划建设地下管线、道路景观及公用设施，并在开工前向社会公告"⟩
theorem rule_17caea9dfeb5_17 (e : Evidence) :
    review check_17caea9dfeb5_17 e = .supports ↔ e.scope check_17caea9dfeb5_17.lead = .yes ∧
      e.subject check_17caea9dfeb5_17.lead = .yes ∧ frameMatches check_17caea9dfeb5_17 e = .yes ∧ e.excepted = .no ∧
      found check_17caea9dfeb5_17 e true = true ∧ found check_17caea9dfeb5_17 e false = false :=
  support_iff check_17caea9dfeb5_17 e
example : tests check_17caea9dfeb5_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第二十五条（节选）　户外广告设施与标识使用的文字、商标、图案应当准确规范，内容合法健康，造型图案美观清晰，色彩、风格与环境协调，灯光画面亮度适宜。
主语或事项与履行记录
-/
def check_17caea9dfeb5_25 : Rule :=
  ⟨"户外广告设施与标识使用的文字、商标、图案", .subject, "应当准确规范，内容合法健康，造型图案美观清晰，色彩、风格与环境协调，灯光画面亮度适宜"⟩
theorem rule_17caea9dfeb5_25 (e : Evidence) :
    review check_17caea9dfeb5_25 e = .supports ↔ e.scope check_17caea9dfeb5_25.lead = .yes ∧
      e.subject check_17caea9dfeb5_25.lead = .yes ∧ frameMatches check_17caea9dfeb5_25 e = .yes ∧ e.excepted = .no ∧
      found check_17caea9dfeb5_25 e true = true ∧ found check_17caea9dfeb5_25 e false = false :=
  support_iff check_17caea9dfeb5_25 e
example : tests check_17caea9dfeb5_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
