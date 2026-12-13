import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第二十条（节选）　州、县（市）人民政府或者有关部门应当组织制定市民公约，
正向行为及其限定核对
-/
def check_118e54c98881_20 : Rule :=
  ⟨"州、县（市）人民政府或者有关部门", .duty, none, "组织", "制定市民公约"⟩
theorem rule_118e54c98881_20 (e : Evidence) :
    review check_118e54c98881_20 e = .fulfilled ∨ review check_118e54c98881_20 e = .exercised ∨
      review check_118e54c98881_20 e = .prohibited ↔ occurred check_118e54c98881_20 e :=
  event_iff check_118e54c98881_20 e
example : tests check_118e54c98881_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第二十四条（节选）　州、县（市）人民政府及其有关部门应当加强农村环境整治和保护，
正向行为及其限定核对
-/
def check_118e54c98881_24 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门", .duty, none, "加强", "农村环境整治和保护"⟩
theorem rule_118e54c98881_24 (e : Evidence) :
    review check_118e54c98881_24 e = .fulfilled ∨ review check_118e54c98881_24 e = .exercised ∨
      review check_118e54c98881_24 e = .prohibited ↔ occurred check_118e54c98881_24 e :=
  event_iff check_118e54c98881_24 e
example : tests check_118e54c98881_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
