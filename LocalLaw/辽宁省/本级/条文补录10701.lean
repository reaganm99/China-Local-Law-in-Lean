import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第五条（节选）　常务委员会行使监督职权，应当坚持和发展全过程人民民主，建立健全常务委员会组成人员、各专门委员会和常务委员会办事机构、工作机构联系人民代表大会代表的工作机制，通过组织代表参加视察、专题调研、执法检查、专题询问，以及邀请代表列席会议等方式，扩大代表对监督工作的参与，支持和保障代表依法履职，充分发挥代表作用。
主语或事项与履行记录
-/
def check_2f9819b82902_5 : Rule :=
  ⟨"常务委员会行使监督职权，", .subject, "应当坚持和发展全过程人民民主，建立健全常务委员会组成人员、各专门委员会和常务委员会办事机构、工作机构联系人民代表大会代表的工作机制，通过组织代表参加视察、专题调研、执法检查、专题询问，以及邀请代表列席会议等方式，扩大代表对监督工作的参与，支持和保障代表依法履职，充分发挥代表作用"⟩
theorem rule_2f9819b82902_5 (e : Evidence) :
    review check_2f9819b82902_5 e = .supports ↔ e.scope check_2f9819b82902_5.lead = .yes ∧
      e.subject check_2f9819b82902_5.lead = .yes ∧ frameMatches check_2f9819b82902_5 e = .yes ∧ e.excepted = .no ∧
      found check_2f9819b82902_5 e true = true ∧ found check_2f9819b82902_5 e false = false :=
  support_iff check_2f9819b82902_5 e
set_option maxRecDepth 4096 in
example : tests check_2f9819b82902_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省实施《中华人民共和国妇女权益保障法》规定》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d672a78b01b1
原文节选
第五条（节选）　居民委员会、村民委员会成员中，妇女应当有适当的名额。
主语或事项与履行记录
-/
def check_41c4ef9adeeb_5 : Rule :=
  ⟨"居民委员会、村民委员会成员中，妇女", .subject, "应当有适当的名额"⟩
theorem rule_41c4ef9adeeb_5 (e : Evidence) :
    review check_41c4ef9adeeb_5 e = .supports ↔ e.scope check_41c4ef9adeeb_5.lead = .yes ∧
      e.subject check_41c4ef9adeeb_5.lead = .yes ∧ frameMatches check_41c4ef9adeeb_5 e = .yes ∧ e.excepted = .no ∧
      found check_41c4ef9adeeb_5 e true = true ∧ found check_41c4ef9adeeb_5 e false = false :=
  support_iff check_41c4ef9adeeb_5 e
example : tests check_41c4ef9adeeb_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第八条（节选）　资金规模应当随着经济发展和本级财政收入的增长逐步增加。
主语或事项与履行记录
-/
def check_4d8ffbd0de34_8 : Rule :=
  ⟨"资金规模", .subject, "应当随着经济发展和本级财政收入的增长逐步增加"⟩
theorem rule_4d8ffbd0de34_8 (e : Evidence) :
    review check_4d8ffbd0de34_8 e = .supports ↔ e.scope check_4d8ffbd0de34_8.lead = .yes ∧
      e.subject check_4d8ffbd0de34_8.lead = .yes ∧ frameMatches check_4d8ffbd0de34_8 e = .yes ∧ e.excepted = .no ∧
      found check_4d8ffbd0de34_8 e true = true ∧ found check_4d8ffbd0de34_8 e false = false :=
  support_iff check_4d8ffbd0de34_8 e
example : tests check_4d8ffbd0de34_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第四十九条（节选）　矿山安全监督员必须熟悉矿山安全技术知识，掌握矿山安全法律、法规、标准，从事矿山工作两年以上，具有或者相当于中等专业以上学历。
主语或事项与履行记录
-/
def check_8b7aaf407bf8_49 : Rule :=
  ⟨"矿山安全监督员", .subject, "必须熟悉矿山安全技术知识，掌握矿山安全法律、法规、标准，从事矿山工作两年以上，具有或者相当于中等专业以上学历"⟩
