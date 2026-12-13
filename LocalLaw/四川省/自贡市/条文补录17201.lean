import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第三十二条（节选）　高层建筑施工，应当配备足够的消防水源；
明确要求的主语或事项与履行记录
-/
def check_873902405857_32 : Rule :=
  ⟨"高层建筑施工，", .subject, "应当配备足够的消防水源"⟩
theorem rule_873902405857_32 (e : Evidence) :
    review check_873902405857_32 e = .supports ↔ e.scope check_873902405857_32.lead = .yes ∧
      e.subject check_873902405857_32.lead = .yes ∧ frameMatches check_873902405857_32 e = .yes ∧ e.excepted = .no ∧
      found check_873902405857_32 e true = true ∧ found check_873902405857_32 e false = false :=
  support_iff check_873902405857_32 e
example : tests check_873902405857_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文节选
第二十八条（节选）　可能发生或者发生集中式饮用水水源地污染事故，各有关应急预案主体单位应当按照规定及时启动应急预案，迅速采取有效应急处置措施；
明确要求的主语或事项与履行记录
-/
def check_82603b88909e_28 : Rule :=
  ⟨"可能发生或者发生集中式饮用水水源地污染事故，各有关应急预案主体单位", .subject, "应当按照规定及时启动应急预案，迅速采取有效应急处置措施"⟩
theorem rule_82603b88909e_28 (e : Evidence) :
    review check_82603b88909e_28 e = .supports ↔ e.scope check_82603b88909e_28.lead = .yes ∧
      e.subject check_82603b88909e_28.lead = .yes ∧ frameMatches check_82603b88909e_28 e = .yes ∧ e.excepted = .no ∧
      found check_82603b88909e_28 e true = true ∧ found check_82603b88909e_28 e false = false :=
  support_iff check_82603b88909e_28 e
example : tests check_82603b88909e_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
