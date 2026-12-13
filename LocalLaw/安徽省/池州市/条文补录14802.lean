import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第四十九条（节选）　物业管理区域内车库、车位不足时，业主、业主委员会、物业服务企业可以提出对物业管理区域内的绿地、道路、广场等公用设施的改造方案，
可选行为及其限定核对
-/
def check_d5f2004d02a6_49 : Rule :=
  ⟨"物业管理区域内车库、车位不足时，业主、业主委员会、物业服务企业", .option, none, "提出", "对物业管理区域内的绿地、道路、广场等公用设施的改造方案"⟩
theorem rule_d5f2004d02a6_49 (e : Evidence) :
    review check_d5f2004d02a6_49 e = .fulfilled ∨ review check_d5f2004d02a6_49 e = .exercised ∨
      review check_d5f2004d02a6_49 e = .prohibited ↔ occurred check_d5f2004d02a6_49 e :=
  event_iff check_d5f2004d02a6_49 e
example : tests check_d5f2004d02a6_49 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

end LocalLaw.Supplement
