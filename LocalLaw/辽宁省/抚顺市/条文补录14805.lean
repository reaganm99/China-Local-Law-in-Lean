import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第二十三条（节选）　厨余垃圾收集容器应当采用密闭容器；
正向行为及其限定核对
-/
def check_5bd3e7a2b4f3_23 : Rule :=
  ⟨"厨余垃圾收集容器", .duty, none, "采用", "密闭容器"⟩
theorem rule_5bd3e7a2b4f3_23 (e : Evidence) :
    review check_5bd3e7a2b4f3_23 e = .fulfilled ∨ review check_5bd3e7a2b4f3_23 e = .exercised ∨
      review check_5bd3e7a2b4f3_23 e = .prohibited ↔ occurred check_5bd3e7a2b4f3_23 e :=
  event_iff check_5bd3e7a2b4f3_23 e
example : tests check_5bd3e7a2b4f3_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
