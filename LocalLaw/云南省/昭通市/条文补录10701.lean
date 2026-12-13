import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《昭通市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f1313e96c7fa0
原文节选
第十九条（节选）　县（市、区）、乡（镇）人民政府和街道办事处应当根据乡村经济条件、地理位置，合理确定垃圾收集、转运、处置模式，建设垃圾终端处理设施，推进垃圾就地分类、源头减量。
主语或事项与履行记录
-/
def check_27e85ef42534_19 : Rule :=
  ⟨"县（市、区）、乡（镇）人民政府和街道办事处", .subject, "应当根据乡村经济条件、地理位置，合理确定垃圾收集、转运、处置模式，建设垃圾终端处理设施，推进垃圾就地分类、源头减量"⟩
theorem rule_27e85ef42534_19 (e : Evidence) :
    review check_27e85ef42534_19 e = .supports ↔ e.scope check_27e85ef42534_19.lead = .yes ∧
      e.subject check_27e85ef42534_19.lead = .yes ∧ frameMatches check_27e85ef42534_19 e = .yes ∧ e.excepted = .no ∧
      found check_27e85ef42534_19 e true = true ∧ found check_27e85ef42534_19 e false = false :=
  support_iff check_27e85ef42534_19 e
example : tests check_27e85ef42534_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文节选
第五十四条（节选）　常务委员会主任会议、市人民政府、各专门委员会提出的地方性法规案，应当分别经主任会议、市人民政府常务会议或者全体会议、专门委员会会议讨论通过。
主语或事项与履行记录
-/
def check_c0867edde735_54 : Rule :=
  ⟨"常务委员会主任会议、市人民政府、各专门委员会提出的地方性法规案，", .subject, "应当分别经主任会议、市人民政府常务会议或者全体会议、专门委员会会议讨论通过"⟩
theorem rule_c0867edde735_54 (e : Evidence) :
    review check_c0867edde735_54 e = .supports ↔ e.scope check_c0867edde735_54.lead = .yes ∧
      e.subject check_c0867edde735_54.lead = .yes ∧ frameMatches check_c0867edde735_54 e = .yes ∧ e.excepted = .no ∧
      found check_c0867edde735_54 e true = true ∧ found check_c0867edde735_54 e false = false :=
  support_iff check_c0867edde735_54 e
example : tests check_c0867edde735_54 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文节选
第二十六条（节选）　新闻媒体应当传播文明理念，倡导文明行为，营造全社会鼓励和促进文明行为的舆论氛围。
主语或事项与履行记录
-/
def check_dadf61f4a22f_26 : Rule :=
  ⟨"新闻媒体", .subject, "应当传播文明理念，倡导文明行为，营造全社会鼓励和促进文明行为的舆论氛围"⟩
theorem rule_dadf61f4a22f_26 (e : Evidence) :
    review check_dadf61f4a22f_26 e = .supports ↔ e.scope check_dadf61f4a22f_26.lead = .yes ∧
      e.subject check_dadf61f4a22f_26.lead = .yes ∧ frameMatches check_dadf61f4a22f_26 e = .yes ∧ e.excepted = .no ∧
      found check_dadf61f4a22f_26 e true = true ∧ found check_dadf61f4a22f_26 e false = false :=
  support_iff check_dadf61f4a22f_26 e
example : tests check_dadf61f4a22f_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
