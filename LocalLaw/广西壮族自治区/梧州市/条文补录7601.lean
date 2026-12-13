import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第七条（节选）　立法工作所需经费，应当列入本级预算。
正向行为及其限定核对
-/
def check_611093d40eb6_7 : Rule :=
  ⟨"立法工作所需经费，", .duty, none, "列入", "本级预算"⟩
theorem rule_611093d40eb6_7 (e : Evidence) :
    review check_611093d40eb6_7 e = .fulfilled ∨ review check_611093d40eb6_7 e = .exercised ∨
      review check_611093d40eb6_7 e = .prohibited ↔ occurred check_611093d40eb6_7 e :=
  event_iff check_611093d40eb6_7 e
example : tests check_611093d40eb6_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《梧州市藤县狮舞传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198caee829e547b
原文节选
第八条（节选）　藤县人民政府应当尊重当地居民的意愿，
正向行为及其限定核对
-/
def check_e83b47643908_8 : Rule :=
  ⟨"藤县人民政府", .duty, none, "尊重", "当地居民的意愿"⟩
theorem rule_e83b47643908_8 (e : Evidence) :
    review check_e83b47643908_8 e = .fulfilled ∨ review check_e83b47643908_8 e = .exercised ∨
      review check_e83b47643908_8 e = .prohibited ↔ occurred check_e83b47643908_8 e :=
  event_iff check_e83b47643908_8 e
example : tests check_e83b47643908_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
