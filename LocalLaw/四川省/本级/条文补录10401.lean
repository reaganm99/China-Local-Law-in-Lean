import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第六条（节选）　自贸试验区应当建立以创新为导向的考核评价机制。
工作措施与目标分列核对
-/
def check_ad3144615eaa_6 : Rule :=
  ⟨"自贸试验区应当", ["建立"], "以创新为导向的考核评价机制"⟩
theorem rule_ad3144615eaa_6 (e : Evidence) (f : String → Fact) :
    ((review check_ad3144615eaa_6 e).1 = .recorded ↔
      check_ad3144615eaa_6.verbs ≠ [] ∧ e.scope check_ad3144615eaa_6.context = .yes ∧
      e.sameSubject check_ad3144615eaa_6.subject = .yes ∧
      ∀ v ∈ check_ad3144615eaa_6.verbs, e.measure v check_ad3144615eaa_6.subject = .yes) ∧
    review check_ad3144615eaa_6 {e with outcome := f} = ((review check_ad3144615eaa_6 e).1, f check_ad3144615eaa_6.subject) :=
  ⟨recorded_iff check_ad3144615eaa_6 e, outcome_independent check_ad3144615eaa_6 e f⟩
example : tests check_ad3144615eaa_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第十三条（节选）　自贸试验区推进办税便利化改革，建立便捷的税务服务体系，推进生产型企业出口退税服务前置等新模式，落实境外所得税扣减、启运港退税制度。
工作措施与目标分列核对
-/
def check_ad3144615eaa_13 : Rule :=
  ⟨"自贸试验区", ["推进"], "办税便利化改革，建立便捷的税务服务体系，推进生产型企业出口退税服务前置等新模式，落实境外所得税扣减、启运港退税制度"⟩
theorem rule_ad3144615eaa_13 (e : Evidence) (f : String → Fact) :
    ((review check_ad3144615eaa_13 e).1 = .recorded ↔
      check_ad3144615eaa_13.verbs ≠ [] ∧ e.scope check_ad3144615eaa_13.context = .yes ∧
      e.sameSubject check_ad3144615eaa_13.subject = .yes ∧
      ∀ v ∈ check_ad3144615eaa_13.verbs, e.measure v check_ad3144615eaa_13.subject = .yes) ∧
    review check_ad3144615eaa_13 {e with outcome := f} = ((review check_ad3144615eaa_13 e).1, f check_ad3144615eaa_13.subject) :=
  ⟨recorded_iff check_ad3144615eaa_13 e, outcome_independent check_ad3144615eaa_13 e f⟩
example : tests check_ad3144615eaa_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第十九条（节选）　自贸试验区建立行政咨询体系，健全工作咨询机制，成立专业咨询委员会，为自贸试验区建设发展提供智力支持和决策参考。
工作措施与目标分列核对
-/
def check_ad3144615eaa_19 : Rule :=
  ⟨"自贸试验区", ["建立"], "行政咨询体系，健全工作咨询机制，成立专业咨询委员会，为自贸试验区建设发展提供智力支持和决策参考"⟩
theorem rule_ad3144615eaa_19 (e : Evidence) (f : String → Fact) :
    ((review check_ad3144615eaa_19 e).1 = .recorded ↔
      check_ad3144615eaa_19.verbs ≠ [] ∧ e.scope check_ad3144615eaa_19.context = .yes ∧
      e.sameSubject check_ad3144615eaa_19.subject = .yes ∧
      ∀ v ∈ check_ad3144615eaa_19.verbs, e.measure v check_ad3144615eaa_19.subject = .yes) ∧
    review check_ad3144615eaa_19 {e with outcome := f} = ((review check_ad3144615eaa_19 e).1, f check_ad3144615eaa_19.subject) :=
  ⟨recorded_iff check_ad3144615eaa_19 e, outcome_independent check_ad3144615eaa_19 e f⟩
example : tests check_ad3144615eaa_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第二十五条（节选）　自贸试验区采取共享开放合作模式，建设国别产业合作园区，加强国际科技合作，促进协同创新、自主创新和产业升级。
工作措施与目标分列核对
-/
def check_ad3144615eaa_25 : Rule :=
  ⟨"自贸试验区", ["采取"], "共享开放合作模式，建设国别产业合作园区，加强国际科技合作，促进协同创新、自主创新和产业升级"⟩
theorem rule_ad3144615eaa_25 (e : Evidence) (f : String → Fact) :
    ((review check_ad3144615eaa_25 e).1 = .recorded ↔
      check_ad3144615eaa_25.verbs ≠ [] ∧ e.scope check_ad3144615eaa_25.context = .yes ∧
      e.sameSubject check_ad3144615eaa_25.subject = .yes ∧
      ∀ v ∈ check_ad3144615eaa_25.verbs, e.measure v check_ad3144615eaa_25.subject = .yes) ∧
    review check_ad3144615eaa_25 {e with outcome := f} = ((review check_ad3144615eaa_25 e).1, f check_ad3144615eaa_25.subject) :=
  ⟨recorded_iff check_ad3144615eaa_25 e, outcome_independent check_ad3144615eaa_25 e f⟩
example : tests check_ad3144615eaa_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第五十条（节选）　自贸试验区实施内陆与沿海沿边沿江协同开放战略，依托成都国际航空枢纽和铁路港、川南临港口岸，加强与丝绸之路经济带和二十一世纪海上丝绸之路沿线国家、长江经济带等协同开放。
工作措施与目标分列核对
-/
def check_ad3144615eaa_50 : Rule :=
  ⟨"自贸试验区", ["实施"], "内陆与沿海沿边沿江协同开放战略，依托成都国际航空枢纽和铁路港、川南临港口岸，加强与丝绸之路经济带和二十一世纪海上丝绸之路沿线国家、长江经济带等协同开放"⟩
theorem rule_ad3144615eaa_50 (e : Evidence) (f : String → Fact) :
    ((review check_ad3144615eaa_50 e).1 = .recorded ↔
      check_ad3144615eaa_50.verbs ≠ [] ∧ e.scope check_ad3144615eaa_50.context = .yes ∧
      e.sameSubject check_ad3144615eaa_50.subject = .yes ∧
      ∀ v ∈ check_ad3144615eaa_50.verbs, e.measure v check_ad3144615eaa_50.subject = .yes) ∧
    review check_ad3144615eaa_50 {e with outcome := f} = ((review check_ad3144615eaa_50 e).1, f check_ad3144615eaa_50.subject) :=
  ⟨recorded_iff check_ad3144615eaa_50 e, outcome_independent check_ad3144615eaa_50 e f⟩
example : tests check_ad3144615eaa_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第五十七条（节选）　自贸试验区推进铁路、公路、水运、航空网络和内陆地区国际多式联运示范平台建设，构建现代化综合交通运输体系。
工作措施与目标分列核对
-/
def check_ad3144615eaa_57 : Rule :=
  ⟨"自贸试验区", ["推进"], "铁路、公路、水运、航空网络和内陆地区国际多式联运示范平台建设，构建现代化综合交通运输体系"⟩
theorem rule_ad3144615eaa_57 (e : Evidence) (f : String → Fact) :
    ((review check_ad3144615eaa_57 e).1 = .recorded ↔
      check_ad3144615eaa_57.verbs ≠ [] ∧ e.scope check_ad3144615eaa_57.context = .yes ∧
      e.sameSubject check_ad3144615eaa_57.subject = .yes ∧
      ∀ v ∈ check_ad3144615eaa_57.verbs, e.measure v check_ad3144615eaa_57.subject = .yes) ∧
    review check_ad3144615eaa_57 {e with outcome := f} = ((review check_ad3144615eaa_57 e).1, f check_ad3144615eaa_57.subject) :=
  ⟨recorded_iff check_ad3144615eaa_57 e, outcome_independent check_ad3144615eaa_57 e f⟩
