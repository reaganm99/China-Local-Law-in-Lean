import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第五条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_51f6c3c38542_5 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_51f6c3c38542_5 (e : Evidence) :
    review check_51f6c3c38542_5 e = .fulfilled ∨ review check_51f6c3c38542_5 e = .exercised ∨
      review check_51f6c3c38542_5 e = .prohibited ↔ occurred check_51f6c3c38542_5 e :=
  event_iff check_51f6c3c38542_5 e
example : tests check_51f6c3c38542_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第六条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_51f6c3c38542_6 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_51f6c3c38542_6 (e : Evidence) :
    review check_51f6c3c38542_6 e = .fulfilled ∨ review check_51f6c3c38542_6 e = .exercised ∨
      review check_51f6c3c38542_6 e = .prohibited ↔ occurred check_51f6c3c38542_6 e :=
  event_iff check_51f6c3c38542_6 e
example : tests check_51f6c3c38542_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第九条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_51f6c3c38542_9 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_51f6c3c38542_9 (e : Evidence) :
    review check_51f6c3c38542_9 e = .fulfilled ∨ review check_51f6c3c38542_9 e = .exercised ∨
      review check_51f6c3c38542_9 e = .prohibited ↔ occurred check_51f6c3c38542_9 e :=
  event_iff check_51f6c3c38542_9 e
example : tests check_51f6c3c38542_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第二十三条（节选）　列入常务委员会年度立法计划的正式项目，应当确定法规草案的提案人和提案时间。
正向行为及其限定核对
-/
def check_51f6c3c38542_23 : Rule :=
  ⟨"列入常务委员会年度立法计划的正式项目，", .duty, none, "确定", "法规草案的提案人和提案时间"⟩
theorem rule_51f6c3c38542_23 (e : Evidence) :
    review check_51f6c3c38542_23 e = .fulfilled ∨ review check_51f6c3c38542_23 e = .exercised ∨
      review check_51f6c3c38542_23 e = .prohibited ↔ occurred check_51f6c3c38542_23 e :=
  event_iff check_51f6c3c38542_23 e
example : tests check_51f6c3c38542_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
