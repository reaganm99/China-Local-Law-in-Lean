import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文节选
第十四条（节选）　科学技术、工业和信息化、财政部门在组织评审认定高新技术企业、科技型企业、工程（技术）中心以及审核政府担保基金申请等工作中，应当把专利质量和转化运用作为重要评价指标。
主语或事项与履行记录
-/
def check_aeb4c8f906f4_14 : Rule :=
  ⟨"科学技术、工业和信息化、财政部门在组织评审认定高新技术企业、科技型企业、工程（技术）中心以及审核政府担保基金申请等工作中，", .subject, "应当把专利质量和转化运用作为重要评价指标"⟩
theorem rule_aeb4c8f906f4_14 (e : Evidence) :
    review check_aeb4c8f906f4_14 e = .supports ↔ e.scope check_aeb4c8f906f4_14.lead = .yes ∧
      e.subject check_aeb4c8f906f4_14.lead = .yes ∧ frameMatches check_aeb4c8f906f4_14 e = .yes ∧ e.excepted = .no ∧
      found check_aeb4c8f906f4_14 e true = true ∧ found check_aeb4c8f906f4_14 e false = false :=
  support_iff check_aeb4c8f906f4_14 e
example : tests check_aeb4c8f906f4_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ec2bd640847
原文节选
第三条（节选）　全面实施乡村振兴战略，应当坚持中国共产党的领导，贯彻创新、协调、绿色、开放、共享的新发展理念，走中国特色社会主义乡村振兴道路，促进共同富裕。
主语或事项与履行记录
-/
def check_442e73224606_3 : Rule :=
  ⟨"全面实施乡村振兴战略，", .subject, "应当坚持中国共产党的领导，贯彻创新、协调、绿色、开放、共享的新发展理念，走中国特色社会主义乡村振兴道路，促进共同富裕"⟩
theorem rule_442e73224606_3 (e : Evidence) :
    review check_442e73224606_3 e = .supports ↔ e.scope check_442e73224606_3.lead = .yes ∧
      e.subject check_442e73224606_3.lead = .yes ∧ frameMatches check_442e73224606_3 e = .yes ∧ e.excepted = .no ∧
      found check_442e73224606_3 e true = true ∧ found check_442e73224606_3 e false = false :=
  support_iff check_442e73224606_3 e
example : tests check_442e73224606_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省人民代表大会代表履职管理办法（试行）》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658a1f30780e20
原文节选
第六条（节选）　培训结束后应当认真撰写学习体会，交活动组织单位归入代表履职档案并汇编留存。
主语或事项与履行记录
-/
def check_a595edca2ff9_6 : Rule :=
  ⟨"培训结束后", .subject, "应当认真撰写学习体会，交活动组织单位归入代表履职档案并汇编留存"⟩
theorem rule_a595edca2ff9_6 (e : Evidence) :
    review check_a595edca2ff9_6 e = .supports ↔ e.scope check_a595edca2ff9_6.lead = .yes ∧
      e.subject check_a595edca2ff9_6.lead = .yes ∧ frameMatches check_a595edca2ff9_6 e = .yes ∧ e.excepted = .no ∧
      found check_a595edca2ff9_6 e true = true ∧ found check_a595edca2ff9_6 e false = false :=
  support_iff check_a595edca2ff9_6 e
example : tests check_a595edca2ff9_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第四条（节选）　省人民代表大会实行民主集中制原则，应当充分发扬民主，集体行使职权。
主语或事项与履行记录
-/
def check_b84ce2eb02a2_4 : Rule :=
  ⟨"省人民代表大会实行民主集中制原则，", .subject, "应当充分发扬民主，集体行使职权"⟩
theorem rule_b84ce2eb02a2_4 (e : Evidence) :
    review check_b84ce2eb02a2_4 e = .supports ↔ e.scope check_b84ce2eb02a2_4.lead = .yes ∧
      e.subject check_b84ce2eb02a2_4.lead = .yes ∧ frameMatches check_b84ce2eb02a2_4 e = .yes ∧ e.excepted = .no ∧
      found check_b84ce2eb02a2_4 e true = true ∧ found check_b84ce2eb02a2_4 e false = false :=
  support_iff check_b84ce2eb02a2_4 e