example : tests check_ad3144615eaa_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第二十七条（节选）　鼓励省市国有企业发起设立的法人金融机构、股权投资基金优先落户天府新区，支持符合条件的市场主体发行银行间市场债务融资工具、企业债券、公司债券和在境外发行债券，加快构建与内陆金融开放服务体系相匹配的全牌照金融产业生态，助力成渝共建西部金融中心。
工作措施与目标分列核对
-/
def check_58ca21d3338a_27 : Rule :=
  ⟨"", ["鼓励"], "省市国有企业发起设立的法人金融机构、股权投资基金优先落户天府新区，支持符合条件的市场主体发行银行间市场债务融资工具、企业债券、公司债券和在境外发行债券，加快构建与内陆金融开放服务体系相匹配的全牌照金融产业生态，助力成渝共建西部金融中心"⟩
theorem rule_58ca21d3338a_27 (e : Evidence) (f : String → Fact) :
    ((review check_58ca21d3338a_27 e).1 = .recorded ↔
      check_58ca21d3338a_27.verbs ≠ [] ∧ e.scope check_58ca21d3338a_27.context = .yes ∧
      e.sameSubject check_58ca21d3338a_27.subject = .yes ∧
      ∀ v ∈ check_58ca21d3338a_27.verbs, e.measure v check_58ca21d3338a_27.subject = .yes) ∧
    review check_58ca21d3338a_27 {e with outcome := f} = ((review check_58ca21d3338a_27 e).1, f check_58ca21d3338a_27.subject) :=
  ⟨recorded_iff check_58ca21d3338a_27 e, outcome_independent check_58ca21d3338a_27 e f⟩
example : tests check_58ca21d3338a_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第十四条（节选）　县级以上地方各级人民政府建立和实施涉企行政事业性收费目录清单制度，落实国家和省对中小企业行政事业性收费减免等优惠政策。
两项措施逐项核对
-/
def check_34ba5e16deec_14 : Rule :=
  ⟨"县级以上地方各级人民政府", ["建立", "实施"], "涉企行政事业性收费目录清单制度，落实国家和省对中小企业行政事业性收费减免等优惠政策"⟩
theorem rule_34ba5e16deec_14 (e : Evidence) (f : String → Fact) :
    ((review check_34ba5e16deec_14 e).1 = .recorded ↔
      check_34ba5e16deec_14.verbs ≠ [] ∧ e.scope check_34ba5e16deec_14.context = .yes ∧
      e.sameSubject check_34ba5e16deec_14.subject = .yes ∧
      ∀ v ∈ check_34ba5e16deec_14.verbs, e.measure v check_34ba5e16deec_14.subject = .yes) ∧
    review check_34ba5e16deec_14 {e with outcome := f} = ((review check_34ba5e16deec_14 e).1, f check_34ba5e16deec_14.subject) :=
  ⟨recorded_iff check_34ba5e16deec_14 e, outcome_independent check_34ba5e16deec_14 e f⟩
example : tests check_34ba5e16deec_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第四十二条（节选）　县级以上地方各级人民政府推动跨区域协作机制建设，支持中小企业参与成渝地区双城经济圈建设、长江经济带建设等重大区域发展战略，探索中小企业协同创新、认证认可及标准计量互认、公共服务共建共享等区域性中小企业协同发展模式。
工作措施与目标分列核对
-/
def check_34ba5e16deec_42 : Rule :=
  ⟨"县级以上地方各级人民政府", ["推动"], "跨区域协作机制建设，支持中小企业参与成渝地区双城经济圈建设、长江经济带建设等重大区域发展战略，探索中小企业协同创新、认证认可及标准计量互认、公共服务共建共享等区域性中小企业协同发展模式"⟩
theorem rule_34ba5e16deec_42 (e : Evidence) (f : String → Fact) :
    ((review check_34ba5e16deec_42 e).1 = .recorded ↔
      check_34ba5e16deec_42.verbs ≠ [] ∧ e.scope check_34ba5e16deec_42.context = .yes ∧
      e.sameSubject check_34ba5e16deec_42.subject = .yes ∧
      ∀ v ∈ check_34ba5e16deec_42.verbs, e.measure v check_34ba5e16deec_42.subject = .yes) ∧
    review check_34ba5e16deec_42 {e with outcome := f} = ((review check_34ba5e16deec_42 e).1, f check_34ba5e16deec_42.subject) :=
  ⟨recorded_iff check_34ba5e16deec_42 e, outcome_independent check_34ba5e16deec_42 e f⟩
example : tests check_34ba5e16deec_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第四十六条（节选）　学校逐步实行小班化教学。
工作措施与目标分列核对
-/
def check_605d6b3b40ef_46 : Rule :=
  ⟨"学校逐步", ["实行"], "小班化教学"⟩
theorem rule_605d6b3b40ef_46 (e : Evidence) (f : String → Fact) :
    ((review check_605d6b3b40ef_46 e).1 = .recorded ↔
      check_605d6b3b40ef_46.verbs ≠ [] ∧ e.scope check_605d6b3b40ef_46.context = .yes ∧
      e.sameSubject check_605d6b3b40ef_46.subject = .yes ∧
      ∀ v ∈ check_605d6b3b40ef_46.verbs, e.measure v check_605d6b3b40ef_46.subject = .yes) ∧
    review check_605d6b3b40ef_46 {e with outcome := f} = ((review check_605d6b3b40ef_46 e).1, f check_605d6b3b40ef_46.subject) :=
  ⟨recorded_iff check_605d6b3b40ef_46 e, outcome_independent check_605d6b3b40ef_46 e f⟩
example : tests check_605d6b3b40ef_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第二十一条（节选）　县级以上的地方各级人民代表大会常务委员会组织本级人民代表大会代表开展闭会期间的活动。
工作措施与目标分列核对
-/
def check_2b47bed82cb9_21 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会", ["组织"], "本级人民代表大会代表开展闭会期间的活动"⟩
theorem rule_2b47bed82cb9_21 (e : Evidence) (f : String → Fact) :
    ((review check_2b47bed82cb9_21 e).1 = .recorded ↔
      check_2b47bed82cb9_21.verbs ≠ [] ∧ e.scope check_2b47bed82cb9_21.context = .yes ∧
      e.sameSubject check_2b47bed82cb9_21.subject = .yes ∧
      ∀ v ∈ check_2b47bed82cb9_21.verbs, e.measure v check_2b47bed82cb9_21.subject = .yes) ∧
    review check_2b47bed82cb9_21 {e with outcome := f} = ((review check_2b47bed82cb9_21 e).1, f check_2b47bed82cb9_21.subject) :=
  ⟨recorded_iff check_2b47bed82cb9_21 e, outcome_independent check_2b47bed82cb9_21 e f⟩
example : tests check_2b47bed82cb9_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第十五条（节选）　地方各级国家农业技术推广机构向农业劳动者和农业生产经营组织推广农业技术，实行无偿服务。
工作措施与目标分列核对
-/
def check_ad07597c7608_15 : Rule :=
  ⟨"地方各级国家农业技术推广机构向农业劳动者和农业生产经营组织", ["推广"], "农业技术，实行无偿服务"⟩
theorem rule_ad07597c7608_15 (e : Evidence) (f : String → Fact) :
    ((review check_ad07597c7608_15 e).1 = .recorded ↔
      check_ad07597c7608_15.verbs ≠ [] ∧ e.scope check_ad07597c7608_15.context = .yes ∧
      e.sameSubject check_ad07597c7608_15.subject = .yes ∧
      ∀ v ∈ check_ad07597c7608_15.verbs, e.measure v check_ad07597c7608_15.subject = .yes) ∧
    review check_ad07597c7608_15 {e with outcome := f} = ((review check_ad07597c7608_15 e).1, f check_ad07597c7608_15.subject) :=
  ⟨recorded_iff check_ad07597c7608_15 e, outcome_independent check_ad07597c7608_15 e f⟩
example : tests check_ad07597c7608_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第三十四条（节选）　县以上地方人民政府建立教师奖励基金。
工作措施与目标分列核对
-/
def check_76e25cb8a3bc_34 : Rule :=
  ⟨"县以上地方人民政府", ["建立"], "教师奖励基金"⟩
