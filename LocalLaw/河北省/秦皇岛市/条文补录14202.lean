import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第二十三条（节选）　养犬不得干扰他人正常生活，
禁止行为与对象同案核对
-/
def check_f0827efcffa1_23 : Rule :=
  ⟨"养犬", .ban, none, "干扰", "他人正常生活"⟩
theorem rule_f0827efcffa1_23 (e : Evidence) :
    review check_f0827efcffa1_23 e = .fulfilled ∨ review check_f0827efcffa1_23 e = .exercised ∨
      review check_f0827efcffa1_23 e = .prohibited ↔ occurred check_f0827efcffa1_23 e :=
  event_iff check_f0827efcffa1_23 e
example : tests check_f0827efcffa1_23 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第十九条（节选）　在城市道路以及路边公共场地上设置井（箱）盖、雨箅等设施，应当符合国家规定的质量标准，
正向行为及其限定核对
-/
def check_8187ee855d7d_19 : Rule :=
  ⟨"在城市道路以及路边公共场地上设置井（箱）盖、雨箅等设施，", .duty, none, "符合", "国家规定的质量标准"⟩
theorem rule_8187ee855d7d_19 (e : Evidence) :
    review check_8187ee855d7d_19 e = .fulfilled ∨ review check_8187ee855d7d_19 e = .exercised ∨
      review check_8187ee855d7d_19 e = .prohibited ↔ occurred check_8187ee855d7d_19 e :=
  event_iff check_8187ee855d7d_19 e
example : tests check_8187ee855d7d_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第四十三条（节选）　从事旅游客运的单位和个人应当具备法律、行政法规规定的资质、资格，
正向行为及其限定核对
-/
def check_c815a808ddc9_43 : Rule :=
  ⟨"从事旅游客运的单位和个人", .duty, none, "具备", "法律、行政法规规定的资质、资格"⟩
theorem rule_c815a808ddc9_43 (e : Evidence) :
    review check_c815a808ddc9_43 e = .fulfilled ∨ review check_c815a808ddc9_43 e = .exercised ∨
      review check_c815a808ddc9_43 e = .prohibited ↔ occurred check_c815a808ddc9_43 e :=
  event_iff check_c815a808ddc9_43 e
example : tests check_c815a808ddc9_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