example : tests check_b84ce2eb02a2_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第六十一条（节选）　代表在省人民代表大会各种会议上发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_b84ce2eb02a2_61 : Rule :=
  ⟨"代表在省人民代表大会各种会议上发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_b84ce2eb02a2_61 (e : Evidence) :
    review check_b84ce2eb02a2_61 e = .supports ↔ e.scope check_b84ce2eb02a2_61.lead = .yes ∧
      e.subject check_b84ce2eb02a2_61.lead = .yes ∧ frameMatches check_b84ce2eb02a2_61 e = .yes ∧ e.excepted = .no ∧
      found check_b84ce2eb02a2_61 e true = true ∧ found check_b84ce2eb02a2_61 e false = false :=
  support_iff check_b84ce2eb02a2_61 e
example : tests check_b84ce2eb02a2_61 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第七条（节选）　县级以上人民政府及其有关部门和各类媒体应当普及促进科技成果转化的法律法规，宣传促进科技成果转化的先进事迹，鼓励引导社会力量参与科技成果转化活动，为科技成果转化营造良好的社会环境。
主语或事项与履行记录
-/
def check_ea0b539ec18d_7 : Rule :=
  ⟨"县级以上人民政府及其有关部门和各类媒体", .subject, "应当普及促进科技成果转化的法律法规，宣传促进科技成果转化的先进事迹，鼓励引导社会力量参与科技成果转化活动，为科技成果转化营造良好的社会环境"⟩
theorem rule_ea0b539ec18d_7 (e : Evidence) :
    review check_ea0b539ec18d_7 e = .supports ↔ e.scope check_ea0b539ec18d_7.lead = .yes ∧
      e.subject check_ea0b539ec18d_7.lead = .yes ∧ frameMatches check_ea0b539ec18d_7 e = .yes ∧ e.excepted = .no ∧
      found check_ea0b539ec18d_7 e true = true ∧ found check_ea0b539ec18d_7 e false = false :=
  support_iff check_ea0b539ec18d_7 e
example : tests check_ea0b539ec18d_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第二十九条（节选）　房地产中介服务机构提供信息应当真实、准确。
主语或事项与履行记录
-/
def check_fbe7b8f32a14_29 : Rule :=
  ⟨"房地产中介服务机构提供信息", .subject, "应当真实、准确"⟩
theorem rule_fbe7b8f32a14_29 (e : Evidence) :
    review check_fbe7b8f32a14_29 e = .supports ↔ e.scope check_fbe7b8f32a14_29.lead = .yes ∧
      e.subject check_fbe7b8f32a14_29.lead = .yes ∧ frameMatches check_fbe7b8f32a14_29 e = .yes ∧ e.excepted = .no ∧
      found check_fbe7b8f32a14_29 e true = true ∧ found check_fbe7b8f32a14_29 e false = false :=
  support_iff check_fbe7b8f32a14_29 e
example : tests check_fbe7b8f32a14_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第十八条（节选）　罢免案应当写明罢免对象、罢免理由并提供有关材料。
主语或事项与履行记录
-/
def check_934efe060df5_18 : Rule :=
  ⟨"罢免案", .subject, "应当写明罢免对象、罢免理由并提供有关材料"⟩
theorem rule_934efe060df5_18 (e : Evidence) :
    review check_934efe060df5_18 e = .supports ↔ e.scope check_934efe060df5_18.lead = .yes ∧
      e.subject check_934efe060df5_18.lead = .yes ∧ frameMatches check_934efe060df5_18 e = .yes ∧ e.excepted = .no ∧
      found check_934efe060df5_18 e true = true ∧ found check_934efe060df5_18 e false = false :=
  support_iff check_934efe060df5_18 e
example : tests check_934efe060df5_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第四十六条（节选）　县级以上的地方各级人民代表大会专门委员会审议本级人民代表大会主席团交付的代表议案，应当与代表联系沟通，充分听取意见，并及时通报情况。
主语或事项与履行记录
-/
def check_934efe060df5_46 : Rule :=
  ⟨"县级以上的地方各级人民代表大会专门委员会审议本级人民代表大会主席团交付的代表议案，", .subject, "应当与代表联系沟通，充分听取意见，并及时通报情况"⟩
theorem rule_934efe060df5_46 (e : Evidence) :
    review check_934efe060df5_46 e = .supports ↔ e.scope check_934efe060df5_46.lead = .yes ∧
      e.subject check_934efe060df5_46.lead = .yes ∧ frameMatches check_934efe060df5_46 e = .yes ∧ e.excepted = .no ∧
      found check_934efe060df5_46 e true = true ∧ found check_934efe060df5_46 e false = false :=
  support_iff check_934efe060df5_46 e
