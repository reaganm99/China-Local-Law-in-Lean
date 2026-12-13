import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第十八条（节选）　新建建筑配套的供热设施，应当与主体工程同时设计、同时施工、同时验收。
主语或事项与履行记录
-/
def check_8899824e13c3_18 : Rule :=
  ⟨"新建建筑配套的供热设施，", .subject, "应当与主体工程同时设计、同时施工、同时验收"⟩
theorem rule_8899824e13c3_18 (e : Evidence) :
    review check_8899824e13c3_18 e = .supports ↔ e.scope check_8899824e13c3_18.lead = .yes ∧
      e.subject check_8899824e13c3_18.lead = .yes ∧ frameMatches check_8899824e13c3_18 e = .yes ∧ e.excepted = .no ∧
      found check_8899824e13c3_18 e true = true ∧ found check_8899824e13c3_18 e false = false :=
  support_iff check_8899824e13c3_18 e
example : tests check_8899824e13c3_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文节选
第十五条（节选）　城市绿化应当选用适合本市自然条件、符合本市地域特色、经济合理的植物种类。
主语或事项与履行记录
-/
def check_d5bbabc1c327_15 : Rule :=
  ⟨"城市绿化", .subject, "应当选用适合本市自然条件、符合本市地域特色、经济合理的植物种类"⟩
theorem rule_d5bbabc1c327_15 (e : Evidence) :
    review check_d5bbabc1c327_15 e = .supports ↔ e.scope check_d5bbabc1c327_15.lead = .yes ∧
      e.subject check_d5bbabc1c327_15.lead = .yes ∧ frameMatches check_d5bbabc1c327_15 e = .yes ∧ e.excepted = .no ∧
      found check_d5bbabc1c327_15 e true = true ∧ found check_d5bbabc1c327_15 e false = false :=
  support_iff check_d5bbabc1c327_15 e
example : tests check_d5bbabc1c327_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽源市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882825815b0fbe
原文节选
第十八条（节选）　使用室外公共体育设施进行体育健身活动，应当了解和掌握体育器材的使用方法，正确使用体育器材，结合自身年龄和身体体征，合理选用适合自身特征的体育器材进行体育健身活动。
主语或事项与履行记录
-/
def check_bb748823ec89_18 : Rule :=
  ⟨"使用室外公共体育设施进行体育健身活动，", .subject, "应当了解和掌握体育器材的使用方法，正确使用体育器材，结合自身年龄和身体体征，合理选用适合自身特征的体育器材进行体育健身活动"⟩
theorem rule_bb748823ec89_18 (e : Evidence) :
    review check_bb748823ec89_18 e = .supports ↔ e.scope check_bb748823ec89_18.lead = .yes ∧
      e.subject check_bb748823ec89_18.lead = .yes ∧ frameMatches check_bb748823ec89_18 e = .yes ∧ e.excepted = .no ∧
      found check_bb748823ec89_18 e true = true ∧ found check_bb748823ec89_18 e false = false :=
  support_iff check_bb748823ec89_18 e
example : tests check_bb748823ec89_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
