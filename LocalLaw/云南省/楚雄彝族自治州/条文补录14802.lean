import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第二十二条（节选）　市政公用设施应当符合市政公用设施养护规范，
正向行为及其限定核对
-/
def check_64ed5c446ae3_22 : Rule :=
  ⟨"市政公用设施", .duty, none, "符合", "市政公用设施养护规范"⟩
theorem rule_64ed5c446ae3_22 (e : Evidence) :
    review check_64ed5c446ae3_22 e = .fulfilled ∨ review check_64ed5c446ae3_22 e = .exercised ∨
      review check_64ed5c446ae3_22 e = .prohibited ↔ occurred check_64ed5c446ae3_22 e :=
  event_iff check_64ed5c446ae3_22 e
example : tests check_64ed5c446ae3_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