theorem rule_8b7aaf407bf8_49 (e : Evidence) :
    review check_8b7aaf407bf8_49 e = .supports ↔ e.scope check_8b7aaf407bf8_49.lead = .yes ∧
      e.subject check_8b7aaf407bf8_49.lead = .yes ∧ frameMatches check_8b7aaf407bf8_49 e = .yes ∧ e.excepted = .no ∧
      found check_8b7aaf407bf8_49 e true = true ∧ found check_8b7aaf407bf8_49 e false = false :=
  support_iff check_8b7aaf407bf8_49 e
example : tests check_8b7aaf407bf8_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第四条（节选）　依靠科学技术进步振兴经济，应当以企业为主体，充分发挥研究开发机构和高等院校的作用，积极引进国外智力和先进技术。
主语或事项与履行记录
-/
def check_6624395082bc_4 : Rule :=
  ⟨"依靠科学技术进步振兴经济，", .subject, "应当以企业为主体，充分发挥研究开发机构和高等院校的作用，积极引进国外智力和先进技术"⟩
theorem rule_6624395082bc_4 (e : Evidence) :
    review check_6624395082bc_4 e = .supports ↔ e.scope check_6624395082bc_4.lead = .yes ∧
      e.subject check_6624395082bc_4.lead = .yes ∧ frameMatches check_6624395082bc_4 e = .yes ∧ e.excepted = .no ∧
      found check_6624395082bc_4 e true = true ∧ found check_6624395082bc_4 e false = false :=
  support_iff check_6624395082bc_4 e
example : tests check_6624395082bc_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第三十七条（节选）　加强科学技术研究工作，各级人民政府对研究开发机构的中间试验基地建设应当给予支持，择优支持基础较好的研究开发机构，发展成为国家或者省级工程技术开发中心、行业技术开发中心、区域性技术开发中心。
主语或事项与履行记录
-/
def check_6624395082bc_37 : Rule :=
  ⟨"加强科学技术研究工作，各级人民政府对研究开发机构的中间试验基地建设", .subject, "应当给予支持，择优支持基础较好的研究开发机构，发展成为国家或者省级工程技术开发中心、行业技术开发中心、区域性技术开发中心"⟩
theorem rule_6624395082bc_37 (e : Evidence) :
    review check_6624395082bc_37 e = .supports ↔ e.scope check_6624395082bc_37.lead = .yes ∧
      e.subject check_6624395082bc_37.lead = .yes ∧ frameMatches check_6624395082bc_37 e = .yes ∧ e.excepted = .no ∧
      found check_6624395082bc_37 e true = true ∧ found check_6624395082bc_37 e false = false :=
  support_iff check_6624395082bc_37 e
example : tests check_6624395082bc_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第十条（节选）　在入海河口围海造地、开发滩涂或者从事其他活动，应当按照河口整治规划进行。
主语或事项与履行记录
-/
def check_74cae7631d21_10 : Rule :=
  ⟨"在入海河口围海造地、开发滩涂或者从事其他活动，", .subject, "应当按照河口整治规划进行"⟩
theorem rule_74cae7631d21_10 (e : Evidence) :
    review check_74cae7631d21_10 e = .supports ↔ e.scope check_74cae7631d21_10.lead = .yes ∧
      e.subject check_74cae7631d21_10.lead = .yes ∧ frameMatches check_74cae7631d21_10 e = .yes ∧ e.excepted = .no ∧
      found check_74cae7631d21_10 e true = true ∧ found check_74cae7631d21_10 e false = false :=
  support_iff check_74cae7631d21_10 e
