import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第四十六条（节选）　交通运输主管部门扣押车辆，应当出具扣押凭证，
正向行为及其限定核对
-/
def check_c6581baf50d3_46 : Rule :=
  ⟨"交通运输主管部门扣押车辆，", .duty, none, "出具", "扣押凭证"⟩
theorem rule_c6581baf50d3_46 (e : Evidence) :
    review check_c6581baf50d3_46 e = .fulfilled ∨ review check_c6581baf50d3_46 e = .exercised ∨
      review check_c6581baf50d3_46 e = .prohibited ↔ occurred check_c6581baf50d3_46 e :=
  event_iff check_c6581baf50d3_46 e
example : tests check_c6581baf50d3_46 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
