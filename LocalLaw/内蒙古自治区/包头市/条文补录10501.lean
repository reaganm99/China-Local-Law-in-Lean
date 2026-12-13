import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第五十九条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国水法》、国务院《供水条例》、《节约用水条例》等有关法律、法规已作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_dd076b7da067_59 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国生态环境法典》、《中华人民共和国水法》、国务院《供水条例》、《节约用水条例》等有关法律、法规", "已作出具体处罚规定的", "从其规定", none⟩
theorem rule_dd076b7da067_59 (e : Evidence) (action : String) :
    (review check_dd076b7da067_59 e = .refer check_dd076b7da067_59.referral ↔
      ready check_dd076b7da067_59 e ∧ e.provision check_dd076b7da067_59.sources check_dd076b7da067_59.criterion = .yes) ∧
    (review check_dd076b7da067_59 e = .applyLocal action ↔ ready check_dd076b7da067_59 e ∧
      e.provision check_dd076b7da067_59.sources check_dd076b7da067_59.criterion = .no ∧
      ∃ c, check_dd076b7da067_59.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_dd076b7da067_59 e action
example : tests check_dd076b7da067_59 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《包头市南海子湿地自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dcf3c176fc
原文节选
第十八条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国湿地保护法》、《中华人民共和国自然保护区条例》、《内蒙古自治区湿地保护条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_f60b14a063bb_18 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国生态环境法典》、《中华人民共和国湿地保护法》、《中华人民共和国自然保护区条例》、《内蒙古自治区湿地保护条例》等有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_f60b14a063bb_18 (e : Evidence) (action : String) :
    (review check_f60b14a063bb_18 e = .refer check_f60b14a063bb_18.referral ↔
      ready check_f60b14a063bb_18 e ∧ e.provision check_f60b14a063bb_18.sources check_f60b14a063bb_18.criterion = .yes) ∧
    (review check_f60b14a063bb_18 e = .applyLocal action ↔ ready check_f60b14a063bb_18 e ∧
      e.provision check_f60b14a063bb_18.sources check_f60b14a063bb_18.criterion = .no ∧
      ∃ c, check_f60b14a063bb_18.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_f60b14a063bb_18 e action
example : tests check_f60b14a063bb_18 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
原文节选
第二十七条（节选）　违反本条例规定，国务院《地名管理条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_be39493878b4_27 : Rule :=
  ⟨"违反本条例规定", "国务院《地名管理条例》等有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_be39493878b4_27 (e : Evidence) (action : String) :
    (review check_be39493878b4_27 e = .refer check_be39493878b4_27.referral ↔
      ready check_be39493878b4_27 e ∧ e.provision check_be39493878b4_27.sources check_be39493878b4_27.criterion = .yes) ∧
    (review check_be39493878b4_27 e = .applyLocal action ↔ ready check_be39493878b4_27 e ∧
      e.provision check_be39493878b4_27.sources check_be39493878b4_27.criterion = .no ∧
      ∃ c, check_be39493878b4_27.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_be39493878b4_27 e action
example : tests check_be39493878b4_27 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第三十五条（节选）　违反本条例规定的行为，国务院《城市绿化条例》、《内蒙古自治区城镇绿化条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_fb6ea4ccd338_35 : Rule :=
  ⟨"违反本条例规定的行为", "国务院《城市绿化条例》、《内蒙古自治区城镇绿化条例》等有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_fb6ea4ccd338_35 (e : Evidence) (action : String) :
    (review check_fb6ea4ccd338_35 e = .refer check_fb6ea4ccd338_35.referral ↔
      ready check_fb6ea4ccd338_35 e ∧ e.provision check_fb6ea4ccd338_35.sources check_fb6ea4ccd338_35.criterion = .yes) ∧
    (review check_fb6ea4ccd338_35 e = .applyLocal action ↔ ready check_fb6ea4ccd338_35 e ∧
      e.provision check_fb6ea4ccd338_35.sources check_fb6ea4ccd338_35.criterion = .no ∧
      ∃ c, check_fb6ea4ccd338_35.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_fb6ea4ccd338_35 e action
example : tests check_fb6ea4ccd338_35 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文节选
第四十一条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》、《内蒙古自治区大气污染防治条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_c5a1cc5473a8_41 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国生态环境法典》、《内蒙古自治区大气污染防治条例》等有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_c5a1cc5473a8_41 (e : Evidence) (action : String) :
    (review check_c5a1cc5473a8_41 e = .refer check_c5a1cc5473a8_41.referral ↔
      ready check_c5a1cc5473a8_41 e ∧ e.provision check_c5a1cc5473a8_41.sources check_c5a1cc5473a8_41.criterion = .yes) ∧
    (review check_c5a1cc5473a8_41 e = .applyLocal action ↔ ready check_c5a1cc5473a8_41 e ∧
      e.provision check_c5a1cc5473a8_41.sources check_c5a1cc5473a8_41.criterion = .no ∧
      ∃ c, check_c5a1cc5473a8_41.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_c5a1cc5473a8_41 e action
example : tests check_c5a1cc5473a8_41 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第三十六条（节选）　违反本条例规定的行为，《中华人民共和国气象法》、国务院《气象灾害防御条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_fbcaefad7311_36 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国气象法》、国务院《气象灾害防御条例》等有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_fbcaefad7311_36 (e : Evidence) (action : String) :
    (review check_fbcaefad7311_36 e = .refer check_fbcaefad7311_36.referral ↔
      ready check_fbcaefad7311_36 e ∧ e.provision check_fbcaefad7311_36.sources check_fbcaefad7311_36.criterion = .yes) ∧
    (review check_fbcaefad7311_36 e = .applyLocal action ↔ ready check_fbcaefad7311_36 e ∧
      e.provision check_fbcaefad7311_36.sources check_fbcaefad7311_36.criterion = .no ∧
      ∃ c, check_fbcaefad7311_36.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_fbcaefad7311_36 e action
example : tests check_fbcaefad7311_36 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第三十三条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国水土保持法》、《中华人民共和国黄河保护法》等有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_c36a0377ffda_33 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国生态环境法典》、《中华人民共和国水土保持法》、《中华人民共和国黄河保护法》等有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_c36a0377ffda_33 (e : Evidence) (action : String) :
    (review check_c36a0377ffda_33 e = .refer check_c36a0377ffda_33.referral ↔
      ready check_c36a0377ffda_33 e ∧ e.provision check_c36a0377ffda_33.sources check_c36a0377ffda_33.criterion = .yes) ∧
    (review check_c36a0377ffda_33 e = .applyLocal action ↔ ready check_c36a0377ffda_33 e ∧
      e.provision check_c36a0377ffda_33.sources check_c36a0377ffda_33.criterion = .no ∧
      ∃ c, check_c36a0377ffda_33.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_c36a0377ffda_33 e action
example : tests check_c36a0377ffda_33 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第四十五条（节选）　违反本条例规定的行为，国务院《城镇燃气管理条例》、《内蒙古自治区燃气管理条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_7ab5320e6888_45 : Rule :=
  ⟨"违反本条例规定的行为", "国务院《城镇燃气管理条例》、《内蒙古自治区燃气管理条例》等有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_7ab5320e6888_45 (e : Evidence) (action : String) :
    (review check_7ab5320e6888_45 e = .refer check_7ab5320e6888_45.referral ↔
      ready check_7ab5320e6888_45 e ∧ e.provision check_7ab5320e6888_45.sources check_7ab5320e6888_45.criterion = .yes) ∧
    (review check_7ab5320e6888_45 e = .applyLocal action ↔ ready check_7ab5320e6888_45 e ∧
      e.provision check_7ab5320e6888_45.sources check_7ab5320e6888_45.criterion = .no ∧
      ∃ c, check_7ab5320e6888_45.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_7ab5320e6888_45 e action
example : tests check_7ab5320e6888_45 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文节选
第二十八条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规已经作出具体处罚规定的，从其规定。
有外部责任规定时转引
-/
def check_bf934df222ff_28 : Rule :=
  ⟨"违反本条例规定的行为", "《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规", "已经作出具体处罚规定的", "从其规定", none⟩
theorem rule_bf934df222ff_28 (e : Evidence) (action : String) :
    (review check_bf934df222ff_28 e = .refer check_bf934df222ff_28.referral ↔
      ready check_bf934df222ff_28 e ∧ e.provision check_bf934df222ff_28.sources check_bf934df222ff_28.criterion = .yes) ∧
    (review check_bf934df222ff_28 e = .applyLocal action ↔ ready check_bf934df222ff_28 e ∧
      e.provision check_bf934df222ff_28.sources check_bf934df222ff_28.criterion = .no ∧
      ∃ c, check_bf934df222ff_28.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_bf934df222ff_28 e action
example : tests check_bf934df222ff_28 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
