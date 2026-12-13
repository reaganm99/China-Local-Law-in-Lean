import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文节选
第十四条（节选）　农村留守儿童的父母和被委托照护人应当提高网络素养，
正向行为及其限定核对
-/
def check_7e40c4a6a930_14 : Rule :=
  ⟨"农村留守儿童的父母和被委托照护人", .duty, none, "提高", "网络素养"⟩
theorem rule_7e40c4a6a930_14 (e : Evidence) :
    review check_7e40c4a6a930_14 e = .fulfilled ∨ review check_7e40c4a6a930_14 e = .exercised ∨
      review check_7e40c4a6a930_14 e = .prohibited ↔ occurred check_7e40c4a6a930_14 e :=
  event_iff check_7e40c4a6a930_14 e
example : tests check_7e40c4a6a930_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《崇左市旅游民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209
原文节选
第二十二条（节选）　旅游民宿兼营食品销售和餐饮服务的，应当依法取得食品经营许可，
正向行为及其限定核对
-/
def check_9d97705d184e_22 : Rule :=
  ⟨"旅游民宿兼营食品销售和餐饮服务的，", .duty, (some "依法"), "取得", "食品经营许可"⟩
theorem rule_9d97705d184e_22 (e : Evidence) :
    review check_9d97705d184e_22 e = .fulfilled ∨ review check_9d97705d184e_22 e = .exercised ∨
      review check_9d97705d184e_22 e = .prohibited ↔ occurred check_9d97705d184e_22 e :=
  event_iff check_9d97705d184e_22 e
example : tests check_9d97705d184e_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第五条（节选）　立法所需经费，应当列入本级预算。
正向行为及其限定核对
-/
def check_95b01c94bf01_5 : Rule :=
  ⟨"立法所需经费，", .duty, none, "列入", "本级预算"⟩
theorem rule_95b01c94bf01_5 (e : Evidence) :
    review check_95b01c94bf01_5 e = .fulfilled ∨ review check_95b01c94bf01_5 e = .exercised ∨
      review check_95b01c94bf01_5 e = .prohibited ↔ occurred check_95b01c94bf01_5 e :=
  event_iff check_95b01c94bf01_5 e
example : tests check_95b01c94bf01_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
