import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第十条（节选）　在井冈山风景名胜区内，未编制详细规划或者详细规划未经批准的区域，不得进行各类建设活动。
单项禁止记录核对
-/
def check_764ab554921e_10 : Rule :=
  ⟨"在井冈山风景名胜区内，未编制详细规划或者详细规划未经批准的区域，", ["不得进行各类建设活动"]⟩
theorem rule_764ab554921e_10 (e : Evidence) :
    (review check_764ab554921e_10 e = .noneOccurred ↔
      check_764ab554921e_10.prohibitions ≠ [] ∧ e.scope check_764ab554921e_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_764ab554921e_10.prohibitions, e.occurred s = .no) ∧
    (review check_764ab554921e_10 e = .prohibitedSeen ↔
      check_764ab554921e_10.prohibitions ≠ [] ∧ e.scope check_764ab554921e_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_764ab554921e_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_764ab554921e_10 e
example : tests check_764ab554921e_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江西省保护性开采的特定矿种管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9936e7c0833
原文节选
第十条（节选）　开采保护性矿种的矿山企业根据国家和省下达的年度开采总量控制指标组织生产，不得超总量控制指标生产，不得将开采总量控制指标转让给他人。
并列禁止记录核对
-/
def check_8c0f1066c9fe_10 : Rule :=
  ⟨"开采保护性矿种的矿山企业根据国家和省下达的年度开采总量控制指标组织生产，", ["不得超总量控制指标生产", "不得将开采总量控制指标转让给他人"]⟩
theorem rule_8c0f1066c9fe_10 (e : Evidence) :
    (review check_8c0f1066c9fe_10 e = .noneOccurred ↔
      check_8c0f1066c9fe_10.prohibitions ≠ [] ∧ e.scope check_8c0f1066c9fe_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8c0f1066c9fe_10.prohibitions, e.occurred s = .no) ∧
    (review check_8c0f1066c9fe_10 e = .prohibitedSeen ↔
      check_8c0f1066c9fe_10.prohibitions ≠ [] ∧ e.scope check_8c0f1066c9fe_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8c0f1066c9fe_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_8c0f1066c9fe_10 e
example : tests check_8c0f1066c9fe_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第六条（节选）　出资或者出劳由农民自主决定，禁止强行以资代劳，禁止将筹资筹劳变成固定性收费项目。
并列禁止记录核对
-/
def check_56059db365a8_6 : Rule :=
  ⟨"出资或者出劳由农民自主决定，", ["禁止强行以资代劳", "禁止将筹资筹劳变成固定性收费项目"]⟩
theorem rule_56059db365a8_6 (e : Evidence) :
    (review check_56059db365a8_6 e = .noneOccurred ↔
      check_56059db365a8_6.prohibitions ≠ [] ∧ e.scope check_56059db365a8_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_56059db365a8_6.prohibitions, e.occurred s = .no) ∧
    (review check_56059db365a8_6 e = .prohibitedSeen ↔
      check_56059db365a8_6.prohibitions ≠ [] ∧ e.scope check_56059db365a8_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_56059db365a8_6.prohibitions, e.occurred s = .yes) :=
  outcomes check_56059db365a8_6 e
example : tests check_56059db365a8_6 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第十四条（节选）　出版单位不得出售或者以其他形式转让本单位的名称、书号、刊号、版号、版面，不得出租本单位的名称、刊号，不得混用书号、刊号、版号，不得一号多用。
并列禁止记录核对
-/
def check_246ea1019564_14 : Rule :=
  ⟨"出版单位", ["不得出售或者以其他形式转让本单位的名称、书号、刊号、版号、版面", "不得出租本单位的名称、刊号", "不得混用书号、刊号、版号", "不得一号多用"]⟩
theorem rule_246ea1019564_14 (e : Evidence) :
    (review check_246ea1019564_14 e = .noneOccurred ↔
      check_246ea1019564_14.prohibitions ≠ [] ∧ e.scope check_246ea1019564_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_246ea1019564_14.prohibitions, e.occurred s = .no) ∧
    (review check_246ea1019564_14 e = .prohibitedSeen ↔
      check_246ea1019564_14.prohibitions ≠ [] ∧ e.scope check_246ea1019564_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_246ea1019564_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_246ea1019564_14 e
example : tests check_246ea1019564_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第三十二条（节选）　内部资料性出版物不得征订发行，不得收取任何费用，不得刊登广告，不得传播到境外。
并列禁止记录核对
-/
def check_246ea1019564_32 : Rule :=
  ⟨"内部资料性出版物", ["不得征订发行", "不得收取任何费用", "不得刊登广告", "不得传播到境外"]⟩
theorem rule_246ea1019564_32 (e : Evidence) :
    (review check_246ea1019564_32 e = .noneOccurred ↔
      check_246ea1019564_32.prohibitions ≠ [] ∧ e.scope check_246ea1019564_32.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_246ea1019564_32.prohibitions, e.occurred s = .no) ∧
    (review check_246ea1019564_32 e = .prohibitedSeen ↔
      check_246ea1019564_32.prohibitions ≠ [] ∧ e.scope check_246ea1019564_32.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_246ea1019564_32.prohibitions, e.occurred s = .yes) :=
  outcomes check_246ea1019564_32 e
example : tests check_246ea1019564_32 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《江西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1aaa655215c0b
原文节选
第十四条（节选）　经营者不得通过组织虚假访问、虚假交易、虚假评价、虚假排名等方式，帮助其他经营者进行虚假或者引人误解的商业宣传。
单项禁止记录核对
-/
def check_d7b7cc1a341d_14 : Rule :=
  ⟨"经营者", ["不得通过组织虚假访问、虚假交易、虚假评价、虚假排名等方式，帮助其他经营者进行虚假或者引人误解的商业宣传"]⟩
theorem rule_d7b7cc1a341d_14 (e : Evidence) :
    (review check_d7b7cc1a341d_14 e = .noneOccurred ↔
      check_d7b7cc1a341d_14.prohibitions ≠ [] ∧ e.scope check_d7b7cc1a341d_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d7b7cc1a341d_14.prohibitions, e.occurred s = .no) ∧
    (review check_d7b7cc1a341d_14 e = .prohibitedSeen ↔
      check_d7b7cc1a341d_14.prohibitions ≠ [] ∧ e.scope check_d7b7cc1a341d_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d7b7cc1a341d_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_d7b7cc1a341d_14 e
example : tests check_d7b7cc1a341d_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文节选
第八条（节选）　任何单位和个人不得非法强行关停市场或者非法拆毁市场设施，不得非法占用市场场地。
并列禁止记录核对
-/
def check_7380a93e5b7d_8 : Rule :=
  ⟨"任何单位和个人", ["不得非法强行关停市场或者非法拆毁市场设施", "不得非法占用市场场地"]⟩
theorem rule_7380a93e5b7d_8 (e : Evidence) :
    (review check_7380a93e5b7d_8 e = .noneOccurred ↔
      check_7380a93e5b7d_8.prohibitions ≠ [] ∧ e.scope check_7380a93e5b7d_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7380a93e5b7d_8.prohibitions, e.occurred s = .no) ∧
    (review check_7380a93e5b7d_8 e = .prohibitedSeen ↔
      check_7380a93e5b7d_8.prohibitions ≠ [] ∧ e.scope check_7380a93e5b7d_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7380a93e5b7d_8.prohibitions, e.occurred s = .yes) :=
  outcomes check_7380a93e5b7d_8 e
example : tests check_7380a93e5b7d_8 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第二十五条（节选）　宗教教职身份未经宗教团体认定并报宗教事务部门备案、已辞去或者被取消宗教教职身份的人员，不得以宗教教职人员的身份进行宗教教务活动。
单项禁止记录核对
-/
def check_6d7e5fd787dc_25 : Rule :=
  ⟨"宗教教职身份未经宗教团体认定并报宗教事务部门备案、已辞去或者被取消宗教教职身份的人员，", ["不得以宗教教职人员的身份进行宗教教务活动"]⟩
theorem rule_6d7e5fd787dc_25 (e : Evidence) :
    (review check_6d7e5fd787dc_25 e = .noneOccurred ↔
      check_6d7e5fd787dc_25.prohibitions ≠ [] ∧ e.scope check_6d7e5fd787dc_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6d7e5fd787dc_25.prohibitions, e.occurred s = .no) ∧
    (review check_6d7e5fd787dc_25 e = .prohibitedSeen ↔
      check_6d7e5fd787dc_25.prohibitions ≠ [] ∧ e.scope check_6d7e5fd787dc_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6d7e5fd787dc_25.prohibitions, e.occurred s = .yes) :=
  outcomes check_6d7e5fd787dc_25 e
example : tests check_6d7e5fd787dc_25 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第二十三条（节选）　承包期内，发包方不得调整承包地。
单项禁止记录核对
-/
def check_e091b4510f99_23 : Rule :=
  ⟨"承包期内，发包方", ["不得调整承包地"]⟩
theorem rule_e091b4510f99_23 (e : Evidence) :
    (review check_e091b4510f99_23 e = .noneOccurred ↔
      check_e091b4510f99_23.prohibitions ≠ [] ∧ e.scope check_e091b4510f99_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e091b4510f99_23.prohibitions, e.occurred s = .no) ∧
    (review check_e091b4510f99_23 e = .prohibitedSeen ↔
      check_e091b4510f99_23.prohibitions ≠ [] ∧ e.scope check_e091b4510f99_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e091b4510f99_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_e091b4510f99_23 e
example : tests check_e091b4510f99_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第三十九条（节选）　登记机构依法颁发土地承包经营权证等证书，除按规定收取证书工本费外，不得收取任何费用。
单项禁止记录核对
-/
def check_e091b4510f99_39 : Rule :=
  ⟨"登记机构依法颁发土地承包经营权证等证书，除按规定收取证书工本费外，", ["不得收取任何费用"]⟩
theorem rule_e091b4510f99_39 (e : Evidence) :
    (review check_e091b4510f99_39 e = .noneOccurred ↔
      check_e091b4510f99_39.prohibitions ≠ [] ∧ e.scope check_e091b4510f99_39.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e091b4510f99_39.prohibitions, e.occurred s = .no) ∧
    (review check_e091b4510f99_39 e = .prohibitedSeen ↔
      check_e091b4510f99_39.prohibitions ≠ [] ∧ e.scope check_e091b4510f99_39.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e091b4510f99_39.prohibitions, e.occurred s = .yes) :=
  outcomes check_e091b4510f99_39 e
example : tests check_e091b4510f99_39 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第二十四条（节选）　属于居民委员会所有的财产，任何单位和个人不得挪用或者侵占。
单项禁止记录核对
-/
def check_cd1eb8dfc463_24 : Rule :=
  ⟨"属于居民委员会所有的财产，任何单位和个人", ["不得挪用或者侵占"]⟩
theorem rule_cd1eb8dfc463_24 (e : Evidence) :
    (review check_cd1eb8dfc463_24 e = .noneOccurred ↔
      check_cd1eb8dfc463_24.prohibitions ≠ [] ∧ e.scope check_cd1eb8dfc463_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_cd1eb8dfc463_24.prohibitions, e.occurred s = .no) ∧
    (review check_cd1eb8dfc463_24 e = .prohibitedSeen ↔
      check_cd1eb8dfc463_24.prohibitions ≠ [] ∧ e.scope check_cd1eb8dfc463_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_cd1eb8dfc463_24.prohibitions, e.occurred s = .yes) :=
  outcomes check_cd1eb8dfc463_24 e
example : tests check_cd1eb8dfc463_24 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文节选
第七条（节选）　安置归侨的农场合法使用的土地、山林、滩涂、水面等自然资源，任何组织或者个人不得侵占。
单项禁止记录核对
-/
def check_4fac66943432_7 : Rule :=
  ⟨"安置归侨的农场合法使用的土地、山林、滩涂、水面等自然资源，任何组织或者个人", ["不得侵占"]⟩
theorem rule_4fac66943432_7 (e : Evidence) :
    (review check_4fac66943432_7 e = .noneOccurred ↔
      check_4fac66943432_7.prohibitions ≠ [] ∧ e.scope check_4fac66943432_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4fac66943432_7.prohibitions, e.occurred s = .no) ∧
    (review check_4fac66943432_7 e = .prohibitedSeen ↔
      check_4fac66943432_7.prohibitions ≠ [] ∧ e.scope check_4fac66943432_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4fac66943432_7.prohibitions, e.occurred s = .yes) :=
  outcomes check_4fac66943432_7 e
example : tests check_4fac66943432_7 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第十九条（节选）　开展募捐活动，不得摊派或者变相摊派，不得妨碍公共秩序、企业生产经营和居民生活。
并列禁止记录核对
-/
def check_b7594f51f245_19 : Rule :=
  ⟨"开展募捐活动，", ["不得摊派或者变相摊派", "不得妨碍公共秩序、企业生产经营和居民生活"]⟩
theorem rule_b7594f51f245_19 (e : Evidence) :
    (review check_b7594f51f245_19 e = .noneOccurred ↔
      check_b7594f51f245_19.prohibitions ≠ [] ∧ e.scope check_b7594f51f245_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b7594f51f245_19.prohibitions, e.occurred s = .no) ∧
    (review check_b7594f51f245_19 e = .prohibitedSeen ↔
      check_b7594f51f245_19.prohibitions ≠ [] ∧ e.scope check_b7594f51f245_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b7594f51f245_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_b7594f51f245_19 e
example : tests check_b7594f51f245_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第四十一条（节选）　在确定中标人之前，招标人不得与投标人就投标价格、投标方案、技术条件等实质性内容进行谈判，或者要求投标人对投标文件进行其他的实质性修改。
单项禁止记录核对
-/
def check_db8c38cd5f79_41 : Rule :=
  ⟨"在确定中标人之前，招标人", ["不得与投标人就投标价格、投标方案、技术条件等实质性内容进行谈判，或者要求投标人对投标文件进行其他的实质性修改"]⟩
theorem rule_db8c38cd5f79_41 (e : Evidence) :
    (review check_db8c38cd5f79_41 e = .noneOccurred ↔
      check_db8c38cd5f79_41.prohibitions ≠ [] ∧ e.scope check_db8c38cd5f79_41.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_db8c38cd5f79_41.prohibitions, e.occurred s = .no) ∧
    (review check_db8c38cd5f79_41 e = .prohibitedSeen ↔
      check_db8c38cd5f79_41.prohibitions ≠ [] ∧ e.scope check_db8c38cd5f79_41.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_db8c38cd5f79_41.prohibitions, e.occurred s = .yes) :=
  outcomes check_db8c38cd5f79_41 e
example : tests check_db8c38cd5f79_41 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第三十五条（节选）　从事开发建设商品房的经营者，不得在商品房购销合同约定的商品房总价外向消费者收取任何费用，凡由经营者承担的费用，不得转嫁于消费者。
并列禁止记录核对
-/
def check_35382b1984c0_35 : Rule :=
  ⟨"从事开发建设商品房的经营者，", ["不得在商品房购销合同约定的商品房总价外向消费者收取任何费用，凡由经营者承担的费用", "不得转嫁于消费者"]⟩
theorem rule_35382b1984c0_35 (e : Evidence) :
    (review check_35382b1984c0_35 e = .noneOccurred ↔
      check_35382b1984c0_35.prohibitions ≠ [] ∧ e.scope check_35382b1984c0_35.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_35382b1984c0_35.prohibitions, e.occurred s = .no) ∧
    (review check_35382b1984c0_35 e = .prohibitedSeen ↔
      check_35382b1984c0_35.prohibitions ≠ [] ∧ e.scope check_35382b1984c0_35.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_35382b1984c0_35.prohibitions, e.occurred s = .yes) :=
  outcomes check_35382b1984c0_35 e
example : tests check_35382b1984c0_35 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第二十五条（节选）　少数民族公民有保持或者改革自己风俗习惯的自由，任何组织和公民不得干涉。
单项禁止记录核对
-/
def check_6cb481994a2c_25 : Rule :=
  ⟨"少数民族公民有保持或者改革自己风俗习惯的自由，任何组织和公民", ["不得干涉"]⟩
theorem rule_6cb481994a2c_25 (e : Evidence) :
    (review check_6cb481994a2c_25 e = .noneOccurred ↔
      check_6cb481994a2c_25.prohibitions ≠ [] ∧ e.scope check_6cb481994a2c_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6cb481994a2c_25.prohibitions, e.occurred s = .no) ∧
    (review check_6cb481994a2c_25 e = .prohibitedSeen ↔
      check_6cb481994a2c_25.prohibitions ≠ [] ∧ e.scope check_6cb481994a2c_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6cb481994a2c_25.prohibitions, e.occurred s = .yes) :=
  outcomes check_6cb481994a2c_25 e
example : tests check_6cb481994a2c_25 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第十一条（节选）　加强风景区内生活污水的收集和处理工作，生活污水未经处理达标不得直排。
单项禁止记录核对
-/
def check_7ccb75805a56_11 : Rule :=
  ⟨"加强风景区内生活污水的收集和处理工作，生活污水未经处理达标", ["不得直排"]⟩
theorem rule_7ccb75805a56_11 (e : Evidence) :
    (review check_7ccb75805a56_11 e = .noneOccurred ↔
      check_7ccb75805a56_11.prohibitions ≠ [] ∧ e.scope check_7ccb75805a56_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7ccb75805a56_11.prohibitions, e.occurred s = .no) ∧
    (review check_7ccb75805a56_11 e = .prohibitedSeen ↔
      check_7ccb75805a56_11.prohibitions ≠ [] ∧ e.scope check_7ccb75805a56_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7ccb75805a56_11.prohibitions, e.occurred s = .yes) :=
  outcomes check_7ccb75805a56_11 e
example : tests check_7ccb75805a56_11 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第十七条（节选）　牯岭地区和风景区其他景点内除符合规划要求的保护、游览和附属设施外，不得增设其他工程设施。
单项禁止记录核对
-/
def check_7ccb75805a56_17 : Rule :=
  ⟨"牯岭地区和风景区其他景点内除符合规划要求的保护、游览和附属设施外，", ["不得增设其他工程设施"]⟩
theorem rule_7ccb75805a56_17 (e : Evidence) :
    (review check_7ccb75805a56_17 e = .noneOccurred ↔
      check_7ccb75805a56_17.prohibitions ≠ [] ∧ e.scope check_7ccb75805a56_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7ccb75805a56_17.prohibitions, e.occurred s = .no) ∧
    (review check_7ccb75805a56_17 e = .prohibitedSeen ↔
      check_7ccb75805a56_17.prohibitions ≠ [] ∧ e.scope check_7ccb75805a56_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7ccb75805a56_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_7ccb75805a56_17 e
example : tests check_7ccb75805a56_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第八条（节选）　旅游者的合法权益受法律保护，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_d2e73a7c2a80_8 : Rule :=
  ⟨"旅游者的合法权益受法律保护，任何单位和个人", ["不得侵犯"]⟩
theorem rule_d2e73a7c2a80_8 (e : Evidence) :
    (review check_d2e73a7c2a80_8 e = .noneOccurred ↔
      check_d2e73a7c2a80_8.prohibitions ≠ [] ∧ e.scope check_d2e73a7c2a80_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d2e73a7c2a80_8.prohibitions, e.occurred s = .no) ∧
    (review check_d2e73a7c2a80_8 e = .prohibitedSeen ↔
      check_d2e73a7c2a80_8.prohibitions ≠ [] ∧ e.scope check_d2e73a7c2a80_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d2e73a7c2a80_8.prohibitions, e.occurred s = .yes) :=
  outcomes check_d2e73a7c2a80_8 e
example : tests check_d2e73a7c2a80_8 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第三十五条（节选）　学校、幼儿园周边二百米范围内不得设置营业性娱乐场所、酒吧、互联网上网服务营业场所等不适宜未成年人活动的场所。
单项禁止记录核对
-/
def check_83579ad42747_35 : Rule :=
  ⟨"学校、幼儿园周边二百米范围内", ["不得设置营业性娱乐场所、酒吧、互联网上网服务营业场所等不适宜未成年人活动的场所"]⟩
theorem rule_83579ad42747_35 (e : Evidence) :
    (review check_83579ad42747_35 e = .noneOccurred ↔
      check_83579ad42747_35.prohibitions ≠ [] ∧ e.scope check_83579ad42747_35.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_83579ad42747_35.prohibitions, e.occurred s = .no) ∧
    (review check_83579ad42747_35 e = .prohibitedSeen ↔
      check_83579ad42747_35.prohibitions ≠ [] ∧ e.scope check_83579ad42747_35.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_83579ad42747_35.prohibitions, e.occurred s = .yes) :=
  outcomes check_83579ad42747_35 e
example : tests check_83579ad42747_35 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江西省渡口管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
原文节选
第十九条（节选）　渡运时应严格执行核定的装载定额，保持船身平稳，不得超员、超载。
单项禁止记录核对
-/
def check_d7b5c707d80f_19 : Rule :=
  ⟨"渡运时应严格执行核定的装载定额，保持船身平稳，", ["不得超员、超载"]⟩
theorem rule_d7b5c707d80f_19 (e : Evidence) :
    (review check_d7b5c707d80f_19 e = .noneOccurred ↔
      check_d7b5c707d80f_19.prohibitions ≠ [] ∧ e.scope check_d7b5c707d80f_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d7b5c707d80f_19.prohibitions, e.occurred s = .no) ∧
    (review check_d7b5c707d80f_19 e = .prohibitedSeen ↔
      check_d7b5c707d80f_19.prohibitions ≠ [] ∧ e.scope check_d7b5c707d80f_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d7b5c707d80f_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_d7b5c707d80f_19 e
example : tests check_d7b5c707d80f_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文节选
第二十三条（节选）　生效的集体合同，非经双方协商一致或者符合本条例第二十四条第一款和第二十五条第一款规定的情形，不得变更、解除和终止。
单项禁止记录核对
-/
def check_a9f5c93d8fb4_23 : Rule :=
  ⟨"生效的集体合同，非经双方协商一致或者符合本条例第二十四条第一款和第二十五条第一款规定的情形，", ["不得变更、解除和终止"]⟩
theorem rule_a9f5c93d8fb4_23 (e : Evidence) :
    (review check_a9f5c93d8fb4_23 e = .noneOccurred ↔
      check_a9f5c93d8fb4_23.prohibitions ≠ [] ∧ e.scope check_a9f5c93d8fb4_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a9f5c93d8fb4_23.prohibitions, e.occurred s = .no) ∧
    (review check_a9f5c93d8fb4_23 e = .prohibitedSeen ↔
      check_a9f5c93d8fb4_23.prohibitions ≠ [] ∧ e.scope check_a9f5c93d8fb4_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a9f5c93d8fb4_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_a9f5c93d8fb4_23 e
example : tests check_a9f5c93d8fb4_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
