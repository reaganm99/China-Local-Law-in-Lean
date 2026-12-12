import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第十九条（节选）　市人大常委会应当对拟任命人员进行相关的法律知识考试。有关部门应当将法律知识考试情况向市人大常委会会议报告或者说明。
两项义务分句核对
-/
def check_989fe93b7488_19 : Rule :=
  ⟨⟨"市人大常委会", .must, "对拟任命人员进行相关的法律知识考试"⟩, ⟨"有关部门", .must, "将法律知识考试情况向市人大常委会会议报告或者说明"⟩⟩
theorem rule_989fe93b7488_19 (e : Evidence) :
    review check_989fe93b7488_19 e = (.satisfied, .satisfied) ↔
      (e.applies true check_989fe93b7488_19.first = .yes ∧ e.happened true check_989fe93b7488_19.first = desired .must) ∧
      (e.applies false check_989fe93b7488_19.second = .yes ∧ e.happened false check_989fe93b7488_19.second = desired .must) :=
  both_iff check_989fe93b7488_19 e
example : tests check_989fe93b7488_19 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第三十条（节选）　法律、法规或者相关法律制度实施主管机关应当组织研究落实执法检查所提意见，采取整改措施，认真改进工作。市人大有关专门委员会或者常委会有关工作机构应当及时督促。
两项义务分句核对
-/
def check_9b878f7b56ad_30 : Rule :=
  ⟨⟨"法律、法规或者相关法律制度实施主管机关", .must, "组织研究落实执法检查所提意见，采取整改措施，认真改进工作"⟩, ⟨"市人大有关专门委员会或者常委会有关工作机构", .must, "及时督促"⟩⟩
theorem rule_9b878f7b56ad_30 (e : Evidence) :
    review check_9b878f7b56ad_30 e = (.satisfied, .satisfied) ↔
      (e.applies true check_9b878f7b56ad_30.first = .yes ∧ e.happened true check_9b878f7b56ad_30.first = desired .must) ∧
      (e.applies false check_9b878f7b56ad_30.second = .yes ∧ e.happened false check_9b878f7b56ad_30.second = desired .must) :=
  both_iff check_9b878f7b56ad_30 e
example : tests check_9b878f7b56ad_30 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第四十五条（节选）　市精神文明建设指导机构应当对各区、市级部门和有关单位精神文明建设情况进行考核；区精神文明建设指导机构应当对乡镇和街道、区属部门和有关单位精神文明建设情况进行考核。
两项义务分句核对
-/
def check_11b3d906f18f_45 : Rule :=
  ⟨⟨"市精神文明建设指导机构", .must, "对各区、市级部门和有关单位精神文明建设情况进行考核"⟩, ⟨"区精神文明建设指导机构", .must, "对乡镇和街道、区属部门和有关单位精神文明建设情况进行考核"⟩⟩
theorem rule_11b3d906f18f_45 (e : Evidence) :
    review check_11b3d906f18f_45 e = (.satisfied, .satisfied) ↔
      (e.applies true check_11b3d906f18f_45.first = .yes ∧ e.happened true check_11b3d906f18f_45.first = desired .must) ∧
      (e.applies false check_11b3d906f18f_45.second = .yes ∧ e.happened false check_11b3d906f18f_45.second = desired .must) :=
  both_iff check_11b3d906f18f_45 e
example : tests check_11b3d906f18f_45 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第三十七条（节选）　学生应当遵守学校规章制度，自觉接受学校的安全教育和管理，不得危及他人或者自身的安全。
先义务后禁止分句核对
-/
def check_3812ede41d41_37 : Rule :=
  ⟨⟨"学生", .must, "遵守学校规章制度，自觉接受学校的安全教育和管理"⟩, ⟨"学生", .mustNot, "危及他人或者自身的安全"⟩⟩
