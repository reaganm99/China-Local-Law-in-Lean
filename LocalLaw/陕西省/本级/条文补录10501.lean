import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第七十四条（节选）　违反本条例规定的行为，法律、法规有处罚处理规定的，从其规定。
有外部责任规定时转引
-/
def check_7d5f79c19065_74 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "有处罚处理规定的", "从其规定", none⟩
theorem rule_7d5f79c19065_74 (e : Evidence) (action : String) :
    (review check_7d5f79c19065_74 e = .refer check_7d5f79c19065_74.referral ↔
      ready check_7d5f79c19065_74 e ∧ e.provision check_7d5f79c19065_74.sources check_7d5f79c19065_74.criterion = .yes) ∧
    (review check_7d5f79c19065_74 e = .applyLocal action ↔ ready check_7d5f79c19065_74 e ∧
      e.provision check_7d5f79c19065_74.sources check_7d5f79c19065_74.criterion = .no ∧
      ∃ c, check_7d5f79c19065_74.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_7d5f79c19065_74 e action
example : tests check_7d5f79c19065_74 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
原文节选
第二十七条（节选）　违反本办法规定的行为，《中华人民共和国农村土地承包法》和国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_f9e96bf302b1_27 : Rule :=
  ⟨"违反本办法规定的行为", "《中华人民共和国农村土地承包法》和国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_f9e96bf302b1_27 (e : Evidence) (action : String) :
    (review check_f9e96bf302b1_27 e = .refer check_f9e96bf302b1_27.referral ↔
      ready check_f9e96bf302b1_27 e ∧ e.provision check_f9e96bf302b1_27.sources check_f9e96bf302b1_27.criterion = .yes) ∧
    (review check_f9e96bf302b1_27 e = .applyLocal action ↔ ready check_f9e96bf302b1_27 e ∧
      e.provision check_f9e96bf302b1_27.sources check_f9e96bf302b1_27.criterion = .no ∧
      ∃ c, check_f9e96bf302b1_27.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_f9e96bf302b1_27 e action
example : tests check_f9e96bf302b1_27 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第五十六条（节选）　违反本办法规定的行为，法律、法规已有处罚、处理规定的，从其规定。
有外部责任规定时转引
-/
def check_22c99d627fbe_56 : Rule :=
  ⟨"违反本办法规定的行为", "法律、法规", "已有处罚、处理规定的", "从其规定", none⟩
theorem rule_22c99d627fbe_56 (e : Evidence) (action : String) :
    (review check_22c99d627fbe_56 e = .refer check_22c99d627fbe_56.referral ↔
      ready check_22c99d627fbe_56 e ∧ e.provision check_22c99d627fbe_56.sources check_22c99d627fbe_56.criterion = .yes) ∧
    (review check_22c99d627fbe_56 e = .applyLocal action ↔ ready check_22c99d627fbe_56 e ∧
      e.provision check_22c99d627fbe_56.sources check_22c99d627fbe_56.criterion = .no ∧
      ∃ c, check_22c99d627fbe_56.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_22c99d627fbe_56 e action
example : tests check_22c99d627fbe_56 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第四十七条（节选）　违反本办法规定，《中华人民共和国草原法》和其他法律、法规有处罚规定的，按照其规定执行。
有外部责任规定时转引
-/
def check_f7d01ea47b07_47 : Rule :=
  ⟨"违反本办法规定", "《中华人民共和国草原法》和其他法律、法规", "有处罚规定的", "按照其规定执行", none⟩
theorem rule_f7d01ea47b07_47 (e : Evidence) (action : String) :
    (review check_f7d01ea47b07_47 e = .refer check_f7d01ea47b07_47.referral ↔
      ready check_f7d01ea47b07_47 e ∧ e.provision check_f7d01ea47b07_47.sources check_f7d01ea47b07_47.criterion = .yes) ∧
    (review check_f7d01ea47b07_47 e = .applyLocal action ↔ ready check_f7d01ea47b07_47 e ∧
      e.provision check_f7d01ea47b07_47.sources check_f7d01ea47b07_47.criterion = .no ∧
      ∃ c, check_f7d01ea47b07_47.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_f7d01ea47b07_47 e action
example : tests check_f7d01ea47b07_47 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文节选
第三十九条（节选）　违反本条例规定的其他行为，法律、法规已有处罚、处理规定的，从其规定。
有外部责任规定时转引
-/
def check_d97334135891_39 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、法规", "已有处罚、处理规定的", "从其规定", none⟩
theorem rule_d97334135891_39 (e : Evidence) (action : String) :
    (review check_d97334135891_39 e = .refer check_d97334135891_39.referral ↔
      ready check_d97334135891_39 e ∧ e.provision check_d97334135891_39.sources check_d97334135891_39.criterion = .yes) ∧
    (review check_d97334135891_39 e = .applyLocal action ↔ ready check_d97334135891_39 e ∧
      e.provision check_d97334135891_39.sources check_d97334135891_39.criterion = .no ∧
      ∃ c, check_d97334135891_39.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_d97334135891_39 e action
example : tests check_d97334135891_39 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第四十四条（节选）　违反本条例规定的行为，《中华人民共和国气象法》、国务院《气象灾害防御条例》等法律、法规已有处罚规定的，依照其规定予以处罚。
有外部责任规定时转引
-/
def check_12e4d23439a2_44 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国气象法》、国务院《气象灾害防御条例》等法律、法规", "已有处罚规定的", "依照其规定予以处罚", none⟩
theorem rule_12e4d23439a2_44 (e : Evidence) (action : String) :
    (review check_12e4d23439a2_44 e = .refer check_12e4d23439a2_44.referral ↔
      ready check_12e4d23439a2_44 e ∧ e.provision check_12e4d23439a2_44.sources check_12e4d23439a2_44.criterion = .yes) ∧
    (review check_12e4d23439a2_44 e = .applyLocal action ↔ ready check_12e4d23439a2_44 e ∧
      e.provision check_12e4d23439a2_44.sources check_12e4d23439a2_44.criterion = .no ∧
      ∃ c, check_12e4d23439a2_44.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_12e4d23439a2_44 e action
example : tests check_12e4d23439a2_44 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《陕西省财政预算执行情况及其他财政收支情况审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a417db4
原文节选
第十七条（节选）　违反本条例规定的行为，法律、其他法规已有处理、处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_e77297139ef6_17 : Rule :=
  ⟨"违反本条例规定的行为", "法律、其他法规", "已有处理、处罚规定的", "从其规定", none⟩
theorem rule_e77297139ef6_17 (e : Evidence) (action : String) :
    (review check_e77297139ef6_17 e = .refer check_e77297139ef6_17.referral ↔
      ready check_e77297139ef6_17 e ∧ e.provision check_e77297139ef6_17.sources check_e77297139ef6_17.criterion = .yes) ∧
    (review check_e77297139ef6_17 e = .applyLocal action ↔ ready check_e77297139ef6_17 e ∧
      e.provision check_e77297139ef6_17.sources check_e77297139ef6_17.criterion = .no ∧
      ∃ c, check_e77297139ef6_17.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_e77297139ef6_17 e action
example : tests check_e77297139ef6_17 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