theorem rule_76e25cb8a3bc_34 (e : Evidence) (f : String → Fact) :
    ((review check_76e25cb8a3bc_34 e).1 = .recorded ↔
      check_76e25cb8a3bc_34.verbs ≠ [] ∧ e.scope check_76e25cb8a3bc_34.context = .yes ∧
      e.sameSubject check_76e25cb8a3bc_34.subject = .yes ∧
      ∀ v ∈ check_76e25cb8a3bc_34.verbs, e.measure v check_76e25cb8a3bc_34.subject = .yes) ∧
    review check_76e25cb8a3bc_34 {e with outcome := f} = ((review check_76e25cb8a3bc_34 e).1, f check_76e25cb8a3bc_34.subject) :=
  ⟨recorded_iff check_76e25cb8a3bc_34 e, outcome_independent check_76e25cb8a3bc_34 e f⟩
example : tests check_76e25cb8a3bc_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第五条（节选）　各级工会组织应对矿山安全工作实行群众监督。
工作措施与目标分列核对
-/
def check_c96271d04ce1_5 : Rule :=
  ⟨"各级工会", ["组织"], "应对矿山安全工作实行群众监督"⟩
theorem rule_c96271d04ce1_5 (e : Evidence) (f : String → Fact) :
    ((review check_c96271d04ce1_5 e).1 = .recorded ↔
      check_c96271d04ce1_5.verbs ≠ [] ∧ e.scope check_c96271d04ce1_5.context = .yes ∧
      e.sameSubject check_c96271d04ce1_5.subject = .yes ∧
      ∀ v ∈ check_c96271d04ce1_5.verbs, e.measure v check_c96271d04ce1_5.subject = .yes) ∧
    review check_c96271d04ce1_5 {e with outcome := f} = ((review check_c96271d04ce1_5 e).1, f check_c96271d04ce1_5.subject) :=
  ⟨recorded_iff check_c96271d04ce1_5 e, outcome_independent check_c96271d04ce1_5 e f⟩
example : tests check_c96271d04ce1_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第十九条（节选）　鼓励金融机构为专利技术产业化项目提供信贷支持与金融服务，特别是鼓励以专利权质押方式提供信贷支持。
工作措施与目标分列核对
-/
def check_f1f6318e690d_19 : Rule :=
  ⟨"", ["鼓励"], "金融机构为专利技术产业化项目提供信贷支持与金融服务，特别是鼓励以专利权质押方式提供信贷支持"⟩
theorem rule_f1f6318e690d_19 (e : Evidence) (f : String → Fact) :
    ((review check_f1f6318e690d_19 e).1 = .recorded ↔
      check_f1f6318e690d_19.verbs ≠ [] ∧ e.scope check_f1f6318e690d_19.context = .yes ∧
      e.sameSubject check_f1f6318e690d_19.subject = .yes ∧
      ∀ v ∈ check_f1f6318e690d_19.verbs, e.measure v check_f1f6318e690d_19.subject = .yes) ∧
    review check_f1f6318e690d_19 {e with outcome := f} = ((review check_f1f6318e690d_19 e).1, f check_f1f6318e690d_19.subject) :=
  ⟨recorded_iff check_f1f6318e690d_19 e, outcome_independent check_f1f6318e690d_19 e f⟩
example : tests check_f1f6318e690d_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第八十四条（节选）　省人民代表大会常务委员会加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_1760ab9b4aa8_84 : Rule :=
  ⟨"省人民代表大会常务委员会", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_1760ab9b4aa8_84 (e : Evidence) (f : String → Fact) :
    ((review check_1760ab9b4aa8_84 e).1 = .recorded ↔
      check_1760ab9b4aa8_84.verbs ≠ [] ∧ e.scope check_1760ab9b4aa8_84.context = .yes ∧
      e.sameSubject check_1760ab9b4aa8_84.subject = .yes ∧
      ∀ v ∈ check_1760ab9b4aa8_84.verbs, e.measure v check_1760ab9b4aa8_84.subject = .yes) ∧
    review check_1760ab9b4aa8_84 {e with outcome := f} = ((review check_1760ab9b4aa8_84 e).1, f check_1760ab9b4aa8_84.subject) :=
  ⟨recorded_iff check_1760ab9b4aa8_84 e, outcome_independent check_1760ab9b4aa8_84 e f⟩
example : tests check_1760ab9b4aa8_84 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第二十二条（节选）　省物价部门制定行政性、事业性收费管理目录并向社会公布。
工作措施与目标分列核对
-/
def check_b18bf3acba7a_22 : Rule :=
  ⟨"省物价部门", ["制定"], "行政性、事业性收费管理目录并向社会公布"⟩
theorem rule_b18bf3acba7a_22 (e : Evidence) (f : String → Fact) :
    ((review check_b18bf3acba7a_22 e).1 = .recorded ↔
      check_b18bf3acba7a_22.verbs ≠ [] ∧ e.scope check_b18bf3acba7a_22.context = .yes ∧
      e.sameSubject check_b18bf3acba7a_22.subject = .yes ∧
      ∀ v ∈ check_b18bf3acba7a_22.verbs, e.measure v check_b18bf3acba7a_22.subject = .yes) ∧
    review check_b18bf3acba7a_22 {e with outcome := f} = ((review check_b18bf3acba7a_22 e).1, f check_b18bf3acba7a_22.subject) :=
  ⟨recorded_iff check_b18bf3acba7a_22 e, outcome_independent check_b18bf3acba7a_22 e f⟩
example : tests check_b18bf3acba7a_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第四十条（节选）　鼓励、引导各类金融机构按照市场化原则对传统村落保护发展项目提供信贷支持。
两项措施逐项核对
-/
def check_2faf9ab3acd2_40 : Rule :=
  ⟨"", ["鼓励", "引导"], "各类金融机构按照市场化原则对传统村落保护发展项目提供信贷支持"⟩
theorem rule_2faf9ab3acd2_40 (e : Evidence) (f : String → Fact) :
    ((review check_2faf9ab3acd2_40 e).1 = .recorded ↔
      check_2faf9ab3acd2_40.verbs ≠ [] ∧ e.scope check_2faf9ab3acd2_40.context = .yes ∧
      e.sameSubject check_2faf9ab3acd2_40.subject = .yes ∧
      ∀ v ∈ check_2faf9ab3acd2_40.verbs, e.measure v check_2faf9ab3acd2_40.subject = .yes) ∧
    review check_2faf9ab3acd2_40 {e with outcome := f} = ((review check_2faf9ab3acd2_40 e).1, f check_2faf9ab3acd2_40.subject) :=
  ⟨recorded_iff check_2faf9ab3acd2_40 e, outcome_independent check_2faf9ab3acd2_40 e f⟩
example : tests check_2faf9ab3acd2_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第四十八条（节选）　本省推动智慧体育建设，运用互联网、大数据、云计算、人工智能等信息技术，推进赛事活动、场地设施等体育资源整合、数据共享，提供智慧便捷的体育服务。
工作措施与目标分列核对
-/
def check_f25451725166_48 : Rule :=
  ⟨"本省", ["推动"], "智慧体育建设，运用互联网、大数据、云计算、人工智能等信息技术，推进赛事活动、场地设施等体育资源整合、数据共享，提供智慧便捷的体育服务"⟩
theorem rule_f25451725166_48 (e : Evidence) (f : String → Fact) :
    ((review check_f25451725166_48 e).1 = .recorded ↔
      check_f25451725166_48.verbs ≠ [] ∧ e.scope check_f25451725166_48.context = .yes ∧
      e.sameSubject check_f25451725166_48.subject = .yes ∧
      ∀ v ∈ check_f25451725166_48.verbs, e.measure v check_f25451725166_48.subject = .yes) ∧
    review check_f25451725166_48 {e with outcome := f} = ((review check_f25451725166_48 e).1, f check_f25451725166_48.subject) :=
  ⟨recorded_iff check_f25451725166_48 e, outcome_independent check_f25451725166_48 e f⟩
example : tests check_f25451725166_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第十五条（节选）　鼓励开展适合老年人、妇女、少年儿童生理和心理特点的体育健身活动，关心、支持并创造条件保障残疾人参加体育健身活动。
工作措施与目标分列核对
-/
def check_b9927828a38e_15 : Rule :=
  ⟨"", ["鼓励"], "开展适合老年人、妇女、少年儿童生理和心理特点的体育健身活动，关心、支持并创造条件保障残疾人参加体育健身活动"⟩
