import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《上海市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869272ed1b7e85
原文节选
第六条（节选）　室内公共场所、室内工作场所、公共交通工具内禁止吸烟。
单项禁止记录核对
-/
def check_e3130a318148_6 : Rule :=
  ⟨"室内公共场所、室内工作场所、公共交通工具内", ["禁止吸烟"]⟩
theorem rule_e3130a318148_6 (e : Evidence) :
    (review check_e3130a318148_6 e = .noneOccurred ↔
      check_e3130a318148_6.prohibitions ≠ [] ∧ e.scope check_e3130a318148_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e3130a318148_6.prohibitions, e.occurred s = .no) ∧
    (review check_e3130a318148_6 e = .prohibitedSeen ↔
      check_e3130a318148_6.prohibitions ≠ [] ∧ e.scope check_e3130a318148_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e3130a318148_6.prohibitions, e.occurred s = .yes) :=
  outcomes check_e3130a318148_6 e
example : tests check_e3130a318148_6 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第三十四条（节选）　本市城市总体规划中确定和预留的公共汽车和电车客运用地和空间，未经原审批单位批准，任何单位或者个人不得侵占或者改变其用途。
单项禁止记录核对
-/
def check_af824487afce_34 : Rule :=
  ⟨"本市城市总体规划中确定和预留的公共汽车和电车客运用地和空间，未经原审批单位批准，任何单位或者个人", ["不得侵占或者改变其用途"]⟩
theorem rule_af824487afce_34 (e : Evidence) :
    (review check_af824487afce_34 e = .noneOccurred ↔
      check_af824487afce_34.prohibitions ≠ [] ∧ e.scope check_af824487afce_34.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_af824487afce_34.prohibitions, e.occurred s = .no) ∧
    (review check_af824487afce_34 e = .prohibitedSeen ↔
      check_af824487afce_34.prohibitions ≠ [] ∧ e.scope check_af824487afce_34.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_af824487afce_34.prohibitions, e.occurred s = .yes) :=
  outcomes check_af824487afce_34 e
example : tests check_af824487afce_34 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第三十九条（节选）　车厢内不得播放有声广告或者散发书面广告。
单项禁止记录核对
-/
def check_af824487afce_39 : Rule :=
  ⟨"车厢内", ["不得播放有声广告或者散发书面广告"]⟩
theorem rule_af824487afce_39 (e : Evidence) :
    (review check_af824487afce_39 e = .noneOccurred ↔
      check_af824487afce_39.prohibitions ≠ [] ∧ e.scope check_af824487afce_39.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_af824487afce_39.prohibitions, e.occurred s = .no) ∧
    (review check_af824487afce_39 e = .prohibitedSeen ↔
      check_af824487afce_39.prohibitions ≠ [] ∧ e.scope check_af824487afce_39.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_af824487afce_39.prohibitions, e.occurred s = .yes) :=
  outcomes check_af824487afce_39 e
example : tests check_af824487afce_39 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第十四条（节选）　广告经营者、广告发布者不得在明知或者应知的情况下，代理、设计、制作、发布虚假广告。
单项禁止记录核对
-/
def check_e8af45c92c0a_14 : Rule :=
  ⟨"广告经营者、广告发布者", ["不得在明知或者应知的情况下，代理、设计、制作、发布虚假广告"]⟩
