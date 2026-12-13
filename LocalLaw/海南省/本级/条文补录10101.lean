import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第十一条（节选）　监督检查部门对产品进行抽查，不得收费。
单项禁止记录核对
-/
def check_817c99c75cae_11 : Rule :=
  ⟨"监督检查部门对产品进行抽查，", ["不得收费"]⟩
theorem rule_817c99c75cae_11 (e : Evidence) :
    (review check_817c99c75cae_11 e = .noneOccurred ↔
      check_817c99c75cae_11.prohibitions ≠ [] ∧ e.scope check_817c99c75cae_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_817c99c75cae_11.prohibitions, e.occurred s = .no) ∧
    (review check_817c99c75cae_11 e = .prohibitedSeen ↔
      check_817c99c75cae_11.prohibitions ≠ [] ∧ e.scope check_817c99c75cae_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_817c99c75cae_11.prohibitions, e.occurred s = .yes) :=
  outcomes check_817c99c75cae_11 e
example : tests check_817c99c75cae_11 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第二十条（节选）　经审定、引种备案、登记和认定的品种名称，不得在生产、销售、推广过程中擅自更改。
单项禁止记录核对
-/
def check_d9e6a14006ed_20 : Rule :=
  ⟨"经审定、引种备案、登记和认定的品种名称，", ["不得在生产、销售、推广过程中擅自更改"]⟩
