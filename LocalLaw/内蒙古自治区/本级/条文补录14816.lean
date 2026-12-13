import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第十二条（节选）　小型、微型企业等规模较小的生产经营单位，根据本单位实际，可以制定综合性的安全生产制度。
可选行为及其限定核对
-/
def check_fafc701849f9_12 : Rule :=
  ⟨"小型、微型企业等规模较小的生产经营单位，根据本单位实际，", .option, none, "制定", "综合性的安全生产制度"⟩
theorem rule_fafc701849f9_12 (e : Evidence) :
    review check_fafc701849f9_12 e = .fulfilled ∨ review check_fafc701849f9_12 e = .exercised ∨
      review check_fafc701849f9_12 e = .prohibited ↔ occurred check_fafc701849f9_12 e :=
  event_iff check_fafc701849f9_12 e
example : tests check_fafc701849f9_12 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

end LocalLaw.Supplement