theorem rule_e8af45c92c0a_14 (e : Evidence) :
    (review check_e8af45c92c0a_14 e = .noneOccurred ↔
      check_e8af45c92c0a_14.prohibitions ≠ [] ∧ e.scope check_e8af45c92c0a_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e8af45c92c0a_14.prohibitions, e.occurred s = .no) ∧
    (review check_e8af45c92c0a_14 e = .prohibitedSeen ↔
      check_e8af45c92c0a_14.prohibitions ≠ [] ∧ e.scope check_e8af45c92c0a_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e8af45c92c0a_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_e8af45c92c0a_14 e
example : tests check_e8af45c92c0a_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第三十二条（节选）　本市在政府采购信息发布、供应商条件确定、评标标准等方面，不得对外商投资企业实行差别待遇或者歧视待遇，不得限定供应商的所有制形式、组织形式、股权结构或者投资者国别，以及产品或者服务品牌等，不得对外商投资企业在中国境内生产的产品、提供的服务和内资企业区别对待。
并列禁止记录核对
-/
def check_c9d2e14e3855_32 : Rule :=
  ⟨"本市在政府采购信息发布、供应商条件确定、评标标准等方面，", ["不得对外商投资企业实行差别待遇或者歧视待遇", "不得限定供应商的所有制形式、组织形式、股权结构或者投资者国别，以及产品或者服务品牌等", "不得对外商投资企业在中国境内生产的产品、提供的服务和内资企业区别对待"]⟩
theorem rule_c9d2e14e3855_32 (e : Evidence) :
    (review check_c9d2e14e3855_32 e = .noneOccurred ↔
      check_c9d2e14e3855_32.prohibitions ≠ [] ∧ e.scope check_c9d2e14e3855_32.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c9d2e14e3855_32.prohibitions, e.occurred s = .no) ∧
    (review check_c9d2e14e3855_32 e = .prohibitedSeen ↔
      check_c9d2e14e3855_32.prohibitions ≠ [] ∧ e.scope check_c9d2e14e3855_32.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c9d2e14e3855_32.prohibitions, e.occurred s = .yes) :=
  outcomes check_c9d2e14e3855_32 e
example : tests check_c9d2e14e3855_32 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第三条（节选）　本市采取必要措施，促进男女平等，消除对妇女一切形式的歧视，禁止排斥、限制妇女依法享有和行使各项权益。
单项禁止记录核对
-/
def check_60170d42a2fb_3 : Rule :=
  ⟨"本市采取必要措施，促进男女平等，消除对妇女一切形式的歧视，", ["禁止排斥、限制妇女依法享有和行使各项权益"]⟩
theorem rule_60170d42a2fb_3 (e : Evidence) :
    (review check_60170d42a2fb_3 e = .noneOccurred ↔
      check_60170d42a2fb_3.prohibitions ≠ [] ∧ e.scope check_60170d42a2fb_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_60170d42a2fb_3.prohibitions, e.occurred s = .no) ∧
    (review check_60170d42a2fb_3 e = .prohibitedSeen ↔
      check_60170d42a2fb_3.prohibitions ≠ [] ∧ e.scope check_60170d42a2fb_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_60170d42a2fb_3.prohibitions, e.occurred s = .yes) :=
  outcomes check_60170d42a2fb_3 e
example : tests check_60170d42a2fb_3 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第四十九条（节选）　妇女享有与男子平等的继承权，不得以风俗习惯、婚姻状况等，剥夺妇女依法享有的继承权。
单项禁止记录核对
-/
def check_60170d42a2fb_49 : Rule :=
  ⟨"妇女享有与男子平等的继承权，", ["不得以风俗习惯、婚姻状况等，剥夺妇女依法享有的继承权"]⟩
theorem rule_60170d42a2fb_49 (e : Evidence) :
    (review check_60170d42a2fb_49 e = .noneOccurred ↔
      check_60170d42a2fb_49.prohibitions ≠ [] ∧ e.scope check_60170d42a2fb_49.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_60170d42a2fb_49.prohibitions, e.occurred s = .no) ∧
    (review check_60170d42a2fb_49 e = .prohibitedSeen ↔
      check_60170d42a2fb_49.prohibitions ≠ [] ∧ e.scope check_60170d42a2fb_49.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_60170d42a2fb_49.prohibitions, e.occurred s = .yes) :=
  outcomes check_60170d42a2fb_49 e
example : tests check_60170d42a2fb_49 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《上海市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed3d34006
原文节选
第七条（节选）　本市依法保障公民学习和使用国家通用语言文字的权利，任何组织和个人不得限制。
单项禁止记录核对
-/
def check_073535fbf1cb_7 : Rule :=
  ⟨"本市依法保障公民学习和使用国家通用语言文字的权利，任何组织和个人", ["不得限制"]⟩
theorem rule_073535fbf1cb_7 (e : Evidence) :
    (review check_073535fbf1cb_7 e = .noneOccurred ↔
      check_073535fbf1cb_7.prohibitions ≠ [] ∧ e.scope check_073535fbf1cb_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_073535fbf1cb_7.prohibitions, e.occurred s = .no) ∧
    (review check_073535fbf1cb_7 e = .prohibitedSeen ↔
      check_073535fbf1cb_7.prohibitions ≠ [] ∧ e.scope check_073535fbf1cb_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_073535fbf1cb_7.prohibitions, e.occurred s = .yes) :=
  outcomes check_073535fbf1cb_7 e
example : tests check_073535fbf1cb_7 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第二十五条（节选）　归侨、侨眷职工出境探望父母、配偶，归侨职工在其父母死亡后出境探望兄弟姐妹或者其定居境外的父母死亡后出境探望子女，探亲假期和工资、旅费按照国家和本市有关规定办理，所在单位不得损害其合法权益。
单项禁止记录核对
-/
def check_ddbce27c6e02_25 : Rule :=
  ⟨"归侨、侨眷职工出境探望父母、配偶，归侨职工在其父母死亡后出境探望兄弟姐妹或者其定居境外的父母死亡后出境探望子女，探亲假期和工资、旅费按照国家和本市有关规定办理，所在单位", ["不得损害其合法权益"]⟩
theorem rule_ddbce27c6e02_25 (e : Evidence) :
    (review check_ddbce27c6e02_25 e = .noneOccurred ↔
      check_ddbce27c6e02_25.prohibitions ≠ [] ∧ e.scope check_ddbce27c6e02_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ddbce27c6e02_25.prohibitions, e.occurred s = .no) ∧
    (review check_ddbce27c6e02_25 e = .prohibitedSeen ↔
      check_ddbce27c6e02_25.prohibitions ≠ [] ∧ e.scope check_ddbce27c6e02_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ddbce27c6e02_25.prohibitions, e.occurred s = .yes) :=
  outcomes check_ddbce27c6e02_25 e
example : tests check_ddbce27c6e02_25 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第二十三条（节选）　营业性舞厅、卡拉OK厅不得接纳未成年人。
单项禁止记录核对
-/
def check_108575d75441_23 : Rule :=
  ⟨"营业性舞厅、卡拉OK厅", ["不得接纳未成年人"]⟩
theorem rule_108575d75441_23 (e : Evidence) :
    (review check_108575d75441_23 e = .noneOccurred ↔
      check_108575d75441_23.prohibitions ≠ [] ∧ e.scope check_108575d75441_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_108575d75441_23.prohibitions, e.occurred s = .no) ∧
    (review check_108575d75441_23 e = .prohibitedSeen ↔
      check_108575d75441_23.prohibitions ≠ [] ∧ e.scope check_108575d75441_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_108575d75441_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_108575d75441_23 e
example : tests check_108575d75441_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第六十九条（节选）　民营经济组织及其经营者的人身权利、财产权利以及经营自主权等合法权益受法律保护，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_c452535b2b0c_69 : Rule :=
  ⟨"民营经济组织及其经营者的人身权利、财产权利以及经营自主权等合法权益受法律保护，任何单位和个人", ["不得侵犯"]⟩
theorem rule_c452535b2b0c_69 (e : Evidence) :
    (review check_c452535b2b0c_69 e = .noneOccurred ↔
      check_c452535b2b0c_69.prohibitions ≠ [] ∧ e.scope check_c452535b2b0c_69.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c452535b2b0c_69.prohibitions, e.occurred s = .no) ∧
    (review check_c452535b2b0c_69 e = .prohibitedSeen ↔
      check_c452535b2b0c_69.prohibitions ≠ [] ∧ e.scope check_c452535b2b0c_69.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c452535b2b0c_69.prohibitions, e.occurred s = .yes) :=
  outcomes check_c452535b2b0c_69 e
example : tests check_c452535b2b0c_69 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第三十五条（节选）　经营者未经消费者同意或者请求，或者消费者明确表示拒绝的，不得向其发送商业性信息。
单项禁止记录核对
-/
def check_f4f5dee5a30b_35 : Rule :=
  ⟨"经营者未经消费者同意或者请求，或者消费者明确表示拒绝的，", ["不得向其发送商业性信息"]⟩
theorem rule_f4f5dee5a30b_35 (e : Evidence) :
    (review check_f4f5dee5a30b_35 e = .noneOccurred ↔
      check_f4f5dee5a30b_35.prohibitions ≠ [] ∧ e.scope check_f4f5dee5a30b_35.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f4f5dee5a30b_35.prohibitions, e.occurred s = .no) ∧
    (review check_f4f5dee5a30b_35 e = .prohibitedSeen ↔
      check_f4f5dee5a30b_35.prohibitions ≠ [] ∧ e.scope check_f4f5dee5a30b_35.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f4f5dee5a30b_35.prohibitions, e.occurred s = .yes) :=
  outcomes check_f4f5dee5a30b_35 e
example : tests check_f4f5dee5a30b_35 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第三十六条（节选）　经营者提供商品或者服务，不得用以假充真、以次充好、销售掺杂掺假商品、虚假标价、虚构服务内容等方式欺诈消费者，损害消费者合法权益。
单项禁止记录核对
-/
def check_f4f5dee5a30b_36 : Rule :=
  ⟨"经营者提供商品或者服务，", ["不得用以假充真、以次充好、销售掺杂掺假商品、虚假标价、虚构服务内容等方式欺诈消费者，损害消费者合法权益"]⟩
theorem rule_f4f5dee5a30b_36 (e : Evidence) :
    (review check_f4f5dee5a30b_36 e = .noneOccurred ↔
      check_f4f5dee5a30b_36.prohibitions ≠ [] ∧ e.scope check_f4f5dee5a30b_36.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f4f5dee5a30b_36.prohibitions, e.occurred s = .no) ∧
    (review check_f4f5dee5a30b_36 e = .prohibitedSeen ↔
      check_f4f5dee5a30b_36.prohibitions ≠ [] ∧ e.scope check_f4f5dee5a30b_36.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f4f5dee5a30b_36.prohibitions, e.occurred s = .yes) :=
  outcomes check_f4f5dee5a30b_36 e
example : tests check_f4f5dee5a30b_36 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第三十四条（节选）　本市禁止新建不符合国家规定的燃煤发电机组、燃油发电机组和燃煤热电机组。
单项禁止记录核对
-/
def check_0ed908e1adff_34 : Rule :=
  ⟨"本市", ["禁止新建不符合国家规定的燃煤发电机组、燃油发电机组和燃煤热电机组"]⟩
theorem rule_0ed908e1adff_34 (e : Evidence) :
    (review check_0ed908e1adff_34 e = .noneOccurred ↔
      check_0ed908e1adff_34.prohibitions ≠ [] ∧ e.scope check_0ed908e1adff_34.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0ed908e1adff_34.prohibitions, e.occurred s = .no) ∧
    (review check_0ed908e1adff_34 e = .prohibitedSeen ↔
      check_0ed908e1adff_34.prohibitions ≠ [] ∧ e.scope check_0ed908e1adff_34.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0ed908e1adff_34.prohibitions, e.occurred s = .yes) :=
  outcomes check_0ed908e1adff_34 e
example : tests check_0ed908e1adff_34 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
