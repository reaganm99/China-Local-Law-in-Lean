import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第四十九条（节选）　县级以上地方人民政府应当依托政务服务大厅和一体化政务服务平台，为中小企业办理行政许可以及其他政务服务事项提供便捷服务。
同句分段核对义务与可选行为
-/
def check_9d2013bf8d66_49 : Rule :=
  ⟨⟨"县级以上地方人民政府", .duty, "依托政务服务大厅和一体化政务服务平台"⟩, ⟨"为中小企业办理行政许", .option, "及其他政务服务事项提供便捷服务"⟩⟩
theorem rule_9d2013bf8d66_49 (a b : Evidence) :
    review check_9d2013bf8d66_49 a b =
      (interpret check_9d2013bf8d66_49.first.mode .yes, interpret check_9d2013bf8d66_49.second.mode .yes) ↔
      (a.applies check_9d2013bf8d66_49.first = .yes ∧ a.occurrence check_9d2013bf8d66_49.first = .yes) ∧
      (b.applies check_9d2013bf8d66_49.second = .yes ∧ b.occurrence check_9d2013bf8d66_49.second = .yes) :=
  review_iff check_9d2013bf8d66_49 a b
example : tests check_9d2013bf8d66_49 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第三十条（节选）　省交通运输主管部门对监督管理职责存在争议的跨设区的市的独立桥梁、隧道工程，应当指定交通建设工程监督机构；对工程技术难度大的特定公路、水运建设工程，可以指定交通建设工程监督机构。
同句分段核对义务与可选行为
-/
def check_9b3bd28c1598_30 : Rule :=
  ⟨⟨"省交通运输主管部门对监督管理职责存在争议的跨设区的市的独立桥梁、隧道工程，", .duty, "指定交通建设工程监督机构"⟩, ⟨"对工程技术难度大的特定公路、水运建设工程，", .option, "指定交通建设工程监督机构"⟩⟩
theorem rule_9b3bd28c1598_30 (a b : Evidence) :
    review check_9b3bd28c1598_30 a b =
      (interpret check_9b3bd28c1598_30.first.mode .yes, interpret check_9b3bd28c1598_30.second.mode .yes) ↔
      (a.applies check_9b3bd28c1598_30.first = .yes ∧ a.occurrence check_9b3bd28c1598_30.first = .yes) ∧
      (b.applies check_9b3bd28c1598_30.second = .yes ∧ b.occurrence check_9b3bd28c1598_30.second = .yes) :=
  review_iff check_9b3bd28c1598_30 a b
example : tests check_9b3bd28c1598_30 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第四条（节选）　承包方对承包的土地享有占有、使用、收益的权利，有权自主组织生产经营和处置产品，有权依法互换、转让土地承包经营权和依法流转土地经营权。
同句分段核对权利与权利
-/
def check_39d80c234802_4 : Rule :=
  ⟨⟨"承包方对承包的土地享有占有、使用、收益的权利，", .right, "自主组织生产经营和处置产品"⟩, ⟨"", .right, "依法互换、转让土地承包经营权和依法流转土地经营权"⟩⟩
theorem rule_39d80c234802_4 (a b : Evidence) :
    review check_39d80c234802_4 a b =
      (interpret check_39d80c234802_4.first.mode .yes, interpret check_39d80c234802_4.second.mode .yes) ↔
      (a.applies check_39d80c234802_4.first = .yes ∧ a.occurrence check_39d80c234802_4.first = .yes) ∧
      (b.applies check_39d80c234802_4.second = .yes ∧ b.occurrence check_39d80c234802_4.second = .yes) :=
  review_iff check_39d80c234802_4 a b
example : tests check_39d80c234802_4 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第十条（节选）　农村集体经济组织的理事会成员与监事会成员不得互相兼任，财务人员及其近亲属、理事会成员近亲属不得担任监事会成员。
同句分段核对禁止与禁止
-/
def check_59d375b99fa9_10 : Rule :=
  ⟨⟨"农村集体经济组织的理事会成员与监事会成员", .ban, "互相兼任"⟩, ⟨"财务人员及其近亲属、理事会成员近亲属", .ban, "担任监事会成员"⟩⟩
theorem rule_59d375b99fa9_10 (a b : Evidence) :
    review check_59d375b99fa9_10 a b =
      (interpret check_59d375b99fa9_10.first.mode .yes, interpret check_59d375b99fa9_10.second.mode .yes) ↔
      (a.applies check_59d375b99fa9_10.first = .yes ∧ a.occurrence check_59d375b99fa9_10.first = .yes) ∧
      (b.applies check_59d375b99fa9_10.second = .yes ∧ b.occurrence check_59d375b99fa9_10.second = .yes) :=
  review_iff check_59d375b99fa9_10 a b
example : tests check_59d375b99fa9_10 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第十五条（节选）　监事会成员应当在本集体经济组织成员中选举产生，其中应当有具备财务、管理知识的人员。
同句分段核对义务与义务
-/
def check_59d375b99fa9_15 : Rule :=
  ⟨⟨"监事会成员", .duty, "在本集体经济组织成员中选举产生"⟩, ⟨"其中", .duty, "有具备财务、管理知识的人员"⟩⟩
