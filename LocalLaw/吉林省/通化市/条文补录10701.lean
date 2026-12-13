import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第五十六条（节选）　代表在市人民代表大会各种会议上的发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_cad2e06e1f75_56 : Rule :=
  ⟨"代表在市人民代表大会各种会议上的发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_cad2e06e1f75_56 (e : Evidence) :
    review check_cad2e06e1f75_56 e = .supports ↔ e.scope check_cad2e06e1f75_56.lead = .yes ∧
      e.subject check_cad2e06e1f75_56.lead = .yes ∧ frameMatches check_cad2e06e1f75_56 e = .yes ∧ e.excepted = .no ∧
      found check_cad2e06e1f75_56 e true = true ∧ found check_cad2e06e1f75_56 e false = false :=
  support_iff check_cad2e06e1f75_56 e
example : tests check_cad2e06e1f75_56 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文节选
第十九条（节选）　网络信息内容服务平台对网信部门和有关部门依法实施的监督检查和处置措施，应当予以配合。
主语或事项与履行记录
-/
def check_c0d975ff62b2_19 : Rule :=
  ⟨"网络信息内容服务平台对网信部门和有关部门依法实施的监督检查和处置措施，", .subject, "应当予以配合"⟩
theorem rule_c0d975ff62b2_19 (e : Evidence) :
    review check_c0d975ff62b2_19 e = .supports ↔ e.scope check_c0d975ff62b2_19.lead = .yes ∧
      e.subject check_c0d975ff62b2_19.lead = .yes ∧ frameMatches check_c0d975ff62b2_19 e = .yes ∧ e.excepted = .no ∧
      found check_c0d975ff62b2_19 e true = true ∧ found check_c0d975ff62b2_19 e false = false :=
  support_iff check_c0d975ff62b2_19 e
example : tests check_c0d975ff62b2_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
