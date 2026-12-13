import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文节选
第四十三条（节选）　违反本条例规定的行为，国务院《物业管理条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_c3302dcfc62a_43 : Rule :=
  ⟨"违反本条例规定的行为", "国务院《物业管理条例》等国家有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_c3302dcfc62a_43 (e : Evidence) (action : String) :
    (review check_c3302dcfc62a_43 e = .refer check_c3302dcfc62a_43.referral ↔
      ready check_c3302dcfc62a_43 e ∧ e.provision check_c3302dcfc62a_43.sources check_c3302dcfc62a_43.criterion = .yes) ∧
    (review check_c3302dcfc62a_43 e = .applyLocal action ↔ ready check_c3302dcfc62a_43 e ∧
      e.provision check_c3302dcfc62a_43.sources check_c3302dcfc62a_43.criterion = .no ∧
      ∃ c, check_c3302dcfc62a_43.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_c3302dcfc62a_43 e action
example : tests check_c3302dcfc62a_43 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文节选
第二十八条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》和有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_f521d3dd0251_28 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国生态环境法典》和有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_f521d3dd0251_28 (e : Evidence) (action : String) :
    (review check_f521d3dd0251_28 e = .refer check_f521d3dd0251_28.referral ↔
      ready check_f521d3dd0251_28 e ∧ e.provision check_f521d3dd0251_28.sources check_f521d3dd0251_28.criterion = .yes) ∧
    (review check_f521d3dd0251_28 e = .applyLocal action ↔ ready check_f521d3dd0251_28 e ∧
      e.provision check_f521d3dd0251_28.sources check_f521d3dd0251_28.criterion = .no ∧
      ∃ c, check_f521d3dd0251_28.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_f521d3dd0251_28 e action
example : tests check_f521d3dd0251_28 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第三十七条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》和有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_57ba10c74ad3_37 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国生态环境法典》和有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_57ba10c74ad3_37 (e : Evidence) (action : String) :
    (review check_57ba10c74ad3_37 e = .refer check_57ba10c74ad3_37.referral ↔
      ready check_57ba10c74ad3_37 e ∧ e.provision check_57ba10c74ad3_37.sources check_57ba10c74ad3_37.criterion = .yes) ∧
    (review check_57ba10c74ad3_37 e = .applyLocal action ↔ ready check_57ba10c74ad3_37 e ∧
      e.provision check_57ba10c74ad3_37.sources check_57ba10c74ad3_37.criterion = .no ∧
      ∃ c, check_57ba10c74ad3_37.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_57ba10c74ad3_37 e action
example : tests check_57ba10c74ad3_37 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第三十三条（节选）　违反本条例规定的行为，《中华人民共和国水法》等有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_8e3948ef8961_33 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国水法》等有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_8e3948ef8961_33 (e : Evidence) (action : String) :
    (review check_8e3948ef8961_33 e = .refer check_8e3948ef8961_33.referral ↔
      ready check_8e3948ef8961_33 e ∧ e.provision check_8e3948ef8961_33.sources check_8e3948ef8961_33.criterion = .yes) ∧
    (review check_8e3948ef8961_33 e = .applyLocal action ↔ ready check_8e3948ef8961_33 e ∧
      e.provision check_8e3948ef8961_33.sources check_8e3948ef8961_33.criterion = .no ∧
      ∃ c, check_8e3948ef8961_33.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_8e3948ef8961_33 e action
example : tests check_8e3948ef8961_33 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
原文节选
第二十八条（节选）　违反本条例规定的行为，《中华人民共和国黄河保护法》《中华人民共和国河道管理条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_913cf19ad073_28 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国黄河保护法》《中华人民共和国河道管理条例》等有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_913cf19ad073_28 (e : Evidence) (action : String) :
    (review check_913cf19ad073_28 e = .refer check_913cf19ad073_28.referral ↔
      ready check_913cf19ad073_28 e ∧ e.provision check_913cf19ad073_28.sources check_913cf19ad073_28.criterion = .yes) ∧
    (review check_913cf19ad073_28 e = .applyLocal action ↔ ready check_913cf19ad073_28 e ∧
      e.provision check_913cf19ad073_28.sources check_913cf19ad073_28.criterion = .no ∧
      ∃ c, check_913cf19ad073_28.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_913cf19ad073_28 e action
example : tests check_913cf19ad073_28 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
