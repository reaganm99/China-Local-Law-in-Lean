import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《陕西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828f87c46188f
原文节选
第十八条（节选）　常务委员会组成人员应当依法秉公办事，保持清正廉洁，不得利用职务之便牟取不正当利益。
先义务后禁止分句核对
-/
def check_91fc532e592d_18 : Rule :=
  ⟨⟨"常务委员会组成人员", .must, "依法秉公办事，保持清正廉洁"⟩, ⟨"常务委员会组成人员", .mustNot, "利用职务之便牟取不正当利益"⟩⟩
theorem rule_91fc532e592d_18 (e : Evidence) :
    review check_91fc532e592d_18 e = (.satisfied, .satisfied) ↔
      (e.applies true check_91fc532e592d_18.first = .yes ∧ e.happened true check_91fc532e592d_18.first = desired .must) ∧
      (e.applies false check_91fc532e592d_18.second = .yes ∧ e.happened false check_91fc532e592d_18.second = desired .mustNot) :=
  both_iff check_91fc532e592d_18 e
example : tests check_91fc532e592d_18 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第二十八条（节选）　县级以上人民政府应当建立历史文化资源调查评估制度，在未完成历史文化资源调查评估前，不得征收、拆除区域内的建（构）筑物或者改变历史环境要素。
先义务后禁止分句核对
-/
def check_d3e0ed22b841_28 : Rule :=
  ⟨⟨"县级以上人民政府", .must, "建立历史文化资源调查评估制度，在未完成历史文化资源调查评估前"⟩, ⟨"县级以上人民政府", .mustNot, "征收、拆除区域内的建（构）筑物或者改变历史环境要素"⟩⟩
theorem rule_d3e0ed22b841_28 (e : Evidence) :
    review check_d3e0ed22b841_28 e = (.satisfied, .satisfied) ↔
      (e.applies true check_d3e0ed22b841_28.first = .yes ∧ e.happened true check_d3e0ed22b841_28.first = desired .must) ∧
      (e.applies false check_d3e0ed22b841_28.second = .yes ∧ e.happened false check_d3e0ed22b841_28.second = desired .mustNot) :=
  both_iff check_d3e0ed22b841_28 e
example : tests check_d3e0ed22b841_28 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第二十二条（节选）　项目法人或者建设单位应当按照审计机关规定的期限和要求执行审计决定，并根据审计报告和审计决定进行整改。国家建设项目主管部门应当督促项目法人或者建设单位进行整改。
两项义务分句核对
-/
def check_17f1625481ff_22 : Rule :=
  ⟨⟨"项目法人或者建设单位", .must, "按照审计机关规定的期限和要求执行审计决定，并根据审计报告和审计决定进行整改"⟩, ⟨"国家建设项目主管部门", .must, "督促项目法人或者建设单位进行整改"⟩⟩
theorem rule_17f1625481ff_22 (e : Evidence) :
    review check_17f1625481ff_22 e = (.satisfied, .satisfied) ↔
      (e.applies true check_17f1625481ff_22.first = .yes ∧ e.happened true check_17f1625481ff_22.first = desired .must) ∧
      (e.applies false check_17f1625481ff_22.second = .yes ∧ e.happened false check_17f1625481ff_22.second = desired .must) :=
  both_iff check_17f1625481ff_22 e
example : tests check_17f1625481ff_22 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第八条（节选）　城市人民政府应当将市政公用设施的建设纳入国土空间规划、国民经济和社会发展计划。市政公用设施主管部门应当根据城市经济、社会发展的需要和国土空间规划的要求，会同有关部门编制市政公用设施建设的专项规划和年度实施计划，经批准后组织实施。
两项义务分句核对
-/
def check_791e915abcf8_8 : Rule :=
  ⟨⟨"城市人民政府", .must, "将市政公用设施的建设纳入国土空间规划、国民经济和社会发展计划"⟩, ⟨"市政公用设施主管部门", .must, "根据城市经济、社会发展的需要和国土空间规划的要求，会同有关部门编制市政公用设施建设的专项规划和年度实施计划，经批准后组织实施"⟩⟩
