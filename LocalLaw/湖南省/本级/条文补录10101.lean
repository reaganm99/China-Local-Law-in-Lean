import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第三十一条（节选）　评标委员会成员不得与投标人或者与招标结果有利害关系的人进行私下接触，不得收受投标人、中介人、其他利害关系人的财物或者其他好处。
并列禁止记录核对
-/
def check_4067b4996b07_31 : Rule :=
  ⟨"评标委员会成员", ["不得与投标人或者与招标结果有利害关系的人进行私下接触", "不得收受投标人、中介人、其他利害关系人的财物或者其他好处"]⟩
theorem rule_4067b4996b07_31 (e : Evidence) :
    (review check_4067b4996b07_31 e = .noneOccurred ↔
      check_4067b4996b07_31.prohibitions ≠ [] ∧ e.scope check_4067b4996b07_31.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4067b4996b07_31.prohibitions, e.occurred s = .no) ∧
    (review check_4067b4996b07_31 e = .prohibitedSeen ↔
      check_4067b4996b07_31.prohibitions ≠ [] ∧ e.scope check_4067b4996b07_31.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4067b4996b07_31.prohibitions, e.occurred s = .yes) :=
  outcomes check_4067b4996b07_31 e
example : tests check_4067b4996b07_31 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《湖南省散装水泥条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26410044c6e
原文节选
第十五条（节选）　本省行政区域内的城市按照省人民政府的规定分期分批禁止施工现场机器搅拌混凝土，具体区域和数量标准由县级以上人民政府规定。
单项禁止记录核对
-/
def check_b23c350477b5_15 : Rule :=
  ⟨"本省行政区域内的城市按照省人民政府的规定分期分批", ["禁止施工现场机器搅拌混凝土，具体区域和数量标准由县级以上人民政府规定"]⟩
theorem rule_b23c350477b5_15 (e : Evidence) :
    (review check_b23c350477b5_15 e = .noneOccurred ↔
      check_b23c350477b5_15.prohibitions ≠ [] ∧ e.scope check_b23c350477b5_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b23c350477b5_15.prohibitions, e.occurred s = .no) ∧
    (review check_b23c350477b5_15 e = .prohibitedSeen ↔
      check_b23c350477b5_15.prohibitions ≠ [] ∧ e.scope check_b23c350477b5_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b23c350477b5_15.prohibitions, e.occurred s = .yes) :=
  outcomes check_b23c350477b5_15 e
example : tests check_b23c350477b5_15 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《湖南省新型墙体材料推广应用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b41adc31ca
原文节选
第十三条（节选）　在国家或者省人民政府规定的期限和城市规划区范围内禁止生产、销售粘土砖，除列入历史文化保护的古建筑修缮等特殊工程外，不得在墙体中使用粘土砖。
并列禁止记录核对
-/
def check_3c67da2c6372_13 : Rule :=
  ⟨"在国家或者省人民政府规定的期限和城市规划区范围内", ["禁止生产、销售粘土砖，除列入历史文化保护的古建筑修缮等特殊工程外", "不得在墙体中使用粘土砖"]⟩
