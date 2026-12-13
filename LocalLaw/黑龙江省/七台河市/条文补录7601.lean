import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第五条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_d623301e6458_5 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_d623301e6458_5 (e : Evidence) :
    review check_d623301e6458_5 e = .fulfilled ∨ review check_d623301e6458_5 e = .exercised ∨
      review check_d623301e6458_5 e = .prohibited ↔ occurred check_d623301e6458_5 e :=
  event_iff check_d623301e6458_5 e
example : tests check_d623301e6458_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第六条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_d623301e6458_6 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_d623301e6458_6 (e : Evidence) :
    review check_d623301e6458_6 e = .fulfilled ∨ review check_d623301e6458_6 e = .exercised ∨
      review check_d623301e6458_6 e = .prohibited ↔ occurred check_d623301e6458_6 e :=
  event_iff check_d623301e6458_6 e
example : tests check_d623301e6458_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第九条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_d623301e6458_9 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_d623301e6458_9 (e : Evidence) :
    review check_d623301e6458_9 e = .fulfilled ∨ review check_d623301e6458_9 e = .exercised ∨
      review check_d623301e6458_9 e = .prohibited ↔ occurred check_d623301e6458_9 e :=
  event_iff check_d623301e6458_9 e
example : tests check_d623301e6458_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第十四条（节选）　立法经费应当列入财政预算。
正向行为及其限定核对
-/
def check_d623301e6458_14 : Rule :=
  ⟨"立法经费", .duty, none, "列入", "财政预算"⟩
theorem rule_d623301e6458_14 (e : Evidence) :
    review check_d623301e6458_14 e = .fulfilled ∨ review check_d623301e6458_14 e = .exercised ∨
      review check_d623301e6458_14 e = .prohibited ↔ occurred check_d623301e6458_14 e :=
  event_iff check_d623301e6458_14 e
example : tests check_d623301e6458_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第十六条（节选）　对已建成的公园应当进行合理改造，
正向行为及其限定核对
-/
def check_8541475737e4_16 : Rule :=
  ⟨"对已建成的公园", .duty, none, "进行", "合理改造"⟩
theorem rule_8541475737e4_16 (e : Evidence) :
    review check_8541475737e4_16 e = .fulfilled ∨ review check_8541475737e4_16 e = .exercised ∨
      review check_8541475737e4_16 e = .prohibited ↔ occurred check_8541475737e4_16 e :=
  event_iff check_8541475737e4_16 e
example : tests check_8541475737e4_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文节选
第十三条（节选）　城市绿地内道路、广场等铺装，应当采用透气、透水的环保材料，
正向行为及其限定核对
-/
def check_3394170469fc_13 : Rule :=
  ⟨"城市绿地内道路、广场等铺装，", .duty, none, "采用", "透气、透水的环保材料"⟩
theorem rule_3394170469fc_13 (e : Evidence) :
    review check_3394170469fc_13 e = .fulfilled ∨ review check_3394170469fc_13 e = .exercised ∨
      review check_3394170469fc_13 e = .prohibited ↔ occurred check_3394170469fc_13 e :=
  event_iff check_3394170469fc_13 e
example : tests check_3394170469fc_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第十条（节选）　任何单位和个人都应当维护美丽乡村建设成果，
正向行为及其限定核对
-/
def check_e0e6eb9a73f8_10 : Rule :=
  ⟨"任何单位和个人都", .duty, none, "维护", "美丽乡村建设成果"⟩
theorem rule_e0e6eb9a73f8_10 (e : Evidence) :
    review check_e0e6eb9a73f8_10 e = .fulfilled ∨ review check_e0e6eb9a73f8_10 e = .exercised ∨
      review check_e0e6eb9a73f8_10 e = .prohibited ↔ occurred check_e0e6eb9a73f8_10 e :=
  event_iff check_e0e6eb9a73f8_10 e
example : tests check_e0e6eb9a73f8_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
