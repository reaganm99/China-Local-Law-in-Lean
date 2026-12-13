import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第五条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_b49fe23c210b_5 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_b49fe23c210b_5 (e : Evidence) :
    review check_b49fe23c210b_5 e = .fulfilled ∨ review check_b49fe23c210b_5 e = .exercised ∨
      review check_b49fe23c210b_5 e = .prohibited ↔ occurred check_b49fe23c210b_5 e :=
  event_iff check_b49fe23c210b_5 e
example : tests check_b49fe23c210b_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第六条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_b49fe23c210b_6 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_b49fe23c210b_6 (e : Evidence) :
    review check_b49fe23c210b_6 e = .fulfilled ∨ review check_b49fe23c210b_6 e = .exercised ∨
      review check_b49fe23c210b_6 e = .prohibited ↔ occurred check_b49fe23c210b_6 e :=
  event_iff check_b49fe23c210b_6 e
example : tests check_b49fe23c210b_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第七条（节选）　地方立法应当符合本市的实际情况，
正向行为及其限定核对
-/
def check_b49fe23c210b_7 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "本市的实际情况"⟩
theorem rule_b49fe23c210b_7 (e : Evidence) :
    review check_b49fe23c210b_7 e = .fulfilled ∨ review check_b49fe23c210b_7 e = .exercised ∨
      review check_b49fe23c210b_7 e = .prohibited ↔ occurred check_b49fe23c210b_7 e :=
  event_iff check_b49fe23c210b_7 e
example : tests check_b49fe23c210b_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第九条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_b49fe23c210b_9 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_b49fe23c210b_9 (e : Evidence) :
    review check_b49fe23c210b_9 e = .fulfilled ∨ review check_b49fe23c210b_9 e = .exercised ∨
      review check_b49fe23c210b_9 e = .prohibited ↔ occurred check_b49fe23c210b_9 e :=
  event_iff check_b49fe23c210b_9 e
example : tests check_b49fe23c210b_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第十四条（节选）　立法经费应当列入本级财政预算。
正向行为及其限定核对
-/
def check_b49fe23c210b_14 : Rule :=
  ⟨"立法经费", .duty, none, "列入", "本级财政预算"⟩
theorem rule_b49fe23c210b_14 (e : Evidence) :
    review check_b49fe23c210b_14 e = .fulfilled ∨ review check_b49fe23c210b_14 e = .exercised ∨
      review check_b49fe23c210b_14 e = .prohibited ↔ occurred check_b49fe23c210b_14 e :=
  event_iff check_b49fe23c210b_14 e
example : tests check_b49fe23c210b_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第六十九条（节选）　地方性法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_b49fe23c210b_69 : Rule :=
  ⟨"地方性法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_b49fe23c210b_69 (e : Evidence) :
    review check_b49fe23c210b_69 e = .fulfilled ∨ review check_b49fe23c210b_69 e = .exercised ∨
      review check_b49fe23c210b_69 e = .prohibited ↔ occurred check_b49fe23c210b_69 e :=
  event_iff check_b49fe23c210b_69 e
example : tests check_b49fe23c210b_69 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《伊春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f
原文节选
第二十四条（节选）　报纸、广播、电视、网络等媒体应当宣传文明行为规范、文明礼仪，
正向行为及其限定核对
-/
def check_4fdea2e1b9e2_24 : Rule :=
  ⟨"报纸、广播、电视、网络等媒体", .duty, none, "宣传", "文明行为规范、文明礼仪"⟩
theorem rule_4fdea2e1b9e2_24 (e : Evidence) :
    review check_4fdea2e1b9e2_24 e = .fulfilled ∨ review check_4fdea2e1b9e2_24 e = .exercised ∨
      review check_4fdea2e1b9e2_24 e = .prohibited ↔ occurred check_4fdea2e1b9e2_24 e :=
  event_iff check_4fdea2e1b9e2_24 e
example : tests check_4fdea2e1b9e2_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
