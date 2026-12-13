import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第三条（节选）　中小企业的合法权益受法律保护，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_01a011b1d5d0_3 : Rule :=
  ⟨"中小企业的合法权益受法律保护，任何单位和个人", ["不得侵犯"]⟩
theorem rule_01a011b1d5d0_3 (e : Evidence) :
    (review check_01a011b1d5d0_3 e = .noneOccurred ↔
      check_01a011b1d5d0_3.prohibitions ≠ [] ∧ e.scope check_01a011b1d5d0_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_01a011b1d5d0_3.prohibitions, e.occurred s = .no) ∧
    (review check_01a011b1d5d0_3 e = .prohibitedSeen ↔
      check_01a011b1d5d0_3.prohibitions ≠ [] ∧ e.scope check_01a011b1d5d0_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_01a011b1d5d0_3.prohibitions, e.occurred s = .yes) :=
  outcomes check_01a011b1d5d0_3 e
example : tests check_01a011b1d5d0_3 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第三十七条（节选）　政府采购不得以企业注册资本、资产总额、营业收入、从业人员、利润、纳税额等规模条件和财务指标作为供应商的资格要求或者评审因素，不得在企业股权结构、经营年限等方面对中小企业实行差别待遇或者歧视待遇。
并列禁止记录核对
-/
def check_01a011b1d5d0_37 : Rule :=
  ⟨"政府采购", ["不得以企业注册资本、资产总额、营业收入、从业人员、利润、纳税额等规模条件和财务指标作为供应商的资格要求或者评审因素", "不得在企业股权结构、经营年限等方面对中小企业实行差别待遇或者歧视待遇"]⟩
theorem rule_01a011b1d5d0_37 (e : Evidence) :
    (review check_01a011b1d5d0_37 e = .noneOccurred ↔
      check_01a011b1d5d0_37.prohibitions ≠ [] ∧ e.scope check_01a011b1d5d0_37.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_01a011b1d5d0_37.prohibitions, e.occurred s = .no) ∧
    (review check_01a011b1d5d0_37 e = .prohibitedSeen ↔
      check_01a011b1d5d0_37.prohibitions ≠ [] ∧ e.scope check_01a011b1d5d0_37.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_01a011b1d5d0_37.prohibitions, e.occurred s = .yes) :=
  outcomes check_01a011b1d5d0_37 e
example : tests check_01a011b1d5d0_37 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《重庆市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4
原文节选
第八条（节选）　公共场所的室内区域禁止吸烟。
单项禁止记录核对
-/
def check_7f803890da3c_8 : Rule :=
  ⟨"公共场所的室内区域", ["禁止吸烟"]⟩
theorem rule_7f803890da3c_8 (e : Evidence) :
    (review check_7f803890da3c_8 e = .noneOccurred ↔
      check_7f803890da3c_8.prohibitions ≠ [] ∧ e.scope check_7f803890da3c_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7f803890da3c_8.prohibitions, e.occurred s = .no) ∧
    (review check_7f803890da3c_8 e = .prohibitedSeen ↔
      check_7f803890da3c_8.prohibitions ≠ [] ∧ e.scope check_7f803890da3c_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7f803890da3c_8.prohibitions, e.occurred s = .yes) :=
  outcomes check_7f803890da3c_8 e
example : tests check_7f803890da3c_8 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第四十条（节选）　公共建筑和市政公用设施上建成的立体绿化，不得占用、拆除。
单项禁止记录核对
-/
def check_11d468cecb90_40 : Rule :=
  ⟨"公共建筑和市政公用设施上建成的立体绿化，", ["不得占用、拆除"]⟩