example : tests check_934efe060df5_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第十条（节选）　城镇居民委员会和农村、牧区的村（牧）民委员会成员中，应当有女性成员。
主语或事项与履行记录
-/
def check_dfad5a081c20_10 : Rule :=
  ⟨"城镇居民委员会和农村、牧区的村（牧）民委员会成员中，", .subject, "应当有女性成员"⟩
theorem rule_dfad5a081c20_10 (e : Evidence) :
    review check_dfad5a081c20_10 e = .supports ↔ e.scope check_dfad5a081c20_10.lead = .yes ∧
      e.subject check_dfad5a081c20_10.lead = .yes ∧ frameMatches check_dfad5a081c20_10 e = .yes ∧ e.excepted = .no ∧
      found check_dfad5a081c20_10 e true = true ∧ found check_dfad5a081c20_10 e false = false :=
  support_iff check_dfad5a081c20_10 e
example : tests check_dfad5a081c20_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第十二条（节选）　任期届满应当换届，上一级工会负责督促指导。
主语或事项与履行记录
-/
def check_caa763980188_12 : Rule :=
  ⟨"任期届满", .subject, "应当换届，上一级工会负责督促指导"⟩
theorem rule_caa763980188_12 (e : Evidence) :
    review check_caa763980188_12 e = .supports ↔ e.scope check_caa763980188_12.lead = .yes ∧
      e.subject check_caa763980188_12.lead = .yes ∧ frameMatches check_caa763980188_12 e = .yes ∧ e.excepted = .no ∧
      found check_caa763980188_12 e true = true ∧ found check_caa763980188_12 e false = false :=
  support_iff check_caa763980188_12 e
example : tests check_caa763980188_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第三十七条（节选）　集体合同草案、企业年金方案、职工福利基金使用方案、住房公积金的缴纳和调整方案、劳动模范的推荐人选以及国有企业、国有控股企业、事业单位产权转让、合并、分立、改制、解散、破产实施方案中职工的裁减、分流安置方案等事项，应当提交职工大会或者职工代表大会审议通过。
主语或事项与履行记录
-/
def check_caa763980188_37 : Rule :=
  ⟨"集体合同草案、企业年金方案、职工福利基金使用方案、住房公积金的缴纳和调整方案、劳动模范的推荐人选以及国有企业、国有控股企业、事业单位产权转让、合并、分立、改制、解散、破产实施方案中职工的裁减、分流安置方案等事项，", .subject, "应当提交职工大会或者职工代表大会审议通过"⟩
theorem rule_caa763980188_37 (e : Evidence) :
    review check_caa763980188_37 e = .supports ↔ e.scope check_caa763980188_37.lead = .yes ∧
      e.subject check_caa763980188_37.lead = .yes ∧ frameMatches check_caa763980188_37 e = .yes ∧ e.excepted = .no ∧
      found check_caa763980188_37 e true = true ∧ found check_caa763980188_37 e false = false :=
  support_iff check_caa763980188_37 e
example : tests check_caa763980188_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943aee38bc51e8
原文节选
第七条（节选）　省人民代表大会和归侨、侨眷人数较多的州（市）、县（自治县、区）、乡（民族乡、镇）的人民代表大会应当有适当名额的归侨、侨眷代表。
主语或事项与履行记录
-/
def check_34be0b939556_7 : Rule :=
  ⟨"省人民代表大会和归侨、侨眷人数较多的州（市）、县（自治县、区）、乡（民族乡、镇）的人民代表大会", .subject, "应当有适当名额的归侨、侨眷代表"⟩
theorem rule_34be0b939556_7 (e : Evidence) :
    review check_34be0b939556_7 e = .supports ↔ e.scope check_34be0b939556_7.lead = .yes ∧
      e.subject check_34be0b939556_7.lead = .yes ∧ frameMatches check_34be0b939556_7 e = .yes ∧ e.excepted = .no ∧
      found check_34be0b939556_7 e true = true ∧ found check_34be0b939556_7 e false = false :=
  support_iff check_34be0b939556_7 e
example : tests check_34be0b939556_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第十六条（节选）　承担地籍测绘的单位，测制的基础地形图的数学精度和地理要素表示，应当满足土地权属调查及确定土地权属界址、界线的需要。
主语或事项与履行记录
-/
def check_21a7bf31c675_16 : Rule :=
  ⟨"承担地籍测绘的单位，测制的基础地形图的数学精度和地理要素表示，", .subject, "应当满足土地权属调查及确定土地权属界址、界线的需要"⟩