example : tests check_74cae7631d21_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6
原文节选
第三条（节选）　省、市、县（含县级市、区，下同）人民政府应当把促进就业作为重要职责，健全劳动者自主择业、市场调节就业、政府促进就业相结合的机制，实施积极的就业政策，创造平等就业机会，统筹城乡就业，改善就业环境，扩大就业渠道。
主语或事项与履行记录
-/
def check_baf4a6cf44c1_3 : Rule :=
  ⟨"省、市、县（含县级市、区，下同）人民政府", .subject, "应当把促进就业作为重要职责，健全劳动者自主择业、市场调节就业、政府促进就业相结合的机制，实施积极的就业政策，创造平等就业机会，统筹城乡就业，改善就业环境，扩大就业渠道"⟩
theorem rule_baf4a6cf44c1_3 (e : Evidence) :
    review check_baf4a6cf44c1_3 e = .supports ↔ e.scope check_baf4a6cf44c1_3.lead = .yes ∧
      e.subject check_baf4a6cf44c1_3.lead = .yes ∧ frameMatches check_baf4a6cf44c1_3 e = .yes ∧ e.excepted = .no ∧
      found check_baf4a6cf44c1_3 e true = true ∧ found check_baf4a6cf44c1_3 e false = false :=
  support_iff check_baf4a6cf44c1_3 e
example : tests check_baf4a6cf44c1_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文节选
第六条（节选）　市政公用设施的使用单位和个人发现市政公用设施出现故障，应当向市政公用设施管理单位报修。
主语或事项与履行记录
-/
def check_af4bfef039e4_6 : Rule :=
  ⟨"市政公用设施的使用单位和个人发现市政公用设施出现故障，", .subject, "应当向市政公用设施管理单位报修"⟩
theorem rule_af4bfef039e4_6 (e : Evidence) :
    review check_af4bfef039e4_6 e = .supports ↔ e.scope check_af4bfef039e4_6.lead = .yes ∧
      e.subject check_af4bfef039e4_6.lead = .yes ∧ frameMatches check_af4bfef039e4_6 e = .yes ∧ e.excepted = .no ∧
      found check_af4bfef039e4_6 e true = true ∧ found check_af4bfef039e4_6 e false = false :=
  support_iff check_af4bfef039e4_6 e
example : tests check_af4bfef039e4_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第八条（节选）　志愿者参与志愿服务活动，应当具有从事志愿服务的意愿、时间和相应的服务能力，具有相关志愿服务所需要的身体和心理健康条件。
主语或事项与履行记录
-/
def check_64cbf5323ab4_8 : Rule :=
  ⟨"志愿者参与志愿服务活动，", .subject, "应当具有从事志愿服务的意愿、时间和相应的服务能力，具有相关志愿服务所需要的身体和心理健康条件"⟩
theorem rule_64cbf5323ab4_8 (e : Evidence) :
    review check_64cbf5323ab4_8 e = .supports ↔ e.scope check_64cbf5323ab4_8.lead = .yes ∧
      e.subject check_64cbf5323ab4_8.lead = .yes ∧ frameMatches check_64cbf5323ab4_8 e = .yes ∧ e.excepted = .no ∧
      found check_64cbf5323ab4_8 e true = true ∧ found check_64cbf5323ab4_8 e false = false :=
  support_iff check_64cbf5323ab4_8 e
example : tests check_64cbf5323ab4_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第九条（节选）　公民应当自觉践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德，以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德，以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德，以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德。
主语或事项与履行记录
-/
def check_20b8f0a91543_9 : Rule :=
  ⟨"公民", .subject, "应当自觉践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德，以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德，以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德，以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德"⟩
theorem rule_20b8f0a91543_9 (e : Evidence) :
    review check_20b8f0a91543_9 e = .supports ↔ e.scope check_20b8f0a91543_9.lead = .yes ∧
      e.subject check_20b8f0a91543_9.lead = .yes ∧ frameMatches check_20b8f0a91543_9 e = .yes ∧ e.excepted = .no ∧
      found check_20b8f0a91543_9 e true = true ∧ found check_20b8f0a91543_9 e false = false :=
  support_iff check_20b8f0a91543_9 e