theorem rule_b9927828a38e_15 (e : Evidence) (f : String → Fact) :
    ((review check_b9927828a38e_15 e).1 = .recorded ↔
      check_b9927828a38e_15.verbs ≠ [] ∧ e.scope check_b9927828a38e_15.context = .yes ∧
      e.sameSubject check_b9927828a38e_15.subject = .yes ∧
      ∀ v ∈ check_b9927828a38e_15.verbs, e.measure v check_b9927828a38e_15.subject = .yes) ∧
    review check_b9927828a38e_15 {e with outcome := f} = ((review check_b9927828a38e_15 e).1, f check_b9927828a38e_15.subject) :=
  ⟨recorded_iff check_b9927828a38e_15 e, outcome_independent check_b9927828a38e_15 e f⟩
example : tests check_b9927828a38e_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第二十九条（节选）　县级以上地方人民政府推动建立公共法律服务实体平台、热线平台、网络平台，整合律师、公证、司法鉴定、仲裁、人民调解等法律服务资源，建成覆盖全业务、全时空的公共法律服务网络体系。
工作措施与目标分列核对
-/
def check_711c07427cd1_29 : Rule :=
  ⟨"县级以上地方人民政府", ["推动"], "建立公共法律服务实体平台、热线平台、网络平台，整合律师、公证、司法鉴定、仲裁、人民调解等法律服务资源，建成覆盖全业务、全时空的公共法律服务网络体系"⟩
theorem rule_711c07427cd1_29 (e : Evidence) (f : String → Fact) :
    ((review check_711c07427cd1_29 e).1 = .recorded ↔
      check_711c07427cd1_29.verbs ≠ [] ∧ e.scope check_711c07427cd1_29.context = .yes ∧
      e.sameSubject check_711c07427cd1_29.subject = .yes ∧
      ∀ v ∈ check_711c07427cd1_29.verbs, e.measure v check_711c07427cd1_29.subject = .yes) ∧
    review check_711c07427cd1_29 {e with outcome := f} = ((review check_711c07427cd1_29 e).1, f check_711c07427cd1_29.subject) :=
  ⟨recorded_iff check_711c07427cd1_29 e, outcome_independent check_711c07427cd1_29 e f⟩
example : tests check_711c07427cd1_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第三十四条（节选）　省人民政府司法行政部门完善12348公共法律服务热线平台，与12345政务服务热线业务相衔接，提供全天候法律咨询服务。
工作措施与目标分列核对
-/
def check_711c07427cd1_34 : Rule :=
  ⟨"省人民政府司法行政部门", ["完善"], "12348公共法律服务热线平台，与12345政务服务热线业务相衔接，提供全天候法律咨询服务"⟩
theorem rule_711c07427cd1_34 (e : Evidence) (f : String → Fact) :
    ((review check_711c07427cd1_34 e).1 = .recorded ↔
      check_711c07427cd1_34.verbs ≠ [] ∧ e.scope check_711c07427cd1_34.context = .yes ∧
      e.sameSubject check_711c07427cd1_34.subject = .yes ∧
      ∀ v ∈ check_711c07427cd1_34.verbs, e.measure v check_711c07427cd1_34.subject = .yes) ∧
    review check_711c07427cd1_34 {e with outcome := f} = ((review check_711c07427cd1_34 e).1, f check_711c07427cd1_34.subject) :=
  ⟨recorded_iff check_711c07427cd1_34 e, outcome_independent check_711c07427cd1_34 e f⟩
example : tests check_711c07427cd1_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第六条（节选）　支持发展邻里互助、亲友相助、志愿服务等互助养老服务模式，鼓励将敬老孝老、互助养老等纳入居民公约、村规民约。
工作措施与目标分列核对
-/
def check_45cf83735c66_6 : Rule :=
  ⟨"", ["支持"], "发展邻里互助、亲友相助、志愿服务等互助养老服务模式，鼓励将敬老孝老、互助养老等纳入居民公约、村规民约"⟩
theorem rule_45cf83735c66_6 (e : Evidence) (f : String → Fact) :
    ((review check_45cf83735c66_6 e).1 = .recorded ↔
      check_45cf83735c66_6.verbs ≠ [] ∧ e.scope check_45cf83735c66_6.context = .yes ∧
      e.sameSubject check_45cf83735c66_6.subject = .yes ∧
      ∀ v ∈ check_45cf83735c66_6.verbs, e.measure v check_45cf83735c66_6.subject = .yes) ∧
    review check_45cf83735c66_6 {e with outcome := f} = ((review check_45cf83735c66_6 e).1, f check_45cf83735c66_6.subject) :=
  ⟨recorded_iff check_45cf83735c66_6 e, outcome_independent check_45cf83735c66_6 e f⟩
example : tests check_45cf83735c66_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第三十五条（节选）　支持政策性金融机构在其业务经营范围内采取多种形式为农民和农业机械作业服务组织购买先进适用的农业机械提供信贷服务。
工作措施与目标分列核对
-/
def check_bd4995be051a_35 : Rule :=
  ⟨"", ["支持"], "政策性金融机构在其业务经营范围内采取多种形式为农民和农业机械作业服务组织购买先进适用的农业机械提供信贷服务"⟩
theorem rule_bd4995be051a_35 (e : Evidence) (f : String → Fact) :
    ((review check_bd4995be051a_35 e).1 = .recorded ↔
      check_bd4995be051a_35.verbs ≠ [] ∧ e.scope check_bd4995be051a_35.context = .yes ∧
      e.sameSubject check_bd4995be051a_35.subject = .yes ∧
      ∀ v ∈ check_bd4995be051a_35.verbs, e.measure v check_bd4995be051a_35.subject = .yes) ∧
    review check_bd4995be051a_35 {e with outcome := f} = ((review check_bd4995be051a_35 e).1, f check_bd4995be051a_35.subject) :=
  ⟨recorded_iff check_bd4995be051a_35 e, outcome_independent check_bd4995be051a_35 e f⟩
example : tests check_bd4995be051a_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第二十七条（节选）　鼓励企业通过到贫困地区投资兴业、招工就业、捐资助贫、捐资助学、技能培训等多种形式，参与村企共建、结对帮扶等扶贫活动，引导企业在资金、项目、人才、技术等方面对贫困地区给予支持。
工作措施与目标分列核对
-/
def check_e3cbfb10407a_27 : Rule :=
  ⟨"", ["鼓励"], "企业通过到贫困地区投资兴业、招工就业、捐资助贫、捐资助学、技能培训等多种形式，参与村企共建、结对帮扶等扶贫活动，引导企业在资金、项目、人才、技术等方面对贫困地区给予支持"⟩
theorem rule_e3cbfb10407a_27 (e : Evidence) (f : String → Fact) :
    ((review check_e3cbfb10407a_27 e).1 = .recorded ↔
      check_e3cbfb10407a_27.verbs ≠ [] ∧ e.scope check_e3cbfb10407a_27.context = .yes ∧
      e.sameSubject check_e3cbfb10407a_27.subject = .yes ∧
      ∀ v ∈ check_e3cbfb10407a_27.verbs, e.measure v check_e3cbfb10407a_27.subject = .yes) ∧
    review check_e3cbfb10407a_27 {e with outcome := f} = ((review check_e3cbfb10407a_27 e).1, f check_e3cbfb10407a_27.subject) :=
  ⟨recorded_iff check_e3cbfb10407a_27 e, outcome_independent check_e3cbfb10407a_27 e f⟩
example : tests check_e3cbfb10407a_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第二十八条（节选）　鼓励和引导社会成员和海外人士捐资助贫，开展助教、助医等扶贫活动，倡导志愿服务，构建扶贫志愿者网络和服务体系。
两项措施逐项核对
-/
def check_e3cbfb10407a_28 : Rule :=
  ⟨"", ["鼓励", "引导"], "社会成员和海外人士捐资助贫，开展助教、助医等扶贫活动，倡导志愿服务，构建扶贫志愿者网络和服务体系"⟩
