import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第十三条（节选）　居（村）民委员会应当协助镇人民政府、街道办事处和有关主管部门开展城镇管理工作，
正向行为及其限定核对
-/
def check_0a398d4df8c8_13 : Rule :=
  ⟨"居（村）民委员会", .duty, none, "协助", "镇人民政府、街道办事处和有关主管部门开展城镇管理工作"⟩
theorem rule_0a398d4df8c8_13 (e : Evidence) :
    review check_0a398d4df8c8_13 e = .fulfilled ∨ review check_0a398d4df8c8_13 e = .exercised ∨
      review check_0a398d4df8c8_13 e = .prohibited ↔ occurred check_0a398d4df8c8_13 e :=
  event_iff check_0a398d4df8c8_13 e
example : tests check_0a398d4df8c8_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第十八条（节选）　城镇道路两侧建筑物、构筑物应当保持外立面整洁完好，
正向行为及其限定核对
-/
def check_0a398d4df8c8_18 : Rule :=
  ⟨"城镇道路两侧建筑物、构筑物", .duty, none, "保持", "外立面整洁完好"⟩
theorem rule_0a398d4df8c8_18 (e : Evidence) :
    review check_0a398d4df8c8_18 e = .fulfilled ∨ review check_0a398d4df8c8_18 e = .exercised ∨
      review check_0a398d4df8c8_18 e = .prohibited ↔ occurred check_0a398d4df8c8_18 e :=
  event_iff check_0a398d4df8c8_18 e
example : tests check_0a398d4df8c8_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第四十五条（节选）　通过非法手段获取的证据不得作为认定违法事实的依据。
禁止行为与对象同案核对
-/
def check_0a398d4df8c8_45 : Rule :=
  ⟨"通过非法手段获取的证据", .ban, none, "作为", "认定违法事实的依据"⟩
theorem rule_0a398d4df8c8_45 (e : Evidence) :
    review check_0a398d4df8c8_45 e = .fulfilled ∨ review check_0a398d4df8c8_45 e = .exercised ∨
      review check_0a398d4df8c8_45 e = .prohibited ↔ occurred check_0a398d4df8c8_45 e :=
  event_iff check_0a398d4df8c8_45 e
example : tests check_0a398d4df8c8_45 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