set_option maxRecDepth 4096 in
example : tests check_20b8f0a91543_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第十七条（节选）　村民提名候选人，应当从全体村民利益出发，推荐奉公守法、品行良好、公道正派、热心公益、具有一定文化水平和工作能力的村民为候选人。
主语或事项与履行记录
-/
def check_444f7ceef8f3_17 : Rule :=
  ⟨"村民提名候选人，", .subject, "应当从全体村民利益出发，推荐奉公守法、品行良好、公道正派、热心公益、具有一定文化水平和工作能力的村民为候选人"⟩
theorem rule_444f7ceef8f3_17 (e : Evidence) :
    review check_444f7ceef8f3_17 e = .supports ↔ e.scope check_444f7ceef8f3_17.lead = .yes ∧
      e.subject check_444f7ceef8f3_17.lead = .yes ∧ frameMatches check_444f7ceef8f3_17 e = .yes ∧ e.excepted = .no ∧
      found check_444f7ceef8f3_17 e true = true ∧ found check_444f7ceef8f3_17 e false = false :=
  support_iff check_444f7ceef8f3_17 e
example : tests check_444f7ceef8f3_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第十九条（节选）　参加候选人提名的选民应当超过全部选民的半数。
主语或事项与履行记录
-/
def check_444f7ceef8f3_19 : Rule :=
  ⟨"参加候选人提名的选民", .subject, "应当超过全部选民的半数"⟩
theorem rule_444f7ceef8f3_19 (e : Evidence) :
    review check_444f7ceef8f3_19 e = .supports ↔ e.scope check_444f7ceef8f3_19.lead = .yes ∧
      e.subject check_444f7ceef8f3_19.lead = .yes ∧ frameMatches check_444f7ceef8f3_19 e = .yes ∧ e.excepted = .no ∧
      found check_444f7ceef8f3_19 e true = true ∧ found check_444f7ceef8f3_19 e false = false :=
  support_iff check_444f7ceef8f3_19 e
example : tests check_444f7ceef8f3_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第二十六条（节选）　托幼园所招收儿童，应当查验其《健康证明》、《儿童保健手册》和《儿童预防接种证》。
主语或事项与履行记录
-/
def check_e4c371b8f299_26 : Rule :=
  ⟨"托幼园所招收儿童，", .subject, "应当查验其《健康证明》、《儿童保健手册》和《儿童预防接种证》"⟩
theorem rule_e4c371b8f299_26 (e : Evidence) :
    review check_e4c371b8f299_26 e = .supports ↔ e.scope check_e4c371b8f299_26.lead = .yes ∧
      e.subject check_e4c371b8f299_26.lead = .yes ∧ frameMatches check_e4c371b8f299_26 e = .yes ∧ e.excepted = .no ∧
      found check_e4c371b8f299_26 e true = true ∧ found check_e4c371b8f299_26 e false = false :=
  support_iff check_e4c371b8f299_26 e
example : tests check_e4c371b8f299_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第三条（节选）　水污染防治应当坚持统筹规划、预防为主、防治结合、综合治理、公众参与、损害担责的原则，优先保护饮用水水源，严格控制工业污染，防治城镇生活污染，减少农业农村污染，推进生态治理和修复，预防、控制和减少水环境污染和生态破坏。
主语或事项与履行记录
-/
def check_759fe2726129_3 : Rule :=
  ⟨"水污染防治", .subject, "应当坚持统筹规划、预防为主、防治结合、综合治理、公众参与、损害担责的原则，优先保护饮用水水源，严格控制工业污染，防治城镇生活污染，减少农业农村污染，推进生态治理和修复，预防、控制和减少水环境污染和生态破坏"⟩
theorem rule_759fe2726129_3 (e : Evidence) :
    review check_759fe2726129_3 e = .supports ↔ e.scope check_759fe2726129_3.lead = .yes ∧
      e.subject check_759fe2726129_3.lead = .yes ∧ frameMatches check_759fe2726129_3 e = .yes ∧ e.excepted = .no ∧
      found check_759fe2726129_3 e true = true ∧ found check_759fe2726129_3 e false = false :=
  support_iff check_759fe2726129_3 e