theorem rule_e3cbfb10407a_28 (e : Evidence) (f : String → Fact) :
    ((review check_e3cbfb10407a_28 e).1 = .recorded ↔
      check_e3cbfb10407a_28.verbs ≠ [] ∧ e.scope check_e3cbfb10407a_28.context = .yes ∧
      e.sameSubject check_e3cbfb10407a_28.subject = .yes ∧
      ∀ v ∈ check_e3cbfb10407a_28.verbs, e.measure v check_e3cbfb10407a_28.subject = .yes) ∧
    review check_e3cbfb10407a_28 {e with outcome := f} = ((review check_e3cbfb10407a_28 e).1, f check_e3cbfb10407a_28.subject) :=
  ⟨recorded_iff check_e3cbfb10407a_28 e, outcome_independent check_e3cbfb10407a_28 e f⟩
example : tests check_e3cbfb10407a_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第九条（节选）　鼓励和支持华侨在本省投资创业。
两项措施逐项核对
-/
def check_3b792411e3e0_9 : Rule :=
  ⟨"", ["鼓励", "支持"], "华侨在本省投资创业"⟩
theorem rule_3b792411e3e0_9 (e : Evidence) (f : String → Fact) :
    ((review check_3b792411e3e0_9 e).1 = .recorded ↔
      check_3b792411e3e0_9.verbs ≠ [] ∧ e.scope check_3b792411e3e0_9.context = .yes ∧
      e.sameSubject check_3b792411e3e0_9.subject = .yes ∧
      ∀ v ∈ check_3b792411e3e0_9.verbs, e.measure v check_3b792411e3e0_9.subject = .yes) ∧
    review check_3b792411e3e0_9 {e with outcome := f} = ((review check_3b792411e3e0_9 e).1, f check_3b792411e3e0_9.subject) :=
  ⟨recorded_iff check_3b792411e3e0_9 e, outcome_independent check_3b792411e3e0_9 e f⟩
example : tests check_3b792411e3e0_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《四川省古籍保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d
原文节选
第三十条（节选）　鼓励申报中国档案文献遗产名录、世界记忆亚太地区名录、世界记忆名录等，支持经典古籍翻译出版，提升古籍国际传播力和影响力。
工作措施与目标分列核对
-/
def check_6e8a1f28d88d_30 : Rule :=
  ⟨"", ["鼓励"], "申报中国档案文献遗产名录、世界记忆亚太地区名录、世界记忆名录等，支持经典古籍翻译出版，提升古籍国际传播力和影响力"⟩
theorem rule_6e8a1f28d88d_30 (e : Evidence) (f : String → Fact) :
    ((review check_6e8a1f28d88d_30 e).1 = .recorded ↔
      check_6e8a1f28d88d_30.verbs ≠ [] ∧ e.scope check_6e8a1f28d88d_30.context = .yes ∧
      e.sameSubject check_6e8a1f28d88d_30.subject = .yes ∧
      ∀ v ∈ check_6e8a1f28d88d_30.verbs, e.measure v check_6e8a1f28d88d_30.subject = .yes) ∧
    review check_6e8a1f28d88d_30 {e with outcome := f} = ((review check_6e8a1f28d88d_30 e).1, f check_6e8a1f28d88d_30.subject) :=
  ⟨recorded_iff check_6e8a1f28d88d_30 e, outcome_independent check_6e8a1f28d88d_30 e f⟩
example : tests check_6e8a1f28d88d_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第二条（节选）　本省各级人民代表大会常务委员会开展规范性文件备案审查工作，适用本条例。
工作措施与目标分列核对
-/
def check_7247cfc6f78e_2 : Rule :=
  ⟨"本省各级人民代表大会常务委员会", ["开展"], "规范性文件备案审查工作，适用本条例"⟩
theorem rule_7247cfc6f78e_2 (e : Evidence) (f : String → Fact) :
    ((review check_7247cfc6f78e_2 e).1 = .recorded ↔
      check_7247cfc6f78e_2.verbs ≠ [] ∧ e.scope check_7247cfc6f78e_2.context = .yes ∧
      e.sameSubject check_7247cfc6f78e_2.subject = .yes ∧
      ∀ v ∈ check_7247cfc6f78e_2.verbs, e.measure v check_7247cfc6f78e_2.subject = .yes) ∧
    review check_7247cfc6f78e_2 {e with outcome := f} = ((review check_7247cfc6f78e_2 e).1, f check_7247cfc6f78e_2.subject) :=
  ⟨recorded_iff check_7247cfc6f78e_2 e, outcome_independent check_7247cfc6f78e_2 e f⟩
example : tests check_7247cfc6f78e_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第三十二条（节选）　省人民政府制定并组织实施嘉陵江流域河湖水系连通修复方案。
两项措施逐项核对
-/
def check_2776517efd7d_32 : Rule :=
  ⟨"省人民政府", ["制定", "组织"], "实施嘉陵江流域河湖水系连通修复方案"⟩
theorem rule_2776517efd7d_32 (e : Evidence) (f : String → Fact) :
    ((review check_2776517efd7d_32 e).1 = .recorded ↔
      check_2776517efd7d_32.verbs ≠ [] ∧ e.scope check_2776517efd7d_32.context = .yes ∧
      e.sameSubject check_2776517efd7d_32.subject = .yes ∧
      ∀ v ∈ check_2776517efd7d_32.verbs, e.measure v check_2776517efd7d_32.subject = .yes) ∧
    review check_2776517efd7d_32 {e with outcome := f} = ((review check_2776517efd7d_32 e).1, f check_2776517efd7d_32.subject) :=
  ⟨recorded_iff check_2776517efd7d_32 e, outcome_independent check_2776517efd7d_32 e f⟩
example : tests check_2776517efd7d_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第二十六条（节选）　省人民政府建立全省统一的、综合性的四川省评标专家库，在省级各行政主管部门和各市、州、县（市、区）设立评标专家网络抽取终端。
工作措施与目标分列核对
-/
def check_14484e8f536d_26 : Rule :=
  ⟨"省人民政府", ["建立"], "全省统一的、综合性的四川省评标专家库，在省级各行政主管部门和各市、州、县（市、区）设立评标专家网络抽取终端"⟩
theorem rule_14484e8f536d_26 (e : Evidence) (f : String → Fact) :
    ((review check_14484e8f536d_26 e).1 = .recorded ↔
      check_14484e8f536d_26.verbs ≠ [] ∧ e.scope check_14484e8f536d_26.context = .yes ∧
      e.sameSubject check_14484e8f536d_26.subject = .yes ∧
      ∀ v ∈ check_14484e8f536d_26.verbs, e.measure v check_14484e8f536d_26.subject = .yes) ∧
    review check_14484e8f536d_26 {e with outcome := f} = ((review check_14484e8f536d_26 e).1, f check_14484e8f536d_26.subject) :=
  ⟨recorded_iff check_14484e8f536d_26 e, outcome_independent check_14484e8f536d_26 e f⟩
example : tests check_14484e8f536d_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第十四条（节选）　宗教团体依法开展对外友好交往。
工作措施与目标分列核对
-/
def check_41b71eea06fb_14 : Rule :=
  ⟨"宗教团体依法", ["开展"], "对外友好交往"⟩
theorem rule_41b71eea06fb_14 (e : Evidence) (f : String → Fact) :
    ((review check_41b71eea06fb_14 e).1 = .recorded ↔
      check_41b71eea06fb_14.verbs ≠ [] ∧ e.scope check_41b71eea06fb_14.context = .yes ∧
      e.sameSubject check_41b71eea06fb_14.subject = .yes ∧
      ∀ v ∈ check_41b71eea06fb_14.verbs, e.measure v check_41b71eea06fb_14.subject = .yes) ∧
    review check_41b71eea06fb_14 {e with outcome := f} = ((review check_41b71eea06fb_14 e).1, f check_41b71eea06fb_14.subject) :=
  ⟨recorded_iff check_41b71eea06fb_14 e, outcome_independent check_41b71eea06fb_14 e f⟩
example : tests check_41b71eea06fb_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文节选
第三条（节选）　本省实施就业优先发展战略，坚持劳动者自主就业、市场调节就业、政府促进就业和鼓励创业的方针，以创业带动就业，多渠道扩大就业。
工作措施与目标分列核对
-/
def check_d6911ad3f3a7_3 : Rule :=
  ⟨"本省", ["实施"], "就业优先发展战略，坚持劳动者自主就业、市场调节就业、政府促进就业和鼓励创业的方针，以创业带动就业，多渠道扩大就业"⟩
