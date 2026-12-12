import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第二十八条（节选）　国家公园管理机构应当与海南热带雨林国家公园所在地市、县、自治县人民政府加强协作配合，兼顾生态保护与民生保障，维护和保障海南热带雨林国家公园内原有居民、农村集体经济组织以及周边居民、企业的合法权益，支持、指导其积极参与海南热带雨林国家公园的保护，按照相关规划要求发展自然教育、生态旅游等产业，开发大叶茶等具有当地特色的生态产品，共享绿色发展成果。海南热带雨林国家公园所在地市、县、自治县人民政府应当结合乡村振兴，制定与海南热带雨林国家公园保护目标相协调的产业发展政策，推动乡村产业绿色转型，带动当地居民就业增收。
两项义务分句核对
-/
def check_498efbd5e64d_28 : Rule :=
  ⟨⟨"国家公园管理机构", .must, "与海南热带雨林国家公园所在地市、县、自治县人民政府加强协作配合，兼顾生态保护与民生保障，维护和保障海南热带雨林国家公园内原有居民、农村集体经济组织以及周边居民、企业的合法权益，支持、指导其积极参与海南热带雨林国家公园的保护，按照相关规划要求发展自然教育、生态旅游等产业，开发大叶茶等具有当地特色的生态产品，共享绿色发展成果"⟩, ⟨"海南热带雨林国家公园所在地市、县、自治县人民政府", .must, "结合乡村振兴，制定与海南热带雨林国家公园保护目标相协调的产业发展政策，推动乡村产业绿色转型，带动当地居民就业增收"⟩⟩
theorem rule_498efbd5e64d_28 (e : Evidence) :
    review check_498efbd5e64d_28 e = (.satisfied, .satisfied) ↔
      (e.applies true check_498efbd5e64d_28.first = .yes ∧ e.happened true check_498efbd5e64d_28.first = desired .must) ∧
      (e.applies false check_498efbd5e64d_28.second = .yes ∧ e.happened false check_498efbd5e64d_28.second = desired .must) :=
  both_iff check_498efbd5e64d_28 e
example : tests check_498efbd5e64d_28 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文节选
第二十九条（节选）　消防部门应当按月度向当地供水单位报送消防水量。供水单位应当确保市政公共消防用水，消防用水费用由当地人民政府承担。
两项义务分句核对
-/
def check_f50b929bac03_29 : Rule :=
  ⟨⟨"消防部门", .must, "按月度向当地供水单位报送消防水量"⟩, ⟨"供水单位", .must, "确保市政公共消防用水，消防用水费用由当地人民政府承担"⟩⟩
theorem rule_f50b929bac03_29 (e : Evidence) :
    review check_f50b929bac03_29 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f50b929bac03_29.first = .yes ∧ e.happened true check_f50b929bac03_29.first = desired .must) ∧
      (e.applies false check_f50b929bac03_29.second = .yes ∧ e.happened false check_f50b929bac03_29.second = desired .must) :=
  both_iff check_f50b929bac03_29 e
example : tests check_f50b929bac03_29 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第十五条（节选）　市、县（区）、自治县人民政府应当根据需要举办寄宿制学校，保障居住分散的适龄儿童、少年接受义务教育。市、县（区）、自治县人民政府应当科学规划和实施教育扶贫移民工作，有计划地把生态保护核心地区、偏远山区农村等的适龄儿童、少年相对集中到城镇就学。
两项义务分句核对
-/
def check_ad1ec645f7f7_15 : Rule :=
  ⟨⟨"市、县（区）、自治县人民政府", .must, "根据需要举办寄宿制学校，保障居住分散的适龄儿童、少年接受义务教育"⟩, ⟨"市、县（区）、自治县人民政府", .must, "科学规划和实施教育扶贫移民工作，有计划地把生态保护核心地区、偏远山区农村等的适龄儿童、少年相对集中到城镇就学"⟩⟩
theorem rule_ad1ec645f7f7_15 (e : Evidence) :
    review check_ad1ec645f7f7_15 e = (.satisfied, .satisfied) ↔
      (e.applies true check_ad1ec645f7f7_15.first = .yes ∧ e.happened true check_ad1ec645f7f7_15.first = desired .must) ∧
      (e.applies false check_ad1ec645f7f7_15.second = .yes ∧ e.happened false check_ad1ec645f7f7_15.second = desired .must) :=
  both_iff check_ad1ec645f7f7_15 e
