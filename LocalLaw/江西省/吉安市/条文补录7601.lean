import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第三十四条（节选）　运输工程渣土、建筑垃圾、砂砾、灰浆等散装、流体物质的车辆，应当安装卫星定位装置，
正向行为及其限定核对
-/
def check_8c7b31f3f7b5_34 : Rule :=
  ⟨"运输工程渣土、建筑垃圾、砂砾、灰浆等散装、流体物质的车辆，", .duty, none, "安装", "卫星定位装置"⟩
theorem rule_8c7b31f3f7b5_34 (e : Evidence) :
    review check_8c7b31f3f7b5_34 e = .fulfilled ∨ review check_8c7b31f3f7b5_34 e = .exercised ∨
      review check_8c7b31f3f7b5_34 e = .prohibited ↔ occurred check_8c7b31f3f7b5_34 e :=
  event_iff check_8c7b31f3f7b5_34 e
example : tests check_8c7b31f3f7b5_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第十九条（节选）　导游、景区内讲解人员等应当服从安福武功山管委会管理，
正向行为及其限定核对
-/
def check_1c5f80e3536d_19 : Rule :=
  ⟨"导游、景区内讲解人员等", .duty, none, "服从", "安福武功山管委会管理"⟩
theorem rule_1c5f80e3536d_19 (e : Evidence) :
    review check_1c5f80e3536d_19 e = .fulfilled ∨ review check_1c5f80e3536d_19 e = .exercised ∨
      review check_1c5f80e3536d_19 e = .prohibited ↔ occurred check_1c5f80e3536d_19 e :=
  event_iff check_1c5f80e3536d_19 e
example : tests check_1c5f80e3536d_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第三十一条（节选）　安福武功山管委会应当保护风景名胜资源的自然特性，
正向行为及其限定核对
-/
def check_1c5f80e3536d_31 : Rule :=
  ⟨"安福武功山管委会", .duty, none, "保护", "风景名胜资源的自然特性"⟩
theorem rule_1c5f80e3536d_31 (e : Evidence) :
    review check_1c5f80e3536d_31 e = .fulfilled ∨ review check_1c5f80e3536d_31 e = .exercised ∨
      review check_1c5f80e3536d_31 e = .prohibited ↔ occurred check_1c5f80e3536d_31 e :=
  event_iff check_1c5f80e3536d_31 e
example : tests check_1c5f80e3536d_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