theorem rule_791e915abcf8_8 (e : Evidence) :
    review check_791e915abcf8_8 e = (.satisfied, .satisfied) ↔
      (e.applies true check_791e915abcf8_8.first = .yes ∧ e.happened true check_791e915abcf8_8.first = desired .must) ∧
      (e.applies false check_791e915abcf8_8.second = .yes ∧ e.happened false check_791e915abcf8_8.second = desired .must) :=
  both_iff check_791e915abcf8_8 e
example : tests check_791e915abcf8_8 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第二十三条（节选）　生产经营单位应当为从业人员提供符合国家标准或者行业标准的劳动防护用品，并教育、督促从业人员正确佩戴、使用，不得以货币形式或者其他物品替代。
先义务后禁止分句核对
-/
def check_a97f9804cb12_23 : Rule :=
  ⟨⟨"生产经营单位", .must, "为从业人员提供符合国家标准或者行业标准的劳动防护用品，并教育、督促从业人员正确佩戴、使用"⟩, ⟨"生产经营单位", .mustNot, "以货币形式或者其他物品替代"⟩⟩
theorem rule_a97f9804cb12_23 (e : Evidence) :
    review check_a97f9804cb12_23 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a97f9804cb12_23.first = .yes ∧ e.happened true check_a97f9804cb12_23.first = desired .must) ∧
      (e.applies false check_a97f9804cb12_23.second = .yes ∧ e.happened false check_a97f9804cb12_23.second = desired .mustNot) :=
  both_iff check_a97f9804cb12_23 e
example : tests check_a97f9804cb12_23 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第八条（节选）　民政部门应当将登记情况告知负责审查的宗教事务行政管理部门。宗教事务行政管理部门应当将准予登记的情况，报上一级宗教事务行政管理部门备案。
两项义务分句核对
-/
def check_c35710361adb_8 : Rule :=
  ⟨⟨"民政部门", .must, "将登记情况告知负责审查的宗教事务行政管理部门"⟩, ⟨"宗教事务行政管理部门", .must, "将准予登记的情况，报上一级宗教事务行政管理部门备案"⟩⟩
theorem rule_c35710361adb_8 (e : Evidence) :
    review check_c35710361adb_8 e = (.satisfied, .satisfied) ↔
      (e.applies true check_c35710361adb_8.first = .yes ∧ e.happened true check_c35710361adb_8.first = desired .must) ∧
      (e.applies false check_c35710361adb_8.second = .yes ∧ e.happened false check_c35710361adb_8.second = desired .must) :=
  both_iff check_c35710361adb_8 e
example : tests check_c35710361adb_8 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
原文节选
第五条（节选）　县级以上人民政府应当将农村土地承包经营及管理和农村土地承包经营纠纷仲裁工作所需费用，纳入本级财政预算，不得以任何名义向农民收取。
先义务后禁止分句核对
-/
def check_f9e96bf302b1_5 : Rule :=
  ⟨⟨"县级以上人民政府", .must, "将农村土地承包经营及管理和农村土地承包经营纠纷仲裁工作所需费用，纳入本级财政预算"⟩, ⟨"县级以上人民政府", .mustNot, "以任何名义向农民收取"⟩⟩
theorem rule_f9e96bf302b1_5 (e : Evidence) :
    review check_f9e96bf302b1_5 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f9e96bf302b1_5.first = .yes ∧ e.happened true check_f9e96bf302b1_5.first = desired .must) ∧
      (e.applies false check_f9e96bf302b1_5.second = .yes ∧ e.happened false check_f9e96bf302b1_5.second = desired .mustNot) :=
  both_iff check_f9e96bf302b1_5 e