theorem rule_21a7bf31c675_16 (e : Evidence) :
    review check_21a7bf31c675_16 e = .supports ↔ e.scope check_21a7bf31c675_16.lead = .yes ∧
      e.subject check_21a7bf31c675_16.lead = .yes ∧ frameMatches check_21a7bf31c675_16 e = .yes ∧ e.excepted = .no ∧
      found check_21a7bf31c675_16 e true = true ∧ found check_21a7bf31c675_16 e false = false :=
  support_iff check_21a7bf31c675_16 e
example : tests check_21a7bf31c675_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第六条（节选）　矿井应当有两个以上能行人的直达地面的安全出口。
主语或事项与履行记录
-/
def check_92ee84967417_6 : Rule :=
  ⟨"矿井", .subject, "应当有两个以上能行人的直达地面的安全出口"⟩
theorem rule_92ee84967417_6 (e : Evidence) :
    review check_92ee84967417_6 e = .supports ↔ e.scope check_92ee84967417_6.lead = .yes ∧
      e.subject check_92ee84967417_6.lead = .yes ∧ frameMatches check_92ee84967417_6 e = .yes ∧ e.excepted = .no ∧
      found check_92ee84967417_6 e true = true ∧ found check_92ee84967417_6 e false = false :=
  support_iff check_92ee84967417_6 e
example : tests check_92ee84967417_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第二十五条（节选）　机动车驾驶人连续驾驶机动车超过4小时应当停车休息。
办理场合与履行记录
-/
def check_066e86fbdc3a_25 : Rule :=
  ⟨"机动车驾驶人连续驾驶机动车超过4小时", .event, "应当停车休息"⟩
theorem rule_066e86fbdc3a_25 (e : Evidence) :
    review check_066e86fbdc3a_25 e = .supports ↔ e.scope check_066e86fbdc3a_25.lead = .yes ∧
      e.subject check_066e86fbdc3a_25.lead = .yes ∧ frameMatches check_066e86fbdc3a_25 e = .yes ∧ e.excepted = .no ∧
      found check_066e86fbdc3a_25 e true = true ∧ found check_066e86fbdc3a_25 e false = false :=
  support_iff check_066e86fbdc3a_25 e
example : tests check_066e86fbdc3a_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第十一条（节选）　村民选举委员会成员被提名为村民委员会成员候选人，应当退出村民选举委员会。
主语或事项与履行记录
-/
def check_a93a589f7836_11 : Rule :=
  ⟨"村民选举委员会成员被提名为村民委员会成员候选人，", .subject, "应当退出村民选举委员会"⟩
theorem rule_a93a589f7836_11 (e : Evidence) :
    review check_a93a589f7836_11 e = .supports ↔ e.scope check_a93a589f7836_11.lead = .yes ∧
      e.subject check_a93a589f7836_11.lead = .yes ∧ frameMatches check_a93a589f7836_11 e = .yes ∧ e.excepted = .no ∧
      found check_a93a589f7836_11 e true = true ∧ found check_a93a589f7836_11 e false = false :=
  support_iff check_a93a589f7836_11 e
example : tests check_a93a589f7836_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第十七条（节选）　选民提名候选人，应当从全体村民利益出发，推荐奉公守法、维护民族团结、品行良好、公道正派、热心公益，具有一定文化水平和工作能力的村民为候选人。
主语或事项与履行记录
-/
def check_a93a589f7836_17 : Rule :=
  ⟨"选民提名候选人，", .subject, "应当从全体村民利益出发，推荐奉公守法、维护民族团结、品行良好、公道正派、热心公益，具有一定文化水平和工作能力的村民为候选人"⟩
theorem rule_a93a589f7836_17 (e : Evidence) :
    review check_a93a589f7836_17 e = .supports ↔ e.scope check_a93a589f7836_17.lead = .yes ∧
      e.subject check_a93a589f7836_17.lead = .yes ∧ frameMatches check_a93a589f7836_17 e = .yes ∧ e.excepted = .no ∧
      found check_a93a589f7836_17 e true = true ∧ found check_a93a589f7836_17 e false = false :=
  support_iff check_a93a589f7836_17 e
example : tests check_a93a589f7836_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第四十九条（节选）　辖有村的街道办事处，在村民委员会选举工作中履行本办法所规定的应当由乡（镇）人民政府履行的职责。
主语或事项与履行记录
-/
def check_a93a589f7836_49 : Rule :=
  ⟨"辖有村的街道办事处，在村民委员会选举工作中履行本办法所规定的", .subject, "应当由乡（镇）人民政府履行的职责"⟩
