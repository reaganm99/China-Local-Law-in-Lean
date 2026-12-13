import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第二十四条（节选）　各级人民政府及有关部门在招商引资工作中，应当建立健全全程跟踪服务机制，
正向行为及其限定核对
-/
def check_06d138934ef5_24 : Rule :=
  ⟨"各级人民政府及有关部门在招商引资工作中，", .duty, none, "建立健全", "全程跟踪服务机制"⟩
theorem rule_06d138934ef5_24 (e : Evidence) :
    review check_06d138934ef5_24 e = .fulfilled ∨ review check_06d138934ef5_24 e = .exercised ∨
      review check_06d138934ef5_24 e = .prohibited ↔ occurred check_06d138934ef5_24 e :=
  event_iff check_06d138934ef5_24 e
example : tests check_06d138934ef5_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
