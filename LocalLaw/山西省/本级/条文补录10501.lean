import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第四十二条（节选）　违反本办法规定，《中华人民共和国老年人权益保障法》以及其他有关法律、行政法规已有法律责任规定的，从其规定。
有外部责任规定时转引
-/
def check_d192356ce639_42 : Rule :=
  ⟨"违反本办法规定", "《中华人民共和国老年人权益保障法》以及其他有关法律、行政法规", "已有法律责任规定的", "从其规定", none⟩
theorem rule_d192356ce639_42 (e : Evidence) (action : String) :
    (review check_d192356ce639_42 e = .refer check_d192356ce639_42.referral ↔
      ready check_d192356ce639_42 e ∧ e.provision check_d192356ce639_42.sources check_d192356ce639_42.criterion = .yes) ∧
    (review check_d192356ce639_42 e = .applyLocal action ↔ ready check_d192356ce639_42 e ∧
      e.provision check_d192356ce639_42.sources check_d192356ce639_42.criterion = .no ∧
      ∃ c, check_d192356ce639_42.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_d192356ce639_42 e action
example : tests check_d192356ce639_42 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第四十四条（节选）　违反本条例规定，国家《风景名胜区条例》和其他有关法律、法规已经作出处罚规定的，依照其规定处罚。
有外部责任规定时转引
-/
def check_3b799e172a21_44 : Rule :=
  ⟨"违反本条例规定", "国家《风景名胜区条例》和其他有关法律、法规", "已经作出处罚规定的", "依照其规定处罚", none⟩
theorem rule_3b799e172a21_44 (e : Evidence) (action : String) :
    (review check_3b799e172a21_44 e = .refer check_3b799e172a21_44.referral ↔
      ready check_3b799e172a21_44 e ∧ e.provision check_3b799e172a21_44.sources check_3b799e172a21_44.criterion = .yes) ∧
    (review check_3b799e172a21_44 e = .applyLocal action ↔ ready check_3b799e172a21_44 e ∧
      e.provision check_3b799e172a21_44.sources check_3b799e172a21_44.criterion = .no ∧
      ∃ c, check_3b799e172a21_44.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_3b799e172a21_44 e action
example : tests check_3b799e172a21_44 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