theorem rule_3812ede41d41_37 (e : Evidence) :
    review check_3812ede41d41_37 e = (.satisfied, .satisfied) ↔
      (e.applies true check_3812ede41d41_37.first = .yes ∧ e.happened true check_3812ede41d41_37.first = desired .must) ∧
      (e.applies false check_3812ede41d41_37.second = .yes ∧ e.happened false check_3812ede41d41_37.second = desired .mustNot) :=
  both_iff check_3812ede41d41_37 e
example : tests check_3812ede41d41_37 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第五十四条（节选）　代表应当采取多种方式经常听取人民群众对代表履职的意见，回答原选区选民或者原选举单位对代表工作和代表活动的询问，接受监督。代表应当以多种方式向原选区选民或者原选举单位报告履职情况。
两项义务分句核对
-/
def check_05ecc0f8c64e_54 : Rule :=
  ⟨⟨"代表", .must, "采取多种方式经常听取人民群众对代表履职的意见，回答原选区选民或者原选举单位对代表工作和代表活动的询问，接受监督"⟩, ⟨"代表", .must, "以多种方式向原选区选民或者原选举单位报告履职情况"⟩⟩
theorem rule_05ecc0f8c64e_54 (e : Evidence) :
    review check_05ecc0f8c64e_54 e = (.satisfied, .satisfied) ↔
      (e.applies true check_05ecc0f8c64e_54.first = .yes ∧ e.happened true check_05ecc0f8c64e_54.first = desired .must) ∧
      (e.applies false check_05ecc0f8c64e_54.second = .yes ∧ e.happened false check_05ecc0f8c64e_54.second = desired .must) :=
  both_iff check_05ecc0f8c64e_54 e
example : tests check_05ecc0f8c64e_54 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第二十四条（节选）　农业科研单位和高等院校应当发挥人才、成果、科研等优势，通过多种形式组织科研人员深入农村，促进农业科研成果的转化。农业科研单位和高等院校与各级国家农业技术推广机构应当密切协作，开展技术咨询、技术服务、技术开发，对农业生产中的技术难题联合进行科研攻关。
两项义务分句核对
-/
def check_dbe5e9489fa4_24 : Rule :=
  ⟨⟨"农业科研单位和高等院校", .must, "发挥人才、成果、科研等优势，通过多种形式组织科研人员深入农村，促进农业科研成果的转化"⟩, ⟨"农业科研单位和高等院校与各级国家农业技术推广机构", .must, "密切协作，开展技术咨询、技术服务、技术开发，对农业生产中的技术难题联合进行科研攻关"⟩⟩
theorem rule_dbe5e9489fa4_24 (e : Evidence) :
    review check_dbe5e9489fa4_24 e = (.satisfied, .satisfied) ↔
      (e.applies true check_dbe5e9489fa4_24.first = .yes ∧ e.happened true check_dbe5e9489fa4_24.first = desired .must) ∧
      (e.applies false check_dbe5e9489fa4_24.second = .yes ∧ e.happened false check_dbe5e9489fa4_24.second = desired .must) :=
  both_iff check_dbe5e9489fa4_24 e
example : tests check_dbe5e9489fa4_24 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第三十条（节选）　中学和中等职业学校应当重点指导父母或者其他监护人对未成年人进行社会生活指导、心理健康教育和职业规划指导，增强未成年人的社会责任意识和自我管理能力。特殊教育学校应当重点指导父母或者其他监护人帮助未成年人树立自尊、自信、自强、自立的精神和维护自身合法权益的意识，掌握适合未成年人的生活技能和学习方法，形成适应社会的基本能力。
两项义务分句核对
-/
def check_c3fd5a83cc88_30 : Rule :=
  ⟨⟨"中学和中等职业学校", .must, "重点指导父母或者其他监护人对未成年人进行社会生活指导、心理健康教育和职业规划指导，增强未成年人的社会责任意识和自我管理能力"⟩, ⟨"特殊教育学校", .must, "重点指导父母或者其他监护人帮助未成年人树立自尊、自信、自强、自立的精神和维护自身合法权益的意识，掌握适合未成年人的生活技能和学习方法，形成适应社会的基本能力"⟩⟩