example : tests check_759fe2726129_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第十七条（节选）　省、市、县人民政府应当因地制宜开展河湖生态修复，恢复河湖水系的自然连通，防止人为导致河道断流、湖泊萎缩和功能退化，恢复生态用水，减少农业面源污染，改善江河、湖泊生态环境。
主语或事项与履行记录
-/
def check_5f86fcfe0080_17 : Rule :=
  ⟨"省、市、县人民政府", .subject, "应当因地制宜开展河湖生态修复，恢复河湖水系的自然连通，防止人为导致河道断流、湖泊萎缩和功能退化，恢复生态用水，减少农业面源污染，改善江河、湖泊生态环境"⟩
theorem rule_5f86fcfe0080_17 (e : Evidence) :
    review check_5f86fcfe0080_17 e = .supports ↔ e.scope check_5f86fcfe0080_17.lead = .yes ∧
      e.subject check_5f86fcfe0080_17.lead = .yes ∧ frameMatches check_5f86fcfe0080_17 e = .yes ∧ e.excepted = .no ∧
      found check_5f86fcfe0080_17 e true = true ∧ found check_5f86fcfe0080_17 e false = false :=
  support_iff check_5f86fcfe0080_17 e
example : tests check_5f86fcfe0080_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第二十五条（节选）　司法行政部门应当会同民政、农业农村、文化和旅游等部门，支持村（居）民委员会依托活动室、法律服务站、人民调解室、妇女议事会、评理说事点、法治宣传专栏、文化广场等场所，开展法治宣传教育，引导村（居）民依法制定村（居）民自治章程、村规民约，开展民主法治示范村、民主法治示范社区创建活动，推进基层法治建设。
主语或事项与履行记录
-/
def check_5723ff26baf8_25 : Rule :=
  ⟨"司法行政部门", .subject, "应当会同民政、农业农村、文化和旅游等部门，支持村（居）民委员会依托活动室、法律服务站、人民调解室、妇女议事会、评理说事点、法治宣传专栏、文化广场等场所，开展法治宣传教育，引导村（居）民依法制定村（居）民自治章程、村规民约，开展民主法治示范村、民主法治示范社区创建活动，推进基层法治建设"⟩
theorem rule_5723ff26baf8_25 (e : Evidence) :
    review check_5723ff26baf8_25 e = .supports ↔ e.scope check_5723ff26baf8_25.lead = .yes ∧
      e.subject check_5723ff26baf8_25.lead = .yes ∧ frameMatches check_5723ff26baf8_25 e = .yes ∧ e.excepted = .no ∧
      found check_5723ff26baf8_25 e true = true ∧ found check_5723ff26baf8_25 e false = false :=
  support_iff check_5723ff26baf8_25 e
set_option maxRecDepth 4096 in
example : tests check_5723ff26baf8_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第三十四条（节选）　省、市、县人民政府应当整合优化投诉举报平台，建立和完善统一高效的消费维权处理机制，规范处理消费者投诉举报程序，方便消费者反映诉求，及时向消费者反馈处理结果。
主语或事项与履行记录
-/
def check_7a9adcfda7c8_34 : Rule :=
  ⟨"省、市、县人民政府", .subject, "应当整合优化投诉举报平台，建立和完善统一高效的消费维权处理机制，规范处理消费者投诉举报程序，方便消费者反映诉求，及时向消费者反馈处理结果"⟩
theorem rule_7a9adcfda7c8_34 (e : Evidence) :
    review check_7a9adcfda7c8_34 e = .supports ↔ e.scope check_7a9adcfda7c8_34.lead = .yes ∧
      e.subject check_7a9adcfda7c8_34.lead = .yes ∧ frameMatches check_7a9adcfda7c8_34 e = .yes ∧ e.excepted = .no ∧
      found check_7a9adcfda7c8_34 e true = true ∧ found check_7a9adcfda7c8_34 e false = false :=
  support_iff check_7a9adcfda7c8_34 e
