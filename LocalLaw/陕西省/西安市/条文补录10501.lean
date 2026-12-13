import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第七十九条（节选）　违反本条例规定的其他行为，法律法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_d27836e9ba4b_79 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_d27836e9ba4b_79 (e : Evidence) (action : String) :
    (review check_d27836e9ba4b_79 e = .refer check_d27836e9ba4b_79.referral ↔
      ready check_d27836e9ba4b_79 e ∧ e.provision check_d27836e9ba4b_79.sources check_d27836e9ba4b_79.criterion = .yes) ∧
    (review check_d27836e9ba4b_79 e = .applyLocal action ↔ ready check_d27836e9ba4b_79 e ∧
      e.provision check_d27836e9ba4b_79.sources check_d27836e9ba4b_79.criterion = .no ∧
      ∃ c, check_d27836e9ba4b_79.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_d27836e9ba4b_79 e action
example : tests check_d27836e9ba4b_79 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b
原文节选
第二十七条（节选）　违反本条例规定的其他行为，法律法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_277ff1d04d15_27 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_277ff1d04d15_27 (e : Evidence) (action : String) :
    (review check_277ff1d04d15_27 e = .refer check_277ff1d04d15_27.referral ↔
      ready check_277ff1d04d15_27 e ∧ e.provision check_277ff1d04d15_27.sources check_277ff1d04d15_27.criterion = .yes) ∧
    (review check_277ff1d04d15_27 e = .applyLocal action ↔ ready check_277ff1d04d15_27 e ∧
      e.provision check_277ff1d04d15_27.sources check_277ff1d04d15_27.criterion = .no ∧
      ∃ c, check_277ff1d04d15_27.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_277ff1d04d15_27 e action
example : tests check_277ff1d04d15_27 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第五十三条（节选）　违反本条例规定的其他行为，法律、法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_01dfc3440344_53 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_01dfc3440344_53 (e : Evidence) (action : String) :
    (review check_01dfc3440344_53 e = .refer check_01dfc3440344_53.referral ↔
      ready check_01dfc3440344_53 e ∧ e.provision check_01dfc3440344_53.sources check_01dfc3440344_53.criterion = .yes) ∧
    (review check_01dfc3440344_53 e = .applyLocal action ↔ ready check_01dfc3440344_53 e ∧
      e.provision check_01dfc3440344_53.sources check_01dfc3440344_53.criterion = .no ∧
      ∃ c, check_01dfc3440344_53.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_01dfc3440344_53 e action
example : tests check_01dfc3440344_53 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第四十四条（节选）　违反本条例规定的其他行为，法律、法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_e3e6db7db8c6_44 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_e3e6db7db8c6_44 (e : Evidence) (action : String) :
    (review check_e3e6db7db8c6_44 e = .refer check_e3e6db7db8c6_44.referral ↔
      ready check_e3e6db7db8c6_44 e ∧ e.provision check_e3e6db7db8c6_44.sources check_e3e6db7db8c6_44.criterion = .yes) ∧
    (review check_e3e6db7db8c6_44 e = .applyLocal action ↔ ready check_e3e6db7db8c6_44 e ∧
      e.provision check_e3e6db7db8c6_44.sources check_e3e6db7db8c6_44.criterion = .no ∧
      ∃ c, check_e3e6db7db8c6_44.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_e3e6db7db8c6_44 e action
example : tests check_e3e6db7db8c6_44 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第四十一条（节选）　违反本条例规定的其他行为，法律、法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_7193f0a2cdcc_41 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_7193f0a2cdcc_41 (e : Evidence) (action : String) :
    (review check_7193f0a2cdcc_41 e = .refer check_7193f0a2cdcc_41.referral ↔
      ready check_7193f0a2cdcc_41 e ∧ e.provision check_7193f0a2cdcc_41.sources check_7193f0a2cdcc_41.criterion = .yes) ∧
    (review check_7193f0a2cdcc_41 e = .applyLocal action ↔ ready check_7193f0a2cdcc_41 e ∧
      e.provision check_7193f0a2cdcc_41.sources check_7193f0a2cdcc_41.criterion = .no ∧
      ∃ c, check_7193f0a2cdcc_41.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_7193f0a2cdcc_41 e action
example : tests check_7193f0a2cdcc_41 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第七十一条（节选）　违反本条例规定的其他行为，法律法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_deb1de553f84_71 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_deb1de553f84_71 (e : Evidence) (action : String) :
    (review check_deb1de553f84_71 e = .refer check_deb1de553f84_71.referral ↔
      ready check_deb1de553f84_71 e ∧ e.provision check_deb1de553f84_71.sources check_deb1de553f84_71.criterion = .yes) ∧
    (review check_deb1de553f84_71 e = .applyLocal action ↔ ready check_deb1de553f84_71 e ∧
      e.provision check_deb1de553f84_71.sources check_deb1de553f84_71.criterion = .no ∧
      ∃ c, check_deb1de553f84_71.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_deb1de553f84_71 e action
example : tests check_deb1de553f84_71 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第三十四条（节选）　违反本条例规定的其他行为，法律、法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_c8d13dc5f9ba_34 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_c8d13dc5f9ba_34 (e : Evidence) (action : String) :
    (review check_c8d13dc5f9ba_34 e = .refer check_c8d13dc5f9ba_34.referral ↔
      ready check_c8d13dc5f9ba_34 e ∧ e.provision check_c8d13dc5f9ba_34.sources check_c8d13dc5f9ba_34.criterion = .yes) ∧
    (review check_c8d13dc5f9ba_34 e = .applyLocal action ↔ ready check_c8d13dc5f9ba_34 e ∧
      e.provision check_c8d13dc5f9ba_34.sources check_c8d13dc5f9ba_34.criterion = .no ∧
      ∃ c, check_c8d13dc5f9ba_34.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_c8d13dc5f9ba_34 e action
example : tests check_c8d13dc5f9ba_34 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第三十三条（节选）　违反本条例规定的行为，法律法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_c565a1d273ee_33 : Rule :=
  ⟨"违反本条例规定的行为", "法律法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_c565a1d273ee_33 (e : Evidence) (action : String) :
    (review check_c565a1d273ee_33 e = .refer check_c565a1d273ee_33.referral ↔
      ready check_c565a1d273ee_33 e ∧ e.provision check_c565a1d273ee_33.sources check_c565a1d273ee_33.criterion = .yes) ∧
    (review check_c565a1d273ee_33 e = .applyLocal action ↔ ready check_c565a1d273ee_33 e ∧
      e.provision check_c565a1d273ee_33.sources check_c565a1d273ee_33.criterion = .no ∧
      ∃ c, check_c565a1d273ee_33.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_c565a1d273ee_33 e action
example : tests check_c565a1d273ee_33 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第五十三条（节选）　违反本条例规定的其他行为，法律法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_ae05c865e4a8_53 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_ae05c865e4a8_53 (e : Evidence) (action : String) :
    (review check_ae05c865e4a8_53 e = .refer check_ae05c865e4a8_53.referral ↔
      ready check_ae05c865e4a8_53 e ∧ e.provision check_ae05c865e4a8_53.sources check_ae05c865e4a8_53.criterion = .yes) ∧
    (review check_ae05c865e4a8_53 e = .applyLocal action ↔ ready check_ae05c865e4a8_53 e ∧
      e.provision check_ae05c865e4a8_53.sources check_ae05c865e4a8_53.criterion = .no ∧
      ∃ c, check_ae05c865e4a8_53.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_ae05c865e4a8_53 e action
example : tests check_ae05c865e4a8_53 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第三十七条（节选）　违反本条例规定的其他行为，法律、法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_917b78c19c03_37 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_917b78c19c03_37 (e : Evidence) (action : String) :
    (review check_917b78c19c03_37 e = .refer check_917b78c19c03_37.referral ↔
      ready check_917b78c19c03_37 e ∧ e.provision check_917b78c19c03_37.sources check_917b78c19c03_37.criterion = .yes) ∧
    (review check_917b78c19c03_37 e = .applyLocal action ↔ ready check_917b78c19c03_37 e ∧
      e.provision check_917b78c19c03_37.sources check_917b78c19c03_37.criterion = .no ∧
      ∃ c, check_917b78c19c03_37.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_917b78c19c03_37 e action
example : tests check_917b78c19c03_37 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第六十一条（节选）　违反本条例规定的其他行为，法律、法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_1ea097c8c981_61 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_1ea097c8c981_61 (e : Evidence) (action : String) :
    (review check_1ea097c8c981_61 e = .refer check_1ea097c8c981_61.referral ↔
      ready check_1ea097c8c981_61 e ∧ e.provision check_1ea097c8c981_61.sources check_1ea097c8c981_61.criterion = .yes) ∧
    (review check_1ea097c8c981_61 e = .applyLocal action ↔ ready check_1ea097c8c981_61 e ∧
      e.provision check_1ea097c8c981_61.sources check_1ea097c8c981_61.criterion = .no ∧
      ∃ c, check_1ea097c8c981_61.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_1ea097c8c981_61 e action
example : tests check_1ea097c8c981_61 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第五十七条（节选）　违反本条例规定的其他行为，法律、法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_6308d9e71cf0_57 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_6308d9e71cf0_57 (e : Evidence) (action : String) :
    (review check_6308d9e71cf0_57 e = .refer check_6308d9e71cf0_57.referral ↔
      ready check_6308d9e71cf0_57 e ∧ e.provision check_6308d9e71cf0_57.sources check_6308d9e71cf0_57.criterion = .yes) ∧
    (review check_6308d9e71cf0_57 e = .applyLocal action ↔ ready check_6308d9e71cf0_57 e ∧
      e.provision check_6308d9e71cf0_57.sources check_6308d9e71cf0_57.criterion = .no ∧
      ∃ c, check_6308d9e71cf0_57.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_6308d9e71cf0_57 e action
example : tests check_6308d9e71cf0_57 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第四十九条（节选）　违反本条例规定的其他行为，法律法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_b6800c02fabb_49 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_b6800c02fabb_49 (e : Evidence) (action : String) :
    (review check_b6800c02fabb_49 e = .refer check_b6800c02fabb_49.referral ↔
      ready check_b6800c02fabb_49 e ∧ e.provision check_b6800c02fabb_49.sources check_b6800c02fabb_49.criterion = .yes) ∧
    (review check_b6800c02fabb_49 e = .applyLocal action ↔ ready check_b6800c02fabb_49 e ∧
      e.provision check_b6800c02fabb_49.sources check_b6800c02fabb_49.criterion = .no ∧
      ∃ c, check_b6800c02fabb_49.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_b6800c02fabb_49 e action
example : tests check_b6800c02fabb_49 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第七十七条（节选）　违反本条例规定的其他行为，法律、法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_cb6296618fdc_77 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_cb6296618fdc_77 (e : Evidence) (action : String) :
    (review check_cb6296618fdc_77 e = .refer check_cb6296618fdc_77.referral ↔
      ready check_cb6296618fdc_77 e ∧ e.provision check_cb6296618fdc_77.sources check_cb6296618fdc_77.criterion = .yes) ∧
    (review check_cb6296618fdc_77 e = .applyLocal action ↔ ready check_cb6296618fdc_77 e ∧
      e.provision check_cb6296618fdc_77.sources check_cb6296618fdc_77.criterion = .no ∧
      ∃ c, check_cb6296618fdc_77.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_cb6296618fdc_77 e action
example : tests check_cb6296618fdc_77 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文节选
第二十八条（节选）　违反本规定的其他行为，法律法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_077758eb21d3_28 : Rule :=
  ⟨"违反本规定的其他行为", "法律法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_077758eb21d3_28 (e : Evidence) (action : String) :
    (review check_077758eb21d3_28 e = .refer check_077758eb21d3_28.referral ↔
      ready check_077758eb21d3_28 e ∧ e.provision check_077758eb21d3_28.sources check_077758eb21d3_28.criterion = .yes) ∧
    (review check_077758eb21d3_28 e = .applyLocal action ↔ ready check_077758eb21d3_28 e ∧
      e.provision check_077758eb21d3_28.sources check_077758eb21d3_28.criterion = .no ∧
      ∃ c, check_077758eb21d3_28.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_077758eb21d3_28 e action
example : tests check_077758eb21d3_28 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第六十条（节选）　违反本条例规定的其他行为，法律、法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_f4013dba9c85_60 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_f4013dba9c85_60 (e : Evidence) (action : String) :
    (review check_f4013dba9c85_60 e = .refer check_f4013dba9c85_60.referral ↔
      ready check_f4013dba9c85_60 e ∧ e.provision check_f4013dba9c85_60.sources check_f4013dba9c85_60.criterion = .yes) ∧
    (review check_f4013dba9c85_60 e = .applyLocal action ↔ ready check_f4013dba9c85_60 e ∧
      e.provision check_f4013dba9c85_60.sources check_f4013dba9c85_60.criterion = .no ∧
      ∃ c, check_f4013dba9c85_60.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_f4013dba9c85_60 e action
example : tests check_f4013dba9c85_60 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第五十六条（节选）　违反本条例规定的其他行为，法律法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_99a294d7202d_56 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_99a294d7202d_56 (e : Evidence) (action : String) :
    (review check_99a294d7202d_56 e = .refer check_99a294d7202d_56.referral ↔
      ready check_99a294d7202d_56 e ∧ e.provision check_99a294d7202d_56.sources check_99a294d7202d_56.criterion = .yes) ∧
    (review check_99a294d7202d_56 e = .applyLocal action ↔ ready check_99a294d7202d_56 e ∧
      e.provision check_99a294d7202d_56.sources check_99a294d7202d_56.criterion = .no ∧
      ∃ c, check_99a294d7202d_56.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_99a294d7202d_56 e action
example : tests check_99a294d7202d_56 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第五十一条（节选）　违反本条例规定的其他行为，法律、法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_725e4391ea74_51 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_725e4391ea74_51 (e : Evidence) (action : String) :
    (review check_725e4391ea74_51 e = .refer check_725e4391ea74_51.referral ↔
      ready check_725e4391ea74_51 e ∧ e.provision check_725e4391ea74_51.sources check_725e4391ea74_51.criterion = .yes) ∧
    (review check_725e4391ea74_51 e = .applyLocal action ↔ ready check_725e4391ea74_51 e ∧
      e.provision check_725e4391ea74_51.sources check_725e4391ea74_51.criterion = .no ∧
      ∃ c, check_725e4391ea74_51.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_725e4391ea74_51 e action
example : tests check_725e4391ea74_51 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第五十一条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，适用其规定。
有外部责任规定时转引
-/
def check_b941546247ee_51 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "有处罚规定的", "适用其规定", none⟩
theorem rule_b941546247ee_51 (e : Evidence) (action : String) :
    (review check_b941546247ee_51 e = .refer check_b941546247ee_51.referral ↔
      ready check_b941546247ee_51 e ∧ e.provision check_b941546247ee_51.sources check_b941546247ee_51.criterion = .yes) ∧
    (review check_b941546247ee_51 e = .applyLocal action ↔ ready check_b941546247ee_51 e ∧
      e.provision check_b941546247ee_51.sources check_b941546247ee_51.criterion = .no ∧
      ∃ c, check_b941546247ee_51.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_b941546247ee_51 e action
example : tests check_b941546247ee_51 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第七十七条（节选）　违反本条例规定的其他行为，法律、法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_14146639e4df_77 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_14146639e4df_77 (e : Evidence) (action : String) :
    (review check_14146639e4df_77 e = .refer check_14146639e4df_77.referral ↔
      ready check_14146639e4df_77 e ∧ e.provision check_14146639e4df_77.sources check_14146639e4df_77.criterion = .yes) ∧
    (review check_14146639e4df_77 e = .applyLocal action ↔ ready check_14146639e4df_77 e ∧
      e.provision check_14146639e4df_77.sources check_14146639e4df_77.criterion = .no ∧
      ∃ c, check_14146639e4df_77.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_14146639e4df_77 e action
example : tests check_14146639e4df_77 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第六十五条（节选）　违反本条例规定的其他行为，法律、法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_e298ba20766e_65 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_e298ba20766e_65 (e : Evidence) (action : String) :
    (review check_e298ba20766e_65 e = .refer check_e298ba20766e_65.referral ↔
      ready check_e298ba20766e_65 e ∧ e.provision check_e298ba20766e_65.sources check_e298ba20766e_65.criterion = .yes) ∧
    (review check_e298ba20766e_65 e = .applyLocal action ↔ ready check_e298ba20766e_65 e ∧
      e.provision check_e298ba20766e_65.sources check_e298ba20766e_65.criterion = .no ∧
      ∃ c, check_e298ba20766e_65.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_e298ba20766e_65 e action
example : tests check_e298ba20766e_65 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第五十八条（节选）　违反本条例规定的其他行为，法律法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_ae33cec9d551_58 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_ae33cec9d551_58 (e : Evidence) (action : String) :
    (review check_ae33cec9d551_58 e = .refer check_ae33cec9d551_58.referral ↔
      ready check_ae33cec9d551_58 e ∧ e.provision check_ae33cec9d551_58.sources check_ae33cec9d551_58.criterion = .yes) ∧
    (review check_ae33cec9d551_58 e = .applyLocal action ↔ ready check_ae33cec9d551_58 e ∧
      e.provision check_ae33cec9d551_58.sources check_ae33cec9d551_58.criterion = .no ∧
      ∃ c, check_ae33cec9d551_58.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_ae33cec9d551_58 e action
example : tests check_ae33cec9d551_58 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第五十五条（节选）　违反本条例规定的其他行为，法律法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_d93acc19c5bc_55 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_d93acc19c5bc_55 (e : Evidence) (action : String) :
    (review check_d93acc19c5bc_55 e = .refer check_d93acc19c5bc_55.referral ↔
      ready check_d93acc19c5bc_55 e ∧ e.provision check_d93acc19c5bc_55.sources check_d93acc19c5bc_55.criterion = .yes) ∧
    (review check_d93acc19c5bc_55 e = .applyLocal action ↔ ready check_d93acc19c5bc_55 e ∧
      e.provision check_d93acc19c5bc_55.sources check_d93acc19c5bc_55.criterion = .no ∧
      ∃ c, check_d93acc19c5bc_55.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_d93acc19c5bc_55 e action
example : tests check_d93acc19c5bc_55 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第四十四条（节选）　违反本条例规定的其他行为，法律法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_99e3e5a0c876_44 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_99e3e5a0c876_44 (e : Evidence) (action : String) :
    (review check_99e3e5a0c876_44 e = .refer check_99e3e5a0c876_44.referral ↔
      ready check_99e3e5a0c876_44 e ∧ e.provision check_99e3e5a0c876_44.sources check_99e3e5a0c876_44.criterion = .yes) ∧
    (review check_99e3e5a0c876_44 e = .applyLocal action ↔ ready check_99e3e5a0c876_44 e ∧
      e.provision check_99e3e5a0c876_44.sources check_99e3e5a0c876_44.criterion = .no ∧
      ∃ c, check_99e3e5a0c876_44.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_99e3e5a0c876_44 e action
example : tests check_99e3e5a0c876_44 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第六十条（节选）　违反本条例规定的其他行为，法律法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_954c46650cc6_60 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_954c46650cc6_60 (e : Evidence) (action : String) :
    (review check_954c46650cc6_60 e = .refer check_954c46650cc6_60.referral ↔
      ready check_954c46650cc6_60 e ∧ e.provision check_954c46650cc6_60.sources check_954c46650cc6_60.criterion = .yes) ∧
    (review check_954c46650cc6_60 e = .applyLocal action ↔ ready check_954c46650cc6_60 e ∧
      e.provision check_954c46650cc6_60.sources check_954c46650cc6_60.criterion = .no ∧
      ∃ c, check_954c46650cc6_60.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_954c46650cc6_60 e action
example : tests check_954c46650cc6_60 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第七十一条（节选）　违反本条例规定的其他行为，法律法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_13c7196527c7_71 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_13c7196527c7_71 (e : Evidence) (action : String) :
    (review check_13c7196527c7_71 e = .refer check_13c7196527c7_71.referral ↔
      ready check_13c7196527c7_71 e ∧ e.provision check_13c7196527c7_71.sources check_13c7196527c7_71.criterion = .yes) ∧
    (review check_13c7196527c7_71 e = .applyLocal action ↔ ready check_13c7196527c7_71 e ∧
      e.provision check_13c7196527c7_71.sources check_13c7196527c7_71.criterion = .no ∧
      ∃ c, check_13c7196527c7_71.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_13c7196527c7_71 e action
example : tests check_13c7196527c7_71 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第五十八条（节选）　违反本条例规定的其他行为，法律法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_216763adea20_58 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_216763adea20_58 (e : Evidence) (action : String) :
    (review check_216763adea20_58 e = .refer check_216763adea20_58.referral ↔
      ready check_216763adea20_58 e ∧ e.provision check_216763adea20_58.sources check_216763adea20_58.criterion = .yes) ∧
    (review check_216763adea20_58 e = .applyLocal action ↔ ready check_216763adea20_58 e ∧
      e.provision check_216763adea20_58.sources check_216763adea20_58.criterion = .no ∧
      ∃ c, check_216763adea20_58.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_216763adea20_58 e action
example : tests check_216763adea20_58 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文节选
第四十一条（节选）　违反本条例规定的其他行为，法律、法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_89ac5b2ca3da_41 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_89ac5b2ca3da_41 (e : Evidence) (action : String) :
    (review check_89ac5b2ca3da_41 e = .refer check_89ac5b2ca3da_41.referral ↔
      ready check_89ac5b2ca3da_41 e ∧ e.provision check_89ac5b2ca3da_41.sources check_89ac5b2ca3da_41.criterion = .yes) ∧
    (review check_89ac5b2ca3da_41 e = .applyLocal action ↔ ready check_89ac5b2ca3da_41 e ∧
      e.provision check_89ac5b2ca3da_41.sources check_89ac5b2ca3da_41.criterion = .no ∧
      ∃ c, check_89ac5b2ca3da_41.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_89ac5b2ca3da_41 e action
example : tests check_89ac5b2ca3da_41 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec90118c71ce
原文节选
第二十九条（节选）　违反本条例规定的行为，法律法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_37092a90541d_29 : Rule :=
  ⟨"违反本条例规定的行为", "法律法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_37092a90541d_29 (e : Evidence) (action : String) :
    (review check_37092a90541d_29 e = .refer check_37092a90541d_29.referral ↔
      ready check_37092a90541d_29 e ∧ e.provision check_37092a90541d_29.sources check_37092a90541d_29.criterion = .yes) ∧
    (review check_37092a90541d_29 e = .applyLocal action ↔ ready check_37092a90541d_29 e ∧
      e.provision check_37092a90541d_29.sources check_37092a90541d_29.criterion = .no ∧
      ∃ c, check_37092a90541d_29.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_37092a90541d_29 e action
example : tests check_37092a90541d_29 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第六十二条（节选）　违反本条例规定的其他行为，法律法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_545fe7bb1520_62 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_545fe7bb1520_62 (e : Evidence) (action : String) :
    (review check_545fe7bb1520_62 e = .refer check_545fe7bb1520_62.referral ↔
      ready check_545fe7bb1520_62 e ∧ e.provision check_545fe7bb1520_62.sources check_545fe7bb1520_62.criterion = .yes) ∧
    (review check_545fe7bb1520_62 e = .applyLocal action ↔ ready check_545fe7bb1520_62 e ∧
      e.provision check_545fe7bb1520_62.sources check_545fe7bb1520_62.criterion = .no ∧
      ∃ c, check_545fe7bb1520_62.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_545fe7bb1520_62 e action
example : tests check_545fe7bb1520_62 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第九十五条（节选）　违反本条例规定的其他行为，法律法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_d3c2dd0ec7f5_95 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_d3c2dd0ec7f5_95 (e : Evidence) (action : String) :
    (review check_d3c2dd0ec7f5_95 e = .refer check_d3c2dd0ec7f5_95.referral ↔
      ready check_d3c2dd0ec7f5_95 e ∧ e.provision check_d3c2dd0ec7f5_95.sources check_d3c2dd0ec7f5_95.criterion = .yes) ∧
    (review check_d3c2dd0ec7f5_95 e = .applyLocal action ↔ ready check_d3c2dd0ec7f5_95 e ∧
      e.provision check_d3c2dd0ec7f5_95.sources check_d3c2dd0ec7f5_95.criterion = .no ∧
      ∃ c, check_d3c2dd0ec7f5_95.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_d3c2dd0ec7f5_95 e action
example : tests check_d3c2dd0ec7f5_95 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第五十七条（节选）　违反本条例规定的其他行为，法律法规有法律责任规定的，适用其规定。
有外部责任规定时转引
-/
def check_763c0c26e42b_57 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律法规", "有法律责任规定的", "适用其规定", none⟩
theorem rule_763c0c26e42b_57 (e : Evidence) (action : String) :
    (review check_763c0c26e42b_57 e = .refer check_763c0c26e42b_57.referral ↔
      ready check_763c0c26e42b_57 e ∧ e.provision check_763c0c26e42b_57.sources check_763c0c26e42b_57.criterion = .yes) ∧
    (review check_763c0c26e42b_57 e = .applyLocal action ↔ ready check_763c0c26e42b_57 e ∧
      e.provision check_763c0c26e42b_57.sources check_763c0c26e42b_57.criterion = .no ∧
      ∃ c, check_763c0c26e42b_57.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_763c0c26e42b_57 e action
example : tests check_763c0c26e42b_57 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
