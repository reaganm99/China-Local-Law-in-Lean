import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《甘肃炳灵寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94970872ad4
原文节选
第十一条（节选）　炳灵寺石窟属国有不可移动文物，不得转让、抵押，不得作为企业资产经营。
并列禁止记录核对
-/
def check_7e3216d586dd_11 : Rule :=
  ⟨"炳灵寺石窟属国有不可移动文物，", ["不得转让、抵押", "不得作为企业资产经营"]⟩
theorem rule_7e3216d586dd_11 (e : Evidence) :
    (review check_7e3216d586dd_11 e = .noneOccurred ↔
      check_7e3216d586dd_11.prohibitions ≠ [] ∧ e.scope check_7e3216d586dd_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7e3216d586dd_11.prohibitions, e.occurred s = .no) ∧
    (review check_7e3216d586dd_11 e = .prohibitedSeen ↔
      check_7e3216d586dd_11.prohibitions ≠ [] ∧ e.scope check_7e3216d586dd_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7e3216d586dd_11.prohibitions, e.occurred s = .yes) :=
  outcomes check_7e3216d586dd_11 e
example : tests check_7e3216d586dd_11 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《甘肃省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bed0d363e6c
原文节选
第十九条（节选）　同一市场监督管理部门不得在六个月内对同一生产者按照同一标准生产的同一商标、同一规格型号的产品进行两次以上监督抽查。
单项禁止记录核对
-/
def check_23e5babcda3f_19 : Rule :=
  ⟨"同一市场监督管理部门", ["不得在六个月内对同一生产者按照同一标准生产的同一商标、同一规格型号的产品进行两次以上监督抽查"]⟩