theorem rule_59d375b99fa9_15 (a b : Evidence) :
    review check_59d375b99fa9_15 a b =
      (interpret check_59d375b99fa9_15.first.mode .yes, interpret check_59d375b99fa9_15.second.mode .yes) ↔
      (a.applies check_59d375b99fa9_15.first = .yes ∧ a.occurrence check_59d375b99fa9_15.first = .yes) ∧
      (b.applies check_59d375b99fa9_15.second = .yes ∧ b.occurrence check_59d375b99fa9_15.second = .yes) :=
  review_iff check_59d375b99fa9_15 a b
example : tests check_59d375b99fa9_15 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第十九条（节选）　高新技术企业应当不断增加对科技开发的投入，其研究开发费用占销售收入的比例应当符合国家有关规定。
同句分段核对义务与义务
-/
def check_84326c0042c0_19 : Rule :=
  ⟨⟨"高新技术企业", .duty, "不断增加对科技开发的投入"⟩, ⟨"其研究开发费用占销售收入的比例", .duty, "符合国家有关规定"⟩⟩
theorem rule_84326c0042c0_19 (a b : Evidence) :
    review check_84326c0042c0_19 a b =
      (interpret check_84326c0042c0_19.first.mode .yes, interpret check_84326c0042c0_19.second.mode .yes) ↔
      (a.applies check_84326c0042c0_19.first = .yes ∧ a.occurrence check_84326c0042c0_19.first = .yes) ∧
      (b.applies check_84326c0042c0_19.second = .yes ∧ b.occurrence check_84326c0042c0_19.second = .yes) :=
  review_iff check_84326c0042c0_19 a b
example : tests check_84326c0042c0_19 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第十一条（节选）　建筑设计为独立成套的房屋不得分割转让，配套使用的房屋附属设施、设备及共用部位不得单独分割转让。
同句分段核对禁止与禁止
-/
def check_6f9de4c4238f_11 : Rule :=
  ⟨⟨"建筑设计为独立成套的房屋", .ban, "分割转让"⟩, ⟨"配套使用的房屋附属设施、设备及共用部位", .ban, "单独分割转让"⟩⟩
theorem rule_6f9de4c4238f_11 (a b : Evidence) :
    review check_6f9de4c4238f_11 a b =
      (interpret check_6f9de4c4238f_11.first.mode .yes, interpret check_6f9de4c4238f_11.second.mode .yes) ↔
      (a.applies check_6f9de4c4238f_11.first = .yes ∧ a.occurrence check_6f9de4c4238f_11.first = .yes) ∧
      (b.applies check_6f9de4c4238f_11.second = .yes ∧ b.occurrence check_6f9de4c4238f_11.second = .yes) :=
  review_iff check_6f9de4c4238f_11 a b
example : tests check_6f9de4c4238f_11 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第十三条（节选）　代表在人民代表大会会议期间审议议案和报告时，可以口头或者书面向本级有关国家机关提出询问，有关国家机关负责人或者负责人员应当回答询问。
同句分段核对可选行为与义务
-/
def check_082aca1a2496_13 : Rule :=
  ⟨⟨"代表在人民代表大会会议期间审议议案和报告时，", .option, "口头或者书面向本级有关国家机关提出询问"⟩, ⟨"有关国家机关负责人或者负责人员", .duty, "回答询问"⟩⟩
theorem rule_082aca1a2496_13 (a b : Evidence) :
    review check_082aca1a2496_13 a b =
      (interpret check_082aca1a2496_13.first.mode .yes, interpret check_082aca1a2496_13.second.mode .yes) ↔
      (a.applies check_082aca1a2496_13.first = .yes ∧ a.occurrence check_082aca1a2496_13.first = .yes) ∧
      (b.applies check_082aca1a2496_13.second = .yes ∧ b.occurrence check_082aca1a2496_13.second = .yes) :=
  review_iff check_082aca1a2496_13 a b
example : tests check_082aca1a2496_13 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《江苏省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c83baf091d
原文节选
第十五条（节选）　公民姓名中的姓可以保留和使用异体字，名应当使用规范汉字。
同句分段核对可选行为与义务
-/
def check_19eec91bc319_15 : Rule :=
  ⟨⟨"公民姓名中的姓", .option, "保留和使用异体字"⟩, ⟨"名", .duty, "使用规范汉字"⟩⟩
theorem rule_19eec91bc319_15 (a b : Evidence) :
    review check_19eec91bc319_15 a b =
      (interpret check_19eec91bc319_15.first.mode .yes, interpret check_19eec91bc319_15.second.mode .yes) ↔
      (a.applies check_19eec91bc319_15.first = .yes ∧ a.occurrence check_19eec91bc319_15.first = .yes) ∧
      (b.applies check_19eec91bc319_15.second = .yes ∧ b.occurrence check_19eec91bc319_15.second = .yes) :=
  review_iff check_19eec91bc319_15 a b
