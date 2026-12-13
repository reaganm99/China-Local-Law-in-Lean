import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
原文节选
第二十四条（节选）　保护区的撤销及其性质、范围、界线的调整或者改变，应当经原批准建立该保护区的人民政府批准。
主语或事项与履行记录
-/
def check_3641c42cccde_24 : Rule :=
  ⟨"保护区的撤销及其性质、范围、界线的调整或者改变，", .subject, "应当经原批准建立该保护区的人民政府批准"⟩
theorem rule_3641c42cccde_24 (e : Evidence) :
    review check_3641c42cccde_24 e = .supports ↔ e.scope check_3641c42cccde_24.lead = .yes ∧
      e.subject check_3641c42cccde_24.lead = .yes ∧ frameMatches check_3641c42cccde_24 e = .yes ∧ e.excepted = .no ∧
      found check_3641c42cccde_24 e true = true ∧ found check_3641c42cccde_24 e false = false :=
  support_iff check_3641c42cccde_24 e
example : tests check_3641c42cccde_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第五十五条（节选）　广播、电视、报刊和网络等新闻媒体，应当依法对生态文明建设活动以及国家机关履行生态文明建设职责情况进行舆论监督。
主语或事项与履行记录
-/
def check_c55f873407d4_55 : Rule :=
  ⟨"广播、电视、报刊和网络等新闻媒体，", .subject, "应当依法对生态文明建设活动以及国家机关履行生态文明建设职责情况进行舆论监督"⟩
theorem rule_c55f873407d4_55 (e : Evidence) :
    review check_c55f873407d4_55 e = .supports ↔ e.scope check_c55f873407d4_55.lead = .yes ∧
      e.subject check_c55f873407d4_55.lead = .yes ∧ frameMatches check_c55f873407d4_55 e = .yes ∧ e.excepted = .no ∧
      found check_c55f873407d4_55 e true = true ∧ found check_c55f873407d4_55 e false = false :=
  support_iff check_c55f873407d4_55 e
example : tests check_c55f873407d4_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
