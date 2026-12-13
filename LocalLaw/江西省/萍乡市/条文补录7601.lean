import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文节选
第二十七条（节选）　公共厕所应当设置规范、统一标识、专人管理、免费开放。
正向行为及其限定核对
-/
def check_8af785fc3947_27 : Rule :=
  ⟨"公共厕所", .duty, none, "设置", "规范、统一标识、专人管理、免费开放"⟩
theorem rule_8af785fc3947_27 (e : Evidence) :
    review check_8af785fc3947_27 e = .fulfilled ∨ review check_8af785fc3947_27 e = .exercised ∨
      review check_8af785fc3947_27 e = .prohibited ↔ occurred check_8af785fc3947_27 e :=
  event_iff check_8af785fc3947_27 e
example : tests check_8af785fc3947_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第十六条（节选）　燃气主管部门应当加强对市政公用管道燃气特许经营者的监督管理，
正向行为及其限定核对
-/
def check_481862debaf4_16 : Rule :=
  ⟨"燃气主管部门", .duty, none, "加强", "对市政公用管道燃气特许经营者的监督管理"⟩
theorem rule_481862debaf4_16 (e : Evidence) :
    review check_481862debaf4_16 e = .fulfilled ∨ review check_481862debaf4_16 e = .exercised ∨
      review check_481862debaf4_16 e = .prohibited ↔ occurred check_481862debaf4_16 e :=
  event_iff check_481862debaf4_16 e
example : tests check_481862debaf4_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第四条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_918c4982f5e0_4 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_918c4982f5e0_4 (e : Evidence) :
    review check_918c4982f5e0_4 e = .fulfilled ∨ review check_918c4982f5e0_4 e = .exercised ∨
      review check_918c4982f5e0_4 e = .prohibited ↔ occurred check_918c4982f5e0_4 e :=
  event_iff check_918c4982f5e0_4 e
example : tests check_918c4982f5e0_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
