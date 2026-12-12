import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文节选
第十四条（节选）　新建、扩建乡镇企业应当使用荒地、劣地和其他闲置地，凡不进入乡镇工业小区的，不得占用基本农田。
先义务后禁止分句核对
-/
def check_ec16154cc421_14 : Rule :=
  ⟨⟨"新建、扩建乡镇企业", .must, "使用荒地、劣地和其他闲置地，凡不进入乡镇工业小区的"⟩, ⟨"新建、扩建乡镇企业", .mustNot, "占用基本农田"⟩⟩
theorem rule_ec16154cc421_14 (e : Evidence) :
    review check_ec16154cc421_14 e = (.satisfied, .satisfied) ↔
      (e.applies true check_ec16154cc421_14.first = .yes ∧ e.happened true check_ec16154cc421_14.first = desired .must) ∧
      (e.applies false check_ec16154cc421_14.second = .yes ∧ e.happened false check_ec16154cc421_14.second = desired .mustNot) :=
  both_iff check_ec16154cc421_14 e
example : tests check_ec16154cc421_14 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第四十条（节选）　民政、自然资源和规划、住房城乡建设、城市管理等部门应当对社区养老服务设施的规划建设及使用情况进行监督检查。民政、财政、发展改革、审计等部门应当对养老服务政府补贴资金使用情况进行监督，保障资金安全。
两项义务分句核对
-/
def check_027ede070cb1_40 : Rule :=
  ⟨⟨"民政、自然资源和规划、住房城乡建设、城市管理等部门", .must, "对社区养老服务设施的规划建设及使用情况进行监督检查"⟩, ⟨"民政、财政、发展改革、审计等部门", .must, "对养老服务政府补贴资金使用情况进行监督，保障资金安全"⟩⟩
theorem rule_027ede070cb1_40 (e : Evidence) :
    review check_027ede070cb1_40 e = (.satisfied, .satisfied) ↔
      (e.applies true check_027ede070cb1_40.first = .yes ∧ e.happened true check_027ede070cb1_40.first = desired .must) ∧
      (e.applies false check_027ede070cb1_40.second = .yes ∧ e.happened false check_027ede070cb1_40.second = desired .must) :=
  both_iff check_027ede070cb1_40 e
example : tests check_027ede070cb1_40 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《淄博市散装水泥管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758c0b6bc958a4
原文节选
第十条（节选）　预拌混凝土、水泥制品以及预拌砂浆的生产企业应当全部使用散装水泥。施工企业应当配置相应的预拌砂浆储存、使用设备。
两项义务分句核对
-/
def check_a452a06586d9_10 : Rule :=
  ⟨⟨"预拌混凝土、水泥制品以及预拌砂浆的生产企业", .must, "全部使用散装水泥"⟩, ⟨"施工企业", .must, "配置相应的预拌砂浆储存、使用设备"⟩⟩
theorem rule_a452a06586d9_10 (e : Evidence) :
    review check_a452a06586d9_10 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a452a06586d9_10.first = .yes ∧ e.happened true check_a452a06586d9_10.first = desired .must) ∧
      (e.applies false check_a452a06586d9_10.second = .yes ∧ e.happened false check_a452a06586d9_10.second = desired .must) :=
  both_iff check_a452a06586d9_10 e
example : tests check_a452a06586d9_10 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《淄博市散装水泥管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758c0b6bc958a4
原文节选
第十一条（节选）　水泥、预拌混凝土、预拌砂浆和水泥制品的生产企业应当按照有关规定，向商务行政主管部门报送散装水泥生产、使用数据统计报表，不得瞒报、拒报。
先义务后禁止分句核对
-/
def check_a452a06586d9_11 : Rule :=
  ⟨⟨"水泥、预拌混凝土、预拌砂浆和水泥制品的生产企业", .must, "按照有关规定，向商务行政主管部门报送散装水泥生产、使用数据统计报表"⟩, ⟨"水泥、预拌混凝土、预拌砂浆和水泥制品的生产企业", .mustNot, "瞒报、拒报"⟩⟩
