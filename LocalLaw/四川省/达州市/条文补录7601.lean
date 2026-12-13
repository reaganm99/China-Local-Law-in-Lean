import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第十条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_3ff67212623f_10 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_3ff67212623f_10 (e : Evidence) :
    review check_3ff67212623f_10 e = .fulfilled ∨ review check_3ff67212623f_10 e = .exercised ∨
      review check_3ff67212623f_10 e = .prohibited ↔ occurred check_3ff67212623f_10 e :=
  event_iff check_3ff67212623f_10 e
example : tests check_3ff67212623f_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第五十八条（节选）　地方性法规的起草、修改等工作，应当符合地方立法技术规范，
正向行为及其限定核对
-/
def check_3ff67212623f_58 : Rule :=
  ⟨"地方性法规的起草、修改等工作，", .duty, none, "符合", "地方立法技术规范"⟩
theorem rule_3ff67212623f_58 (e : Evidence) :
    review check_3ff67212623f_58 e = .fulfilled ∨ review check_3ff67212623f_58 e = .exercised ∨
      review check_3ff67212623f_58 e = .prohibited ↔ occurred check_3ff67212623f_58 e :=
  event_iff check_3ff67212623f_58 e
example : tests check_3ff67212623f_58 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第二十五条（节选）　市、县级人民政府及其有关部门（单位）应当提高审批效率，
正向行为及其限定核对
-/
def check_3940ffaaecd4_25 : Rule :=
  ⟨"市、县级人民政府及其有关部门（单位）", .duty, none, "提高", "审批效率"⟩
theorem rule_3940ffaaecd4_25 (e : Evidence) :
    review check_3940ffaaecd4_25 e = .fulfilled ∨ review check_3940ffaaecd4_25 e = .exercised ∨
      review check_3940ffaaecd4_25 e = .prohibited ↔ occurred check_3940ffaaecd4_25 e :=
  event_iff check_3940ffaaecd4_25 e
example : tests check_3940ffaaecd4_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第八条（节选）　传统村落的保护与利用，应当保障村民的合法权益。
正向行为及其限定核对
-/
def check_d2db3588535e_8 : Rule :=
  ⟨"传统村落的保护与利用，", .duty, none, "保障", "村民的合法权益"⟩
theorem rule_d2db3588535e_8 (e : Evidence) :
    review check_d2db3588535e_8 e = .fulfilled ∨ review check_d2db3588535e_8 e = .exercised ∨
      review check_d2db3588535e_8 e = .prohibited ↔ occurred check_d2db3588535e_8 e :=
  event_iff check_d2db3588535e_8 e
example : tests check_d2db3588535e_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第四十一条（节选）　在公共场地开展娱乐、健身活动时，应当保持公共场地环境卫生整洁，
正向行为及其限定核对
-/
def check_efa1d446a626_41 : Rule :=
  ⟨"在公共场地开展娱乐、健身活动时，", .duty, none, "保持", "公共场地环境卫生整洁"⟩
theorem rule_efa1d446a626_41 (e : Evidence) :
    review check_efa1d446a626_41 e = .fulfilled ∨ review check_efa1d446a626_41 e = .exercised ∨
      review check_efa1d446a626_41 e = .prohibited ↔ occurred check_efa1d446a626_41 e :=
  event_iff check_efa1d446a626_41 e
example : tests check_efa1d446a626_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第四十四条（节选）　在城市道路上行驶和停放的机动车应当保持车容整洁。
正向行为及其限定核对
-/
def check_efa1d446a626_44 : Rule :=
  ⟨"在城市道路上行驶和停放的机动车", .duty, none, "保持", "车容整洁"⟩
theorem rule_efa1d446a626_44 (e : Evidence) :
    review check_efa1d446a626_44 e = .fulfilled ∨ review check_efa1d446a626_44 e = .exercised ∨
      review check_efa1d446a626_44 e = .prohibited ↔ occurred check_efa1d446a626_44 e :=
  event_iff check_efa1d446a626_44 e
example : tests check_efa1d446a626_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