example : tests check_f9e96bf302b1_5 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第三十二条（节选）　人民政府、监察委员会、人民法院、人民检察院以及相关单位应当配合执法检查组开展工作，如实全面报告法律、法规或者相关法律制度的实施情况，按照执法检查组的要求安排实地检查，如实全面提供有关情况和资料，回答询问，不得隐匿实情。
先义务后禁止分句核对
-/
def check_221747cf4789_32 : Rule :=
  ⟨⟨"人民政府、监察委员会、人民法院、人民检察院以及相关单位", .must, "配合执法检查组开展工作，如实全面报告法律、法规或者相关法律制度的实施情况，按照执法检查组的要求安排实地检查，如实全面提供有关情况和资料，回答询问"⟩, ⟨"人民政府、监察委员会、人民法院、人民检察院以及相关单位", .mustNot, "隐匿实情"⟩⟩
theorem rule_221747cf4789_32 (e : Evidence) :
    review check_221747cf4789_32 e = (.satisfied, .satisfied) ↔
      (e.applies true check_221747cf4789_32.first = .yes ∧ e.happened true check_221747cf4789_32.first = desired .must) ∧
      (e.applies false check_221747cf4789_32.second = .yes ∧ e.happened false check_221747cf4789_32.second = desired .mustNot) :=
  both_iff check_221747cf4789_32 e
example : tests check_221747cf4789_32 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第五十四条（节选）　〔保险理赔〕保险机构应当为突发事件发生地的投保人办理理赔手续提供便利条件，主动及时按照合同约定做好保险理赔工作。突发事件发生地的县级以上人民政府及其有关部门、乡镇人民政府、街道办事处、居民委员会、村民委员会、有关单位应当为投保人出具办理保险理赔的相关证明。
两项义务分句核对
-/
def check_8aee92e0b832_54 : Rule :=
  ⟨⟨"〔保险理赔〕保险机构", .must, "为突发事件发生地的投保人办理理赔手续提供便利条件，主动及时按照合同约定做好保险理赔工作"⟩, ⟨"突发事件发生地的县级以上人民政府及其有关部门、乡镇人民政府、街道办事处、居民委员会、村民委员会、有关单位", .must, "为投保人出具办理保险理赔的相关证明"⟩⟩
theorem rule_8aee92e0b832_54 (e : Evidence) :
    review check_8aee92e0b832_54 e = (.satisfied, .satisfied) ↔
      (e.applies true check_8aee92e0b832_54.first = .yes ∧ e.happened true check_8aee92e0b832_54.first = desired .must) ∧
      (e.applies false check_8aee92e0b832_54.second = .yes ∧ e.happened false check_8aee92e0b832_54.second = desired .must) :=
  both_iff check_8aee92e0b832_54 e
example : tests check_8aee92e0b832_54 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第三十二条（节选）　施工单位应当将建设单位给付的安全文明施工措施费，用于施工安全防护用品（具）以及设施的采购和更新、安全施工措施的落实、安全生产条件的改善等，不得挪作他用。
先义务后禁止分句核对
-/
def check_942a65b11222_32 : Rule :=
  ⟨⟨"施工单位", .must, "将建设单位给付的安全文明施工措施费，用于施工安全防护用品（具）以及设施的采购和更新、安全施工措施的落实、安全生产条件的改善等"⟩, ⟨"施工单位", .mustNot, "挪作他用"⟩⟩
theorem rule_942a65b11222_32 (e : Evidence) :
    review check_942a65b11222_32 e = (.satisfied, .satisfied) ↔
      (e.applies true check_942a65b11222_32.first = .yes ∧ e.happened true check_942a65b11222_32.first = desired .must) ∧
      (e.applies false check_942a65b11222_32.second = .yes ∧ e.happened false check_942a65b11222_32.second = desired .mustNot) :=
  both_iff check_942a65b11222_32 e
example : tests check_942a65b11222_32 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第三十四条（节选）　施工单位应当建立健全教育培训制度，加强对管理人员和作业人员的专业技能和安全生产培训，未经教育培训或者考核不合格的人员，不得上岗作业。
先义务后禁止分句核对
-/
def check_942a65b11222_34 : Rule :=
  ⟨⟨"施工单位", .must, "建立健全教育培训制度，加强对管理人员和作业人员的专业技能和安全生产培训，未经教育培训或者考核不合格的人员"⟩, ⟨"施工单位", .mustNot, "上岗作业"⟩⟩
