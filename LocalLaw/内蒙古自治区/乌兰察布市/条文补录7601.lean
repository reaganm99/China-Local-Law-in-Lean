import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第十五条（节选）　起草部门应当进行调查研究，
正向行为及其限定核对
-/
def check_0250b44c6cf1_15 : Rule :=
  ⟨"起草部门", .duty, none, "进行", "调查研究"⟩
theorem rule_0250b44c6cf1_15 (e : Evidence) :
    review check_0250b44c6cf1_15 e = .fulfilled ∨ review check_0250b44c6cf1_15 e = .exercised ∨
      review check_0250b44c6cf1_15 e = .prohibited ↔ occurred check_0250b44c6cf1_15 e :=
  event_iff check_0250b44c6cf1_15 e
example : tests check_0250b44c6cf1_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第六十一条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_0250b44c6cf1_61 : Rule :=
  ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_0250b44c6cf1_61 (e : Evidence) :
    review check_0250b44c6cf1_61 e = .fulfilled ∨ review check_0250b44c6cf1_61 e = .exercised ∨
      review check_0250b44c6cf1_61 e = .prohibited ↔ occurred check_0250b44c6cf1_61 e :=
  event_iff check_0250b44c6cf1_61 e
example : tests check_0250b44c6cf1_61 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《乌兰察布市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
原文节选
第十四条（节选）　货物运输车辆驾驶人不得驾驶违法超限超载运输车辆，
禁止行为与对象同案核对
-/
def check_bdf1d6c99213_14 : Rule :=
  ⟨"货物运输车辆驾驶人", .ban, none, "驾驶", "违法超限超载运输车辆"⟩
theorem rule_bdf1d6c99213_14 (e : Evidence) :
    review check_bdf1d6c99213_14 e = .fulfilled ∨ review check_bdf1d6c99213_14 e = .exercised ∨
      review check_bdf1d6c99213_14 e = .prohibited ↔ occurred check_bdf1d6c99213_14 e :=
  event_iff check_bdf1d6c99213_14 e
example : tests check_bdf1d6c99213_14 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文节选
第十一条（节选）　煤炭生产和供应企业应当加强对原料、产品的运输、贮存及各个环节的规范管理，
正向行为及其限定核对
-/
def check_0caaa235db99_11 : Rule :=
  ⟨"煤炭生产和供应企业", .duty, none, "加强", "对原料、产品的运输、贮存及各个环节的规范管理"⟩
theorem rule_0caaa235db99_11 (e : Evidence) :
    review check_0caaa235db99_11 e = .fulfilled ∨ review check_0caaa235db99_11 e = .exercised ∨
      review check_0caaa235db99_11 e = .prohibited ↔ occurred check_0caaa235db99_11 e :=
  event_iff check_0caaa235db99_11 e
example : tests check_0caaa235db99_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文节选
第十七条（节选）　机械清扫率应当达到国家标准要求；
正向行为及其限定核对
-/
def check_0caaa235db99_17 : Rule :=
  ⟨"机械清扫率", .duty, none, "达到", "国家标准要求"⟩
theorem rule_0caaa235db99_17 (e : Evidence) :
    review check_0caaa235db99_17 e = .fulfilled ∨ review check_0caaa235db99_17 e = .exercised ∨
      review check_0caaa235db99_17 e = .prohibited ↔ occurred check_0caaa235db99_17 e :=
  event_iff check_0caaa235db99_17 e
example : tests check_0caaa235db99_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