example : tests check_7a9adcfda7c8_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第三条（节选）　矛盾纠纷多元预防化解工作，应当注重完善党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系，建立健全和解、调解、仲裁、行政裁决、行政复议、诉讼、救济救助等矛盾纠纷解决途径相互衔接、协调联动的工作机制，及时有效预防化解各类矛盾纠纷。
主语或事项与履行记录
-/
def check_6eb7027b236e_3 : Rule :=
  ⟨"矛盾纠纷多元预防化解工作，", .subject, "应当注重完善党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系，建立健全和解、调解、仲裁、行政裁决、行政复议、诉讼、救济救助等矛盾纠纷解决途径相互衔接、协调联动的工作机制，及时有效预防化解各类矛盾纠纷"⟩
theorem rule_6eb7027b236e_3 (e : Evidence) :
    review check_6eb7027b236e_3 e = .supports ↔ e.scope check_6eb7027b236e_3.lead = .yes ∧
      e.subject check_6eb7027b236e_3.lead = .yes ∧ frameMatches check_6eb7027b236e_3 e = .yes ∧ e.excepted = .no ∧
      found check_6eb7027b236e_3 e true = true ∧ found check_6eb7027b236e_3 e false = false :=
  support_iff check_6eb7027b236e_3 e
set_option maxRecDepth 4096 in
example : tests check_6eb7027b236e_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省石油勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710653cdae762a
原文节选
第八条（节选）　石油勘探开发项目的环境污染防治设施，应当与主体工程同时设计、同时施工、同时投产使用。
主语或事项与履行记录
-/
def check_3003a132e844_8 : Rule :=
  ⟨"石油勘探开发项目的环境污染防治设施，", .subject, "应当与主体工程同时设计、同时施工、同时投产使用"⟩
theorem rule_3003a132e844_8 (e : Evidence) :
    review check_3003a132e844_8 e = .supports ↔ e.scope check_3003a132e844_8.lead = .yes ∧
      e.subject check_3003a132e844_8.lead = .yes ∧ frameMatches check_3003a132e844_8 e = .yes ∧ e.excepted = .no ∧
      found check_3003a132e844_8 e true = true ∧ found check_3003a132e844_8 e false = false :=
  support_iff check_3003a132e844_8 e
example : tests check_3003a132e844_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第二十七条（节选）　行政执法机关对其他行政执法机关依法实施的行政执法活动，应当在法定职权范围内予以协助或者配合。
主语或事项与履行记录
-/
def check_3c0159d4cd24_27 : Rule :=
  ⟨"行政执法机关对其他行政执法机关依法实施的行政执法活动，", .subject, "应当在法定职权范围内予以协助或者配合"⟩
theorem rule_3c0159d4cd24_27 (e : Evidence) :
    review check_3c0159d4cd24_27 e = .supports ↔ e.scope check_3c0159d4cd24_27.lead = .yes ∧
      e.subject check_3c0159d4cd24_27.lead = .yes ∧ frameMatches check_3c0159d4cd24_27 e = .yes ∧ e.excepted = .no ∧
      found check_3c0159d4cd24_27 e true = true ∧ found check_3c0159d4cd24_27 e false = false :=
  support_iff check_3c0159d4cd24_27 e
example : tests check_3c0159d4cd24_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第二十二条（节选）　客运班车应当进入指定的站场载客，按照公布的时间发车。
主语或事项与履行记录
-/
def check_6d5bdf5144eb_22 : Rule :=
  ⟨"客运班车", .subject, "应当进入指定的站场载客，按照公布的时间发车"⟩
theorem rule_6d5bdf5144eb_22 (e : Evidence) :
    review check_6d5bdf5144eb_22 e = .supports ↔ e.scope check_6d5bdf5144eb_22.lead = .yes ∧
      e.subject check_6d5bdf5144eb_22.lead = .yes ∧ frameMatches check_6d5bdf5144eb_22 e = .yes ∧ e.excepted = .no ∧
      found check_6d5bdf5144eb_22 e true = true ∧ found check_6d5bdf5144eb_22 e false = false :=
  support_iff check_6d5bdf5144eb_22 e