theorem rule_a452a06586d9_11 (e : Evidence) :
    review check_a452a06586d9_11 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a452a06586d9_11.first = .yes ∧ e.happened true check_a452a06586d9_11.first = desired .must) ∧
      (e.applies false check_a452a06586d9_11.second = .yes ∧ e.happened false check_a452a06586d9_11.second = desired .mustNot) :=
  both_iff check_a452a06586d9_11 e
example : tests check_a452a06586d9_11 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《淄博市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff
原文节选
第六条（节选）　市、区县人民政府及其有关部门应当采取多种形式开展水土保持宣传和教育工作，普及水土保持科学知识，增强公众的水土保持意识。新闻媒体应当开展水土保持知识宣传，对违反水土保持法律、法规的行为进行舆论监督。
两项义务分句核对
-/
def check_24f50eb6686a_6 : Rule :=
  ⟨⟨"市、区县人民政府及其有关部门", .must, "采取多种形式开展水土保持宣传和教育工作，普及水土保持科学知识，增强公众的水土保持意识"⟩, ⟨"新闻媒体", .must, "开展水土保持知识宣传，对违反水土保持法律、法规的行为进行舆论监督"⟩⟩
theorem rule_24f50eb6686a_6 (e : Evidence) :
    review check_24f50eb6686a_6 e = (.satisfied, .satisfied) ↔
      (e.applies true check_24f50eb6686a_6.first = .yes ∧ e.happened true check_24f50eb6686a_6.first = desired .must) ∧
      (e.applies false check_24f50eb6686a_6.second = .yes ∧ e.happened false check_24f50eb6686a_6.second = desired .must) :=
  both_iff check_24f50eb6686a_6 e
example : tests check_24f50eb6686a_6 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第三十九条（节选）　物业管理委员会应当在物业服务区域内显著位置公示成员名单。街道办事处、镇人民政府应当将成立物业管理委员会的情况告知区县城市管理部门。
两项义务分句核对
-/
def check_a19fcb1ab656_39 : Rule :=
  ⟨⟨"物业管理委员会", .must, "在物业服务区域内显著位置公示成员名单"⟩, ⟨"街道办事处、镇人民政府", .must, "将成立物业管理委员会的情况告知区县城市管理部门"⟩⟩
theorem rule_a19fcb1ab656_39 (e : Evidence) :
    review check_a19fcb1ab656_39 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a19fcb1ab656_39.first = .yes ∧ e.happened true check_a19fcb1ab656_39.first = desired .must) ∧
      (e.applies false check_a19fcb1ab656_39.second = .yes ∧ e.happened false check_a19fcb1ab656_39.second = desired .must) :=
  both_iff check_a19fcb1ab656_39 e
example : tests check_a19fcb1ab656_39 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第三十八条（节选）　住房城乡建设、商务、教育、文化和旅游、卫生健康等部门应当将电梯安全管理纳入本行业安全管理，组织开展现场监督检查，及时督促有关单位消除事故隐患。住房城乡建设部门应当依法对施工图审查机构就电梯设置、选型审查情况进行监督检查。
两项义务分句核对
-/
def check_67190466cbb5_38 : Rule :=
  ⟨⟨"住房城乡建设、商务、教育、文化和旅游、卫生健康等部门", .must, "将电梯安全管理纳入本行业安全管理，组织开展现场监督检查，及时督促有关单位消除事故隐患"⟩, ⟨"住房城乡建设部门", .must, "依法对施工图审查机构就电梯设置、选型审查情况进行监督检查"⟩⟩
theorem rule_67190466cbb5_38 (e : Evidence) :
    review check_67190466cbb5_38 e = (.satisfied, .satisfied) ↔
      (e.applies true check_67190466cbb5_38.first = .yes ∧ e.happened true check_67190466cbb5_38.first = desired .must) ∧
      (e.applies false check_67190466cbb5_38.second = .yes ∧ e.happened false check_67190466cbb5_38.second = desired .must) :=
  both_iff check_67190466cbb5_38 e
example : tests check_67190466cbb5_38 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
