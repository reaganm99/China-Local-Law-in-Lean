import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第二十七条（节选）　拟列入常务委员会议程的地方性法规案，应当在常务委员会会议举行的一个月前提出。
主语或事项与履行记录
-/
def check_41f2a22450c3_27 : Rule :=
  ⟨"拟列入常务委员会议程的地方性法规案，", .subject, "应当在常务委员会会议举行的一个月前提出"⟩
theorem rule_41f2a22450c3_27 (e : Evidence) :
    review check_41f2a22450c3_27 e = .supports ↔ e.scope check_41f2a22450c3_27.lead = .yes ∧
      e.subject check_41f2a22450c3_27.lead = .yes ∧ frameMatches check_41f2a22450c3_27 e = .yes ∧ e.excepted = .no ∧
      found check_41f2a22450c3_27 e true = true ∧ found check_41f2a22450c3_27 e false = false :=
  support_iff check_41f2a22450c3_27 e
example : tests check_41f2a22450c3_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第十七条（节选）　市、区人民政府应当优化农业产业布局，因地制宜调整农业种植结构，扩大低耗水、高耐旱、高产值作物面积，适度压减高耗水作物种植面积，大力推广农业节约用水技术、工艺和设备，发展高效节水型农业和生态农业。
主语或事项与履行记录
-/
def check_8e3948ef8961_17 : Rule :=
  ⟨"市、区人民政府", .subject, "应当优化农业产业布局，因地制宜调整农业种植结构，扩大低耗水、高耐旱、高产值作物面积，适度压减高耗水作物种植面积，大力推广农业节约用水技术、工艺和设备，发展高效节水型农业和生态农业"⟩
theorem rule_8e3948ef8961_17 (e : Evidence) :
    review check_8e3948ef8961_17 e = .supports ↔ e.scope check_8e3948ef8961_17.lead = .yes ∧
      e.subject check_8e3948ef8961_17.lead = .yes ∧ frameMatches check_8e3948ef8961_17 e = .yes ∧ e.excepted = .no ∧
      found check_8e3948ef8961_17 e true = true ∧ found check_8e3948ef8961_17 e false = false :=
  support_iff check_8e3948ef8961_17 e
example : tests check_8e3948ef8961_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
