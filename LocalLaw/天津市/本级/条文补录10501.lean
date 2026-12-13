import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第六十条（节选）　违反本条例规定的行为，《中华人民共和国妇女权益保障法》等法律、法规已有处理规定的，从其规定。
有外部责任规定时转引
-/
def check_a245b9d067f2_60 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国妇女权益保障法》等法律、法规", "已有处理规定的", "从其规定", none⟩
theorem rule_a245b9d067f2_60 (e : Evidence) (action : String) :
    (review check_a245b9d067f2_60 e = .refer check_a245b9d067f2_60.referral ↔
      ready check_a245b9d067f2_60 e ∧ e.provision check_a245b9d067f2_60.sources check_a245b9d067f2_60.criterion = .yes) ∧
    (review check_a245b9d067f2_60 e = .applyLocal action ↔ ready check_a245b9d067f2_60 e ∧
      e.provision check_a245b9d067f2_60.sources check_a245b9d067f2_60.criterion = .no ∧
      ∃ c, check_a245b9d067f2_60.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_a245b9d067f2_60 e action
example : tests check_a245b9d067f2_60 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第六十五条（节选）　违反本条例规定的行为，《中华人民共和国安全生产法》等有关法律、行政法规已有处理规定的，从其规定。
有外部责任规定时转引
-/
def check_7628bfb9f148_65 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国安全生产法》等有关法律、行政法规", "已有处理规定的", "从其规定", none⟩
theorem rule_7628bfb9f148_65 (e : Evidence) (action : String) :
    (review check_7628bfb9f148_65 e = .refer check_7628bfb9f148_65.referral ↔
      ready check_7628bfb9f148_65 e ∧ e.provision check_7628bfb9f148_65.sources check_7628bfb9f148_65.criterion = .yes) ∧
    (review check_7628bfb9f148_65 e = .applyLocal action ↔ ready check_7628bfb9f148_65 e ∧
      e.provision check_7628bfb9f148_65.sources check_7628bfb9f148_65.criterion = .no ∧
      ∃ c, check_7628bfb9f148_65.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_7628bfb9f148_65 e action
example : tests check_7628bfb9f148_65 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文节选
第三十一条（节选）　违反本条例规定的其他行为，法律、行政法规已作出明确处罚规定的，依其规定。
有外部责任规定时转引
-/
def check_33053375771f_31 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、行政法规", "已作出明确处罚规定的", "依其规定", none⟩
theorem rule_33053375771f_31 (e : Evidence) (action : String) :
    (review check_33053375771f_31 e = .refer check_33053375771f_31.referral ↔
      ready check_33053375771f_31 e ∧ e.provision check_33053375771f_31.sources check_33053375771f_31.criterion = .yes) ∧
    (review check_33053375771f_31 e = .applyLocal action ↔ ready check_33053375771f_31 e ∧
      e.provision check_33053375771f_31.sources check_33053375771f_31.criterion = .no ∧
      ∃ c, check_33053375771f_31.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_33053375771f_31 e action
example : tests check_33053375771f_31 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第七十三条（节选）　违反本条例规定的行为，《中华人民共和国突发事件应对法》等有关法律、法规已有处理规定的，从其规定。
有外部责任规定时转引
-/
def check_17aebc376d83_73 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国突发事件应对法》等有关法律、法规", "已有处理规定的", "从其规定", none⟩
theorem rule_17aebc376d83_73 (e : Evidence) (action : String) :
    (review check_17aebc376d83_73 e = .refer check_17aebc376d83_73.referral ↔
      ready check_17aebc376d83_73 e ∧ e.provision check_17aebc376d83_73.sources check_17aebc376d83_73.criterion = .yes) ∧
    (review check_17aebc376d83_73 e = .applyLocal action ↔ ready check_17aebc376d83_73 e ∧
      e.provision check_17aebc376d83_73.sources check_17aebc376d83_73.criterion = .no ∧
      ∃ c, check_17aebc376d83_73.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_17aebc376d83_73 e action
example : tests check_17aebc376d83_73 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第四十五条（节选）　违反本条例规定，《中华人民共和国非物质文化遗产法》及其他有关法律、行政法规已有处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_15cc1f10c5cf_45 : Rule :=
  ⟨"违反本条例规定", "《中华人民共和国非物质文化遗产法》及其他有关法律、行政法规", "已有处罚规定的", "从其规定", none⟩
theorem rule_15cc1f10c5cf_45 (e : Evidence) (action : String) :
    (review check_15cc1f10c5cf_45 e = .refer check_15cc1f10c5cf_45.referral ↔
      ready check_15cc1f10c5cf_45 e ∧ e.provision check_15cc1f10c5cf_45.sources check_15cc1f10c5cf_45.criterion = .yes) ∧
    (review check_15cc1f10c5cf_45 e = .applyLocal action ↔ ready check_15cc1f10c5cf_45 e ∧
      e.provision check_15cc1f10c5cf_45.sources check_15cc1f10c5cf_45.criterion = .no ∧
      ∃ c, check_15cc1f10c5cf_45.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_15cc1f10c5cf_45 e action
example : tests check_15cc1f10c5cf_45 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