example : tests check_ad1ec645f7f7_15 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《海南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec95c1dfb
原文节选
第十三条（节选）　用人单位应当保障残疾职工合法权益，并根据其特点安排适当的工种和岗位，提供相应的劳动条件和劳动保护，不得在晋职、晋级、职称评定、报酬、休息休假、社会保险、生活福利等方面歧视残疾人职工。
先义务后禁止分句核对
-/
def check_557cbf929148_13 : Rule :=
  ⟨⟨"用人单位", .must, "保障残疾职工合法权益，并根据其特点安排适当的工种和岗位，提供相应的劳动条件和劳动保护"⟩, ⟨"用人单位", .mustNot, "在晋职、晋级、职称评定、报酬、休息休假、社会保险、生活福利等方面歧视残疾人职工"⟩⟩
theorem rule_557cbf929148_13 (e : Evidence) :
    review check_557cbf929148_13 e = (.satisfied, .satisfied) ↔
      (e.applies true check_557cbf929148_13.first = .yes ∧ e.happened true check_557cbf929148_13.first = desired .must) ∧
      (e.applies false check_557cbf929148_13.second = .yes ∧ e.happened false check_557cbf929148_13.second = desired .mustNot) :=
  both_iff check_557cbf929148_13 e
example : tests check_557cbf929148_13 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《海南省散居少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e2873750
原文节选
第八条（节选）　少数民族聚居镇所在市县人民政府应当安排必要的资金，扶持少数民族聚居镇发展经济。省和少数民族聚居镇所在市县人民政府应当帮助少数民族聚居镇的少数民族改善生活和生产条件，支持通水、通路、通电、通信和危房改造等基础设施建设。
两项义务分句核对
-/
def check_3922394558f4_8 : Rule :=
  ⟨⟨"少数民族聚居镇所在市县人民政府", .must, "安排必要的资金，扶持少数民族聚居镇发展经济"⟩, ⟨"省和少数民族聚居镇所在市县人民政府", .must, "帮助少数民族聚居镇的少数民族改善生活和生产条件，支持通水、通路、通电、通信和危房改造等基础设施建设"⟩⟩
theorem rule_3922394558f4_8 (e : Evidence) :
    review check_3922394558f4_8 e = (.satisfied, .satisfied) ↔
      (e.applies true check_3922394558f4_8.first = .yes ∧ e.happened true check_3922394558f4_8.first = desired .must) ∧
      (e.applies false check_3922394558f4_8.second = .yes ∧ e.happened false check_3922394558f4_8.second = desired .must) :=
  both_iff check_3922394558f4_8 e
example : tests check_3922394558f4_8 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《海南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007add41cf
原文节选
第十一条（节选）　司法机关、行政执法部门应当对其工作人员进行司法、执法能力培训和考核，并结合司法、行政执法活动，向公民开展法制宣传教育。司法人员和行政执法人员应当熟练掌握和运用与本职工作相关的法律、法规和规章，提高自身法律素质，坚持依法履行职责，做到依法行政、公正司法。
两项义务分句核对
-/
def check_5f1c1849c1ef_11 : Rule :=
  ⟨⟨"司法机关、行政执法部门", .must, "对其工作人员进行司法、执法能力培训和考核，并结合司法、行政执法活动，向公民开展法制宣传教育"⟩, ⟨"司法人员和行政执法人员", .must, "熟练掌握和运用与本职工作相关的法律、法规和规章，提高自身法律素质，坚持依法履行职责，做到依法行政、公正司法"⟩⟩
theorem rule_5f1c1849c1ef_11 (e : Evidence) :
    review check_5f1c1849c1ef_11 e = (.satisfied, .satisfied) ↔
      (e.applies true check_5f1c1849c1ef_11.first = .yes ∧ e.happened true check_5f1c1849c1ef_11.first = desired .must) ∧
      (e.applies false check_5f1c1849c1ef_11.second = .yes ∧ e.happened false check_5f1c1849c1ef_11.second = desired .must) :=
  both_iff check_5f1c1849c1ef_11 e
example : tests check_5f1c1849c1ef_11 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文节选
第二十二条（节选）　公共机构应当厉行节约，带头使用节能产品、设备，优先采购列入节能产品、设备政府采购目录中的产品、设备，不得采购国家明令淘汰的用能产品、设备。
先义务后禁止分句核对
-/
def check_2eb23fab9946_22 : Rule :=
  ⟨⟨"公共机构", .must, "厉行节约，带头使用节能产品、设备，优先采购列入节能产品、设备政府采购目录中的产品、设备"⟩, ⟨"公共机构", .mustNot, "采购国家明令淘汰的用能产品、设备"⟩⟩
theorem rule_2eb23fab9946_22 (e : Evidence) :
    review check_2eb23fab9946_22 e = (.satisfied, .satisfied) ↔
      (e.applies true check_2eb23fab9946_22.first = .yes ∧ e.happened true check_2eb23fab9946_22.first = desired .must) ∧
      (e.applies false check_2eb23fab9946_22.second = .yes ∧ e.happened false check_2eb23fab9946_22.second = desired .mustNot) :=
  both_iff check_2eb23fab9946_22 e
example : tests check_2eb23fab9946_22 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
