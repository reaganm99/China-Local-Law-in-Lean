import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第四条（节选）　制定地方性法规应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_d069e9d7b926_4 : Rule :=
  ⟨"制定地方性法规", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_d069e9d7b926_4 (e : Evidence) :
    review check_d069e9d7b926_4 e = .fulfilled ∨ review check_d069e9d7b926_4 e = .exercised ∨
      review check_d069e9d7b926_4 e = .prohibited ↔ occurred check_d069e9d7b926_4 e :=
  event_iff check_d069e9d7b926_4 e
example : tests check_d069e9d7b926_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第五条（节选）　制定地方性法规应当体现人民的意志，
正向行为及其限定核对
-/
def check_d069e9d7b926_5 : Rule :=
  ⟨"制定地方性法规", .duty, none, "体现", "人民的意志"⟩
theorem rule_d069e9d7b926_5 (e : Evidence) :
    review check_d069e9d7b926_5 e = .fulfilled ∨ review check_d069e9d7b926_5 e = .exercised ∨
      review check_d069e9d7b926_5 e = .prohibited ↔ occurred check_d069e9d7b926_5 e :=
  event_iff check_d069e9d7b926_5 e
example : tests check_d069e9d7b926_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第八条（节选）　制定地方性法规应当适应改革需要，
正向行为及其限定核对
-/
def check_d069e9d7b926_8 : Rule :=
  ⟨"制定地方性法规", .duty, none, "适应", "改革需要"⟩
theorem rule_d069e9d7b926_8 (e : Evidence) :
    review check_d069e9d7b926_8 e = .fulfilled ∨ review check_d069e9d7b926_8 e = .exercised ∨
      review check_d069e9d7b926_8 e = .prohibited ↔ occurred check_d069e9d7b926_8 e :=
  event_iff check_d069e9d7b926_8 e
example : tests check_d069e9d7b926_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第十九条（节选）　对法规起草过程中的重大分歧意见，提出地方性法规案的机关在提出地方性法规案之前，应当做好协调工作。
正向行为及其限定核对
-/
def check_d069e9d7b926_19 : Rule :=
  ⟨"对法规起草过程中的重大分歧意见，提出地方性法规案的机关在提出地方性法规案之前，", .duty, none, "做好", "协调工作"⟩
theorem rule_d069e9d7b926_19 (e : Evidence) :
    review check_d069e9d7b926_19 e = .fulfilled ∨ review check_d069e9d7b926_19 e = .exercised ∨
      review check_d069e9d7b926_19 e = .prohibited ↔ occurred check_d069e9d7b926_19 e :=
  event_iff check_d069e9d7b926_19 e
example : tests check_d069e9d7b926_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第六十七条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_d069e9d7b926_67 : Rule :=
  ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_d069e9d7b926_67 (e : Evidence) :
    review check_d069e9d7b926_67 e = .fulfilled ∨ review check_d069e9d7b926_67 e = .exercised ∨
      review check_d069e9d7b926_67 e = .prohibited ↔ occurred check_d069e9d7b926_67 e :=
  event_iff check_d069e9d7b926_67 e
example : tests check_d069e9d7b926_67 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第二十四条（节选）　历史城区应当保护水城风貌，
正向行为及其限定核对
-/
def check_906544868dc1_24 : Rule :=
  ⟨"历史城区", .duty, none, "保护", "水城风貌"⟩
theorem rule_906544868dc1_24 (e : Evidence) :
    review check_906544868dc1_24 e = .fulfilled ∨ review check_906544868dc1_24 e = .exercised ∨
      review check_906544868dc1_24 e = .prohibited ↔ occurred check_906544868dc1_24 e :=
  event_iff check_906544868dc1_24 e
example : tests check_906544868dc1_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第二十七条（节选）　传统村落应当实行整体保护，
正向行为及其限定核对
-/
def check_906544868dc1_27 : Rule :=
  ⟨"传统村落", .duty, none, "实行", "整体保护"⟩
theorem rule_906544868dc1_27 (e : Evidence) :
    review check_906544868dc1_27 e = .fulfilled ∨ review check_906544868dc1_27 e = .exercised ∨
      review check_906544868dc1_27 e = .prohibited ↔ occurred check_906544868dc1_27 e :=
  event_iff check_906544868dc1_27 e
example : tests check_906544868dc1_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第十三条（节选）　各类涉水开发建设项目应当符合国家和地方产业政策指导目录和环保准入条件。
正向行为及其限定核对
-/
def check_91529792f64c_13 : Rule :=
  ⟨"各类涉水开发建设项目", .duty, none, "符合", "国家和地方产业政策指导目录和环保准入条件"⟩
theorem rule_91529792f64c_13 (e : Evidence) :
    review check_91529792f64c_13 e = .fulfilled ∨ review check_91529792f64c_13 e = .exercised ∨
      review check_91529792f64c_13 e = .prohibited ↔ occurred check_91529792f64c_13 e :=
  event_iff check_91529792f64c_13 e
example : tests check_91529792f64c_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第二十八条（节选）　重点水域保护区内禁止新建排污口，
禁止行为与对象同案核对
-/
def check_91529792f64c_28 : Rule :=
  ⟨"重点水域保护区内", .ban, none, "新建", "排污口"⟩
theorem rule_91529792f64c_28 (e : Evidence) :
    review check_91529792f64c_28 e = .fulfilled ∨ review check_91529792f64c_28 e = .exercised ∨
      review check_91529792f64c_28 e = .prohibited ↔ occurred check_91529792f64c_28 e :=
  event_iff check_91529792f64c_28 e
example : tests check_91529792f64c_28 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第三十三条（节选）　设计或者施工绿地地下空间项目应当符合国家技术规范要求，
正向行为及其限定核对
-/
def check_737f61e9ffd7_33 : Rule :=
  ⟨"设计或者施工绿地地下空间项目", .duty, none, "符合", "国家技术规范要求"⟩
theorem rule_737f61e9ffd7_33 (e : Evidence) :
    review check_737f61e9ffd7_33 e = .fulfilled ∨ review check_737f61e9ffd7_33 e = .exercised ∨
      review check_737f61e9ffd7_33 e = .prohibited ↔ occurred check_737f61e9ffd7_33 e :=
  event_iff check_737f61e9ffd7_33 e
example : tests check_737f61e9ffd7_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