theorem rule_d6911ad3f3a7_3 (e : Evidence) (f : String → Fact) :
    ((review check_d6911ad3f3a7_3 e).1 = .recorded ↔
      check_d6911ad3f3a7_3.verbs ≠ [] ∧ e.scope check_d6911ad3f3a7_3.context = .yes ∧
      e.sameSubject check_d6911ad3f3a7_3.subject = .yes ∧
      ∀ v ∈ check_d6911ad3f3a7_3.verbs, e.measure v check_d6911ad3f3a7_3.subject = .yes) ∧
    review check_d6911ad3f3a7_3 {e with outcome := f} = ((review check_d6911ad3f3a7_3 e).1, f check_d6911ad3f3a7_3.subject) :=
  ⟨recorded_iff check_d6911ad3f3a7_3 e, outcome_independent check_d6911ad3f3a7_3 e f⟩
example : tests check_d6911ad3f3a7_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文节选
第四十二条（节选）　县级以上地方人民政府及有关部门采取有效措施，组织和引导贫困家庭子女、毕业年度高校毕业生、城乡未继续升学的应届初高中毕业生、农村转移就业劳动者、城镇登记失业人员、退役士兵、残疾人，以及符合条件的企业在职职工参加就业技能培训或者劳动预备制培训，并按照规定免收培训费用或者给予补贴。
工作措施与目标分列核对
-/
def check_d6911ad3f3a7_42 : Rule :=
  ⟨"县级以上地方人民政府及有关部门", ["采取"], "有效措施，组织和引导贫困家庭子女、毕业年度高校毕业生、城乡未继续升学的应届初高中毕业生、农村转移就业劳动者、城镇登记失业人员、退役士兵、残疾人，以及符合条件的企业在职职工参加就业技能培训或者劳动预备制培训，并按照规定免收培训费用或者给予补贴"⟩
theorem rule_d6911ad3f3a7_42 (e : Evidence) (f : String → Fact) :
    ((review check_d6911ad3f3a7_42 e).1 = .recorded ↔
      check_d6911ad3f3a7_42.verbs ≠ [] ∧ e.scope check_d6911ad3f3a7_42.context = .yes ∧
      e.sameSubject check_d6911ad3f3a7_42.subject = .yes ∧
      ∀ v ∈ check_d6911ad3f3a7_42.verbs, e.measure v check_d6911ad3f3a7_42.subject = .yes) ∧
    review check_d6911ad3f3a7_42 {e with outcome := f} = ((review check_d6911ad3f3a7_42 e).1, f check_d6911ad3f3a7_42.subject) :=
  ⟨recorded_iff check_d6911ad3f3a7_42 e, outcome_independent check_d6911ad3f3a7_42 e f⟩
example : tests check_d6911ad3f3a7_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c780d195471
原文节选
第十七条（节选）　县、自治县人民代表大会常务委员会在街道设立的工作委员会开展工作，比照本条例执行。
工作措施与目标分列核对
-/
def check_ea068b789041_17 : Rule :=
  ⟨"县、自治县人民代表大会常务委员会在街道设立的工作委员会", ["开展"], "工作，比照本条例执行"⟩
theorem rule_ea068b789041_17 (e : Evidence) (f : String → Fact) :
    ((review check_ea068b789041_17 e).1 = .recorded ↔
      check_ea068b789041_17.verbs ≠ [] ∧ e.scope check_ea068b789041_17.context = .yes ∧
      e.sameSubject check_ea068b789041_17.subject = .yes ∧
      ∀ v ∈ check_ea068b789041_17.verbs, e.measure v check_ea068b789041_17.subject = .yes) ∧
    review check_ea068b789041_17 {e with outcome := f} = ((review check_ea068b789041_17 e).1, f check_ea068b789041_17.subject) :=
  ⟨recorded_iff check_ea068b789041_17 e, outcome_independent check_ea068b789041_17 e f⟩
example : tests check_ea068b789041_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03ce439e2428d
原文节选
第二十一条（节选）　本省依法保障各类创新主体平等获取创新资源，公平参与市场竞争，自主开展创新活动，激发和保护各类创新主体开展科技创新活动的积极性。
工作措施与目标分列核对
-/
def check_9d06f69eb09e_21 : Rule :=
  ⟨"本省依法", ["保障"], "各类创新主体平等获取创新资源，公平参与市场竞争，自主开展创新活动，激发和保护各类创新主体开展科技创新活动的积极性"⟩
theorem rule_9d06f69eb09e_21 (e : Evidence) (f : String → Fact) :
    ((review check_9d06f69eb09e_21 e).1 = .recorded ↔
      check_9d06f69eb09e_21.verbs ≠ [] ∧ e.scope check_9d06f69eb09e_21.context = .yes ∧
      e.sameSubject check_9d06f69eb09e_21.subject = .yes ∧
      ∀ v ∈ check_9d06f69eb09e_21.verbs, e.measure v check_9d06f69eb09e_21.subject = .yes) ∧
    review check_9d06f69eb09e_21 {e with outcome := f} = ((review check_9d06f69eb09e_21 e).1, f check_9d06f69eb09e_21.subject) :=
  ⟨recorded_iff check_9d06f69eb09e_21 e, outcome_independent check_9d06f69eb09e_21 e f⟩
example : tests check_9d06f69eb09e_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第五十一条（节选）　省人民政府设立数据专家咨询委员会，加强数据领域的理论研究，推进数据领域技术交流与合作，为数据应用以及相关工程实施提供决策咨询。
工作措施与目标分列核对
-/
def check_183c35c39f87_51 : Rule :=
  ⟨"省人民政府设立数据专家咨询委员会，", ["加强"], "数据领域的理论研究，推进数据领域技术交流与合作，为数据应用以及相关工程实施提供决策咨询"⟩
theorem rule_183c35c39f87_51 (e : Evidence) (f : String → Fact) :
    ((review check_183c35c39f87_51 e).1 = .recorded ↔
      check_183c35c39f87_51.verbs ≠ [] ∧ e.scope check_183c35c39f87_51.context = .yes ∧
      e.sameSubject check_183c35c39f87_51.subject = .yes ∧
      ∀ v ∈ check_183c35c39f87_51.verbs, e.measure v check_183c35c39f87_51.subject = .yes) ∧
    review check_183c35c39f87_51 {e with outcome := f} = ((review check_183c35c39f87_51 e).1, f check_183c35c39f87_51.subject) :=
  ⟨recorded_iff check_183c35c39f87_51 e, outcome_independent check_183c35c39f87_51 e f⟩
example : tests check_183c35c39f87_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第五十二条（节选）　鼓励依托山地资源优势，发展山地越野、登山、攀岩等具有区域特色的户外运动项目，支持户外运动项目与旅游业融合发展。
工作措施与目标分列核对
-/
def check_c49cfdfca5ba_52 : Rule :=
  ⟨"", ["鼓励"], "依托山地资源优势，发展山地越野、登山、攀岩等具有区域特色的户外运动项目，支持户外运动项目与旅游业融合发展"⟩
theorem rule_c49cfdfca5ba_52 (e : Evidence) (f : String → Fact) :
    ((review check_c49cfdfca5ba_52 e).1 = .recorded ↔
      check_c49cfdfca5ba_52.verbs ≠ [] ∧ e.scope check_c49cfdfca5ba_52.context = .yes ∧
      e.sameSubject check_c49cfdfca5ba_52.subject = .yes ∧
      ∀ v ∈ check_c49cfdfca5ba_52.verbs, e.measure v check_c49cfdfca5ba_52.subject = .yes) ∧
    review check_c49cfdfca5ba_52 {e with outcome := f} = ((review check_c49cfdfca5ba_52 e).1, f check_c49cfdfca5ba_52.subject) :=
  ⟨recorded_iff check_c49cfdfca5ba_52 e, outcome_independent check_c49cfdfca5ba_52 e f⟩
