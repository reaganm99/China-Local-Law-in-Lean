import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第四条（节选）　立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_ce90999cf0a1_4 : Rule :=
  ⟨"立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_ce90999cf0a1_4 (e : Evidence) :
    review check_ce90999cf0a1_4 e = .fulfilled ∨ review check_ce90999cf0a1_4 e = .exercised ∨
      review check_ce90999cf0a1_4 e = .prohibited ↔ occurred check_ce90999cf0a1_4 e :=
  event_iff check_ce90999cf0a1_4 e
example : tests check_ce90999cf0a1_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第五条（节选）　立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_ce90999cf0a1_5 : Rule :=
  ⟨"立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_ce90999cf0a1_5 (e : Evidence) :
    review check_ce90999cf0a1_5 e = .fulfilled ∨ review check_ce90999cf0a1_5 e = .exercised ∨
      review check_ce90999cf0a1_5 e = .prohibited ↔ occurred check_ce90999cf0a1_5 e :=
  event_iff check_ce90999cf0a1_5 e
example : tests check_ce90999cf0a1_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第六条（节选）　立法应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_ce90999cf0a1_6 : Rule :=
  ⟨"立法", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_ce90999cf0a1_6 (e : Evidence) :
    review check_ce90999cf0a1_6 e = .fulfilled ∨ review check_ce90999cf0a1_6 e = .exercised ∨
      review check_ce90999cf0a1_6 e = .prohibited ↔ occurred check_ce90999cf0a1_6 e :=
  event_iff check_ce90999cf0a1_6 e
example : tests check_ce90999cf0a1_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
