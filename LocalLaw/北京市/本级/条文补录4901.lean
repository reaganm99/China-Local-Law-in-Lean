import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第十七条（节选）　大型零售企业应当与供货企业就专利保护事项进行约定，明确双方的专利保护责任，预防假冒专利产品和专利侵权产品进入流通市场；专利产品的供货企业应当提供专利证书或者专利实施许可合同等相关证明材料。
两项义务分句核对
-/
def check_a8bf81800eda_17 : Rule :=
  ⟨⟨"大型零售企业", .must, "与供货企业就专利保护事项进行约定，明确双方的专利保护责任，预防假冒专利产品和专利侵权产品进入流通市场"⟩, ⟨"专利产品的供货企业", .must, "提供专利证书或者专利实施许可合同等相关证明材料"⟩⟩
theorem rule_a8bf81800eda_17 (e : Evidence) :
    review check_a8bf81800eda_17 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a8bf81800eda_17.first = .yes ∧ e.happened true check_a8bf81800eda_17.first = desired .must) ∧
      (e.applies false check_a8bf81800eda_17.second = .yes ∧ e.happened false check_a8bf81800eda_17.second = desired .must) :=
  both_iff check_a8bf81800eda_17 e
example : tests check_a8bf81800eda_17 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
原文节选
第十五条（节选）　学生应当遵守学校纪律和规章制度，服从学校的教育和管理，不得从事危及自身或者其他学生人身安全的活动。
先义务后禁止分句核对
-/
def check_d83eea7a6cd1_15 : Rule :=
  ⟨⟨"学生", .must, "遵守学校纪律和规章制度，服从学校的教育和管理"⟩, ⟨"学生", .mustNot, "从事危及自身或者其他学生人身安全的活动"⟩⟩
theorem rule_d83eea7a6cd1_15 (e : Evidence) :
    review check_d83eea7a6cd1_15 e = (.satisfied, .satisfied) ↔
      (e.applies true check_d83eea7a6cd1_15.first = .yes ∧ e.happened true check_d83eea7a6cd1_15.first = desired .must) ∧
      (e.applies false check_d83eea7a6cd1_15.second = .yes ∧ e.happened false check_d83eea7a6cd1_15.second = desired .mustNot) :=
  both_iff check_d83eea7a6cd1_15 e
example : tests check_d83eea7a6cd1_15 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第三十九条（节选）　人民政府、监察委员会、人民法院、人民检察院以及相关单位应当协助、配合执法检查组工作。法律、法规或者相关法律制度实施机关应当按照执法检查组的要求如实汇报情况和提供有关资料。
两项义务分句核对
-/
def check_40a96db71e92_39 : Rule :=
  ⟨⟨"人民政府、监察委员会、人民法院、人民检察院以及相关单位", .must, "协助、配合执法检查组工作"⟩, ⟨"法律、法规或者相关法律制度实施机关", .must, "按照执法检查组的要求如实汇报情况和提供有关资料"⟩⟩
theorem rule_40a96db71e92_39 (e : Evidence) :
    review check_40a96db71e92_39 e = (.satisfied, .satisfied) ↔
      (e.applies true check_40a96db71e92_39.first = .yes ∧ e.happened true check_40a96db71e92_39.first = desired .must) ∧
      (e.applies false check_40a96db71e92_39.second = .yes ∧ e.happened false check_40a96db71e92_39.second = desired .must) :=
  both_iff check_40a96db71e92_39 e
example : tests check_40a96db71e92_39 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第三十条（节选）　市和区、县人民政府教育督导机构应当依法对民办学校实行督导，促进提高办学质量。教育、劳动和社会保障行政部门应当加强对民办学校的日常监督，定期组织或者委托社会中介组织对民办学校办学水平和教育质量进行评估，并将评估结果向社会公布。
两项义务分句核对
-/
def check_637859406bb9_30 : Rule :=
  ⟨⟨"市和区、县人民政府教育督导机构", .must, "依法对民办学校实行督导，促进提高办学质量"⟩, ⟨"教育、劳动和社会保障行政部门", .must, "加强对民办学校的日常监督，定期组织或者委托社会中介组织对民办学校办学水平和教育质量进行评估，并将评估结果向社会公布"⟩⟩