theorem rule_d9e6a14006ed_20 (e : Evidence) :
    (review check_d9e6a14006ed_20 e = .noneOccurred ↔
      check_d9e6a14006ed_20.prohibitions ≠ [] ∧ e.scope check_d9e6a14006ed_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d9e6a14006ed_20.prohibitions, e.occurred s = .no) ∧
    (review check_d9e6a14006ed_20 e = .prohibitedSeen ↔
      check_d9e6a14006ed_20.prohibitions ≠ [] ∧ e.scope check_d9e6a14006ed_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d9e6a14006ed_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_d9e6a14006ed_20 e
example : tests check_d9e6a14006ed_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文节选
第十七条（节选）　男方在新居住地未取得承包地的，发包方不得收回其原承包地。
单项禁止记录核对
-/
def check_ca28d14acef3_17 : Rule :=
  ⟨"男方在新居住地未取得承包地的，发包方", ["不得收回其原承包地"]⟩
theorem rule_ca28d14acef3_17 (e : Evidence) :
    (review check_ca28d14acef3_17 e = .noneOccurred ↔
      check_ca28d14acef3_17.prohibitions ≠ [] ∧ e.scope check_ca28d14acef3_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ca28d14acef3_17.prohibitions, e.occurred s = .no) ∧
    (review check_ca28d14acef3_17 e = .prohibitedSeen ↔
      check_ca28d14acef3_17.prohibitions ≠ [] ∧ e.scope check_ca28d14acef3_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ca28d14acef3_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_ca28d14acef3_17 e
example : tests check_ca28d14acef3_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第十一条（节选）　男方在新居住地未取得承包地的，发包方不得收回其原承包地。
单项禁止记录核对
-/
def check_12f4262db827_11 : Rule :=
  ⟨"男方在新居住地未取得承包地的，发包方", ["不得收回其原承包地"]⟩
theorem rule_12f4262db827_11 (e : Evidence) :
    (review check_12f4262db827_11 e = .noneOccurred ↔
      check_12f4262db827_11.prohibitions ≠ [] ∧ e.scope check_12f4262db827_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_12f4262db827_11.prohibitions, e.occurred s = .no) ∧
    (review check_12f4262db827_11 e = .prohibitedSeen ↔
      check_12f4262db827_11.prohibitions ≠ [] ∧ e.scope check_12f4262db827_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_12f4262db827_11.prohibitions, e.occurred s = .yes) :=
  outcomes check_12f4262db827_11 e
example : tests check_12f4262db827_11 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第二十二条（节选）　发包方不得妨碍或者强迫承包方流转农村土地承包经营权，不得截留、扣缴承包方的流转收益。
并列禁止记录核对
-/
def check_12f4262db827_22 : Rule :=
  ⟨"发包方", ["不得妨碍或者强迫承包方流转农村土地承包经营权", "不得截留、扣缴承包方的流转收益"]⟩
theorem rule_12f4262db827_22 (e : Evidence) :
    (review check_12f4262db827_22 e = .noneOccurred ↔
      check_12f4262db827_22.prohibitions ≠ [] ∧ e.scope check_12f4262db827_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_12f4262db827_22.prohibitions, e.occurred s = .no) ∧
    (review check_12f4262db827_22 e = .prohibitedSeen ↔
      check_12f4262db827_22.prohibitions ≠ [] ∧ e.scope check_12f4262db827_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_12f4262db827_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_12f4262db827_22 e
example : tests check_12f4262db827_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文节选
第十条（节选）　国家机关公文、教科书不得使用不符合现代汉语词汇和语法规范的网络词汇。
单项禁止记录核对
-/
def check_93a2bf78f879_10 : Rule :=
  ⟨"国家机关公文、教科书", ["不得使用不符合现代汉语词汇和语法规范的网络词汇"]⟩
theorem rule_93a2bf78f879_10 (e : Evidence) :
    (review check_93a2bf78f879_10 e = .noneOccurred ↔
      check_93a2bf78f879_10.prohibitions ≠ [] ∧ e.scope check_93a2bf78f879_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_93a2bf78f879_10.prohibitions, e.occurred s = .no) ∧
    (review check_93a2bf78f879_10 e = .prohibitedSeen ↔
      check_93a2bf78f879_10.prohibitions ≠ [] ∧ e.scope check_93a2bf78f879_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_93a2bf78f879_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_93a2bf78f879_10 e
example : tests check_93a2bf78f879_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第十四条（节选）　参加平等协商的职工代表在本人劳动合同期限内，用人单位不得无故与其解除劳动合同。
单项禁止记录核对
-/
def check_b30070b3e33a_14 : Rule :=
  ⟨"参加平等协商的职工代表在本人劳动合同期限内，用人单位", ["不得无故与其解除劳动合同"]⟩
theorem rule_b30070b3e33a_14 (e : Evidence) :
    (review check_b30070b3e33a_14 e = .noneOccurred ↔
      check_b30070b3e33a_14.prohibitions ≠ [] ∧ e.scope check_b30070b3e33a_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b30070b3e33a_14.prohibitions, e.occurred s = .no) ∧
    (review check_b30070b3e33a_14 e = .prohibitedSeen ↔
      check_b30070b3e33a_14.prohibitions ≠ [] ∧ e.scope check_b30070b3e33a_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b30070b3e33a_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_b30070b3e33a_14 e
example : tests check_b30070b3e33a_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《海南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ec962acc114e
原文节选
第十九条（节选）　国家和省安排给民族自治地方的发展专款和其他专项资金，实行专款专用，不得扣减、截留和挪用。
单项禁止记录核对
-/
def check_682abff5c0bc_19 : Rule :=
  ⟨"国家和省安排给民族自治地方的发展专款和其他专项资金，实行专款专用，", ["不得扣减、截留和挪用"]⟩
theorem rule_682abff5c0bc_19 (e : Evidence) :
    (review check_682abff5c0bc_19 e = .noneOccurred ↔
      check_682abff5c0bc_19.prohibitions ≠ [] ∧ e.scope check_682abff5c0bc_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_682abff5c0bc_19.prohibitions, e.occurred s = .no) ∧
    (review check_682abff5c0bc_19 e = .prohibitedSeen ↔
      check_682abff5c0bc_19.prohibitions ≠ [] ∧ e.scope check_682abff5c0bc_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_682abff5c0bc_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_682abff5c0bc_19 e
example : tests check_682abff5c0bc_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第五条（节选）　国土空间规划经依法批准后，在不具备法定条件，非经法定程序的情况下，不得改变规划确定的海域功能。
单项禁止记录核对
-/
def check_8cd26a304bbc_5 : Rule :=
  ⟨"国土空间规划经依法批准后，在不具备法定条件，非经法定程序的情况下，", ["不得改变规划确定的海域功能"]⟩
theorem rule_8cd26a304bbc_5 (e : Evidence) :
    (review check_8cd26a304bbc_5 e = .noneOccurred ↔
      check_8cd26a304bbc_5.prohibitions ≠ [] ∧ e.scope check_8cd26a304bbc_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8cd26a304bbc_5.prohibitions, e.occurred s = .no) ∧
    (review check_8cd26a304bbc_5 e = .prohibitedSeen ↔
      check_8cd26a304bbc_5.prohibitions ≠ [] ∧ e.scope check_8cd26a304bbc_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8cd26a304bbc_5.prohibitions, e.occurred s = .yes) :=
  outcomes check_8cd26a304bbc_5 e
example : tests check_8cd26a304bbc_5 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第十七条（节选）　松涛水库管理范围内的林木禁止采伐。
单项禁止记录核对
-/
def check_112288aac7f6_17 : Rule :=
  ⟨"松涛水库管理范围内的林木", ["禁止采伐"]⟩
theorem rule_112288aac7f6_17 (e : Evidence) :
    (review check_112288aac7f6_17 e = .noneOccurred ↔
      check_112288aac7f6_17.prohibitions ≠ [] ∧ e.scope check_112288aac7f6_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_112288aac7f6_17.prohibitions, e.occurred s = .no) ∧
    (review check_112288aac7f6_17 e = .prohibitedSeen ↔
      check_112288aac7f6_17.prohibitions ≠ [] ∧ e.scope check_112288aac7f6_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_112288aac7f6_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_112288aac7f6_17 e
example : tests check_112288aac7f6_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第二十条（节选）　森林防火期内，禁止在森林防火区野外用火。
单项禁止记录核对
-/
def check_e9152350f818_20 : Rule :=
  ⟨"森林防火期内，", ["禁止在森林防火区野外用火"]⟩
theorem rule_e9152350f818_20 (e : Evidence) :
    (review check_e9152350f818_20 e = .noneOccurred ↔
      check_e9152350f818_20.prohibitions ≠ [] ∧ e.scope check_e9152350f818_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e9152350f818_20.prohibitions, e.occurred s = .no) ∧
    (review check_e9152350f818_20 e = .prohibitedSeen ↔
      check_e9152350f818_20.prohibitions ≠ [] ∧ e.scope check_e9152350f818_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e9152350f818_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_e9152350f818_20 e
example : tests check_e9152350f818_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第二条（节选）　永久基本农田依法划区定界后，未经依法批准，任何单位和个人不得改变或者占用。
单项禁止记录核对
-/
def check_64607af8c7d6_2 : Rule :=
  ⟨"永久基本农田依法划区定界后，未经依法批准，任何单位和个人", ["不得改变或者占用"]⟩
theorem rule_64607af8c7d6_2 (e : Evidence) :
    (review check_64607af8c7d6_2 e = .noneOccurred ↔
      check_64607af8c7d6_2.prohibitions ≠ [] ∧ e.scope check_64607af8c7d6_2.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_64607af8c7d6_2.prohibitions, e.occurred s = .no) ∧
    (review check_64607af8c7d6_2 e = .prohibitedSeen ↔
      check_64607af8c7d6_2.prohibitions ≠ [] ∧ e.scope check_64607af8c7d6_2.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_64607af8c7d6_2.prohibitions, e.occurred s = .yes) :=
  outcomes check_64607af8c7d6_2 e
example : tests check_64607af8c7d6_2 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
