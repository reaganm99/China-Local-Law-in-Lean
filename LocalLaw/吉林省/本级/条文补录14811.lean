import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第十条（节选）　县级以上人民政府对组织开展全民健身活动成绩显著的单位和个人，应当给予表彰、奖励。
主语或事项与履行记录
-/
def check_1924b68527be_10 : Rule :=
  ⟨"县级以上人民政府对组织开展全民健身活动成绩显著的单位和个人，", .subject, "应当给予表彰、奖励"⟩
theorem rule_1924b68527be_10 (e : Evidence) :
    review check_1924b68527be_10 e = .supports ↔ e.scope check_1924b68527be_10.lead = .yes ∧
      e.subject check_1924b68527be_10.lead = .yes ∧ frameMatches check_1924b68527be_10 e = .yes ∧ e.excepted = .no ∧
      found check_1924b68527be_10 e true = true ∧ found check_1924b68527be_10 e false = false :=
  support_iff check_1924b68527be_10 e
example : tests check_1924b68527be_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第四十七条（节选）　聚居的人口特别少的少数民族，至少应当选出一名代表参加当地的人民代表大会。
主语或事项与履行记录
-/
def check_b609e7393bec_47 : Rule :=
  ⟨"聚居的人口特别少的少数民族，至少", .subject, "应当选出一名代表参加当地的人民代表大会"⟩
theorem rule_b609e7393bec_47 (e : Evidence) :
    review check_b609e7393bec_47 e = .supports ↔ e.scope check_b609e7393bec_47.lead = .yes ∧
      e.subject check_b609e7393bec_47.lead = .yes ∧ frameMatches check_b609e7393bec_47 e = .yes ∧ e.excepted = .no ∧
      found check_b609e7393bec_47 e true = true ∧ found check_b609e7393bec_47 e false = false :=
  support_iff check_b609e7393bec_47 e
example : tests check_b609e7393bec_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第四十四条（节选）　公众意见较大或者可能对大气环境有重大影响的建设项目，应当组织听证会，听取利害关系人和社会公众的意见，听证结果作为审批环境影响评价文件的重要依据。
主语或事项与履行记录
-/
def check_0ca52f429a69_44 : Rule :=
  ⟨"公众意见较大或者可能对大气环境有重大影响的建设项目，", .subject, "应当组织听证会，听取利害关系人和社会公众的意见，听证结果作为审批环境影响评价文件的重要依据"⟩
theorem rule_0ca52f429a69_44 (e : Evidence) :
    review check_0ca52f429a69_44 e = .supports ↔ e.scope check_0ca52f429a69_44.lead = .yes ∧
      e.subject check_0ca52f429a69_44.lead = .yes ∧ frameMatches check_0ca52f429a69_44 e = .yes ∧ e.excepted = .no ∧
      found check_0ca52f429a69_44 e true = true ∧ found check_0ca52f429a69_44 e false = false :=
  support_iff check_0ca52f429a69_44 e
example : tests check_0ca52f429a69_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
