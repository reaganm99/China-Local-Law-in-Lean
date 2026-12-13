import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第五条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_11d725c005da_5 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_11d725c005da_5 (e : Evidence) :
    review check_11d725c005da_5 e = .fulfilled ∨ review check_11d725c005da_5 e = .exercised ∨
      review check_11d725c005da_5 e = .prohibited ↔ occurred check_11d725c005da_5 e :=
  event_iff check_11d725c005da_5 e
example : tests check_11d725c005da_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第六条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_11d725c005da_6 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_11d725c005da_6 (e : Evidence) :
    review check_11d725c005da_6 e = .fulfilled ∨ review check_11d725c005da_6 e = .exercised ∨
      review check_11d725c005da_6 e = .prohibited ↔ occurred check_11d725c005da_6 e :=
  event_iff check_11d725c005da_6 e
example : tests check_11d725c005da_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第九条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_11d725c005da_9 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_11d725c005da_9 (e : Evidence) :
    review check_11d725c005da_9 e = .fulfilled ∨ review check_11d725c005da_9 e = .exercised ∨
      review check_11d725c005da_9 e = .prohibited ↔ occurred check_11d725c005da_9 e :=
  event_iff check_11d725c005da_9 e
example : tests check_11d725c005da_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第十四条（节选）　立法经费应当列入财政预算。
正向行为及其限定核对
-/
def check_11d725c005da_14 : Rule :=
  ⟨"立法经费", .duty, none, "列入", "财政预算"⟩
theorem rule_11d725c005da_14 (e : Evidence) :
    review check_11d725c005da_14 e = .fulfilled ∨ review check_11d725c005da_14 e = .exercised ∨
      review check_11d725c005da_14 e = .prohibited ↔ occurred check_11d725c005da_14 e :=
  event_iff check_11d725c005da_14 e
example : tests check_11d725c005da_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第九条（节选）　理解、尊重、关心、帮助残疾人是全社会的共同责任，国家机关工作人员、共产党员、人大代表、政协委员、先进模范人物等应当发挥表率作用。
正向行为及其限定核对
-/
def check_4df25df5a7c3_9 : Rule :=
  ⟨"理解、尊重、关心、帮助残疾人是全社会的共同责任，国家机关工作人员、共产党员、人大代表、政协委员、先进模范人物等", .duty, none, "发挥", "表率作用"⟩
theorem rule_4df25df5a7c3_9 (e : Evidence) :
    review check_4df25df5a7c3_9 e = .fulfilled ∨ review check_4df25df5a7c3_9 e = .exercised ∨
      review check_4df25df5a7c3_9 e = .prohibited ↔ occurred check_4df25df5a7c3_9 e :=
  event_iff check_4df25df5a7c3_9 e
example : tests check_4df25df5a7c3_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