example : tests check_c49cfdfca5ba_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第四十条（节选）　县级以上地方各级人民政府及有关部门鼓励和支持档案科学研究和技术创新，促进科技成果和先进技术在档案收集、整理、保护、利用、信息化建设等方面的转化和应用，推动档案科技进步。
两项措施逐项核对
-/
def check_0228fd29d47e_40 : Rule :=
  ⟨"县级以上地方各级人民政府及有关部门", ["鼓励", "支持"], "档案科学研究和技术创新，促进科技成果和先进技术在档案收集、整理、保护、利用、信息化建设等方面的转化和应用，推动档案科技进步"⟩
theorem rule_0228fd29d47e_40 (e : Evidence) (f : String → Fact) :
    ((review check_0228fd29d47e_40 e).1 = .recorded ↔
      check_0228fd29d47e_40.verbs ≠ [] ∧ e.scope check_0228fd29d47e_40.context = .yes ∧
      e.sameSubject check_0228fd29d47e_40.subject = .yes ∧
      ∀ v ∈ check_0228fd29d47e_40.verbs, e.measure v check_0228fd29d47e_40.subject = .yes) ∧
    review check_0228fd29d47e_40 {e with outcome := f} = ((review check_0228fd29d47e_40 e).1, f check_0228fd29d47e_40.subject) :=
  ⟨recorded_iff check_0228fd29d47e_40 e, outcome_independent check_0228fd29d47e_40 e f⟩
example : tests check_0228fd29d47e_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第四十八条（节选）　省、自治州、县人民政府鼓励和支持社会资本参与泸沽湖保护，建立健全社会资金参与的多元化投融资机制，拓宽资金来源渠道。
两项措施逐项核对
-/
def check_1c156a77d699_48 : Rule :=
  ⟨"省、自治州、县人民政府", ["鼓励", "支持"], "社会资本参与泸沽湖保护，建立健全社会资金参与的多元化投融资机制，拓宽资金来源渠道"⟩
theorem rule_1c156a77d699_48 (e : Evidence) (f : String → Fact) :
    ((review check_1c156a77d699_48 e).1 = .recorded ↔
      check_1c156a77d699_48.verbs ≠ [] ∧ e.scope check_1c156a77d699_48.context = .yes ∧
      e.sameSubject check_1c156a77d699_48.subject = .yes ∧
      ∀ v ∈ check_1c156a77d699_48.verbs, e.measure v check_1c156a77d699_48.subject = .yes) ∧
    review check_1c156a77d699_48 {e with outcome := f} = ((review check_1c156a77d699_48 e).1, f check_1c156a77d699_48.subject) :=
  ⟨recorded_iff check_1c156a77d699_48 e, outcome_independent check_1c156a77d699_48 e f⟩
example : tests check_1c156a77d699_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第二十条（节选）　现代农业园区内经营主体应当采取措施，保护现代农业园区生态环境，实施清洁生产，推广使用节水灌溉、测土配方和绿色防控技术，开展秸秆、畜禽粪污、废弃农用薄膜等农业废弃物资源化利用或者无害化处理。
工作措施与目标分列核对
-/
def check_2bb447e90871_20 : Rule :=
  ⟨"现代农业园区内经营主体应当", ["采取"], "措施，保护现代农业园区生态环境，实施清洁生产，推广使用节水灌溉、测土配方和绿色防控技术，开展秸秆、畜禽粪污、废弃农用薄膜等农业废弃物资源化利用或者无害化处理"⟩
theorem rule_2bb447e90871_20 (e : Evidence) (f : String → Fact) :
    ((review check_2bb447e90871_20 e).1 = .recorded ↔
      check_2bb447e90871_20.verbs ≠ [] ∧ e.scope check_2bb447e90871_20.context = .yes ∧
      e.sameSubject check_2bb447e90871_20.subject = .yes ∧
      ∀ v ∈ check_2bb447e90871_20.verbs, e.measure v check_2bb447e90871_20.subject = .yes) ∧
    review check_2bb447e90871_20 {e with outcome := f} = ((review check_2bb447e90871_20 e).1, f check_2bb447e90871_20.subject) :=
  ⟨recorded_iff check_2bb447e90871_20 e, outcome_independent check_2bb447e90871_20 e f⟩
example : tests check_2bb447e90871_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第十五条（节选）　鼓励作品创作和传播，健全著作权登记制度，引导著作权人依法进行著作权登记，推动著作权交易和优秀作品产业转化。
工作措施与目标分列核对
-/
def check_679f42f8e08b_15 : Rule :=
  ⟨"", ["鼓励"], "作品创作和传播，健全著作权登记制度，引导著作权人依法进行著作权登记，推动著作权交易和优秀作品产业转化"⟩
theorem rule_679f42f8e08b_15 (e : Evidence) (f : String → Fact) :
    ((review check_679f42f8e08b_15 e).1 = .recorded ↔
      check_679f42f8e08b_15.verbs ≠ [] ∧ e.scope check_679f42f8e08b_15.context = .yes ∧
      e.sameSubject check_679f42f8e08b_15.subject = .yes ∧
      ∀ v ∈ check_679f42f8e08b_15.verbs, e.measure v check_679f42f8e08b_15.subject = .yes) ∧
    review check_679f42f8e08b_15 {e with outcome := f} = ((review check_679f42f8e08b_15 e).1, f check_679f42f8e08b_15.subject) :=
  ⟨recorded_iff check_679f42f8e08b_15 e, outcome_independent check_679f42f8e08b_15 e f⟩
example : tests check_679f42f8e08b_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第十一条（节选）　县级以上地方人民政府推动构建标准化科技支撑体系和公共服务体系，健全技术标准资源服务平台。
工作措施与目标分列核对
-/
def check_c52b15759124_11 : Rule :=
  ⟨"县级以上地方人民政府", ["推动"], "构建标准化科技支撑体系和公共服务体系，健全技术标准资源服务平台"⟩
theorem rule_c52b15759124_11 (e : Evidence) (f : String → Fact) :
    ((review check_c52b15759124_11 e).1 = .recorded ↔
      check_c52b15759124_11.verbs ≠ [] ∧ e.scope check_c52b15759124_11.context = .yes ∧
      e.sameSubject check_c52b15759124_11.subject = .yes ∧
      ∀ v ∈ check_c52b15759124_11.verbs, e.measure v check_c52b15759124_11.subject = .yes) ∧
    review check_c52b15759124_11 {e with outcome := f} = ((review check_c52b15759124_11 e).1, f check_c52b15759124_11.subject) :=
  ⟨recorded_iff check_c52b15759124_11 e, outcome_independent check_c52b15759124_11 e f⟩
example : tests check_c52b15759124_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第四十条（节选）　引导、推动行业质量诚信建设，鼓励市场主体开展质量信用承诺。
两项措施逐项核对
-/
def check_c52b15759124_40 : Rule :=
  ⟨"", ["引导", "推动"], "行业质量诚信建设，鼓励市场主体开展质量信用承诺"⟩
theorem rule_c52b15759124_40 (e : Evidence) (f : String → Fact) :
    ((review check_c52b15759124_40 e).1 = .recorded ↔
      check_c52b15759124_40.verbs ≠ [] ∧ e.scope check_c52b15759124_40.context = .yes ∧
      e.sameSubject check_c52b15759124_40.subject = .yes ∧
      ∀ v ∈ check_c52b15759124_40.verbs, e.measure v check_c52b15759124_40.subject = .yes) ∧
    review check_c52b15759124_40 {e with outcome := f} = ((review check_c52b15759124_40 e).1, f check_c52b15759124_40.subject) :=
  ⟨recorded_iff check_c52b15759124_40 e, outcome_independent check_c52b15759124_40 e f⟩
example : tests check_c52b15759124_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第十七条（节选）　国家推行多种造林形式，鼓励单位和个人承包、租赁、购买宜林荒山的使用权造林。
工作措施与目标分列核对
-/
def check_e5ac3e7d973e_17 : Rule :=
  ⟨"国家", ["推行"], "多种造林形式，鼓励单位和个人承包、租赁、购买宜林荒山的使用权造林"⟩
