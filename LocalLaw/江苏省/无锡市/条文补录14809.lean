import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第十一条（节选）　市、县级市、区应当设立综合档案馆，
正向行为及其限定核对
-/
def check_494774c1e335_11 : Rule :=
  ⟨"市、县级市、区", .duty, none, "设立", "综合档案馆"⟩
theorem rule_494774c1e335_11 (e : Evidence) :
    review check_494774c1e335_11 e = .fulfilled ∨ review check_494774c1e335_11 e = .exercised ∨
      review check_494774c1e335_11 e = .prohibited ↔ occurred check_494774c1e335_11 e :=
  event_iff check_494774c1e335_11 e
example : tests check_494774c1e335_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
