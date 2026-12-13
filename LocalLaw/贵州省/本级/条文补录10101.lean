import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文节选
第十四条（节选）　各级国家机关不得将职责范围内的公务活动变无偿为有偿，收取或者变相收取服务费。
单项禁止记录核对
-/
def check_8eee5ecba6a4_14 : Rule :=
  ⟨"各级国家机关", ["不得将职责范围内的公务活动变无偿为有偿，收取或者变相收取服务费"]⟩
theorem rule_8eee5ecba6a4_14 (e : Evidence) :
    (review check_8eee5ecba6a4_14 e = .noneOccurred ↔
      check_8eee5ecba6a4_14.prohibitions ≠ [] ∧ e.scope check_8eee5ecba6a4_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8eee5ecba6a4_14.prohibitions, e.occurred s = .no) ∧
    (review check_8eee5ecba6a4_14 e = .prohibitedSeen ↔
      check_8eee5ecba6a4_14.prohibitions ≠ [] ∧ e.scope check_8eee5ecba6a4_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8eee5ecba6a4_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_8eee5ecba6a4_14 e
example : tests check_8eee5ecba6a4_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
原文节选
第十一条（节选）　经营者对其商品的品牌、性能、功能、质量、来源、销售状况、用户评价、曾获荣誉、数据流量、配套设施、联名合作和加盟等关联关系、资格资质等，不得作虚假或者引人误解的商业宣传，欺骗、误导消费者和其他经营者。
单项禁止记录核对
-/
def check_023d3308a771_11 : Rule :=
  ⟨"经营者对其商品的品牌、性能、功能、质量、来源、销售状况、用户评价、曾获荣誉、数据流量、配套设施、联名合作和加盟等关联关系、资格资质等，", ["不得作虚假或者引人误解的商业宣传，欺骗、误导消费者和其他经营者"]⟩
theorem rule_023d3308a771_11 (e : Evidence) :
    (review check_023d3308a771_11 e = .noneOccurred ↔
      check_023d3308a771_11.prohibitions ≠ [] ∧ e.scope check_023d3308a771_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_023d3308a771_11.prohibitions, e.occurred s = .no) ∧
    (review check_023d3308a771_11 e = .prohibitedSeen ↔
      check_023d3308a771_11.prohibitions ≠ [] ∧ e.scope check_023d3308a771_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_023d3308a771_11.prohibitions, e.occurred s = .yes) :=
  outcomes check_023d3308a771_11 e
example : tests check_023d3308a771_11 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
原文节选
第十二条（节选）　经营者不得通过组织虚假交易、虚假评价、伪造物流单据、诱导作出指定评价等方式，帮助其他经营者进行虚假或者引人误解的商业宣传。
单项禁止记录核对
-/
def check_023d3308a771_12 : Rule :=
  ⟨"经营者", ["不得通过组织虚假交易、虚假评价、伪造物流单据、诱导作出指定评价等方式，帮助其他经营者进行虚假或者引人误解的商业宣传"]⟩
theorem rule_023d3308a771_12 (e : Evidence) :
    (review check_023d3308a771_12 e = .noneOccurred ↔
      check_023d3308a771_12.prohibitions ≠ [] ∧ e.scope check_023d3308a771_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_023d3308a771_12.prohibitions, e.occurred s = .no) ∧
    (review check_023d3308a771_12 e = .prohibitedSeen ↔
      check_023d3308a771_12.prohibitions ≠ [] ∧ e.scope check_023d3308a771_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_023d3308a771_12.prohibitions, e.occurred s = .yes) :=
  outcomes check_023d3308a771_12 e
example : tests check_023d3308a771_12 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
原文节选
第十五条（节选）　经营者不得编造、传播或者指使他人编造、传播虚假信息或者误导性信息，损害其他经营者的商业信誉、商品声誉。
单项禁止记录核对
-/
def check_023d3308a771_15 : Rule :=
  ⟨"经营者", ["不得编造、传播或者指使他人编造、传播虚假信息或者误导性信息，损害其他经营者的商业信誉、商品声誉"]⟩
theorem rule_023d3308a771_15 (e : Evidence) :
    (review check_023d3308a771_15 e = .noneOccurred ↔
      check_023d3308a771_15.prohibitions ≠ [] ∧ e.scope check_023d3308a771_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_023d3308a771_15.prohibitions, e.occurred s = .no) ∧
    (review check_023d3308a771_15 e = .prohibitedSeen ↔
      check_023d3308a771_15.prohibitions ≠ [] ∧ e.scope check_023d3308a771_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_023d3308a771_15.prohibitions, e.occurred s = .yes) :=
  outcomes check_023d3308a771_15 e
example : tests check_023d3308a771_15 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第三十九条（节选）　县级以上的地方各级人民代表大会选举上一级人民代表大会代表时，因故没有出席会议的代表，或者在选举投票时缺席的代表，不得委托他人代为投票。
单项禁止记录核对
-/
def check_e5d95655f0a8_39 : Rule :=
  ⟨"县级以上的地方各级人民代表大会选举上一级人民代表大会代表时，因故没有出席会议的代表，或者在选举投票时缺席的代表，", ["不得委托他人代为投票"]⟩
theorem rule_e5d95655f0a8_39 (e : Evidence) :
    (review check_e5d95655f0a8_39 e = .noneOccurred ↔
      check_e5d95655f0a8_39.prohibitions ≠ [] ∧ e.scope check_e5d95655f0a8_39.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e5d95655f0a8_39.prohibitions, e.occurred s = .no) ∧
    (review check_e5d95655f0a8_39 e = .prohibitedSeen ↔
      check_e5d95655f0a8_39.prohibitions ≠ [] ∧ e.scope check_e5d95655f0a8_39.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e5d95655f0a8_39.prohibitions, e.occurred s = .yes) :=
  outcomes check_e5d95655f0a8_39 e
example : tests check_e5d95655f0a8_39 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第二十四条（节选）　提请人大常委会任免的国家机关工作人员，在人大常委会会议通过之前，不得到职和离职，不得对外公布。
并列禁止记录核对
-/
def check_9cd7689d1c35_24 : Rule :=
  ⟨"提请人大常委会任免的国家机关工作人员，在人大常委会会议通过之前，", ["不得到职和离职", "不得对外公布"]⟩
theorem rule_9cd7689d1c35_24 (e : Evidence) :
    (review check_9cd7689d1c35_24 e = .noneOccurred ↔
      check_9cd7689d1c35_24.prohibitions ≠ [] ∧ e.scope check_9cd7689d1c35_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9cd7689d1c35_24.prohibitions, e.occurred s = .no) ∧
    (review check_9cd7689d1c35_24 e = .prohibitedSeen ↔
      check_9cd7689d1c35_24.prohibitions ≠ [] ∧ e.scope check_9cd7689d1c35_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9cd7689d1c35_24.prohibitions, e.occurred s = .yes) :=
  outcomes check_9cd7689d1c35_24 e
example : tests check_9cd7689d1c35_24 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第三十条（节选）　在城市建成区内，火车、城市轨道交通机车除安全需要外，不得鸣笛。
单项禁止记录核对
-/
def check_b581e6e7ef0b_30 : Rule :=
  ⟨"在城市建成区内，火车、城市轨道交通机车除安全需要外，", ["不得鸣笛"]⟩
theorem rule_b581e6e7ef0b_30 (e : Evidence) :
    (review check_b581e6e7ef0b_30 e = .noneOccurred ↔
      check_b581e6e7ef0b_30.prohibitions ≠ [] ∧ e.scope check_b581e6e7ef0b_30.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b581e6e7ef0b_30.prohibitions, e.occurred s = .no) ∧
    (review check_b581e6e7ef0b_30 e = .prohibitedSeen ↔
      check_b581e6e7ef0b_30.prohibitions ≠ [] ∧ e.scope check_b581e6e7ef0b_30.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b581e6e7ef0b_30.prohibitions, e.occurred s = .yes) :=
  outcomes check_b581e6e7ef0b_30 e
example : tests check_b581e6e7ef0b_30 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第三十四条（节选）　大气环境质量达不到规定要求的区域，不得实施总量调剂。
单项禁止记录核对
-/
def check_af8aece8f9ad_34 : Rule :=
  ⟨"大气环境质量达不到规定要求的区域，", ["不得实施总量调剂"]⟩
theorem rule_af8aece8f9ad_34 (e : Evidence) :
    (review check_af8aece8f9ad_34 e = .noneOccurred ↔
      check_af8aece8f9ad_34.prohibitions ≠ [] ∧ e.scope check_af8aece8f9ad_34.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_af8aece8f9ad_34.prohibitions, e.occurred s = .no) ∧
    (review check_af8aece8f9ad_34 e = .prohibitedSeen ↔
      check_af8aece8f9ad_34.prohibitions ≠ [] ∧ e.scope check_af8aece8f9ad_34.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_af8aece8f9ad_34.prohibitions, e.occurred s = .yes) :=
  outcomes check_af8aece8f9ad_34 e
example : tests check_af8aece8f9ad_34 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文节选
第十七条（节选）　居民会议或者居民代表会议依法形成的决定、决议不得随意更改。
单项禁止记录核对
-/
def check_39e9a4982da2_17 : Rule :=
  ⟨"居民会议或者居民代表会议依法形成的决定、决议", ["不得随意更改"]⟩
theorem rule_39e9a4982da2_17 (e : Evidence) :
    (review check_39e9a4982da2_17 e = .noneOccurred ↔
      check_39e9a4982da2_17.prohibitions ≠ [] ∧ e.scope check_39e9a4982da2_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_39e9a4982da2_17.prohibitions, e.occurred s = .no) ∧
    (review check_39e9a4982da2_17 e = .prohibitedSeen ↔
      check_39e9a4982da2_17.prohibitions ≠ [] ∧ e.scope check_39e9a4982da2_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_39e9a4982da2_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_39e9a4982da2_17 e
example : tests check_39e9a4982da2_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第二条（节选）　本省采取必要措施，促进男女平等，消除对妇女一切形式的歧视，禁止排斥、限制妇女依法享有和行使各项权益。
单项禁止记录核对
-/
def check_8c87335f528a_2 : Rule :=
  ⟨"本省采取必要措施，促进男女平等，消除对妇女一切形式的歧视，", ["禁止排斥、限制妇女依法享有和行使各项权益"]⟩
theorem rule_8c87335f528a_2 (e : Evidence) :
    (review check_8c87335f528a_2 e = .noneOccurred ↔
      check_8c87335f528a_2.prohibitions ≠ [] ∧ e.scope check_8c87335f528a_2.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8c87335f528a_2.prohibitions, e.occurred s = .no) ∧
    (review check_8c87335f528a_2 e = .prohibitedSeen ↔
      check_8c87335f528a_2.prohibitions ≠ [] ∧ e.scope check_8c87335f528a_2.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8c87335f528a_2.prohibitions, e.occurred s = .yes) :=
  outcomes check_8c87335f528a_2 e
example : tests check_8c87335f528a_2 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第二十二条（节选）　任何组织或者个人不得非法限制、干涉，不得非法扣压、开拆、隐匿、毁弃、盗窃归侨、侨眷的邮件。
并列禁止记录核对
-/
def check_a0ab15c35129_22 : Rule :=
  ⟨"任何组织或者个人", ["不得非法限制、干涉", "不得非法扣压、开拆、隐匿、毁弃、盗窃归侨、侨眷的邮件"]⟩
theorem rule_a0ab15c35129_22 (e : Evidence) :
    (review check_a0ab15c35129_22 e = .noneOccurred ↔
      check_a0ab15c35129_22.prohibitions ≠ [] ∧ e.scope check_a0ab15c35129_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a0ab15c35129_22.prohibitions, e.occurred s = .no) ∧
    (review check_a0ab15c35129_22 e = .prohibitedSeen ↔
      check_a0ab15c35129_22.prohibitions ≠ [] ∧ e.scope check_a0ab15c35129_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a0ab15c35129_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_a0ab15c35129_22 e
example : tests check_a0ab15c35129_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第二十五条（节选）　投标人委托他人编制投标文件的，被委托人不得向他人泄露投标人的商业秘密，不得为参加同一个项目投标的其他投标人编制投标文件，不得参加同一个项目的投标。
并列禁止记录核对
-/
def check_f3c80488bb5b_25 : Rule :=
  ⟨"投标人委托他人编制投标文件的，被委托人", ["不得向他人泄露投标人的商业秘密", "不得为参加同一个项目投标的其他投标人编制投标文件", "不得参加同一个项目的投标"]⟩
theorem rule_f3c80488bb5b_25 (e : Evidence) :
    (review check_f3c80488bb5b_25 e = .noneOccurred ↔
      check_f3c80488bb5b_25.prohibitions ≠ [] ∧ e.scope check_f3c80488bb5b_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f3c80488bb5b_25.prohibitions, e.occurred s = .no) ∧
    (review check_f3c80488bb5b_25 e = .prohibitedSeen ↔
      check_f3c80488bb5b_25.prohibitions ≠ [] ∧ e.scope check_f3c80488bb5b_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f3c80488bb5b_25.prohibitions, e.occurred s = .yes) :=
  outcomes check_f3c80488bb5b_25 e
example : tests check_f3c80488bb5b_25 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《贵州省新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe488fdd470d
原文节选
第十七条（节选）　新型墙体材料认定证书不得伪造、涂改、转让、出租、出借。
单项禁止记录核对
-/
def check_4a6f1fae5f98_17 : Rule :=
  ⟨"新型墙体材料认定证书", ["不得伪造、涂改、转让、出租、出借"]⟩
theorem rule_4a6f1fae5f98_17 (e : Evidence) :
    (review check_4a6f1fae5f98_17 e = .noneOccurred ↔
      check_4a6f1fae5f98_17.prohibitions ≠ [] ∧ e.scope check_4a6f1fae5f98_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4a6f1fae5f98_17.prohibitions, e.occurred s = .no) ∧
    (review check_4a6f1fae5f98_17 e = .prohibitedSeen ↔
      check_4a6f1fae5f98_17.prohibitions ≠ [] ∧ e.scope check_4a6f1fae5f98_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4a6f1fae5f98_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_4a6f1fae5f98_17 e
example : tests check_4a6f1fae5f98_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第三十六条（节选）　学校、幼儿园周边二百米内不得设置营业性娱乐场所、酒吧、互联网上网服务营业场所、营业性电子游戏厅等不适宜未成年人活动的场所。
单项禁止记录核对
-/
def check_89d8fa268aac_36 : Rule :=
  ⟨"学校、幼儿园周边二百米内", ["不得设置营业性娱乐场所、酒吧、互联网上网服务营业场所、营业性电子游戏厅等不适宜未成年人活动的场所"]⟩
theorem rule_89d8fa268aac_36 (e : Evidence) :
    (review check_89d8fa268aac_36 e = .noneOccurred ↔
      check_89d8fa268aac_36.prohibitions ≠ [] ∧ e.scope check_89d8fa268aac_36.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_89d8fa268aac_36.prohibitions, e.occurred s = .no) ∧
    (review check_89d8fa268aac_36 e = .prohibitedSeen ↔
      check_89d8fa268aac_36.prohibitions ≠ [] ∧ e.scope check_89d8fa268aac_36.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_89d8fa268aac_36.prohibitions, e.occurred s = .yes) :=
  outcomes check_89d8fa268aac_36 e
example : tests check_89d8fa268aac_36 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第二十二条（节选）　重点景区和景点周围，除必要的保护和辅助设施外，不得修建其他工程设施。
单项禁止记录核对
-/
def check_3449659e2555_22 : Rule :=
  ⟨"重点景区和景点周围，除必要的保护和辅助设施外，", ["不得修建其他工程设施"]⟩
theorem rule_3449659e2555_22 (e : Evidence) :
    (review check_3449659e2555_22 e = .noneOccurred ↔
      check_3449659e2555_22.prohibitions ≠ [] ∧ e.scope check_3449659e2555_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3449659e2555_22.prohibitions, e.occurred s = .no) ∧
    (review check_3449659e2555_22 e = .prohibitedSeen ↔
      check_3449659e2555_22.prohibitions ≠ [] ∧ e.scope check_3449659e2555_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3449659e2555_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_3449659e2555_22 e
example : tests check_3449659e2555_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第五十一条（节选）　民营经济组织及其经营者的人身权利、财产权利以及经营自主权等合法权益受法律保护，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_8717252db81a_51 : Rule :=
  ⟨"民营经济组织及其经营者的人身权利、财产权利以及经营自主权等合法权益受法律保护，任何单位和个人", ["不得侵犯"]⟩
theorem rule_8717252db81a_51 (e : Evidence) :
    (review check_8717252db81a_51 e = .noneOccurred ↔
      check_8717252db81a_51.prohibitions ≠ [] ∧ e.scope check_8717252db81a_51.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8717252db81a_51.prohibitions, e.occurred s = .no) ∧
    (review check_8717252db81a_51 e = .prohibitedSeen ↔
      check_8717252db81a_51.prohibitions ≠ [] ∧ e.scope check_8717252db81a_51.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8717252db81a_51.prohibitions, e.occurred s = .yes) :=
  outcomes check_8717252db81a_51 e
example : tests check_8717252db81a_51 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第三十七条（节选）　向信用主体提供相关服务的机构，不得将该服务与信用信息采集相捆绑，强迫或者变相强迫信用主体接受。
单项禁止记录核对
-/
def check_12718b360098_37 : Rule :=
  ⟨"向信用主体提供相关服务的机构，", ["不得将该服务与信用信息采集相捆绑，强迫或者变相强迫信用主体接受"]⟩
theorem rule_12718b360098_37 (e : Evidence) :
    (review check_12718b360098_37 e = .noneOccurred ↔
      check_12718b360098_37.prohibitions ≠ [] ∧ e.scope check_12718b360098_37.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_12718b360098_37.prohibitions, e.occurred s = .no) ∧
    (review check_12718b360098_37 e = .prohibitedSeen ↔
      check_12718b360098_37.prohibitions ≠ [] ∧ e.scope check_12718b360098_37.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_12718b360098_37.prohibitions, e.occurred s = .yes) :=
  outcomes check_12718b360098_37 e
example : tests check_12718b360098_37 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《贵州省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce352d0e2d
原文节选
第十八条（节选）　红十字会的财产和其他合法权益受法律保护，任何组织和个人不得侵犯。
单项禁止记录核对
-/
def check_3f23b75b7416_18 : Rule :=
  ⟨"红十字会的财产和其他合法权益受法律保护，任何组织和个人", ["不得侵犯"]⟩
theorem rule_3f23b75b7416_18 (e : Evidence) :
    (review check_3f23b75b7416_18 e = .noneOccurred ↔
      check_3f23b75b7416_18.prohibitions ≠ [] ∧ e.scope check_3f23b75b7416_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3f23b75b7416_18.prohibitions, e.occurred s = .no) ∧
    (review check_3f23b75b7416_18 e = .prohibitedSeen ↔
      check_3f23b75b7416_18.prohibitions ≠ [] ∧ e.scope check_3f23b75b7416_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3f23b75b7416_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_3f23b75b7416_18 e
example : tests check_3f23b75b7416_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第十七条（节选）　各级人民政府、政府统计机构和有关部门以及各单位的负责人和有关责任人员，不得指令、授意、引导统计调查对象填报虚假统计资料，不得冒名填报。
并列禁止记录核对
-/
def check_5cb2b48239ab_17 : Rule :=
  ⟨"各级人民政府、政府统计机构和有关部门以及各单位的负责人和有关责任人员，", ["不得指令、授意、引导统计调查对象填报虚假统计资料", "不得冒名填报"]⟩
theorem rule_5cb2b48239ab_17 (e : Evidence) :
    (review check_5cb2b48239ab_17 e = .noneOccurred ↔
      check_5cb2b48239ab_17.prohibitions ≠ [] ∧ e.scope check_5cb2b48239ab_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5cb2b48239ab_17.prohibitions, e.occurred s = .no) ∧
    (review check_5cb2b48239ab_17 e = .prohibitedSeen ↔
      check_5cb2b48239ab_17.prohibitions ≠ [] ∧ e.scope check_5cb2b48239ab_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5cb2b48239ab_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_5cb2b48239ab_17 e
example : tests check_5cb2b48239ab_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第四十三条（节选）　赤水河流域沿岸码头禁止堆放、储存、转运煤炭。
单项禁止记录核对
-/
def check_346715be7abf_43 : Rule :=
  ⟨"赤水河流域沿岸码头", ["禁止堆放、储存、转运煤炭"]⟩
theorem rule_346715be7abf_43 (e : Evidence) :
    (review check_346715be7abf_43 e = .noneOccurred ↔
      check_346715be7abf_43.prohibitions ≠ [] ∧ e.scope check_346715be7abf_43.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_346715be7abf_43.prohibitions, e.occurred s = .no) ∧
    (review check_346715be7abf_43 e = .prohibitedSeen ↔
      check_346715be7abf_43.prohibitions ≠ [] ∧ e.scope check_346715be7abf_43.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_346715be7abf_43.prohibitions, e.occurred s = .yes) :=
  outcomes check_346715be7abf_43 e
example : tests check_346715be7abf_43 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第三十六条（节选）　摄影服务摊点不得在景物周围圈占拍摄位置，不得向自行拍摄的游客收取费用。
并列禁止记录核对
-/
def check_5398ec2875e1_36 : Rule :=
  ⟨"摄影服务摊点", ["不得在景物周围圈占拍摄位置", "不得向自行拍摄的游客收取费用"]⟩
theorem rule_5398ec2875e1_36 (e : Evidence) :
    (review check_5398ec2875e1_36 e = .noneOccurred ↔
      check_5398ec2875e1_36.prohibitions ≠ [] ∧ e.scope check_5398ec2875e1_36.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5398ec2875e1_36.prohibitions, e.occurred s = .no) ∧
    (review check_5398ec2875e1_36 e = .prohibitedSeen ↔
      check_5398ec2875e1_36.prohibitions ≠ [] ∧ e.scope check_5398ec2875e1_36.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5398ec2875e1_36.prohibitions, e.occurred s = .yes) :=
  outcomes check_5398ec2875e1_36 e
example : tests check_5398ec2875e1_36 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第四十八条（节选）　食品摊贩不得销售食品添加剂。
单项禁止记录核对
-/
def check_fe71c29d6ed8_48 : Rule :=
  ⟨"食品摊贩", ["不得销售食品添加剂"]⟩
theorem rule_fe71c29d6ed8_48 (e : Evidence) :
    (review check_fe71c29d6ed8_48 e = .noneOccurred ↔
      check_fe71c29d6ed8_48.prohibitions ≠ [] ∧ e.scope check_fe71c29d6ed8_48.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fe71c29d6ed8_48.prohibitions, e.occurred s = .no) ∧
    (review check_fe71c29d6ed8_48 e = .prohibitedSeen ↔
      check_fe71c29d6ed8_48.prohibitions ≠ [] ∧ e.scope check_fe71c29d6ed8_48.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fe71c29d6ed8_48.prohibitions, e.occurred s = .yes) :=
  outcomes check_fe71c29d6ed8_48 e
example : tests check_fe71c29d6ed8_48 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