theorem rule_e5ac3e7d973e_17 (e : Evidence) (f : String → Fact) :
    ((review check_e5ac3e7d973e_17 e).1 = .recorded ↔
      check_e5ac3e7d973e_17.verbs ≠ [] ∧ e.scope check_e5ac3e7d973e_17.context = .yes ∧
      e.sameSubject check_e5ac3e7d973e_17.subject = .yes ∧
      ∀ v ∈ check_e5ac3e7d973e_17.verbs, e.measure v check_e5ac3e7d973e_17.subject = .yes) ∧
    review check_e5ac3e7d973e_17 {e with outcome := f} = ((review check_e5ac3e7d973e_17 e).1, f check_e5ac3e7d973e_17.subject) :=
  ⟨recorded_iff check_e5ac3e7d973e_17 e, outcome_independent check_e5ac3e7d973e_17 e f⟩
example : tests check_e5ac3e7d973e_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第二十八条（节选）　国家保障林地、林木所有者和使用者的合法权益。
工作措施与目标分列核对
-/
def check_e5ac3e7d973e_28 : Rule :=
  ⟨"国家", ["保障"], "林地、林木所有者和使用者的合法权益"⟩
theorem rule_e5ac3e7d973e_28 (e : Evidence) (f : String → Fact) :
    ((review check_e5ac3e7d973e_28 e).1 = .recorded ↔
      check_e5ac3e7d973e_28.verbs ≠ [] ∧ e.scope check_e5ac3e7d973e_28.context = .yes ∧
      e.sameSubject check_e5ac3e7d973e_28.subject = .yes ∧
      ∀ v ∈ check_e5ac3e7d973e_28.verbs, e.measure v check_e5ac3e7d973e_28.subject = .yes) ∧
    review check_e5ac3e7d973e_28 {e with outcome := f} = ((review check_e5ac3e7d973e_28 e).1, f check_e5ac3e7d973e_28.subject) :=
  ⟨recorded_iff check_e5ac3e7d973e_28 e, outcome_independent check_e5ac3e7d973e_28 e f⟩
example : tests check_e5ac3e7d973e_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第四条（节选）　企业依法建立平等协商集体合同制度。
工作措施与目标分列核对
-/
def check_88b13df21348_4 : Rule :=
  ⟨"企业依法", ["建立"], "平等协商集体合同制度"⟩
theorem rule_88b13df21348_4 (e : Evidence) (f : String → Fact) :
    ((review check_88b13df21348_4 e).1 = .recorded ↔
      check_88b13df21348_4.verbs ≠ [] ∧ e.scope check_88b13df21348_4.context = .yes ∧
      e.sameSubject check_88b13df21348_4.subject = .yes ∧
      ∀ v ∈ check_88b13df21348_4.verbs, e.measure v check_88b13df21348_4.subject = .yes) ∧
    review check_88b13df21348_4 {e with outcome := f} = ((review check_88b13df21348_4 e).1, f check_88b13df21348_4.subject) :=
  ⟨recorded_iff check_88b13df21348_4 e, outcome_independent check_88b13df21348_4 e f⟩
example : tests check_88b13df21348_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第三十四条（节选）　省人民政府及其有关部门支持东部新区探索建立区域产业协同发展机制，围绕创新链、产业链融合，探索建立健全经济数据和利益分享机制，推动产业协同发展，引领和带动区域经济高质量发展。
工作措施与目标分列核对
-/
def check_422eb1c415b2_34 : Rule :=
  ⟨"省人民政府及其有关部门", ["支持"], "东部新区探索建立区域产业协同发展机制，围绕创新链、产业链融合，探索建立健全经济数据和利益分享机制，推动产业协同发展，引领和带动区域经济高质量发展"⟩
theorem rule_422eb1c415b2_34 (e : Evidence) (f : String → Fact) :
    ((review check_422eb1c415b2_34 e).1 = .recorded ↔
      check_422eb1c415b2_34.verbs ≠ [] ∧ e.scope check_422eb1c415b2_34.context = .yes ∧
      e.sameSubject check_422eb1c415b2_34.subject = .yes ∧
      ∀ v ∈ check_422eb1c415b2_34.verbs, e.measure v check_422eb1c415b2_34.subject = .yes) ∧
    review check_422eb1c415b2_34 {e with outcome := f} = ((review check_422eb1c415b2_34 e).1, f check_422eb1c415b2_34.subject) :=
  ⟨recorded_iff check_422eb1c415b2_34 e, outcome_independent check_422eb1c415b2_34 e f⟩
example : tests check_422eb1c415b2_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第四十六条（节选）　省人民政府及其有关部门支持东部新区与周边地区建立生态环境协同治理长效机制，加强重点流域水污染协同治理、大气污染联防联控、生态系统修复等方面协作。
工作措施与目标分列核对
-/
def check_422eb1c415b2_46 : Rule :=
  ⟨"省人民政府及其有关部门", ["支持"], "东部新区与周边地区建立生态环境协同治理长效机制，加强重点流域水污染协同治理、大气污染联防联控、生态系统修复等方面协作"⟩
theorem rule_422eb1c415b2_46 (e : Evidence) (f : String → Fact) :
    ((review check_422eb1c415b2_46 e).1 = .recorded ↔
      check_422eb1c415b2_46.verbs ≠ [] ∧ e.scope check_422eb1c415b2_46.context = .yes ∧
      e.sameSubject check_422eb1c415b2_46.subject = .yes ∧
      ∀ v ∈ check_422eb1c415b2_46.verbs, e.measure v check_422eb1c415b2_46.subject = .yes) ∧
    review check_422eb1c415b2_46 {e with outcome := f} = ((review check_422eb1c415b2_46 e).1, f check_422eb1c415b2_46.subject) :=
  ⟨recorded_iff check_422eb1c415b2_46 e, outcome_independent check_422eb1c415b2_46 e f⟩
example : tests check_422eb1c415b2_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第三十三条（节选）　支持设立政府投资母基金或者联合社会资本设立、参股子基金，重点支持高技术产业、新兴产业等领域早中期、初创期创新型企业以及破产重整企业发展。
工作措施与目标分列核对
-/
def check_98d30541d00d_33 : Rule :=
  ⟨"", ["支持"], "设立政府投资母基金或者联合社会资本设立、参股子基金，重点支持高技术产业、新兴产业等领域早中期、初创期创新型企业以及破产重整企业发展"⟩
theorem rule_98d30541d00d_33 (e : Evidence) (f : String → Fact) :
    ((review check_98d30541d00d_33 e).1 = .recorded ↔
      check_98d30541d00d_33.verbs ≠ [] ∧ e.scope check_98d30541d00d_33.context = .yes ∧
      e.sameSubject check_98d30541d00d_33.subject = .yes ∧
      ∀ v ∈ check_98d30541d00d_33.verbs, e.measure v check_98d30541d00d_33.subject = .yes) ∧
    review check_98d30541d00d_33 {e with outcome := f} = ((review check_98d30541d00d_33 e).1, f check_98d30541d00d_33.subject) :=
  ⟨recorded_iff check_98d30541d00d_33 e, outcome_independent check_98d30541d00d_33 e f⟩
example : tests check_98d30541d00d_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第四十八条（节选）　鼓励示范区创新管理体制，实施一区多园发展。
工作措施与目标分列核对
-/
def check_98d30541d00d_48 : Rule :=
  ⟨"", ["鼓励"], "示范区创新管理体制，实施一区多园发展"⟩
theorem rule_98d30541d00d_48 (e : Evidence) (f : String → Fact) :
    ((review check_98d30541d00d_48 e).1 = .recorded ↔
      check_98d30541d00d_48.verbs ≠ [] ∧ e.scope check_98d30541d00d_48.context = .yes ∧
      e.sameSubject check_98d30541d00d_48.subject = .yes ∧
      ∀ v ∈ check_98d30541d00d_48.verbs, e.measure v check_98d30541d00d_48.subject = .yes) ∧
    review check_98d30541d00d_48 {e with outcome := f} = ((review check_98d30541d00d_48 e).1, f check_98d30541d00d_48.subject) :=
  ⟨recorded_iff check_98d30541d00d_48 e, outcome_independent check_98d30541d00d_48 e f⟩
example : tests check_98d30541d00d_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