theorem rule_637859406bb9_30 (e : Evidence) :
    review check_637859406bb9_30 e = (.satisfied, .satisfied) ↔
      (e.applies true check_637859406bb9_30.first = .yes ∧ e.happened true check_637859406bb9_30.first = desired .must) ∧
      (e.applies false check_637859406bb9_30.second = .yes ∧ e.happened false check_637859406bb9_30.second = desired .must) :=
  both_iff check_637859406bb9_30 e
example : tests check_637859406bb9_30 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第十六条（节选）　机动车所有人或者驾驶人应当对上道路行驶且排放检验不合格的机动车进行维修并复检。机动车排放检验机构应当对复检合格的机动车出具检验报告。
两项义务分句核对
-/
def check_bb673a918136_16 : Rule :=
  ⟨⟨"机动车所有人或者驾驶人", .must, "对上道路行驶且排放检验不合格的机动车进行维修并复检"⟩, ⟨"机动车排放检验机构", .must, "对复检合格的机动车出具检验报告"⟩⟩
theorem rule_bb673a918136_16 (e : Evidence) :
    review check_bb673a918136_16 e = (.satisfied, .satisfied) ↔
      (e.applies true check_bb673a918136_16.first = .yes ∧ e.happened true check_bb673a918136_16.first = desired .must) ∧
      (e.applies false check_bb673a918136_16.second = .yes ∧ e.happened false check_bb673a918136_16.second = desired .must) :=
  both_iff check_bb673a918136_16 e
example : tests check_bb673a918136_16 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第十二条（节选）　市和区湿地保护管理部门应当按照湿地保护发展规划制定湿地保护工程规划或者保护方案，组织恢复或者建设湿地，落实保护措施。园林绿化部门应当为恢复或者建设湿地提供技术指导和服务。
两项义务分句核对
-/
def check_89753a224609_12 : Rule :=
  ⟨⟨"市和区湿地保护管理部门", .must, "按照湿地保护发展规划制定湿地保护工程规划或者保护方案，组织恢复或者建设湿地，落实保护措施"⟩, ⟨"园林绿化部门", .must, "为恢复或者建设湿地提供技术指导和服务"⟩⟩
theorem rule_89753a224609_12 (e : Evidence) :
    review check_89753a224609_12 e = (.satisfied, .satisfied) ↔
      (e.applies true check_89753a224609_12.first = .yes ∧ e.happened true check_89753a224609_12.first = desired .must) ∧
      (e.applies false check_89753a224609_12.second = .yes ∧ e.happened false check_89753a224609_12.second = desired .must) :=
  both_iff check_89753a224609_12 e
example : tests check_89753a224609_12 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第二十九条（节选）　村民委员会或者村集体经济组织应当组织村民参加村庄绿化建设，组织村民对荒山、荒沟、荒丘、荒滩和村庄周围的空地、村庄内的闲置土地进行绿化，支持村民对住宅庭院和周边的空地进行绿化美化。园林绿化部门应当为村庄绿化建设提供技术服务。
两项义务分句核对
-/
def check_0073d439641f_29 : Rule :=
  ⟨⟨"村民委员会或者村集体经济组织", .must, "组织村民参加村庄绿化建设，组织村民对荒山、荒沟、荒丘、荒滩和村庄周围的空地、村庄内的闲置土地进行绿化，支持村民对住宅庭院和周边的空地进行绿化美化"⟩, ⟨"园林绿化部门", .must, "为村庄绿化建设提供技术服务"⟩⟩
theorem rule_0073d439641f_29 (e : Evidence) :
    review check_0073d439641f_29 e = (.satisfied, .satisfied) ↔
      (e.applies true check_0073d439641f_29.first = .yes ∧ e.happened true check_0073d439641f_29.first = desired .must) ∧
      (e.applies false check_0073d439641f_29.second = .yes ∧ e.happened false check_0073d439641f_29.second = desired .must) :=
  both_iff check_0073d439641f_29 e
example : tests check_0073d439641f_29 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