theorem rule_11d468cecb90_40 (e : Evidence) :
    (review check_11d468cecb90_40 e = .noneOccurred ↔
      check_11d468cecb90_40.prohibitions ≠ [] ∧ e.scope check_11d468cecb90_40.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_11d468cecb90_40.prohibitions, e.occurred s = .no) ∧
    (review check_11d468cecb90_40 e = .prohibitedSeen ↔
      check_11d468cecb90_40.prohibitions ≠ [] ∧ e.scope check_11d468cecb90_40.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_11d468cecb90_40.prohibitions, e.occurred s = .yes) :=
  outcomes check_11d468cecb90_40 e
example : tests check_11d468cecb90_40 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第十七条（节选）　基层法律服务工作者接受委托后，无正当理由不得拒绝代理。
单项禁止记录核对
-/
def check_6ddbca4bca15_17 : Rule :=
  ⟨"基层法律服务工作者接受委托后，无正当理由", ["不得拒绝代理"]⟩
theorem rule_6ddbca4bca15_17 (e : Evidence) :
    (review check_6ddbca4bca15_17 e = .noneOccurred ↔
      check_6ddbca4bca15_17.prohibitions ≠ [] ∧ e.scope check_6ddbca4bca15_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6ddbca4bca15_17.prohibitions, e.occurred s = .no) ∧
    (review check_6ddbca4bca15_17 e = .prohibitedSeen ↔
      check_6ddbca4bca15_17.prohibitions ≠ [] ∧ e.scope check_6ddbca4bca15_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6ddbca4bca15_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_6ddbca4bca15_17 e
example : tests check_6ddbca4bca15_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第二十二条（节选）　基层法律服务工作者不得在同一案件中为双方当事人担任代理人，不得代理与本人或者其近亲属有利益冲突的对方当事人的法律事务。
并列禁止记录核对
-/
def check_6ddbca4bca15_22 : Rule :=
  ⟨"基层法律服务工作者", ["不得在同一案件中为双方当事人担任代理人", "不得代理与本人或者其近亲属有利益冲突的对方当事人的法律事务"]⟩
theorem rule_6ddbca4bca15_22 (e : Evidence) :
    (review check_6ddbca4bca15_22 e = .noneOccurred ↔
      check_6ddbca4bca15_22.prohibitions ≠ [] ∧ e.scope check_6ddbca4bca15_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6ddbca4bca15_22.prohibitions, e.occurred s = .no) ∧
    (review check_6ddbca4bca15_22 e = .prohibitedSeen ↔
      check_6ddbca4bca15_22.prohibitions ≠ [] ∧ e.scope check_6ddbca4bca15_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6ddbca4bca15_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_6ddbca4bca15_22 e
example : tests check_6ddbca4bca15_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第三十七条（节选）　妇女的隐私权受法律保护，不得宣扬其隐私，不得损害妇女的名誉和侮辱妇女。
并列禁止记录核对
-/
def check_9d665c54bbbc_37 : Rule :=
  ⟨"妇女的隐私权受法律保护，", ["不得宣扬其隐私", "不得损害妇女的名誉和侮辱妇女"]⟩
theorem rule_9d665c54bbbc_37 (e : Evidence) :
    (review check_9d665c54bbbc_37 e = .noneOccurred ↔
      check_9d665c54bbbc_37.prohibitions ≠ [] ∧ e.scope check_9d665c54bbbc_37.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9d665c54bbbc_37.prohibitions, e.occurred s = .no) ∧
    (review check_9d665c54bbbc_37 e = .prohibitedSeen ↔
      check_9d665c54bbbc_37.prohibitions ≠ [] ∧ e.scope check_9d665c54bbbc_37.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9d665c54bbbc_37.prohibitions, e.occurred s = .yes) :=
  outcomes check_9d665c54bbbc_37 e
example : tests check_9d665c54bbbc_37 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第十三条（节选）　承包期内，发包方不得调整承包地。
单项禁止记录核对
-/
def check_209bd84f4ce5_13 : Rule :=
  ⟨"承包期内，发包方", ["不得调整承包地"]⟩
theorem rule_209bd84f4ce5_13 (e : Evidence) :
    (review check_209bd84f4ce5_13 e = .noneOccurred ↔
      check_209bd84f4ce5_13.prohibitions ≠ [] ∧ e.scope check_209bd84f4ce5_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_209bd84f4ce5_13.prohibitions, e.occurred s = .no) ∧
    (review check_209bd84f4ce5_13 e = .prohibitedSeen ↔
      check_209bd84f4ce5_13.prohibitions ≠ [] ∧ e.scope check_209bd84f4ce5_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_209bd84f4ce5_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_209bd84f4ce5_13 e
example : tests check_209bd84f4ce5_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第十七条（节选）　建设单位招标依法采取竞投方式，不得压级压价，不得将建筑企业带资承包工程或者垫资施工作为招标条件，不得用拖欠工程款的方法转嫁资金缺口。
并列禁止记录核对
-/
def check_9502480e74c6_17 : Rule :=
  ⟨"建设单位招标依法采取竞投方式，", ["不得压级压价", "不得将建筑企业带资承包工程或者垫资施工作为招标条件", "不得用拖欠工程款的方法转嫁资金缺口"]⟩
theorem rule_9502480e74c6_17 (e : Evidence) :
    (review check_9502480e74c6_17 e = .noneOccurred ↔
      check_9502480e74c6_17.prohibitions ≠ [] ∧ e.scope check_9502480e74c6_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9502480e74c6_17.prohibitions, e.occurred s = .no) ∧
    (review check_9502480e74c6_17 e = .prohibitedSeen ↔
      check_9502480e74c6_17.prohibitions ≠ [] ∧ e.scope check_9502480e74c6_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9502480e74c6_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_9502480e74c6_17 e
example : tests check_9502480e74c6_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第十八条（节选）　提倡对建筑工程实行总承包，禁止将建筑工程肢解发包。
单项禁止记录核对
-/
def check_9502480e74c6_18 : Rule :=
  ⟨"提倡对建筑工程实行总承包，", ["禁止将建筑工程肢解发包"]⟩
theorem rule_9502480e74c6_18 (e : Evidence) :
    (review check_9502480e74c6_18 e = .noneOccurred ↔
      check_9502480e74c6_18.prohibitions ≠ [] ∧ e.scope check_9502480e74c6_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9502480e74c6_18.prohibitions, e.occurred s = .no) ∧
    (review check_9502480e74c6_18 e = .prohibitedSeen ↔
      check_9502480e74c6_18.prohibitions ≠ [] ∧ e.scope check_9502480e74c6_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9502480e74c6_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_9502480e74c6_18 e
example : tests check_9502480e74c6_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第十九条（节选）　建筑工程项目未经建筑能效测评，或者建筑能效测评不合格的，不得组织竣工验收，不得交付使用，不得办理竣工验收备案手续。
并列禁止记录核对
-/
def check_16d9b2888cc0_19 : Rule :=
  ⟨"建筑工程项目未经建筑能效测评，或者建筑能效测评不合格的，", ["不得组织竣工验收", "不得交付使用", "不得办理竣工验收备案手续"]⟩
theorem rule_16d9b2888cc0_19 (e : Evidence) :
    (review check_16d9b2888cc0_19 e = .noneOccurred ↔
      check_16d9b2888cc0_19.prohibitions ≠ [] ∧ e.scope check_16d9b2888cc0_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_16d9b2888cc0_19.prohibitions, e.occurred s = .no) ∧
    (review check_16d9b2888cc0_19 e = .prohibitedSeen ↔
      check_16d9b2888cc0_19.prohibitions ≠ [] ∧ e.scope check_16d9b2888cc0_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_16d9b2888cc0_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_16d9b2888cc0_19 e
example : tests check_16d9b2888cc0_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第二十条（节选）　户外广告内容不得欺骗和误导公众，不得贬低其他经营者的商品或者服务。
并列禁止记录核对
-/
def check_48c03fe9e630_20 : Rule :=
  ⟨"户外广告内容", ["不得欺骗和误导公众", "不得贬低其他经营者的商品或者服务"]⟩
theorem rule_48c03fe9e630_20 (e : Evidence) :
    (review check_48c03fe9e630_20 e = .noneOccurred ↔
      check_48c03fe9e630_20.prohibitions ≠ [] ∧ e.scope check_48c03fe9e630_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_48c03fe9e630_20.prohibitions, e.occurred s = .no) ∧
    (review check_48c03fe9e630_20 e = .prohibitedSeen ↔
      check_48c03fe9e630_20.prohibitions ≠ [] ∧ e.scope check_48c03fe9e630_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_48c03fe9e630_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_48c03fe9e630_20 e
example : tests check_48c03fe9e630_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第二十四条（节选）　少数民族公民有保持或者改变自己风俗习惯的自由，任何组织和个人不得干涉。
单项禁止记录核对
-/
def check_e64bb3ae9cd4_24 : Rule :=
  ⟨"少数民族公民有保持或者改变自己风俗习惯的自由，任何组织和个人", ["不得干涉"]⟩
theorem rule_e64bb3ae9cd4_24 (e : Evidence) :
    (review check_e64bb3ae9cd4_24 e = .noneOccurred ↔
      check_e64bb3ae9cd4_24.prohibitions ≠ [] ∧ e.scope check_e64bb3ae9cd4_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e64bb3ae9cd4_24.prohibitions, e.occurred s = .no) ∧
    (review check_e64bb3ae9cd4_24 e = .prohibitedSeen ↔
      check_e64bb3ae9cd4_24.prohibitions ≠ [] ∧ e.scope check_e64bb3ae9cd4_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e64bb3ae9cd4_24.prohibitions, e.occurred s = .yes) :=
  outcomes check_e64bb3ae9cd4_24 e
example : tests check_e64bb3ae9cd4_24 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第三十二条（节选）　社会服务行业以及其他公共活动场所，不得以风俗习惯不同为由，拒绝接待少数民族公民。
单项禁止记录核对
-/
def check_e64bb3ae9cd4_32 : Rule :=
  ⟨"社会服务行业以及其他公共活动场所，", ["不得以风俗习惯不同为由，拒绝接待少数民族公民"]⟩
theorem rule_e64bb3ae9cd4_32 (e : Evidence) :
    (review check_e64bb3ae9cd4_32 e = .noneOccurred ↔
      check_e64bb3ae9cd4_32.prohibitions ≠ [] ∧ e.scope check_e64bb3ae9cd4_32.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e64bb3ae9cd4_32.prohibitions, e.occurred s = .no) ∧
    (review check_e64bb3ae9cd4_32 e = .prohibitedSeen ↔
      check_e64bb3ae9cd4_32.prohibitions ≠ [] ∧ e.scope check_e64bb3ae9cd4_32.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e64bb3ae9cd4_32.prohibitions, e.occurred s = .yes) :=
  outcomes check_e64bb3ae9cd4_32 e
example : tests check_e64bb3ae9cd4_32 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第二十八条（节选）　在道路测试中的智能网联汽车，除测试人员和用于模拟货物的配重外，不得搭载其他与测试无关的人员或者货物。
单项禁止记录核对
-/
def check_9b47cd5a9146_28 : Rule :=
  ⟨"在道路测试中的智能网联汽车，除测试人员和用于模拟货物的配重外，", ["不得搭载其他与测试无关的人员或者货物"]⟩
theorem rule_9b47cd5a9146_28 (e : Evidence) :
    (review check_9b47cd5a9146_28 e = .noneOccurred ↔
      check_9b47cd5a9146_28.prohibitions ≠ [] ∧ e.scope check_9b47cd5a9146_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9b47cd5a9146_28.prohibitions, e.occurred s = .no) ∧
    (review check_9b47cd5a9146_28 e = .prohibitedSeen ↔
      check_9b47cd5a9146_28.prohibitions ≠ [] ∧ e.scope check_9b47cd5a9146_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9b47cd5a9146_28.prohibitions, e.occurred s = .yes) :=
  outcomes check_9b47cd5a9146_28 e
example : tests check_9b47cd5a9146_28 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第三十九条（节选）　任何组织和个人不得违背法律规定，开拆或者查看未成年人的信件、日记、电子邮件、网上聊天记录、手机短信等个人信息，不得披露未成年人的个人隐私。
并列禁止记录核对
-/
def check_3319b6f498f7_39 : Rule :=
  ⟨"任何组织和个人", ["不得违背法律规定，开拆或者查看未成年人的信件、日记、电子邮件、网上聊天记录、手机短信等个人信息", "不得披露未成年人的个人隐私"]⟩
theorem rule_3319b6f498f7_39 (e : Evidence) :
    (review check_3319b6f498f7_39 e = .noneOccurred ↔
      check_3319b6f498f7_39.prohibitions ≠ [] ∧ e.scope check_3319b6f498f7_39.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3319b6f498f7_39.prohibitions, e.occurred s = .no) ∧
    (review check_3319b6f498f7_39 e = .prohibitedSeen ↔
      check_3319b6f498f7_39.prohibitions ≠ [] ∧ e.scope check_3319b6f498f7_39.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3319b6f498f7_39.prohibitions, e.occurred s = .yes) :=
  outcomes check_3319b6f498f7_39 e
example : tests check_3319b6f498f7_39 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第十六条（节选）　经营者不得以格式合同、通知、声明、店堂告示等方式作出对消费者不公平、不合理的规定，损害消费者合法权益。
单项禁止记录核对
-/
def check_04601ef9c3f2_16 : Rule :=
  ⟨"经营者", ["不得以格式合同、通知、声明、店堂告示等方式作出对消费者不公平、不合理的规定，损害消费者合法权益"]⟩
theorem rule_04601ef9c3f2_16 (e : Evidence) :
    (review check_04601ef9c3f2_16 e = .noneOccurred ↔
      check_04601ef9c3f2_16.prohibitions ≠ [] ∧ e.scope check_04601ef9c3f2_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_04601ef9c3f2_16.prohibitions, e.occurred s = .no) ∧
    (review check_04601ef9c3f2_16 e = .prohibitedSeen ↔
      check_04601ef9c3f2_16.prohibitions ≠ [] ∧ e.scope check_04601ef9c3f2_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_04601ef9c3f2_16.prohibitions, e.occurred s = .yes) :=
  outcomes check_04601ef9c3f2_16 e
example : tests check_04601ef9c3f2_16 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第九条（节选）　烟叶收购站点应在规定的范围内收购烟叶，并按照国家规定的标准以及烟草公司与烟叶种植者签订的合同全部收购，不得提级提价或压级压价，不得拒收合同约定的烟叶，不得拖欠烟叶货款。
并列禁止记录核对
-/
def check_a833291cc530_9 : Rule :=
  ⟨"烟叶收购站点应在规定的范围内收购烟叶，并按照国家规定的标准以及烟草公司与烟叶种植者签订的合同全部收购，", ["不得提级提价或压级压价", "不得拒收合同约定的烟叶", "不得拖欠烟叶货款"]⟩
theorem rule_a833291cc530_9 (e : Evidence) :
    (review check_a833291cc530_9 e = .noneOccurred ↔
      check_a833291cc530_9.prohibitions ≠ [] ∧ e.scope check_a833291cc530_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a833291cc530_9.prohibitions, e.occurred s = .no) ∧
    (review check_a833291cc530_9 e = .prohibitedSeen ↔
      check_a833291cc530_9.prohibitions ≠ [] ∧ e.scope check_a833291cc530_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a833291cc530_9.prohibitions, e.occurred s = .yes) :=
  outcomes check_a833291cc530_9 e
example : tests check_a833291cc530_9 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第三十九条（节选）　信用服务机构、其他企业事业单位和组织不得将服务与社会信用信息的归集、采集相捆绑，强迫或者变相强迫信用主体同意。
单项禁止记录核对
-/
def check_380fb232551f_39 : Rule :=
  ⟨"信用服务机构、其他企业事业单位和组织", ["不得将服务与社会信用信息的归集、采集相捆绑，强迫或者变相强迫信用主体同意"]⟩
theorem rule_380fb232551f_39 (e : Evidence) :
    (review check_380fb232551f_39 e = .noneOccurred ↔
      check_380fb232551f_39.prohibitions ≠ [] ∧ e.scope check_380fb232551f_39.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_380fb232551f_39.prohibitions, e.occurred s = .no) ∧
    (review check_380fb232551f_39 e = .prohibitedSeen ↔
      check_380fb232551f_39.prohibitions ≠ [] ∧ e.scope check_380fb232551f_39.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_380fb232551f_39.prohibitions, e.occurred s = .yes) :=
  outcomes check_380fb232551f_39 e
example : tests check_380fb232551f_39 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第十五条（节选）　行政机关办理许可、审批、年审、登记、认证等事项时，除收取本条例第七条所列依据规定的费用外，不得收取或代收其他任何费用。
单项禁止记录核对
-/
def check_e2af3ded93f5_15 : Rule :=
  ⟨"行政机关办理许可、审批、年审、登记、认证等事项时，除收取本条例第七条所列依据规定的费用外，", ["不得收取或代收其他任何费用"]⟩
theorem rule_e2af3ded93f5_15 (e : Evidence) :
    (review check_e2af3ded93f5_15 e = .noneOccurred ↔
      check_e2af3ded93f5_15.prohibitions ≠ [] ∧ e.scope check_e2af3ded93f5_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e2af3ded93f5_15.prohibitions, e.occurred s = .no) ∧
    (review check_e2af3ded93f5_15 e = .prohibitedSeen ↔
      check_e2af3ded93f5_15.prohibitions ≠ [] ∧ e.scope check_e2af3ded93f5_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e2af3ded93f5_15.prohibitions, e.occurred s = .yes) :=
  outcomes check_e2af3ded93f5_15 e
example : tests check_e2af3ded93f5_15 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第十六条（节选）　行政机关无法律、法规和规章规定或者未经市人民政府批准，不得对企业进行考核、评比、达标、升级等活动。
单项禁止记录核对
-/
def check_e2af3ded93f5_16 : Rule :=
  ⟨"行政机关无法律、法规和规章规定或者未经市人民政府批准，", ["不得对企业进行考核、评比、达标、升级等活动"]⟩
theorem rule_e2af3ded93f5_16 (e : Evidence) :
    (review check_e2af3ded93f5_16 e = .noneOccurred ↔
      check_e2af3ded93f5_16.prohibitions ≠ [] ∧ e.scope check_e2af3ded93f5_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e2af3ded93f5_16.prohibitions, e.occurred s = .no) ∧
    (review check_e2af3ded93f5_16 e = .prohibitedSeen ↔
      check_e2af3ded93f5_16.prohibitions ≠ [] ∧ e.scope check_e2af3ded93f5_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e2af3ded93f5_16.prohibitions, e.occurred s = .yes) :=
  outcomes check_e2af3ded93f5_16 e
example : tests check_e2af3ded93f5_16 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第二十三条（节选）　蚕种冷库不得冷藏无《蚕种生产许可证》的单位或无《蚕种调运许可证》、无《蚕种质量合格证》调入市内的蚕种，不得对无《蚕种供应许可证》的单位发放蚕种。
并列禁止记录核对
-/
def check_bc4b0a915e8e_23 : Rule :=
  ⟨"蚕种冷库", ["不得冷藏无《蚕种生产许可证》的单位或无《蚕种调运许可证》、无《蚕种质量合格证》调入市内的蚕种", "不得对无《蚕种供应许可证》的单位发放蚕种"]⟩
theorem rule_bc4b0a915e8e_23 (e : Evidence) :
    (review check_bc4b0a915e8e_23 e = .noneOccurred ↔
      check_bc4b0a915e8e_23.prohibitions ≠ [] ∧ e.scope check_bc4b0a915e8e_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bc4b0a915e8e_23.prohibitions, e.occurred s = .no) ∧
    (review check_bc4b0a915e8e_23 e = .prohibitedSeen ↔
      check_bc4b0a915e8e_23.prohibitions ≠ [] ∧ e.scope check_bc4b0a915e8e_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bc4b0a915e8e_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_bc4b0a915e8e_23 e
example : tests check_bc4b0a915e8e_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《重庆市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875e49733c7
原文节选
第十一条（节选）　行政执法争议未协调或者裁决之前，除关系公共安全或公民人身安全外，行政执法机构不得单方作出处理。
单项禁止记录核对
-/
def check_aef139b56dc8_11 : Rule :=
  ⟨"行政执法争议未协调或者裁决之前，除关系公共安全或公民人身安全外，行政执法机构", ["不得单方作出处理"]⟩
theorem rule_aef139b56dc8_11 (e : Evidence) :
    (review check_aef139b56dc8_11 e = .noneOccurred ↔
      check_aef139b56dc8_11.prohibitions ≠ [] ∧ e.scope check_aef139b56dc8_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_aef139b56dc8_11.prohibitions, e.occurred s = .no) ∧
    (review check_aef139b56dc8_11 e = .prohibitedSeen ↔
      check_aef139b56dc8_11.prohibitions ≠ [] ∧ e.scope check_aef139b56dc8_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_aef139b56dc8_11.prohibitions, e.occurred s = .yes) :=
  outcomes check_aef139b56dc8_11 e
example : tests check_aef139b56dc8_11 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文节选
第九条（节选）　计算机信息系统的安全保护人员应接受计算机安全培训，未经培训不得上岗。
单项禁止记录核对
-/
def check_8424cf1e4166_9 : Rule :=
  ⟨"计算机信息系统的安全保护人员应接受计算机安全培训，未经培训", ["不得上岗"]⟩
theorem rule_8424cf1e4166_9 (e : Evidence) :
    (review check_8424cf1e4166_9 e = .noneOccurred ↔
      check_8424cf1e4166_9.prohibitions ≠ [] ∧ e.scope check_8424cf1e4166_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8424cf1e4166_9.prohibitions, e.occurred s = .no) ∧
    (review check_8424cf1e4166_9 e = .prohibitedSeen ↔
      check_8424cf1e4166_9.prohibitions ≠ [] ∧ e.scope check_8424cf1e4166_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8424cf1e4166_9.prohibitions, e.occurred s = .yes) :=
  outcomes check_8424cf1e4166_9 e
example : tests check_8424cf1e4166_9 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第四十五条（节选）　驾驶机动车不得熄火滑行，不得故意在道路上慢驶。
并列禁止记录核对
-/
def check_01e10a361e8c_45 : Rule :=
  ⟨"驾驶机动车", ["不得熄火滑行", "不得故意在道路上慢驶"]⟩
theorem rule_01e10a361e8c_45 (e : Evidence) :
    (review check_01e10a361e8c_45 e = .noneOccurred ↔
      check_01e10a361e8c_45.prohibitions ≠ [] ∧ e.scope check_01e10a361e8c_45.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_01e10a361e8c_45.prohibitions, e.occurred s = .no) ∧
    (review check_01e10a361e8c_45 e = .prohibitedSeen ↔
      check_01e10a361e8c_45.prohibitions ≠ [] ∧ e.scope check_01e10a361e8c_45.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_01e10a361e8c_45.prohibitions, e.occurred s = .yes) :=
  outcomes check_01e10a361e8c_45 e
example : tests check_01e10a361e8c_45 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