theorem rule_23e5babcda3f_19 (e : Evidence) :
    (review check_23e5babcda3f_19 e = .noneOccurred ↔
      check_23e5babcda3f_19.prohibitions ≠ [] ∧ e.scope check_23e5babcda3f_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_23e5babcda3f_19.prohibitions, e.occurred s = .no) ∧
    (review check_23e5babcda3f_19 e = .prohibitedSeen ↔
      check_23e5babcda3f_19.prohibitions ≠ [] ∧ e.scope check_23e5babcda3f_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_23e5babcda3f_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_23e5babcda3f_19 e
example : tests check_23e5babcda3f_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
原文节选
第三十一条（节选）　任何人不得以劳动收入少、无劳动收入或者其他理由，剥夺、限制或者以其他方式损害妇女在夫妻共同财产、家庭共有财产关系中依法享有的权益。
单项禁止记录核对
-/
def check_572ccde5d809_31 : Rule :=
  ⟨"任何人", ["不得以劳动收入少、无劳动收入或者其他理由，剥夺、限制或者以其他方式损害妇女在夫妻共同财产、家庭共有财产关系中依法享有的权益"]⟩
theorem rule_572ccde5d809_31 (e : Evidence) :
    (review check_572ccde5d809_31 e = .noneOccurred ↔
      check_572ccde5d809_31.prohibitions ≠ [] ∧ e.scope check_572ccde5d809_31.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_572ccde5d809_31.prohibitions, e.occurred s = .no) ∧
    (review check_572ccde5d809_31 e = .prohibitedSeen ↔
      check_572ccde5d809_31.prohibitions ≠ [] ∧ e.scope check_572ccde5d809_31.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_572ccde5d809_31.prohibitions, e.occurred s = .yes) :=
  outcomes check_572ccde5d809_31 e
example : tests check_572ccde5d809_31 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第五十二条（节选）　非宗教团体、非宗教院校、非宗教活动场所、非指定的临时活动地点不得组织、举行宗教活动，不得接受宗教性的捐赠。
并列禁止记录核对
-/
def check_4bc68c1b298e_52 : Rule :=
  ⟨"非宗教团体、非宗教院校、非宗教活动场所、非指定的临时活动地点", ["不得组织、举行宗教活动", "不得接受宗教性的捐赠"]⟩
theorem rule_4bc68c1b298e_52 (e : Evidence) :
    (review check_4bc68c1b298e_52 e = .noneOccurred ↔
      check_4bc68c1b298e_52.prohibitions ≠ [] ∧ e.scope check_4bc68c1b298e_52.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4bc68c1b298e_52.prohibitions, e.occurred s = .no) ∧
    (review check_4bc68c1b298e_52 e = .prohibitedSeen ↔
      check_4bc68c1b298e_52.prohibitions ≠ [] ∧ e.scope check_4bc68c1b298e_52.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4bc68c1b298e_52.prohibitions, e.occurred s = .yes) :=
  outcomes check_4bc68c1b298e_52 e
example : tests check_4bc68c1b298e_52 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第六十七条（节选）　宗教活动场所用于宗教活动的房屋、构筑物及其附属的宗教教职人员生活用房，不得转让、抵押或者作为实物投资。
单项禁止记录核对
-/
def check_4bc68c1b298e_67 : Rule :=
  ⟨"宗教活动场所用于宗教活动的房屋、构筑物及其附属的宗教教职人员生活用房，", ["不得转让、抵押或者作为实物投资"]⟩
theorem rule_4bc68c1b298e_67 (e : Evidence) :
    (review check_4bc68c1b298e_67 e = .noneOccurred ↔
      check_4bc68c1b298e_67.prohibitions ≠ [] ∧ e.scope check_4bc68c1b298e_67.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4bc68c1b298e_67.prohibitions, e.occurred s = .no) ∧
    (review check_4bc68c1b298e_67 e = .prohibitedSeen ↔
      check_4bc68c1b298e_67.prohibitions ≠ [] ∧ e.scope check_4bc68c1b298e_67.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4bc68c1b298e_67.prohibitions, e.occurred s = .yes) :=
  outcomes check_4bc68c1b298e_67 e
example : tests check_4bc68c1b298e_67 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第四十三条（节选）　县级以上的地方各级人民代表大会选举上一级人民代表大会代表时，因故没有出席会议的代表，或者在选举投票时缺席的代表，均不得委托他人代为投票。
单项禁止记录核对
-/
def check_c41837ddbaee_43 : Rule :=
  ⟨"县级以上的地方各级人民代表大会选举上一级人民代表大会代表时，因故没有出席会议的代表，或者在选举投票时缺席的代表，均", ["不得委托他人代为投票"]⟩
theorem rule_c41837ddbaee_43 (e : Evidence) :
    (review check_c41837ddbaee_43 e = .noneOccurred ↔
      check_c41837ddbaee_43.prohibitions ≠ [] ∧ e.scope check_c41837ddbaee_43.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c41837ddbaee_43.prohibitions, e.occurred s = .no) ∧
    (review check_c41837ddbaee_43 e = .prohibitedSeen ↔
      check_c41837ddbaee_43.prohibitions ≠ [] ∧ e.scope check_c41837ddbaee_43.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c41837ddbaee_43.prohibitions, e.occurred s = .yes) :=
  outcomes check_c41837ddbaee_43 e
example : tests check_c41837ddbaee_43 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第四十七条（节选）　学校、幼儿园周边不得设置营业性娱乐场所、酒吧、互联网上网服务营业场所等不适宜未成年人活动的场所。
单项禁止记录核对
-/
def check_48f5db816f89_47 : Rule :=
  ⟨"学校、幼儿园周边", ["不得设置营业性娱乐场所、酒吧、互联网上网服务营业场所等不适宜未成年人活动的场所"]⟩
theorem rule_48f5db816f89_47 (e : Evidence) :
    (review check_48f5db816f89_47 e = .noneOccurred ↔
      check_48f5db816f89_47.prohibitions ≠ [] ∧ e.scope check_48f5db816f89_47.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_48f5db816f89_47.prohibitions, e.occurred s = .no) ∧
    (review check_48f5db816f89_47 e = .prohibitedSeen ↔
      check_48f5db816f89_47.prohibitions ≠ [] ∧ e.scope check_48f5db816f89_47.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_48f5db816f89_47.prohibitions, e.occurred s = .yes) :=
  outcomes check_48f5db816f89_47 e
example : tests check_48f5db816f89_47 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第二十九条（节选）　严格禁止任何单位和个人采用技术手段对胎儿做性别鉴定。
单项禁止记录核对
-/
def check_27584b7c4922_29 : Rule :=
  ⟨"严格", ["禁止任何单位和个人采用技术手段对胎儿做性别鉴定"]⟩
theorem rule_27584b7c4922_29 (e : Evidence) :
    (review check_27584b7c4922_29 e = .noneOccurred ↔
      check_27584b7c4922_29.prohibitions ≠ [] ∧ e.scope check_27584b7c4922_29.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_27584b7c4922_29.prohibitions, e.occurred s = .no) ∧
    (review check_27584b7c4922_29 e = .prohibitedSeen ↔
      check_27584b7c4922_29.prohibitions ≠ [] ∧ e.scope check_27584b7c4922_29.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_27584b7c4922_29.prohibitions, e.occurred s = .yes) :=
  outcomes check_27584b7c4922_29 e
example : tests check_27584b7c4922_29 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第二十七条（节选）　代写人不得违背委托人的意愿。
单项禁止记录核对
-/
def check_844369fb9bf6_27 : Rule :=
  ⟨"代写人", ["不得违背委托人的意愿"]⟩
theorem rule_844369fb9bf6_27 (e : Evidence) :
    (review check_844369fb9bf6_27 e = .noneOccurred ↔
      check_844369fb9bf6_27.prohibitions ≠ [] ∧ e.scope check_844369fb9bf6_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_844369fb9bf6_27.prohibitions, e.occurred s = .no) ∧
    (review check_844369fb9bf6_27 e = .prohibitedSeen ↔
      check_844369fb9bf6_27.prohibitions ≠ [] ∧ e.scope check_844369fb9bf6_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_844369fb9bf6_27.prohibitions, e.occurred s = .yes) :=
  outcomes check_844369fb9bf6_27 e
example : tests check_844369fb9bf6_27 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第四十二条（节选）　旅游者的合法权益受法律保护，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_00a1e21648f1_42 : Rule :=
  ⟨"旅游者的合法权益受法律保护，任何单位和个人", ["不得侵犯"]⟩
theorem rule_00a1e21648f1_42 (e : Evidence) :
    (review check_00a1e21648f1_42 e = .noneOccurred ↔
      check_00a1e21648f1_42.prohibitions ≠ [] ∧ e.scope check_00a1e21648f1_42.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_00a1e21648f1_42.prohibitions, e.occurred s = .no) ∧
    (review check_00a1e21648f1_42 e = .prohibitedSeen ↔
      check_00a1e21648f1_42.prohibitions ≠ [] ∧ e.scope check_00a1e21648f1_42.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_00a1e21648f1_42.prohibitions, e.occurred s = .yes) :=
  outcomes check_00a1e21648f1_42 e
example : tests check_00a1e21648f1_42 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文节选
第二十七条（节选）　代写人不得违背委托人的意愿。
单项禁止记录核对
-/
def check_6171613955d9_27 : Rule :=
  ⟨"代写人", ["不得违背委托人的意愿"]⟩
theorem rule_6171613955d9_27 (e : Evidence) :
    (review check_6171613955d9_27 e = .noneOccurred ↔
      check_6171613955d9_27.prohibitions ≠ [] ∧ e.scope check_6171613955d9_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6171613955d9_27.prohibitions, e.occurred s = .no) ∧
    (review check_6171613955d9_27 e = .prohibitedSeen ↔
      check_6171613955d9_27.prohibitions ≠ [] ∧ e.scope check_6171613955d9_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6171613955d9_27.prohibitions, e.occurred s = .yes) :=
  outcomes check_6171613955d9_27 e
example : tests check_6171613955d9_27 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第二十六条（节选）　经营者提供商品或者服务时，不得用以假充真、以次充好、掺杂掺假、虚假标价等欺诈手段，损害消费者合法权益。
单项禁止记录核对
-/
def check_f0d85173c229_26 : Rule :=
  ⟨"经营者提供商品或者服务时，", ["不得用以假充真、以次充好、掺杂掺假、虚假标价等欺诈手段，损害消费者合法权益"]⟩
theorem rule_f0d85173c229_26 (e : Evidence) :
    (review check_f0d85173c229_26 e = .noneOccurred ↔
      check_f0d85173c229_26.prohibitions ≠ [] ∧ e.scope check_f0d85173c229_26.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f0d85173c229_26.prohibitions, e.occurred s = .no) ∧
    (review check_f0d85173c229_26 e = .prohibitedSeen ↔
      check_f0d85173c229_26.prohibitions ≠ [] ∧ e.scope check_f0d85173c229_26.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f0d85173c229_26.prohibitions, e.occurred s = .yes) :=
  outcomes check_f0d85173c229_26 e
example : tests check_f0d85173c229_26 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《甘肃省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e6a084ece
原文节选
第七条（节选）　清真食品包装上，不得印有食用清真食品的少数民族禁忌的文字和图案，不得将清真食品包装物出售或者转让给非清真食品生产经营者使用。
并列禁止记录核对
-/
def check_feaacc421ac2_7 : Rule :=
  ⟨"清真食品包装上，", ["不得印有食用清真食品的少数民族禁忌的文字和图案", "不得将清真食品包装物出售或者转让给非清真食品生产经营者使用"]⟩
theorem rule_feaacc421ac2_7 (e : Evidence) :
    (review check_feaacc421ac2_7 e = .noneOccurred ↔
      check_feaacc421ac2_7.prohibitions ≠ [] ∧ e.scope check_feaacc421ac2_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_feaacc421ac2_7.prohibitions, e.occurred s = .no) ∧
    (review check_feaacc421ac2_7 e = .prohibitedSeen ↔
      check_feaacc421ac2_7.prohibitions ≠ [] ∧ e.scope check_feaacc421ac2_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_feaacc421ac2_7.prohibitions, e.occurred s = .yes) :=
  outcomes check_feaacc421ac2_7 e
example : tests check_feaacc421ac2_7 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第三十四条（节选）　电信设施采用转供电方式的，除规定的损耗费用外，转供电单位不得随电费加收其他任何费用。
单项禁止记录核对
-/
def check_2b94c47f8c63_34 : Rule :=
  ⟨"电信设施采用转供电方式的，除规定的损耗费用外，转供电单位", ["不得随电费加收其他任何费用"]⟩
theorem rule_2b94c47f8c63_34 (e : Evidence) :
    (review check_2b94c47f8c63_34 e = .noneOccurred ↔
      check_2b94c47f8c63_34.prohibitions ≠ [] ∧ e.scope check_2b94c47f8c63_34.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2b94c47f8c63_34.prohibitions, e.occurred s = .no) ∧
    (review check_2b94c47f8c63_34 e = .prohibitedSeen ↔
      check_2b94c47f8c63_34.prohibitions ≠ [] ∧ e.scope check_2b94c47f8c63_34.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2b94c47f8c63_34.prohibitions, e.occurred s = .yes) :=
  outcomes check_2b94c47f8c63_34 e
example : tests check_2b94c47f8c63_34 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第二十九条（节选）　职工代表大会作出的决议、决定，对企业、事业单位、社会组织和全体职工具有约束力，未经职工代表大会审议通过不得变更或者撤销。
单项禁止记录核对
-/
def check_90463e8bf2b2_29 : Rule :=
  ⟨"职工代表大会作出的决议、决定，对企业、事业单位、社会组织和全体职工具有约束力，未经职工代表大会审议通过", ["不得变更或者撤销"]⟩
theorem rule_90463e8bf2b2_29 (e : Evidence) :
    (review check_90463e8bf2b2_29 e = .noneOccurred ↔
      check_90463e8bf2b2_29.prohibitions ≠ [] ∧ e.scope check_90463e8bf2b2_29.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_90463e8bf2b2_29.prohibitions, e.occurred s = .no) ∧
    (review check_90463e8bf2b2_29 e = .prohibitedSeen ↔
      check_90463e8bf2b2_29.prohibitions ≠ [] ∧ e.scope check_90463e8bf2b2_29.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_90463e8bf2b2_29.prohibitions, e.occurred s = .yes) :=
  outcomes check_90463e8bf2b2_29 e
example : tests check_90463e8bf2b2_29 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文节选
第十四条（节选）　自然保护区缓冲区禁止开展旅游和生产经营活动。
单项禁止记录核对
-/
def check_a20a495ffee9_14 : Rule :=
  ⟨"自然保护区缓冲区", ["禁止开展旅游和生产经营活动"]⟩
theorem rule_a20a495ffee9_14 (e : Evidence) :
    (review check_a20a495ffee9_14 e = .noneOccurred ↔
      check_a20a495ffee9_14.prohibitions ≠ [] ∧ e.scope check_a20a495ffee9_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a20a495ffee9_14.prohibitions, e.occurred s = .no) ∧
    (review check_a20a495ffee9_14 e = .prohibitedSeen ↔
      check_a20a495ffee9_14.prohibitions ≠ [] ∧ e.scope check_a20a495ffee9_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a20a495ffee9_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_a20a495ffee9_14 e
example : tests check_a20a495ffee9_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《甘肃省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d
原文节选
第十八条（节选）　行政执法争议未协调或者裁决之前，除关系公共安全或者公民人身安全的外，行政执法机关不得单方作出处理措施。
单项禁止记录核对
-/
def check_36cd3de60d74_18 : Rule :=
  ⟨"行政执法争议未协调或者裁决之前，除关系公共安全或者公民人身安全的外，行政执法机关", ["不得单方作出处理措施"]⟩
theorem rule_36cd3de60d74_18 (e : Evidence) :
    (review check_36cd3de60d74_18 e = .noneOccurred ↔
      check_36cd3de60d74_18.prohibitions ≠ [] ∧ e.scope check_36cd3de60d74_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_36cd3de60d74_18.prohibitions, e.occurred s = .no) ∧
    (review check_36cd3de60d74_18 e = .prohibitedSeen ↔
      check_36cd3de60d74_18.prohibitions ≠ [] ∧ e.scope check_36cd3de60d74_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_36cd3de60d74_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_36cd3de60d74_18 e
example : tests check_36cd3de60d74_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
