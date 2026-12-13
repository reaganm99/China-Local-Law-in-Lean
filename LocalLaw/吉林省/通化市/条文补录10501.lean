import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第四十一条（节选）　违反本条例，法律、行政法规已规定法律责任的，依照其规定执行。
有外部责任规定时转引
-/
def check_85df2b7f3237_41 : Rule :=
  ⟨"违反本条例", "法律、行政法规", "已规定法律责任的", "依照其规定执行", none⟩
theorem rule_85df2b7f3237_41 (e : Evidence) (action : String) :
    (review check_85df2b7f3237_41 e = .refer check_85df2b7f3237_41.referral ↔
      ready check_85df2b7f3237_41 e ∧ e.provision check_85df2b7f3237_41.sources check_85df2b7f3237_41.criterion = .yes) ∧
    (review check_85df2b7f3237_41 e = .applyLocal action ↔ ready check_85df2b7f3237_41 e ∧
      e.provision check_85df2b7f3237_41.sources check_85df2b7f3237_41.criterion = .no ∧
      ∃ c, check_85df2b7f3237_41.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_85df2b7f3237_41 e action
example : tests check_85df2b7f3237_41 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第五十三条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，依照其规定执行。
有外部责任规定时转引
-/
def check_bd5c2bb2fe08_53 : Rule :=
  ⟨"违反本条例规定的行为", "法律法规", "已规定法律责任的", "依照其规定执行", none⟩
theorem rule_bd5c2bb2fe08_53 (e : Evidence) (action : String) :
    (review check_bd5c2bb2fe08_53 e = .refer check_bd5c2bb2fe08_53.referral ↔
      ready check_bd5c2bb2fe08_53 e ∧ e.provision check_bd5c2bb2fe08_53.sources check_bd5c2bb2fe08_53.criterion = .yes) ∧
    (review check_bd5c2bb2fe08_53 e = .applyLocal action ↔ ready check_bd5c2bb2fe08_53 e ∧
      e.provision check_bd5c2bb2fe08_53.sources check_bd5c2bb2fe08_53.criterion = .no ∧
      ∃ c, check_bd5c2bb2fe08_53.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_bd5c2bb2fe08_53 e action
example : tests check_bd5c2bb2fe08_53 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第三十三条（节选）　违反本条例规定，法律法规已规定法律责任的，按照有关法律法规执行。
有外部责任规定时转引
-/
def check_8f5c0d76b74b_33 : Rule :=
  ⟨"违反本条例规定", "法律法规", "已规定法律责任的", "按照有关法律法规执行", none⟩
theorem rule_8f5c0d76b74b_33 (e : Evidence) (action : String) :
    (review check_8f5c0d76b74b_33 e = .refer check_8f5c0d76b74b_33.referral ↔
      ready check_8f5c0d76b74b_33 e ∧ e.provision check_8f5c0d76b74b_33.sources check_8f5c0d76b74b_33.criterion = .yes) ∧
    (review check_8f5c0d76b74b_33 e = .applyLocal action ↔ ready check_8f5c0d76b74b_33 e ∧
      e.provision check_8f5c0d76b74b_33.sources check_8f5c0d76b74b_33.criterion = .no ∧
      ∃ c, check_8f5c0d76b74b_33.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_8f5c0d76b74b_33 e action
example : tests check_8f5c0d76b74b_33 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第四十三条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，依照其规定执行。
有外部责任规定时转引
-/
def check_4c18786bd49a_43 : Rule :=
  ⟨"违反本条例规定的行为", "法律法规", "已规定法律责任的", "依照其规定执行", none⟩
theorem rule_4c18786bd49a_43 (e : Evidence) (action : String) :
    (review check_4c18786bd49a_43 e = .refer check_4c18786bd49a_43.referral ↔
      ready check_4c18786bd49a_43 e ∧ e.provision check_4c18786bd49a_43.sources check_4c18786bd49a_43.criterion = .yes) ∧
    (review check_4c18786bd49a_43 e = .applyLocal action ↔ ready check_4c18786bd49a_43 e ∧
      e.provision check_4c18786bd49a_43.sources check_4c18786bd49a_43.criterion = .no ∧
      ∃ c, check_4c18786bd49a_43.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_4c18786bd49a_43 e action
example : tests check_4c18786bd49a_43 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
