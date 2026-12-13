import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_44f21b9e8bee_36 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_44f21b9e8bee_36 (e : Evidence) (action : String) :
    (review check_44f21b9e8bee_36 e = .refer check_44f21b9e8bee_36.referral ↔
      ready check_44f21b9e8bee_36 e ∧ e.provision check_44f21b9e8bee_36.sources check_44f21b9e8bee_36.criterion = .yes) ∧
    (review check_44f21b9e8bee_36 e = .applyLocal action ↔ ready check_44f21b9e8bee_36 e ∧
      e.provision check_44f21b9e8bee_36.sources check_44f21b9e8bee_36.criterion = .no ∧
      ∃ c, check_44f21b9e8bee_36.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_44f21b9e8bee_36 e action
example : tests check_44f21b9e8bee_36 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_43aa2e61ea56_55 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_43aa2e61ea56_55 (e : Evidence) (action : String) :
    (review check_43aa2e61ea56_55 e = .refer check_43aa2e61ea56_55.referral ↔
      ready check_43aa2e61ea56_55 e ∧ e.provision check_43aa2e61ea56_55.sources check_43aa2e61ea56_55.criterion = .yes) ∧
    (review check_43aa2e61ea56_55 e = .applyLocal action ↔ ready check_43aa2e61ea56_55 e ∧
      e.provision check_43aa2e61ea56_55.sources check_43aa2e61ea56_55.criterion = .no ∧
      ∃ c, check_43aa2e61ea56_55.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_43aa2e61ea56_55 e action
example : tests check_43aa2e61ea56_55 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_c277aa3a10cc_33 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_c277aa3a10cc_33 (e : Evidence) (action : String) :
    (review check_c277aa3a10cc_33 e = .refer check_c277aa3a10cc_33.referral ↔
      ready check_c277aa3a10cc_33 e ∧ e.provision check_c277aa3a10cc_33.sources check_c277aa3a10cc_33.criterion = .yes) ∧
    (review check_c277aa3a10cc_33 e = .applyLocal action ↔ ready check_c277aa3a10cc_33 e ∧
      e.provision check_c277aa3a10cc_33.sources check_c277aa3a10cc_33.criterion = .no ∧
      ∃ c, check_c277aa3a10cc_33.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_c277aa3a10cc_33 e action
example : tests check_c277aa3a10cc_33 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《德州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_02cc5790fb53_27 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_02cc5790fb53_27 (e : Evidence) (action : String) :
    (review check_02cc5790fb53_27 e = .refer check_02cc5790fb53_27.referral ↔
      ready check_02cc5790fb53_27 e ∧ e.provision check_02cc5790fb53_27.sources check_02cc5790fb53_27.criterion = .yes) ∧
    (review check_02cc5790fb53_27 e = .applyLocal action ↔ ready check_02cc5790fb53_27 e ∧
      e.provision check_02cc5790fb53_27.sources check_02cc5790fb53_27.criterion = .no ∧
      ∃ c, check_02cc5790fb53_27.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_02cc5790fb53_27 e action
example : tests check_02cc5790fb53_27 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《德州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_5258097beab7_24 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_5258097beab7_24 (e : Evidence) (action : String) :
    (review check_5258097beab7_24 e = .refer check_5258097beab7_24.referral ↔
      ready check_5258097beab7_24 e ∧ e.provision check_5258097beab7_24.sources check_5258097beab7_24.criterion = .yes) ∧
    (review check_5258097beab7_24 e = .applyLocal action ↔ ready check_5258097beab7_24 e ∧
      e.provision check_5258097beab7_24.sources check_5258097beab7_24.criterion = .no ∧
      ∃ c, check_5258097beab7_24.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_5258097beab7_24 e action
example : tests check_5258097beab7_24 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_26e356267ebd_43 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_26e356267ebd_43 (e : Evidence) (action : String) :
    (review check_26e356267ebd_43 e = .refer check_26e356267ebd_43.referral ↔
      ready check_26e356267ebd_43 e ∧ e.provision check_26e356267ebd_43.sources check_26e356267ebd_43.criterion = .yes) ∧
    (review check_26e356267ebd_43 e = .applyLocal action ↔ ready check_26e356267ebd_43 e ∧
      e.provision check_26e356267ebd_43.sources check_26e356267ebd_43.criterion = .no ∧
      ∃ c, check_26e356267ebd_43.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_26e356267ebd_43 e action
example : tests check_26e356267ebd_43 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
