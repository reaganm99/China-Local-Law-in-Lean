import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第三十七条（节选）　发生森林草原火灾，自治州、县（市）人民政府森林草原防灭火指挥机构和乡（镇）人民政府、街道办事处、森林、林木、林地和草原的经营单位和个人应当按照规定启动森林草原火灾应急预案或者应急处置办法。
明确要求的主语或事项与履行记录
-/
def check_e735523eaed2_37 : Rule :=
  ⟨"发生森林草原火灾，自治州、县（市）人民政府森林草原防灭火指挥机构和乡（镇）人民政府、街道办事处、森林、林木、林地和草原的经营单位和个人", .subject, "应当按照规定启动森林草原火灾应急预案或者应急处置办法"⟩
theorem rule_e735523eaed2_37 (e : Evidence) :
    review check_e735523eaed2_37 e = .supports ↔ e.scope check_e735523eaed2_37.lead = .yes ∧
      e.subject check_e735523eaed2_37.lead = .yes ∧ frameMatches check_e735523eaed2_37 e = .yes ∧ e.excepted = .no ∧
      found check_e735523eaed2_37 e true = true ∧ found check_e735523eaed2_37 e false = false :=
  support_iff check_e735523eaed2_37 e
example : tests check_e735523eaed2_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第三十九条（节选）　森林草原火灾发生后，应当坚持以人为本、安全第一的原则，按照火情不明先侦察、气象不利先等待、地形不利先规避的要求，选择科学安全高效的扑救方式，及时疏散转移受火灾威胁群众，保护重要设施安全，尽最大可能避免人员伤亡。
明确要求的办理场合与履行记录
-/
def check_e735523eaed2_39 : Rule :=
  ⟨"森林草原火灾发生后，", .event, "应当坚持以人为本、安全第一的原则，按照火情不明先侦察、气象不利先等待、地形不利先规避的要求，选择科学安全高效的扑救方式，及时疏散转移受火灾威胁群众，保护重要设施安全，尽最大可能避免人员伤亡"⟩
theorem rule_e735523eaed2_39 (e : Evidence) :
    review check_e735523eaed2_39 e = .supports ↔ e.scope check_e735523eaed2_39.lead = .yes ∧
      e.subject check_e735523eaed2_39.lead = .yes ∧ frameMatches check_e735523eaed2_39 e = .yes ∧ e.excepted = .no ∧
      found check_e735523eaed2_39 e true = true ∧ found check_e735523eaed2_39 e false = false :=
  support_iff check_e735523eaed2_39 e
example : tests check_e735523eaed2_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement
