import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第三十二条（节选）　城乡规划主管部门应当建立城乡规划动态维护制度，
正向行为及其限定核对
-/
def check_e171b07aa5df_32 : Rule :=
  ⟨"城乡规划主管部门", .duty, none, "建立", "城乡规划动态维护制度"⟩
theorem rule_e171b07aa5df_32 (e : Evidence) :
    review check_e171b07aa5df_32 e = .fulfilled ∨ review check_e171b07aa5df_32 e = .exercised ∨
      review check_e171b07aa5df_32 e = .prohibited ↔ occurred check_e171b07aa5df_32 e :=
  event_iff check_e171b07aa5df_32 e
example : tests check_e171b07aa5df_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第十五条（节选）　建设项目的建设单位、所有人、管理人或者使用人，应当支持通信网络设施等具有公益属性的数字基础设施建设，
正向行为及其限定核对
-/
def check_bc4d8377eac5_15 : Rule :=
  ⟨"建设项目的建设单位、所有人、管理人或者使用人，", .duty, none, "支持", "通信网络设施等具有公益属性的数字基础设施建设"⟩
theorem rule_bc4d8377eac5_15 (e : Evidence) :
    review check_bc4d8377eac5_15 e = .fulfilled ∨ review check_bc4d8377eac5_15 e = .exercised ∨
      review check_bc4d8377eac5_15 e = .prohibited ↔ occurred check_bc4d8377eac5_15 e :=
  event_iff check_bc4d8377eac5_15 e
example : tests check_bc4d8377eac5_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
