import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《黔西南布依族苗族自治州农民工人身损害救助服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0
原文节选
第十四条（节选）　用人单位应当履行安全生产主体责任，
正向行为及其限定核对
-/
def check_f4e25d1c64d6_14 : Rule :=
  ⟨"用人单位", .duty, none, "履行", "安全生产主体责任"⟩
theorem rule_f4e25d1c64d6_14 (e : Evidence) :
    review check_f4e25d1c64d6_14 e = .fulfilled ∨ review check_f4e25d1c64d6_14 e = .exercised ∨
      review check_f4e25d1c64d6_14 e = .prohibited ↔ occurred check_f4e25d1c64d6_14 e :=
  event_iff check_f4e25d1c64d6_14 e
example : tests check_f4e25d1c64d6_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
