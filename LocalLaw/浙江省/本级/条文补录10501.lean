import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第二十六条（节选）　违反本条例规定，《产品质量法》等法律、行政法规已有处罚规定的，依照法律、行政法规的规定处罚。
有外部责任规定时转引
-/
def check_1987789056d3_26 : Rule :=
  ⟨"违反本条例规定", "《产品质量法》等法律、行政法规", "已有处罚规定的", "依照法律、行政法规的规定处罚", none⟩
theorem rule_1987789056d3_26 (e : Evidence) (action : String) :
    (review check_1987789056d3_26 e = .refer check_1987789056d3_26.referral ↔
      ready check_1987789056d3_26 e ∧ e.provision check_1987789056d3_26.sources check_1987789056d3_26.criterion = .yes) ∧
    (review check_1987789056d3_26 e = .applyLocal action ↔ ready check_1987789056d3_26 e ∧
      e.provision check_1987789056d3_26.sources check_1987789056d3_26.criterion = .no ∧
      ∃ c, check_1987789056d3_26.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_1987789056d3_26 e action
example : tests check_1987789056d3_26 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第四十条（节选）　违反本条例规定的行为，《中华人民共和国建筑法》等法律、行政法规有处罚规定的，按照《中华人民共和国建筑法》等法律、行政法规的规定处罚。
有外部责任规定时转引
-/
def check_f1f575bc8621_40 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国建筑法》等法律、行政法规", "有处罚规定的", "按照《中华人民共和国建筑法》等法律、行政法规的规定处罚", none⟩
theorem rule_f1f575bc8621_40 (e : Evidence) (action : String) :
    (review check_f1f575bc8621_40 e = .refer check_f1f575bc8621_40.referral ↔
      ready check_f1f575bc8621_40 e ∧ e.provision check_f1f575bc8621_40.sources check_f1f575bc8621_40.criterion = .yes) ∧
    (review check_f1f575bc8621_40 e = .applyLocal action ↔ ready check_f1f575bc8621_40 e ∧
      e.provision check_f1f575bc8621_40.sources check_f1f575bc8621_40.criterion = .no ∧
      ∃ c, check_f1f575bc8621_40.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_f1f575bc8621_40 e action
example : tests check_f1f575bc8621_40 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第三十八条（节选）　违反本条例规定的行为，《中华人民共和国建筑法》等法律、行政法规有处罚规定的，按照《中华人民共和国建筑法》等法律、行政法规的规定处罚。
有外部责任规定时转引
-/
def check_8ef5f872e704_38 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国建筑法》等法律、行政法规", "有处罚规定的", "按照《中华人民共和国建筑法》等法律、行政法规的规定处罚", none⟩
theorem rule_8ef5f872e704_38 (e : Evidence) (action : String) :
    (review check_8ef5f872e704_38 e = .refer check_8ef5f872e704_38.referral ↔
      ready check_8ef5f872e704_38 e ∧ e.provision check_8ef5f872e704_38.sources check_8ef5f872e704_38.criterion = .yes) ∧
    (review check_8ef5f872e704_38 e = .applyLocal action ↔ ready check_8ef5f872e704_38 e ∧
      e.provision check_8ef5f872e704_38.sources check_8ef5f872e704_38.criterion = .no ∧
      ∃ c, check_8ef5f872e704_38.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_8ef5f872e704_38 e action
example : tests check_8ef5f872e704_38 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第五十二条（节选）　违反本条例规定的行为，国务院《物业管理条例》及其他有关法律、法规已有处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_5c9164b4ade8_52 : Rule :=
  ⟨"违反本条例规定的行为", "国务院《物业管理条例》及其他有关法律、法规", "已有处罚规定的", "从其规定", none⟩
theorem rule_5c9164b4ade8_52 (e : Evidence) (action : String) :
    (review check_5c9164b4ade8_52 e = .refer check_5c9164b4ade8_52.referral ↔
      ready check_5c9164b4ade8_52 e ∧ e.provision check_5c9164b4ade8_52.sources check_5c9164b4ade8_52.criterion = .yes) ∧
    (review check_5c9164b4ade8_52 e = .applyLocal action ↔ ready check_5c9164b4ade8_52 e ∧
      e.provision check_5c9164b4ade8_52.sources check_5c9164b4ade8_52.criterion = .no ∧
      ∃ c, check_5c9164b4ade8_52.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_5c9164b4ade8_52 e action
example : tests check_5c9164b4ade8_52 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
