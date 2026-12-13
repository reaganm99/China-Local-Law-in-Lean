import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第四十九条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，按照其规定予以处罚。
有外部责任规定时转引
-/
def check_1445905ad4fa_49 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律法规", "已有处罚规定的", "按照其规定予以处罚", none⟩
theorem rule_1445905ad4fa_49 (e : Evidence) (action : String) :
    (review check_1445905ad4fa_49 e = .refer check_1445905ad4fa_49.referral ↔
      ready check_1445905ad4fa_49 e ∧ e.provision check_1445905ad4fa_49.sources check_1445905ad4fa_49.criterion = .yes) ∧
    (review check_1445905ad4fa_49 e = .applyLocal action ↔ ready check_1445905ad4fa_49 e ∧
      e.provision check_1445905ad4fa_49.sources check_1445905ad4fa_49.criterion = .no ∧
      ∃ c, check_1445905ad4fa_49.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_1445905ad4fa_49 e action
example : tests check_1445905ad4fa_49 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第二十六条（节选）　违反本条例的行为，法律、法规已经规定法律责任的，依照其规定给予处罚。
有外部责任规定时转引
-/
def check_c66e1fa99fdb_26 : Rule :=
  ⟨"违反本条例的行为", "法律、法规", "已经规定法律责任的", "依照其规定给予处罚", none⟩
theorem rule_c66e1fa99fdb_26 (e : Evidence) (action : String) :
    (review check_c66e1fa99fdb_26 e = .refer check_c66e1fa99fdb_26.referral ↔
      ready check_c66e1fa99fdb_26 e ∧ e.provision check_c66e1fa99fdb_26.sources check_c66e1fa99fdb_26.criterion = .yes) ∧
    (review check_c66e1fa99fdb_26 e = .applyLocal action ↔ ready check_c66e1fa99fdb_26 e ∧
      e.provision check_c66e1fa99fdb_26.sources check_c66e1fa99fdb_26.criterion = .no ∧
      ∃ c, check_c66e1fa99fdb_26.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_c66e1fa99fdb_26 e action
example : tests check_c66e1fa99fdb_26 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
