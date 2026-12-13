import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第五条（节选）　市、县（市、区）民政部门负责对城乡社区治理的组织协调、指导、检查和考核工作，可以委托城乡社区服务机构做好日常工作。
可选行为及其限定核对
-/
def check_d8e921adfebe_5 : Rule :=
  ⟨"市、县（市、区）民政部门负责对城乡社区治理的组织协调、指导、检查和考核工作，", .option, none, "委托", "城乡社区服务机构做好日常工作"⟩
theorem rule_d8e921adfebe_5 (e : Evidence) :
    review check_d8e921adfebe_5 e = .fulfilled ∨ review check_d8e921adfebe_5 e = .exercised ∨
      review check_d8e921adfebe_5 e = .prohibited ↔ occurred check_d8e921adfebe_5 e :=
  event_iff check_d8e921adfebe_5 e
example : tests check_d8e921adfebe_5 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

end LocalLaw.Supplement