example : tests check_19eec91bc319_15 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第三十九条（节选）　提出罢免要求或者罢免建议者，应当到村民会议作出说明并回答咨询，被提出罢免的村民委员会成员有权出席会议进行申辩或者书面提出申辩意见。
同句分段核对义务与权利
-/
def check_64d5cea611c1_39 : Rule :=
  ⟨⟨"提出罢免要求或者罢免建议者，", .duty, "到村民会议作出说明并回答咨询"⟩, ⟨"被提出罢免的村民委员会成员", .right, "出席会议进行申辩或者书面提出申辩意见"⟩⟩
theorem rule_64d5cea611c1_39 (a b : Evidence) :
    review check_64d5cea611c1_39 a b =
      (interpret check_64d5cea611c1_39.first.mode .yes, interpret check_64d5cea611c1_39.second.mode .yes) ↔
      (a.applies check_64d5cea611c1_39.first = .yes ∧ a.occurrence check_64d5cea611c1_39.first = .yes) ∧
      (b.applies check_64d5cea611c1_39.second = .yes ∧ b.occurrence check_64d5cea611c1_39.second = .yes) :=
  review_iff check_64d5cea611c1_39 a b
example : tests check_64d5cea611c1_39 =
    [.performed, .notExercised, .absent, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .performed] := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第二十一条（节选）　无偿使用测绘成果的单位，不得将该测绘成果用于营利活动，并应当向测绘地理信息主管部门无偿提供本单位掌握的可用于基础测绘更新的资料。
同句分段核对禁止与义务
-/
def check_c6c452e0011e_21 : Rule :=
  ⟨⟨"无偿使用测绘成果的单位，", .ban, "将该测绘成果用于营利活动"⟩, ⟨"并", .duty, "向测绘地理信息主管部门无偿提供本单位掌握的可用于基础测绘更新的资料"⟩⟩
theorem rule_c6c452e0011e_21 (a b : Evidence) :
    review check_c6c452e0011e_21 a b =
      (interpret check_c6c452e0011e_21.first.mode .yes, interpret check_c6c452e0011e_21.second.mode .yes) ↔
      (a.applies check_c6c452e0011e_21.first = .yes ∧ a.occurrence check_c6c452e0011e_21.first = .yes) ∧
      (b.applies check_c6c452e0011e_21.second = .yes ∧ b.occurrence check_c6c452e0011e_21.second = .yes) :=
  review_iff check_c6c452e0011e_21 a b
example : tests check_c6c452e0011e_21 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第二十五条（节选）　任何单位和个人干涉独立填报的，统计调查对象有权抵制，并可以向地方各级人民政府、政府统计机构或者监察机关等有关部门举报。
同句分段核对权利与可选行为
-/
def check_b2af5621c42d_25 : Rule :=
  ⟨⟨"任何单位和个人干涉独立填报的，统计调查对象", .right, "抵制"⟩, ⟨"并", .option, "向地方各级人民政府、政府统计机构或者监察机关等有关部门举报"⟩⟩
theorem rule_b2af5621c42d_25 (a b : Evidence) :
    review check_b2af5621c42d_25 a b =
      (interpret check_b2af5621c42d_25.first.mode .yes, interpret check_b2af5621c42d_25.second.mode .yes) ↔
      (a.applies check_b2af5621c42d_25.first = .yes ∧ a.occurrence check_b2af5621c42d_25.first = .yes) ∧
      (b.applies check_b2af5621c42d_25.second = .yes ∧ b.occurrence check_b2af5621c42d_25.second = .yes) :=
  review_iff check_b2af5621c42d_25 a b
example : tests check_b2af5621c42d_25 =
    [.exercised, .unused, .notExercised, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .exercised] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第五十三条（节选）　公共汽车在公交专用道内行驶，遇到转弯或者遇有障碍时，可以临时借用其他车道行驶，转弯或者超越障碍后应当及时驶回公交专用道。
同句分段核对可选行为与义务
-/
def check_ea992f929534_53 : Rule :=
  ⟨⟨"公共汽车在公交专用道内行驶，遇到转弯或者遇有障碍时，", .option, "临时借用其他车道行驶"⟩, ⟨"转弯或者超越障碍后", .duty, "及时驶回公交专用道"⟩⟩
theorem rule_ea992f929534_53 (a b : Evidence) :
    review check_ea992f929534_53 a b =
      (interpret check_ea992f929534_53.first.mode .yes, interpret check_ea992f929534_53.second.mode .yes) ↔
      (a.applies check_ea992f929534_53.first = .yes ∧ a.occurrence check_ea992f929534_53.first = .yes) ∧
      (b.applies check_ea992f929534_53.second = .yes ∧ b.occurrence check_ea992f929534_53.second = .yes) :=
  review_iff check_ea992f929534_53 a b
example : tests check_ea992f929534_53 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
