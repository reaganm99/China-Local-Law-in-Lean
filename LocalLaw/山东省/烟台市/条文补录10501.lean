import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，依照其规定。
有外部责任规定时转引
-/
def check_1bd7a1e7e2e0_43 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "依照其规定", none⟩
theorem rule_1bd7a1e7e2e0_43 (e : Evidence) (action : String) :
    (review check_1bd7a1e7e2e0_43 e = .refer check_1bd7a1e7e2e0_43.referral ↔
      ready check_1bd7a1e7e2e0_43 e ∧ e.provision check_1bd7a1e7e2e0_43.sources check_1bd7a1e7e2e0_43.criterion = .yes) ∧
    (review check_1bd7a1e7e2e0_43 e = .applyLocal action ↔ ready check_1bd7a1e7e2e0_43 e ∧
      e.provision check_1bd7a1e7e2e0_43.sources check_1bd7a1e7e2e0_43.criterion = .no ∧
      ∃ c, check_1bd7a1e7e2e0_43.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_1bd7a1e7e2e0_43 e action
example : tests check_1bd7a1e7e2e0_43 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《烟台市养马岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_9f80de44b6b3_24 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_9f80de44b6b3_24 (e : Evidence) (action : String) :
    (review check_9f80de44b6b3_24 e = .refer check_9f80de44b6b3_24.referral ↔
      ready check_9f80de44b6b3_24 e ∧ e.provision check_9f80de44b6b3_24.sources check_9f80de44b6b3_24.criterion = .yes) ∧
    (review check_9f80de44b6b3_24 e = .applyLocal action ↔ ready check_9f80de44b6b3_24 e ∧
      e.provision check_9f80de44b6b3_24.sources check_9f80de44b6b3_24.criterion = .no ∧
      ∃ c, check_9f80de44b6b3_24.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_9f80de44b6b3_24 e action
example : tests check_9f80de44b6b3_24 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_b4325cb4e769_40 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已规定法律责任的", "适用其规定", none⟩
theorem rule_b4325cb4e769_40 (e : Evidence) (action : String) :
    (review check_b4325cb4e769_40 e = .refer check_b4325cb4e769_40.referral ↔
      ready check_b4325cb4e769_40 e ∧ e.provision check_b4325cb4e769_40.sources check_b4325cb4e769_40.criterion = .yes) ∧
    (review check_b4325cb4e769_40 e = .applyLocal action ↔ ready check_b4325cb4e769_40 e ∧
      e.provision check_b4325cb4e769_40.sources check_b4325cb4e769_40.criterion = .no ∧
      ∃ c, check_b4325cb4e769_40.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_b4325cb4e769_40 e action
example : tests check_b4325cb4e769_40 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_6401d47f0ce9_34 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_6401d47f0ce9_34 (e : Evidence) (action : String) :
    (review check_6401d47f0ce9_34 e = .refer check_6401d47f0ce9_34.referral ↔
      ready check_6401d47f0ce9_34 e ∧ e.provision check_6401d47f0ce9_34.sources check_6401d47f0ce9_34.criterion = .yes) ∧
    (review check_6401d47f0ce9_34 e = .applyLocal action ↔ ready check_6401d47f0ce9_34 e ∧
      e.provision check_6401d47f0ce9_34.sources check_6401d47f0ce9_34.criterion = .no ∧
      ∃ c, check_6401d47f0ce9_34.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_6401d47f0ce9_34 e action
example : tests check_6401d47f0ce9_34 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《烟台市芝罘岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_80597f13aeed_23 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_80597f13aeed_23 (e : Evidence) (action : String) :
    (review check_80597f13aeed_23 e = .refer check_80597f13aeed_23.referral ↔
      ready check_80597f13aeed_23 e ∧ e.provision check_80597f13aeed_23.sources check_80597f13aeed_23.criterion = .yes) ∧
    (review check_80597f13aeed_23 e = .applyLocal action ↔ ready check_80597f13aeed_23 e ∧
      e.provision check_80597f13aeed_23.sources check_80597f13aeed_23.criterion = .no ∧
      ∃ c, check_80597f13aeed_23.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_80597f13aeed_23 e action
example : tests check_80597f13aeed_23 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《烟台市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d7058c5ef6
原文节选
第十八条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_d9ce413369ea_18 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_d9ce413369ea_18 (e : Evidence) (action : String) :
    (review check_d9ce413369ea_18 e = .refer check_d9ce413369ea_18.referral ↔
      ready check_d9ce413369ea_18 e ∧ e.provision check_d9ce413369ea_18.sources check_d9ce413369ea_18.criterion = .yes) ∧
    (review check_d9ce413369ea_18 e = .applyLocal action ↔ ready check_d9ce413369ea_18 e ∧
      e.provision check_d9ce413369ea_18.sources check_d9ce413369ea_18.criterion = .no ∧
      ∃ c, check_d9ce413369ea_18.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_d9ce413369ea_18 e action
example : tests check_d9ce413369ea_18 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