theorem rule_c3fd5a83cc88_30 (e : Evidence) :
    review check_c3fd5a83cc88_30 e = (.satisfied, .satisfied) ↔
      (e.applies true check_c3fd5a83cc88_30.first = .yes ∧ e.happened true check_c3fd5a83cc88_30.first = desired .must) ∧
      (e.applies false check_c3fd5a83cc88_30.second = .yes ∧ e.happened false check_c3fd5a83cc88_30.second = desired .must) :=
  both_iff check_c3fd5a83cc88_30 e
example : tests check_c3fd5a83cc88_30 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第十五条（节选）　公有房屋所有人、经营管理人应当按照有关规定从房屋租金中提取房屋修缮资金，专款用于房屋修缮，不得挪作他用。
先义务后禁止分句核对
-/
def check_e762b438bbcc_15 : Rule :=
  ⟨⟨"公有房屋所有人、经营管理人", .must, "按照有关规定从房屋租金中提取房屋修缮资金，专款用于房屋修缮"⟩, ⟨"公有房屋所有人、经营管理人", .mustNot, "挪作他用"⟩⟩
theorem rule_e762b438bbcc_15 (e : Evidence) :
    review check_e762b438bbcc_15 e = (.satisfied, .satisfied) ↔
      (e.applies true check_e762b438bbcc_15.first = .yes ∧ e.happened true check_e762b438bbcc_15.first = desired .must) ∧
      (e.applies false check_e762b438bbcc_15.second = .yes ∧ e.happened false check_e762b438bbcc_15.second = desired .mustNot) :=
  both_iff check_e762b438bbcc_15 e
example : tests check_e762b438bbcc_15 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第五十三条（节选）　民营经济组织及其经营者应当自觉维护国家主权、安全和社会公共利益，维护国家形象，不得从事损害国家安全和国家利益的活动。
先义务后禁止分句核对
-/
def check_faf73ea8e947_53 : Rule :=
  ⟨⟨"民营经济组织及其经营者", .must, "自觉维护国家主权、安全和社会公共利益，维护国家形象"⟩, ⟨"民营经济组织及其经营者", .mustNot, "从事损害国家安全和国家利益的活动"⟩⟩
theorem rule_faf73ea8e947_53 (e : Evidence) :
    review check_faf73ea8e947_53 e = (.satisfied, .satisfied) ↔
      (e.applies true check_faf73ea8e947_53.first = .yes ∧ e.happened true check_faf73ea8e947_53.first = desired .must) ∧
      (e.applies false check_faf73ea8e947_53.second = .yes ∧ e.happened false check_faf73ea8e947_53.second = desired .mustNot) :=
  both_iff check_faf73ea8e947_53 e
example : tests check_faf73ea8e947_53 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第十条（节选）　企业事业单位和其他生产经营者应当防止、减少环境污染和生态破坏，对所造成的损害依法承担责任。公民应当增强生态环境保护意识，采取绿色、低碳、节俭的生活方式，自觉履行生态环境保护义务。
两项义务分句核对
-/
def check_bff3b40f8659_10 : Rule :=
  ⟨⟨"企业事业单位和其他生产经营者", .must, "防止、减少环境污染和生态破坏，对所造成的损害依法承担责任"⟩, ⟨"公民", .must, "增强生态环境保护意识，采取绿色、低碳、节俭的生活方式，自觉履行生态环境保护义务"⟩⟩
theorem rule_bff3b40f8659_10 (e : Evidence) :
    review check_bff3b40f8659_10 e = (.satisfied, .satisfied) ↔
      (e.applies true check_bff3b40f8659_10.first = .yes ∧ e.happened true check_bff3b40f8659_10.first = desired .must) ∧
      (e.applies false check_bff3b40f8659_10.second = .yes ∧ e.happened false check_bff3b40f8659_10.second = desired .must) :=
  both_iff check_bff3b40f8659_10 e
