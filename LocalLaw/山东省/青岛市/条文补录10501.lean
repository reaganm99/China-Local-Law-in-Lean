import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第五十一条（节选）　违反本条例规定的行为，法律法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_4b3429cc2146_51 : Rule :=
  ⟨"违反本条例规定的行为", "法律法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_4b3429cc2146_51 (e : Evidence) (action : String) :
    (review check_4b3429cc2146_51 e = .refer check_4b3429cc2146_51.referral ↔
      ready check_4b3429cc2146_51 e ∧ e.provision check_4b3429cc2146_51.sources check_4b3429cc2146_51.criterion = .yes) ∧
    (review check_4b3429cc2146_51 e = .applyLocal action ↔ ready check_4b3429cc2146_51 e ∧
      e.provision check_4b3429cc2146_51.sources check_4b3429cc2146_51.criterion = .no ∧
      ∃ c, check_4b3429cc2146_51.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_4b3429cc2146_51 e action
example : tests check_4b3429cc2146_51 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_1f8d1c09cb9c_28 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_1f8d1c09cb9c_28 (e : Evidence) (action : String) :
    (review check_1f8d1c09cb9c_28 e = .refer check_1f8d1c09cb9c_28.referral ↔
      ready check_1f8d1c09cb9c_28 e ∧ e.provision check_1f8d1c09cb9c_28.sources check_1f8d1c09cb9c_28.criterion = .yes) ∧
    (review check_1f8d1c09cb9c_28 e = .applyLocal action ↔ ready check_1f8d1c09cb9c_28 e ∧
      e.provision check_1f8d1c09cb9c_28.sources check_1f8d1c09cb9c_28.criterion = .no ∧
      ∃ c, check_1f8d1c09cb9c_28.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_1f8d1c09cb9c_28 e action
example : tests check_1f8d1c09cb9c_28 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第六十一条（节选）　违反本条例规定的行为，法律法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_95956739203e_61 : Rule :=
  ⟨"违反本条例规定的行为", "法律法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_95956739203e_61 (e : Evidence) (action : String) :
    (review check_95956739203e_61 e = .refer check_95956739203e_61.referral ↔
      ready check_95956739203e_61 e ∧ e.provision check_95956739203e_61.sources check_95956739203e_61.criterion = .yes) ∧
    (review check_95956739203e_61 e = .applyLocal action ↔ ready check_95956739203e_61 e ∧
      e.provision check_95956739203e_61.sources check_95956739203e_61.criterion = .no ∧
      ∃ c, check_95956739203e_61.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_95956739203e_61 e action
example : tests check_95956739203e_61 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_eabe4aa2086b_57 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_eabe4aa2086b_57 (e : Evidence) (action : String) :
    (review check_eabe4aa2086b_57 e = .refer check_eabe4aa2086b_57.referral ↔
      ready check_eabe4aa2086b_57 e ∧ e.provision check_eabe4aa2086b_57.sources check_eabe4aa2086b_57.criterion = .yes) ∧
    (review check_eabe4aa2086b_57 e = .applyLocal action ↔ ready check_eabe4aa2086b_57 e ∧
      e.provision check_eabe4aa2086b_57.sources check_eabe4aa2086b_57.criterion = .no ∧
      ∃ c, check_eabe4aa2086b_57.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_eabe4aa2086b_57 e action
example : tests check_eabe4aa2086b_57 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《青岛市建筑废弃物资源化利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023539c5f56fe
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_47a0a6bebe7d_23 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_47a0a6bebe7d_23 (e : Evidence) (action : String) :
    (review check_47a0a6bebe7d_23 e = .refer check_47a0a6bebe7d_23.referral ↔
      ready check_47a0a6bebe7d_23 e ∧ e.provision check_47a0a6bebe7d_23.sources check_47a0a6bebe7d_23.criterion = .yes) ∧
    (review check_47a0a6bebe7d_23 e = .applyLocal action ↔ ready check_47a0a6bebe7d_23 e ∧
      e.provision check_47a0a6bebe7d_23.sources check_47a0a6bebe7d_23.criterion = .no ∧
      ∃ c, check_47a0a6bebe7d_23.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_47a0a6bebe7d_23 e action
example : tests check_47a0a6bebe7d_23 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第六十八条（节选）　违反本条例规定，法律法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_bf7935d78eee_68 : Rule :=
  ⟨"违反本条例规定", "法律法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_bf7935d78eee_68 (e : Evidence) (action : String) :
    (review check_bf7935d78eee_68 e = .refer check_bf7935d78eee_68.referral ↔
      ready check_bf7935d78eee_68 e ∧ e.provision check_bf7935d78eee_68.sources check_bf7935d78eee_68.criterion = .yes) ∧
    (review check_bf7935d78eee_68 e = .applyLocal action ↔ ready check_bf7935d78eee_68 e ∧
      e.provision check_bf7935d78eee_68.sources check_bf7935d78eee_68.criterion = .no ∧
      ∃ c, check_bf7935d78eee_68.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_bf7935d78eee_68 e action
example : tests check_bf7935d78eee_68 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_b8060134f688_38 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_b8060134f688_38 (e : Evidence) (action : String) :
    (review check_b8060134f688_38 e = .refer check_b8060134f688_38.referral ↔
      ready check_b8060134f688_38 e ∧ e.provision check_b8060134f688_38.sources check_b8060134f688_38.criterion = .yes) ∧
    (review check_b8060134f688_38 e = .applyLocal action ↔ ready check_b8060134f688_38 e ∧
      e.provision check_b8060134f688_38.sources check_b8060134f688_38.criterion = .no ∧
      ∃ c, check_b8060134f688_38.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_b8060134f688_38 e action
example : tests check_b8060134f688_38 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_a4849ce809c9_47 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_a4849ce809c9_47 (e : Evidence) (action : String) :
    (review check_a4849ce809c9_47 e = .refer check_a4849ce809c9_47.referral ↔
      ready check_a4849ce809c9_47 e ∧ e.provision check_a4849ce809c9_47.sources check_a4849ce809c9_47.criterion = .yes) ∧
    (review check_a4849ce809c9_47 e = .applyLocal action ↔ ready check_a4849ce809c9_47 e ∧
      e.provision check_a4849ce809c9_47.sources check_a4849ce809c9_47.criterion = .no ∧
      ∃ c, check_a4849ce809c9_47.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_a4849ce809c9_47 e action
example : tests check_a4849ce809c9_47 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_a10912f5ae98_42 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_a10912f5ae98_42 (e : Evidence) (action : String) :
    (review check_a10912f5ae98_42 e = .refer check_a10912f5ae98_42.referral ↔
      ready check_a10912f5ae98_42 e ∧ e.provision check_a10912f5ae98_42.sources check_a10912f5ae98_42.criterion = .yes) ∧
    (review check_a10912f5ae98_42 e = .applyLocal action ↔ ready check_a10912f5ae98_42 e ∧
      e.provision check_a10912f5ae98_42.sources check_a10912f5ae98_42.criterion = .no ∧
      ∃ c, check_a10912f5ae98_42.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_a10912f5ae98_42 e action
example : tests check_a10912f5ae98_42 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第三十六条（节选）　违反本规定规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_aaa49c3aa5b6_36 : Rule :=
  ⟨"违反本规定规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_aaa49c3aa5b6_36 (e : Evidence) (action : String) :
    (review check_aaa49c3aa5b6_36 e = .refer check_aaa49c3aa5b6_36.referral ↔
      ready check_aaa49c3aa5b6_36 e ∧ e.provision check_aaa49c3aa5b6_36.sources check_aaa49c3aa5b6_36.criterion = .yes) ∧
    (review check_aaa49c3aa5b6_36 e = .applyLocal action ↔ ready check_aaa49c3aa5b6_36 e ∧
      e.provision check_aaa49c3aa5b6_36.sources check_aaa49c3aa5b6_36.criterion = .no ∧
      ∃ c, check_aaa49c3aa5b6_36.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_aaa49c3aa5b6_36 e action
example : tests check_aaa49c3aa5b6_36 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_f178e0000861_36 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_f178e0000861_36 (e : Evidence) (action : String) :
    (review check_f178e0000861_36 e = .refer check_f178e0000861_36.referral ↔
      ready check_f178e0000861_36 e ∧ e.provision check_f178e0000861_36.sources check_f178e0000861_36.criterion = .yes) ∧
    (review check_f178e0000861_36 e = .applyLocal action ↔ ready check_f178e0000861_36 e ∧
      e.provision check_f178e0000861_36.sources check_f178e0000861_36.criterion = .no ∧
      ∃ c, check_f178e0000861_36.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_f178e0000861_36 e action
example : tests check_f178e0000861_36 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第五十九条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_d42550b1628a_59 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_d42550b1628a_59 (e : Evidence) (action : String) :
    (review check_d42550b1628a_59 e = .refer check_d42550b1628a_59.referral ↔
      ready check_d42550b1628a_59 e ∧ e.provision check_d42550b1628a_59.sources check_d42550b1628a_59.criterion = .yes) ∧
    (review check_d42550b1628a_59 e = .applyLocal action ↔ ready check_d42550b1628a_59 e ∧
      e.provision check_d42550b1628a_59.sources check_d42550b1628a_59.criterion = .no ∧
      ∃ c, check_d42550b1628a_59.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_d42550b1628a_59 e action
example : tests check_d42550b1628a_59 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，依照其规定执行。
有外部责任规定时转引
-/
def check_018cd44129b4_39 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已规定法律责任的", "依照其规定执行", none⟩
theorem rule_018cd44129b4_39 (e : Evidence) (action : String) :
    (review check_018cd44129b4_39 e = .refer check_018cd44129b4_39.referral ↔
      ready check_018cd44129b4_39 e ∧ e.provision check_018cd44129b4_39.sources check_018cd44129b4_39.criterion = .yes) ∧
    (review check_018cd44129b4_39 e = .applyLocal action ↔ ready check_018cd44129b4_39 e ∧
      e.provision check_018cd44129b4_39.sources check_018cd44129b4_39.criterion = .no ∧
      ∃ c, check_018cd44129b4_39.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_018cd44129b4_39 e action
example : tests check_018cd44129b4_39 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
