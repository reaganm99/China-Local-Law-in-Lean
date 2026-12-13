import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第十八条（节选）　经批准建成的停车场，任何单位和个人不得擅自改变使用性质或者缩小使用范围。
禁止行为明示修饰语核对
-/
def check_ba7e7447f6be_18 : Rule :=
  ⟨"经批准建成的停车场，任何单位和个人", .ban, (some "擅自"), "改变", "使用性质或者缩小使用范围"⟩
theorem rule_ba7e7447f6be_18 (e : Evidence) :
    review check_ba7e7447f6be_18 e = .fulfilled ∨ review check_ba7e7447f6be_18 e = .exercised ∨
      review check_ba7e7447f6be_18 e = .prohibited ↔ occurred check_ba7e7447f6be_18 e :=
  event_iff check_ba7e7447f6be_18 e
example : tests check_ba7e7447f6be_18 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第二十一条（节选）　在历史文化街区建设控制地带内新建、扩建、改建建筑物、构筑物或者其他设施时，应当符合保护规划确定的建设控制要求，
正向行为及其限定核对
-/
def check_cea88217bc4f_21 : Rule :=
  ⟨"在历史文化街区建设控制地带内新建、扩建、改建建筑物、构筑物或者其他设施时，", .duty, none, "符合", "保护规划确定的建设控制要求"⟩
theorem rule_cea88217bc4f_21 (e : Evidence) :
    review check_cea88217bc4f_21 e = .fulfilled ∨ review check_cea88217bc4f_21 e = .exercised ∨
      review check_cea88217bc4f_21 e = .prohibited ↔ occurred check_cea88217bc4f_21 e :=
  event_iff check_cea88217bc4f_21 e
example : tests check_cea88217bc4f_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第五条（节选）　立法工作所需经费，应当列入本级预算。
正向行为及其限定核对
-/
def check_89df44f09412_5 : Rule :=
  ⟨"立法工作所需经费，", .duty, none, "列入", "本级预算"⟩
theorem rule_89df44f09412_5 (e : Evidence) :
    review check_89df44f09412_5 e = .fulfilled ∨ review check_89df44f09412_5 e = .exercised ∨
      review check_89df44f09412_5 e = .prohibited ↔ occurred check_89df44f09412_5 e :=
  event_iff check_89df44f09412_5 e
example : tests check_89df44f09412_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
