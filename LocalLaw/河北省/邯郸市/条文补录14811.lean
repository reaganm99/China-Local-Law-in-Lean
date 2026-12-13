import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文节选
第三十二条（节选）　犬只留滞场所应当配备满足工作需要的专门人员，
正向行为及其限定核对
-/
def check_4695495632b4_32 : Rule :=
  ⟨"犬只留滞场所", .duty, none, "配备", "满足工作需要的专门人员"⟩
theorem rule_4695495632b4_32 (e : Evidence) :
    review check_4695495632b4_32 e = .fulfilled ∨ review check_4695495632b4_32 e = .exercised ∨
      review check_4695495632b4_32 e = .prohibited ↔ occurred check_4695495632b4_32 e :=
  event_iff check_4695495632b4_32 e
example : tests check_4695495632b4_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