example : tests check_bff3b40f8659_10 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第二十四条（节选）　产生生活垃圾的单位和个人应当履行生活垃圾分类投放义务，将生活垃圾按照厨余垃圾、可回收物、有害垃圾、其他垃圾的分类标准分别投放至相应的收集容器，不得随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧。
先义务后禁止分句核对
-/
def check_97e8557f0368_24 : Rule :=
  ⟨⟨"产生生活垃圾的单位和个人", .must, "履行生活垃圾分类投放义务，将生活垃圾按照厨余垃圾、可回收物、有害垃圾、其他垃圾的分类标准分别投放至相应的收集容器"⟩, ⟨"产生生活垃圾的单位和个人", .mustNot, "随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧"⟩⟩
theorem rule_97e8557f0368_24 (e : Evidence) :
    review check_97e8557f0368_24 e = (.satisfied, .satisfied) ↔
      (e.applies true check_97e8557f0368_24.first = .yes ∧ e.happened true check_97e8557f0368_24.first = desired .must) ∧
      (e.applies false check_97e8557f0368_24.second = .yes ∧ e.happened false check_97e8557f0368_24.second = desired .mustNot) :=
  both_iff check_97e8557f0368_24 e
example : tests check_97e8557f0368_24 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第三十四条（节选）　承储地方政府粮食储备的企业应当保证地方政府粮食储备账实相符、账账相符，实行专仓储存、专人保管、专账记载，不得虚报、瞒报地方政府粮食储备数量、质量、品种。
先义务后禁止分句核对
-/
def check_23a30bbbffe6_34 : Rule :=
  ⟨⟨"承储地方政府粮食储备的企业", .must, "保证地方政府粮食储备账实相符、账账相符，实行专仓储存、专人保管、专账记载"⟩, ⟨"承储地方政府粮食储备的企业", .mustNot, "虚报、瞒报地方政府粮食储备数量、质量、品种"⟩⟩
theorem rule_23a30bbbffe6_34 (e : Evidence) :
    review check_23a30bbbffe6_34 e = (.satisfied, .satisfied) ↔
      (e.applies true check_23a30bbbffe6_34.first = .yes ∧ e.happened true check_23a30bbbffe6_34.first = desired .must) ∧
      (e.applies false check_23a30bbbffe6_34.second = .yes ∧ e.happened false check_23a30bbbffe6_34.second = desired .mustNot) :=
  both_iff check_23a30bbbffe6_34 e
example : tests check_23a30bbbffe6_34 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第四十八条（节选）　交通运输主管部门应当严格按照职责权限和程序对道路运输活动进行监督检查，制止和纠正违法行为，不得乱设卡、乱收费、乱罚款。
先义务后禁止分句核对
-/
def check_b31ded5f9ff3_48 : Rule :=
  ⟨⟨"交通运输主管部门", .must, "严格按照职责权限和程序对道路运输活动进行监督检查，制止和纠正违法行为"⟩, ⟨"交通运输主管部门", .mustNot, "乱设卡、乱收费、乱罚款"⟩⟩
theorem rule_b31ded5f9ff3_48 (e : Evidence) :
    review check_b31ded5f9ff3_48 e = (.satisfied, .satisfied) ↔
      (e.applies true check_b31ded5f9ff3_48.first = .yes ∧ e.happened true check_b31ded5f9ff3_48.first = desired .must) ∧
      (e.applies false check_b31ded5f9ff3_48.second = .yes ∧ e.happened false check_b31ded5f9ff3_48.second = desired .mustNot) :=
  both_iff check_b31ded5f9ff3_48 e
example : tests check_b31ded5f9ff3_48 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