example : tests check_6d5bdf5144eb_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省防范和处置金融风险条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4
原文节选
第十三条（节选）　省农村信用社联合社应当根据省人民政府的授权，加强对农村合作金融机构（含农村商业银行、农村信用社）的行业管理和指导，完善风险治理架构，制定风险管理策略，健全风险管理制度体系。
主语或事项与履行记录
-/
def check_319c27a2b260_13 : Rule :=
  ⟨"省农村信用社联合社", .subject, "应当根据省人民政府的授权，加强对农村合作金融机构（含农村商业银行、农村信用社）的行业管理和指导，完善风险治理架构，制定风险管理策略，健全风险管理制度体系"⟩
theorem rule_319c27a2b260_13 (e : Evidence) :
    review check_319c27a2b260_13 e = .supports ↔ e.scope check_319c27a2b260_13.lead = .yes ∧
      e.subject check_319c27a2b260_13.lead = .yes ∧ frameMatches check_319c27a2b260_13 e = .yes ∧ e.excepted = .no ∧
      found check_319c27a2b260_13 e true = true ∧ found check_319c27a2b260_13 e false = false :=
  support_iff check_319c27a2b260_13 e
example : tests check_319c27a2b260_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第五十一条（节选）　乡镇人民代表大会的预算审查监督工作，应当结合本行政区域实际情况，参照本条例执行。
主语或事项与履行记录
-/
def check_1310e570443d_51 : Rule :=
  ⟨"乡镇人民代表大会的预算审查监督工作，", .subject, "应当结合本行政区域实际情况，参照本条例执行"⟩
theorem rule_1310e570443d_51 (e : Evidence) :
    review check_1310e570443d_51 e = .supports ↔ e.scope check_1310e570443d_51.lead = .yes ∧
      e.subject check_1310e570443d_51.lead = .yes ∧ frameMatches check_1310e570443d_51 e = .yes ∧ e.excepted = .no ∧
      found check_1310e570443d_51 e true = true ∧ found check_1310e570443d_51 e false = false :=
  support_iff check_1310e570443d_51 e
example : tests check_1310e570443d_51 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省风景名胜保护管理暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c942e2af9
原文节选
第十三条（节选）　经批准的风景名胜区规划具有法律效力，必须认真贯彻实施，任何单位和个人均无权改变。
主语或事项与履行记录
-/
def check_0fb4fa168b77_13 : Rule :=
  ⟨"经批准的风景名胜区规划具有法律效力，", .subject, "必须认真贯彻实施，任何单位和个人均无权改变"⟩
theorem rule_0fb4fa168b77_13 (e : Evidence) :
    review check_0fb4fa168b77_13 e = .supports ↔ e.scope check_0fb4fa168b77_13.lead = .yes ∧
      e.subject check_0fb4fa168b77_13.lead = .yes ∧ frameMatches check_0fb4fa168b77_13 e = .yes ∧ e.excepted = .no ∧
      found check_0fb4fa168b77_13 e true = true ∧ found check_0fb4fa168b77_13 e false = false :=
  support_iff check_0fb4fa168b77_13 e
example : tests check_0fb4fa168b77_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第二十条（节选）　安装有安全带的机动车的驾驶员和前排乘车人必须系安全带。
主语或事项与履行记录
-/
def check_8f1a263e830b_20 : Rule :=
  ⟨"安装有安全带的机动车的驾驶员和前排乘车人", .subject, "必须系安全带"⟩
theorem rule_8f1a263e830b_20 (e : Evidence) :
    review check_8f1a263e830b_20 e = .supports ↔ e.scope check_8f1a263e830b_20.lead = .yes ∧
      e.subject check_8f1a263e830b_20.lead = .yes ∧ frameMatches check_8f1a263e830b_20 e = .yes ∧ e.excepted = .no ∧
      found check_8f1a263e830b_20 e true = true ∧ found check_8f1a263e830b_20 e false = false :=
  support_iff check_8f1a263e830b_20 e
example : tests check_8f1a263e830b_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