theorem rule_a93a589f7836_49 (e : Evidence) :
    review check_a93a589f7836_49 e = .supports ↔ e.scope check_a93a589f7836_49.lead = .yes ∧
      e.subject check_a93a589f7836_49.lead = .yes ∧ frameMatches check_a93a589f7836_49 e = .yes ∧ e.excepted = .no ∧
      found check_a93a589f7836_49 e true = true ∧ found check_a93a589f7836_49 e false = false :=
  support_iff check_a93a589f7836_49 e
example : tests check_a93a589f7836_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文节选
第二十三条（节选）　档案馆应当加强与博物馆、图书馆、纪念馆等单位的协作，通过联合举办展览、学术交流、编辑出版物、开发文化创意产品等方式，共同研究、开发和利用档案资源。
主语或事项与履行记录
-/
def check_fe9300b3a859_23 : Rule :=
  ⟨"档案馆", .subject, "应当加强与博物馆、图书馆、纪念馆等单位的协作，通过联合举办展览、学术交流、编辑出版物、开发文化创意产品等方式，共同研究、开发和利用档案资源"⟩
theorem rule_fe9300b3a859_23 (e : Evidence) :
    review check_fe9300b3a859_23 e = .supports ↔ e.scope check_fe9300b3a859_23.lead = .yes ∧
      e.subject check_fe9300b3a859_23.lead = .yes ∧ frameMatches check_fe9300b3a859_23 e = .yes ∧ e.excepted = .no ∧
      found check_fe9300b3a859_23 e true = true ∧ found check_fe9300b3a859_23 e false = false :=
  support_iff check_fe9300b3a859_23 e
example : tests check_fe9300b3a859_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文节选
第七条（节选）　县级以上人民政府林业草原、科技等部门应当组织、支持开展湿地保护科学研究，加强湿地保护相关专业技术人才培养，应用推广湿地保护修复研究成果，提高湿地保护科学技术水平。
主语或事项与履行记录
-/
def check_5b2da4494e73_7 : Rule :=
  ⟨"县级以上人民政府林业草原、科技等部门", .subject, "应当组织、支持开展湿地保护科学研究，加强湿地保护相关专业技术人才培养，应用推广湿地保护修复研究成果，提高湿地保护科学技术水平"⟩
theorem rule_5b2da4494e73_7 (e : Evidence) :
    review check_5b2da4494e73_7 e = .supports ↔ e.scope check_5b2da4494e73_7.lead = .yes ∧
      e.subject check_5b2da4494e73_7.lead = .yes ∧ frameMatches check_5b2da4494e73_7 e = .yes ∧ e.excepted = .no ∧
      found check_5b2da4494e73_7 e true = true ∧ found check_5b2da4494e73_7 e false = false :=
  support_iff check_5b2da4494e73_7 e
example : tests check_5b2da4494e73_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第五十二条（节选）　属于国务院和省人民政府规定由指定单位统一收购的矿产品，必须交售给指定单位。
主语或事项与履行记录
-/
def check_06a1ef19c08b_52 : Rule :=
  ⟨"属于国务院和省人民政府规定由指定单位统一收购的矿产品，", .subject, "必须交售给指定单位"⟩
theorem rule_06a1ef19c08b_52 (e : Evidence) :
    review check_06a1ef19c08b_52 e = .supports ↔ e.scope check_06a1ef19c08b_52.lead = .yes ∧
      e.subject check_06a1ef19c08b_52.lead = .yes ∧ frameMatches check_06a1ef19c08b_52 e = .yes ∧ e.excepted = .no ∧
      found check_06a1ef19c08b_52 e true = true ∧ found check_06a1ef19c08b_52 e false = false :=
  support_iff check_06a1ef19c08b_52 e
example : tests check_06a1ef19c08b_52 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e2e84483
原文节选
第十条（节选）　社会各界应当组织、支持和参与各类社会科学普及活动。
主语或事项与履行记录
-/
def check_5d4de8d3b67a_10 : Rule :=
  ⟨"社会各界", .subject, "应当组织、支持和参与各类社会科学普及活动"⟩