theorem rule_3c67da2c6372_13 (e : Evidence) :
    (review check_3c67da2c6372_13 e = .noneOccurred ↔
      check_3c67da2c6372_13.prohibitions ≠ [] ∧ e.scope check_3c67da2c6372_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3c67da2c6372_13.prohibitions, e.occurred s = .no) ∧
    (review check_3c67da2c6372_13 e = .prohibitedSeen ↔
      check_3c67da2c6372_13.prohibitions ≠ [] ∧ e.scope check_3c67da2c6372_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3c67da2c6372_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_3c67da2c6372_13 e
example : tests check_3c67da2c6372_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文节选
第十九条（节选）　森林公园内的林木，除经依法批准进行抚育性或者更新性采伐外，禁止采伐。
单项禁止记录核对
-/
def check_38973eedc423_19 : Rule :=
  ⟨"森林公园内的林木，除经依法批准进行抚育性或者更新性采伐外，", ["禁止采伐"]⟩
theorem rule_38973eedc423_19 (e : Evidence) :
    (review check_38973eedc423_19 e = .noneOccurred ↔
      check_38973eedc423_19.prohibitions ≠ [] ∧ e.scope check_38973eedc423_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_38973eedc423_19.prohibitions, e.occurred s = .no) ∧
    (review check_38973eedc423_19 e = .prohibitedSeen ↔
      check_38973eedc423_19.prohibitions ≠ [] ∧ e.scope check_38973eedc423_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_38973eedc423_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_38973eedc423_19 e
example : tests check_38973eedc423_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第十七条（节选）　在保护区内，未经依法批准，不得举办大型游乐活动，不得进行改变水资源、水环境自然状态等其他影响生态和景观的活动。
并列禁止记录核对
-/
def check_74947b0dd3d5_17 : Rule :=
  ⟨"在保护区内，未经依法批准，", ["不得举办大型游乐活动", "不得进行改变水资源、水环境自然状态等其他影响生态和景观的活动"]⟩
theorem rule_74947b0dd3d5_17 (e : Evidence) :
    (review check_74947b0dd3d5_17 e = .noneOccurred ↔
      check_74947b0dd3d5_17.prohibitions ≠ [] ∧ e.scope check_74947b0dd3d5_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_74947b0dd3d5_17.prohibitions, e.occurred s = .no) ∧
    (review check_74947b0dd3d5_17 e = .prohibitedSeen ↔
      check_74947b0dd3d5_17.prohibitions ≠ [] ∧ e.scope check_74947b0dd3d5_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_74947b0dd3d5_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_74947b0dd3d5_17 e
example : tests check_74947b0dd3d5_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第二十二条（节选）　湖区禁止生产、销售、使用含磷洗涤用品。
单项禁止记录核对
-/
def check_d5d34d1941fb_22 : Rule :=
  ⟨"湖区", ["禁止生产、销售、使用含磷洗涤用品"]⟩
theorem rule_d5d34d1941fb_22 (e : Evidence) :
    (review check_d5d34d1941fb_22 e = .noneOccurred ↔
      check_d5d34d1941fb_22.prohibitions ≠ [] ∧ e.scope check_d5d34d1941fb_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d5d34d1941fb_22.prohibitions, e.occurred s = .no) ∧
    (review check_d5d34d1941fb_22 e = .prohibitedSeen ↔
      check_d5d34d1941fb_22.prohibitions ≠ [] ∧ e.scope check_d5d34d1941fb_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d5d34d1941fb_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_d5d34d1941fb_22 e
example : tests check_d5d34d1941fb_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《湖南省涉案物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc9ff5f15
原文节选
第十五条（节选）　委托人及其工作人员不得向价格鉴证机构或者价格鉴证人员索取财物或者鉴证费回扣以及牟取其他不正当利益，不得购买委托进行价格鉴证的涉案物。
并列禁止记录核对
-/
def check_1e5077812212_15 : Rule :=
  ⟨"委托人及其工作人员", ["不得向价格鉴证机构或者价格鉴证人员索取财物或者鉴证费回扣以及牟取其他不正当利益", "不得购买委托进行价格鉴证的涉案物"]⟩
theorem rule_1e5077812212_15 (e : Evidence) :
    (review check_1e5077812212_15 e = .noneOccurred ↔
      check_1e5077812212_15.prohibitions ≠ [] ∧ e.scope check_1e5077812212_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1e5077812212_15.prohibitions, e.occurred s = .no) ∧
    (review check_1e5077812212_15 e = .prohibitedSeen ↔
      check_1e5077812212_15.prohibitions ≠ [] ∧ e.scope check_1e5077812212_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1e5077812212_15.prohibitions, e.occurred s = .yes) :=
  outcomes check_1e5077812212_15 e
example : tests check_1e5077812212_15 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《湖南省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019adcd4fef018e9
原文节选
第八条（节选）　任何单位和个人不得将政府统计机构作为或者变相作为完成地方经济社会发展目标责任单位，不得向统计调查对象分解统计数据任务或者要求统计调查对象按照指定数值、数值区间填报统计数据，不得随意调用统计调查对象报送的统计数据作为各项评比表彰和资格认定的依据。
并列禁止记录核对
-/
def check_e7735d7e2f8d_8 : Rule :=
  ⟨"任何单位和个人", ["不得将政府统计机构作为或者变相作为完成地方经济社会发展目标责任单位", "不得向统计调查对象分解统计数据任务或者要求统计调查对象按照指定数值、数值区间填报统计数据", "不得随意调用统计调查对象报送的统计数据作为各项评比表彰和资格认定的依据"]⟩
theorem rule_e7735d7e2f8d_8 (e : Evidence) :
    (review check_e7735d7e2f8d_8 e = .noneOccurred ↔
      check_e7735d7e2f8d_8.prohibitions ≠ [] ∧ e.scope check_e7735d7e2f8d_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e7735d7e2f8d_8.prohibitions, e.occurred s = .no) ∧
    (review check_e7735d7e2f8d_8 e = .prohibitedSeen ↔
      check_e7735d7e2f8d_8.prohibitions ≠ [] ∧ e.scope check_e7735d7e2f8d_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e7735d7e2f8d_8.prohibitions, e.occurred s = .yes) :=
  outcomes check_e7735d7e2f8d_8 e
example : tests check_e7735d7e2f8d_8 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文节选
第十条（节选）　职工代表大会在其职权范围内依法决定的事项，非经职工代表大会同意不得变更。
单项禁止记录核对
-/
def check_ea90f1dccf19_10 : Rule :=
  ⟨"职工代表大会在其职权范围内依法决定的事项，非经职工代表大会同意", ["不得变更"]⟩
theorem rule_ea90f1dccf19_10 (e : Evidence) :
    (review check_ea90f1dccf19_10 e = .noneOccurred ↔
      check_ea90f1dccf19_10.prohibitions ≠ [] ∧ e.scope check_ea90f1dccf19_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ea90f1dccf19_10.prohibitions, e.occurred s = .no) ∧
    (review check_ea90f1dccf19_10 e = .prohibitedSeen ↔
      check_ea90f1dccf19_10.prohibitions ≠ [] ∧ e.scope check_ea90f1dccf19_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ea90f1dccf19_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_ea90f1dccf19_10 e
example : tests check_ea90f1dccf19_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文节选
第二十条（节选）　小餐饮不得从事本条例第十二条规定的行为。
单项禁止记录核对
-/
def check_8f5076f2d086_20 : Rule :=
  ⟨"小餐饮", ["不得从事本条例第十二条规定的行为"]⟩
theorem rule_8f5076f2d086_20 (e : Evidence) :
    (review check_8f5076f2d086_20 e = .noneOccurred ↔
      check_8f5076f2d086_20.prohibitions ≠ [] ∧ e.scope check_8f5076f2d086_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8f5076f2d086_20.prohibitions, e.occurred s = .no) ∧
    (review check_8f5076f2d086_20 e = .prohibitedSeen ↔
      check_8f5076f2d086_20.prohibitions ≠ [] ∧ e.scope check_8f5076f2d086_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8f5076f2d086_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_8f5076f2d086_20 e
example : tests check_8f5076f2d086_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
