import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第七十六条（节选）　违反本办法规定的其他行为，法律、法规已有处分、处罚规定的，依照其规定给予处分、处罚。
有外部责任规定时转引
-/
def check_c2c340bb3ca0_76 : Rule :=
  ⟨"违反本办法规定的其他行为", "法律、法规", "已有处分、处罚规定的", "依照其规定给予处分、处罚", none⟩
theorem rule_c2c340bb3ca0_76 (e : Evidence) (action : String) :
    (review check_c2c340bb3ca0_76 e = .refer check_c2c340bb3ca0_76.referral ↔
      ready check_c2c340bb3ca0_76 e ∧ e.provision check_c2c340bb3ca0_76.sources check_c2c340bb3ca0_76.criterion = .yes) ∧
    (review check_c2c340bb3ca0_76 e = .applyLocal action ↔ ready check_c2c340bb3ca0_76 e ∧
      e.provision check_c2c340bb3ca0_76.sources check_c2c340bb3ca0_76.criterion = .no ∧
      ∃ c, check_c2c340bb3ca0_76.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_c2c340bb3ca0_76 e action
example : tests check_c2c340bb3ca0_76 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第五十三条（节选）　违反本办法规定的其他行为，法律、法规已有处分、处罚规定的，依照其规定给予处分、处罚。
有外部责任规定时转引
-/
def check_2baa97a9bbce_53 : Rule :=
  ⟨"违反本办法规定的其他行为", "法律、法规", "已有处分、处罚规定的", "依照其规定给予处分、处罚", none⟩
theorem rule_2baa97a9bbce_53 (e : Evidence) (action : String) :
    (review check_2baa97a9bbce_53 e = .refer check_2baa97a9bbce_53.referral ↔
      ready check_2baa97a9bbce_53 e ∧ e.provision check_2baa97a9bbce_53.sources check_2baa97a9bbce_53.criterion = .yes) ∧
    (review check_2baa97a9bbce_53 e = .applyLocal action ↔ ready check_2baa97a9bbce_53 e ∧
      e.provision check_2baa97a9bbce_53.sources check_2baa97a9bbce_53.criterion = .no ∧
      ∃ c, check_2baa97a9bbce_53.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_2baa97a9bbce_53 e action
example : tests check_2baa97a9bbce_53 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第九十一条（节选）　违反本条例规定的其他行为，法律、法规已有处分、处罚规定的，依照其规定给予处分、处罚。
有外部责任规定时转引
-/
def check_88912db05c36_91 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "已有处分、处罚规定的", "依照其规定给予处分、处罚", none⟩
theorem rule_88912db05c36_91 (e : Evidence) (action : String) :
    (review check_88912db05c36_91 e = .refer check_88912db05c36_91.referral ↔
      ready check_88912db05c36_91 e ∧ e.provision check_88912db05c36_91.sources check_88912db05c36_91.criterion = .yes) ∧
    (review check_88912db05c36_91 e = .applyLocal action ↔ ready check_88912db05c36_91 e ∧
      e.provision check_88912db05c36_91.sources check_88912db05c36_91.criterion = .no ∧
      ∃ c, check_88912db05c36_91.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_88912db05c36_91 e action
example : tests check_88912db05c36_91 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