theorem rule_942a65b11222_34 (e : Evidence) :
    review check_942a65b11222_34 e = (.satisfied, .satisfied) ↔
      (e.applies true check_942a65b11222_34.first = .yes ∧ e.happened true check_942a65b11222_34.first = desired .must) ∧
      (e.applies false check_942a65b11222_34.second = .yes ∧ e.happened false check_942a65b11222_34.second = desired .mustNot) :=
  both_iff check_942a65b11222_34 e
example : tests check_942a65b11222_34 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第三十六条（节选）　交通运输主管部门应当综合考虑水深、落差、流速等因素，科学合理的划定漂流水域。漂流经营者应当对其漂流经营活动的安全负责。
两项义务分句核对
-/
def check_6a6d80b280cc_36 : Rule :=
  ⟨⟨"交通运输主管部门", .must, "综合考虑水深、落差、流速等因素，科学合理的划定漂流水域"⟩, ⟨"漂流经营者", .must, "对其漂流经营活动的安全负责"⟩⟩
theorem rule_6a6d80b280cc_36 (e : Evidence) :
    review check_6a6d80b280cc_36 e = (.satisfied, .satisfied) ↔
      (e.applies true check_6a6d80b280cc_36.first = .yes ∧ e.happened true check_6a6d80b280cc_36.first = desired .must) ∧
      (e.applies false check_6a6d80b280cc_36.second = .yes ∧ e.happened false check_6a6d80b280cc_36.second = desired .must) :=
  both_iff check_6a6d80b280cc_36 e
example : tests check_6a6d80b280cc_36 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第八条（节选）　节能服务机构应当公正、客观地为用能单位提供节能咨询、设计、评估、检测、审计、认证等服务。行业协会应当按照法律法规的规定，在行业节能规划的制定和实施、节能技术推广、能源消费统计、能效水平对标、节能宣传培训和信息咨询等方面发挥作用。
两项义务分句核对
-/
def check_4c1341e9c87e_8 : Rule :=
  ⟨⟨"节能服务机构", .must, "公正、客观地为用能单位提供节能咨询、设计、评估、检测、审计、认证等服务"⟩, ⟨"行业协会", .must, "按照法律法规的规定，在行业节能规划的制定和实施、节能技术推广、能源消费统计、能效水平对标、节能宣传培训和信息咨询等方面发挥作用"⟩⟩
theorem rule_4c1341e9c87e_8 (e : Evidence) :
    review check_4c1341e9c87e_8 e = (.satisfied, .satisfied) ↔
      (e.applies true check_4c1341e9c87e_8.first = .yes ∧ e.happened true check_4c1341e9c87e_8.first = desired .must) ∧
      (e.applies false check_4c1341e9c87e_8.second = .yes ∧ e.happened false check_4c1341e9c87e_8.second = desired .must) :=
  both_iff check_4c1341e9c87e_8 e
example : tests check_4c1341e9c87e_8 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第三十二条（节选）　公共机构应当按照国家有关强制采购或者优先采购的规定，采购列入节能产品、设备政府采购名录和环境标志产品政府采购名录中的产品、设备，不得采购国家明令淘汰的用能产品、设备。
先义务后禁止分句核对
-/
def check_4c1341e9c87e_32 : Rule :=
  ⟨⟨"公共机构", .must, "按照国家有关强制采购或者优先采购的规定，采购列入节能产品、设备政府采购名录和环境标志产品政府采购名录中的产品、设备"⟩, ⟨"公共机构", .mustNot, "采购国家明令淘汰的用能产品、设备"⟩⟩
theorem rule_4c1341e9c87e_32 (e : Evidence) :
    review check_4c1341e9c87e_32 e = (.satisfied, .satisfied) ↔
      (e.applies true check_4c1341e9c87e_32.first = .yes ∧ e.happened true check_4c1341e9c87e_32.first = desired .must) ∧
      (e.applies false check_4c1341e9c87e_32.second = .yes ∧ e.happened false check_4c1341e9c87e_32.second = desired .mustNot) :=
  both_iff check_4c1341e9c87e_32 e
example : tests check_4c1341e9c87e_32 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