theorem rule_5d4de8d3b67a_10 (e : Evidence) :
    review check_5d4de8d3b67a_10 e = .supports ↔ e.scope check_5d4de8d3b67a_10.lead = .yes ∧
      e.subject check_5d4de8d3b67a_10.lead = .yes ∧ frameMatches check_5d4de8d3b67a_10 e = .yes ∧ e.excepted = .no ∧
      found check_5d4de8d3b67a_10 e true = true ∧ found check_5d4de8d3b67a_10 e false = false :=
  support_iff check_5d4de8d3b67a_10 e
example : tests check_5d4de8d3b67a_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第三条（节选）　科普的内容应当随着经济与社会的发展不断更新。
主语或事项与履行记录
-/
def check_1c0ae4883950_3 : Rule :=
  ⟨"科普的内容", .subject, "应当随着经济与社会的发展不断更新"⟩
theorem rule_1c0ae4883950_3 (e : Evidence) :
    review check_1c0ae4883950_3 e = .supports ↔ e.scope check_1c0ae4883950_3.lead = .yes ∧
      e.subject check_1c0ae4883950_3.lead = .yes ∧ frameMatches check_1c0ae4883950_3 e = .yes ∧ e.excepted = .no ∧
      found check_1c0ae4883950_3 e true = true ∧ found check_1c0ae4883950_3 e false = false :=
  support_iff check_1c0ae4883950_3 e
example : tests check_1c0ae4883950_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第二十二条（节选）　坡度在二十五度以上的、水土流失严重、耕作条件差的山旱地，自然保护区、天然林区保护范围内的耕地以及高海拔地区的耕地，应当逐步退耕还林还草。
主语或事项与履行记录
-/
def check_485e4db4bdc5_22 : Rule :=
  ⟨"坡度在二十五度以上的、水土流失严重、耕作条件差的山旱地，自然保护区、天然林区保护范围内的耕地以及高海拔地区的耕地，", .subject, "应当逐步退耕还林还草"⟩
theorem rule_485e4db4bdc5_22 (e : Evidence) :
    review check_485e4db4bdc5_22 e = .supports ↔ e.scope check_485e4db4bdc5_22.lead = .yes ∧
      e.subject check_485e4db4bdc5_22.lead = .yes ∧ frameMatches check_485e4db4bdc5_22 e = .yes ∧ e.excepted = .no ∧
      found check_485e4db4bdc5_22 e true = true ∧ found check_485e4db4bdc5_22 e false = false :=
  support_iff check_485e4db4bdc5_22 e
example : tests check_485e4db4bdc5_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第四十一条（节选）　各级人民政府和有关部门在政务大厅、服务窗口应当为老年人提供咨询引导、操作指导、优先办理等便利服务，根据实际情况对行动不便的老年人办理证件、产权登记等事项提供上门服务。
主语或事项与履行记录
-/
def check_c62b7ada4f1a_41 : Rule :=
  ⟨"各级人民政府和有关部门在政务大厅、服务窗口", .subject, "应当为老年人提供咨询引导、操作指导、优先办理等便利服务，根据实际情况对行动不便的老年人办理证件、产权登记等事项提供上门服务"⟩
theorem rule_c62b7ada4f1a_41 (e : Evidence) :
    review check_c62b7ada4f1a_41 e = .supports ↔ e.scope check_c62b7ada4f1a_41.lead = .yes ∧
      e.subject check_c62b7ada4f1a_41.lead = .yes ∧ frameMatches check_c62b7ada4f1a_41 e = .yes ∧ e.excepted = .no ∧
      found check_c62b7ada4f1a_41 e true = true ∧ found check_c62b7ada4f1a_41 e false = false :=
  support_iff check_c62b7ada4f1a_41 e
example : tests check_c62b7ada4f1a_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第五十五条（节选）　从事清真食品生产经营的食品小作坊和食品摊贩，应当同时遵守国家与本省有关清真食品生产经营的管理规定。
主语或事项与履行记录
-/
def check_356f829d330f_55 : Rule :=
  ⟨"从事清真食品生产经营的食品小作坊和食品摊贩，", .subject, "应当同时遵守国家与本省有关清真食品生产经营的管理规定"⟩
theorem rule_356f829d330f_55 (e : Evidence) :
    review check_356f829d330f_55 e = .supports ↔ e.scope check_356f829d330f_55.lead = .yes ∧
      e.subject check_356f829d330f_55.lead = .yes ∧ frameMatches check_356f829d330f_55 e = .yes ∧ e.excepted = .no ∧
      found check_356f829d330f_55 e true = true ∧ found check_356f829d330f_55 e false = false :=
  support_iff check_356f829d330f_55 e
example : tests check_356f829d330f_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
