import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第六条（节选）　市、县（市）区、乡（镇）人民政府和有关部门应当广泛宣传乡村振兴促进相关法律、法规和政策，引导、鼓励和支持人民团体、社会组织、企事业单位和个人积极参与乡村振兴促进相关活动。广播、电视、网络、报刊等新闻媒体应当开展乡村振兴促进公益宣传。
两项义务分句核对
-/
def check_d99aee4c0f45_6 : Rule :=
  ⟨⟨"市、县（市）区、乡（镇）人民政府和有关部门", .must, "广泛宣传乡村振兴促进相关法律、法规和政策，引导、鼓励和支持人民团体、社会组织、企事业单位和个人积极参与乡村振兴促进相关活动"⟩, ⟨"广播、电视、网络、报刊等新闻媒体", .must, "开展乡村振兴促进公益宣传"⟩⟩
theorem rule_d99aee4c0f45_6 (e : Evidence) :
    review check_d99aee4c0f45_6 e = (.satisfied, .satisfied) ↔
      (e.applies true check_d99aee4c0f45_6.first = .yes ∧ e.happened true check_d99aee4c0f45_6.first = desired .must) ∧
      (e.applies false check_d99aee4c0f45_6.second = .yes ∧ e.happened false check_d99aee4c0f45_6.second = desired .must) :=
  both_iff check_d99aee4c0f45_6 e
example : tests check_d99aee4c0f45_6 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第三条（节选）　养犬人应当依法养犬、文明养犬，尊重社会公德，爱护、保护犬只，不得损害社会公共利益和他人的合法权益。
先义务后禁止分句核对
-/
def check_f608e370159b_3 : Rule :=
  ⟨⟨"养犬人", .must, "依法养犬、文明养犬，尊重社会公德，爱护、保护犬只"⟩, ⟨"养犬人", .mustNot, "损害社会公共利益和他人的合法权益"⟩⟩
theorem rule_f608e370159b_3 (e : Evidence) :
    review check_f608e370159b_3 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f608e370159b_3.first = .yes ∧ e.happened true check_f608e370159b_3.first = desired .must) ∧
      (e.applies false check_f608e370159b_3.second = .yes ∧ e.happened false check_f608e370159b_3.second = desired .mustNot) :=
  both_iff check_f608e370159b_3 e
example : tests check_f608e370159b_3 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第十四条（节选）　农业科研单位和有关院校应当适应农村经济发展的需要，开展农业技术开发和推广工作。教育部门应当在农村开展有关农业技术的职业技术教育和农业技术培训，提高农业技术推广人员和农业劳动者的技术素质。
两项义务分句核对
-/
def check_f2cfa542b52f_14 : Rule :=
  ⟨⟨"农业科研单位和有关院校", .must, "适应农村经济发展的需要，开展农业技术开发和推广工作"⟩, ⟨"教育部门", .must, "在农村开展有关农业技术的职业技术教育和农业技术培训，提高农业技术推广人员和农业劳动者的技术素质"⟩⟩
theorem rule_f2cfa542b52f_14 (e : Evidence) :
    review check_f2cfa542b52f_14 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f2cfa542b52f_14.first = .yes ∧ e.happened true check_f2cfa542b52f_14.first = desired .must) ∧
      (e.applies false check_f2cfa542b52f_14.second = .yes ∧ e.happened false check_f2cfa542b52f_14.second = desired .must) :=
  both_iff check_f2cfa542b52f_14 e
example : tests check_f2cfa542b52f_14 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第二十五条（节选）　市、县（市）、区及乡（镇）人民政府应当因地制宜，建立农业机械深松、深翻等保护性耕作制度。乡（镇）、村集体经济组织应当组织和协调农业机械所有者开展农业机械深松、深翻、播种、植保、排灌、饲料加工、捕捞、收割、运输、采伐等生产作业服务。
两项义务分句核对
-/
def check_9a302beea501_25 : Rule :=
  ⟨⟨"市、县（市）、区及乡（镇）人民政府", .must, "因地制宜，建立农业机械深松、深翻等保护性耕作制度"⟩, ⟨"乡（镇）、村集体经济组织", .must, "组织和协调农业机械所有者开展农业机械深松、深翻、播种、植保、排灌、饲料加工、捕捞、收割、运输、采伐等生产作业服务"⟩⟩
theorem rule_9a302beea501_25 (e : Evidence) :
    review check_9a302beea501_25 e = (.satisfied, .satisfied) ↔
      (e.applies true check_9a302beea501_25.first = .yes ∧ e.happened true check_9a302beea501_25.first = desired .must) ∧
      (e.applies false check_9a302beea501_25.second = .yes ∧ e.happened false check_9a302beea501_25.second = desired .must) :=
  both_iff check_9a302beea501_25 e
example : tests check_9a302beea501_25 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第二十八条（节选）　幼儿园工作人员应当品德良好，身心健康，遵守法律、法规和职业道德规范，尊重、爱护、平等对待儿童，不得有虐待、歧视、恐吓、体罚、变相体罚儿童、侮辱儿童人格以及其他损害儿童身心健康的行为。
先义务后禁止分句核对
-/
def check_d9106782bc39_28 : Rule :=
  ⟨⟨"幼儿园工作人员", .must, "品德良好，身心健康，遵守法律、法规和职业道德规范，尊重、爱护、平等对待儿童"⟩, ⟨"幼儿园工作人员", .mustNot, "有虐待、歧视、恐吓、体罚、变相体罚儿童、侮辱儿童人格以及其他损害儿童身心健康的行为"⟩⟩
theorem rule_d9106782bc39_28 (e : Evidence) :
    review check_d9106782bc39_28 e = (.satisfied, .satisfied) ↔
      (e.applies true check_d9106782bc39_28.first = .yes ∧ e.happened true check_d9106782bc39_28.first = desired .must) ∧
      (e.applies false check_d9106782bc39_28.second = .yes ∧ e.happened false check_d9106782bc39_28.second = desired .mustNot) :=
  both_iff check_d9106782bc39_28 e
example : tests check_d9106782bc39_28 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《长春市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e756455b87b26
原文节选
第十六条（节选）　投标人应当按照招标文件的约定将使用散装水泥以及预拌混凝土、预拌砂浆费用列入投标报价。建设、设计、施工单位应当将使用散装水泥以及预拌混凝土、预拌砂浆价格纳入工程概算、设计预算、施工图预算、工程量清单报价和竣工结算。
两项义务分句核对
-/
def check_5123af847c24_16 : Rule :=
  ⟨⟨"投标人", .must, "按照招标文件的约定将使用散装水泥以及预拌混凝土、预拌砂浆费用列入投标报价"⟩, ⟨"建设、设计、施工单位", .must, "将使用散装水泥以及预拌混凝土、预拌砂浆价格纳入工程概算、设计预算、施工图预算、工程量清单报价和竣工结算"⟩⟩
theorem rule_5123af847c24_16 (e : Evidence) :
    review check_5123af847c24_16 e = (.satisfied, .satisfied) ↔
      (e.applies true check_5123af847c24_16.first = .yes ∧ e.happened true check_5123af847c24_16.first = desired .must) ∧
      (e.applies false check_5123af847c24_16.second = .yes ∧ e.happened false check_5123af847c24_16.second = desired .must) :=
  both_iff check_5123af847c24_16 e
example : tests check_5123af847c24_16 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第十四条（节选）　市、县（市）区、乡镇人民政府应当按照气象灾害应急预案，定期组织开展气象灾害应急演练，提高应急救援能力。居民委员会、村民委员会、企业事业单位、社会组织应当根据所在地人民政府的要求，结合各自的实际情况，开展气象灾害防御知识宣传普及和气象灾害应急演练。
两项义务分句核对
-/
def check_496f77c7568f_14 : Rule :=
  ⟨⟨"市、县（市）区、乡镇人民政府", .must, "按照气象灾害应急预案，定期组织开展气象灾害应急演练，提高应急救援能力"⟩, ⟨"居民委员会、村民委员会、企业事业单位、社会组织", .must, "根据所在地人民政府的要求，结合各自的实际情况，开展气象灾害防御知识宣传普及和气象灾害应急演练"⟩⟩
theorem rule_496f77c7568f_14 (e : Evidence) :
    review check_496f77c7568f_14 e = (.satisfied, .satisfied) ↔
      (e.applies true check_496f77c7568f_14.first = .yes ∧ e.happened true check_496f77c7568f_14.first = desired .must) ∧
      (e.applies false check_496f77c7568f_14.second = .yes ∧ e.happened false check_496f77c7568f_14.second = desired .must) :=
  both_iff check_496f77c7568f_14 e
example : tests check_496f77c7568f_14 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第十四条（节选）　乡（镇）人民政府、街道办事处应当设置统计工作岗位，配备专职或者兼职统计人员；村民委员会和社区居民委员会应当指定专人，依法协助乡（镇）人民政府、街道办事处开展统计调查工作。
两项义务分句核对
-/
def check_b878de13e74a_14 : Rule :=
  ⟨⟨"乡（镇）人民政府、街道办事处", .must, "设置统计工作岗位，配备专职或者兼职统计人员"⟩, ⟨"村民委员会和社区居民委员会", .must, "指定专人，依法协助乡（镇）人民政府、街道办事处开展统计调查工作"⟩⟩
theorem rule_b878de13e74a_14 (e : Evidence) :
    review check_b878de13e74a_14 e = (.satisfied, .satisfied) ↔
      (e.applies true check_b878de13e74a_14.first = .yes ∧ e.happened true check_b878de13e74a_14.first = desired .must) ∧
      (e.applies false check_b878de13e74a_14.second = .yes ∧ e.happened false check_b878de13e74a_14.second = desired .must) :=
  both_iff check_b878de13e74a_14 e
example : tests check_b878de13e74a_14 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第十七条（节选）　各级人民政府的所属部门及其工作人员应当采取措施预防和制止垄断行为，维护高新区的市场公平竞争秩序，不得滥用行政权力限制正当的商业竞争。
先义务后禁止分句核对
-/
def check_4604e8b75234_17 : Rule :=
  ⟨⟨"各级人民政府的所属部门及其工作人员", .must, "采取措施预防和制止垄断行为，维护高新区的市场公平竞争秩序"⟩, ⟨"各级人民政府的所属部门及其工作人员", .mustNot, "滥用行政权力限制正当的商业竞争"⟩⟩
theorem rule_4604e8b75234_17 (e : Evidence) :
    review check_4604e8b75234_17 e = (.satisfied, .satisfied) ↔
      (e.applies true check_4604e8b75234_17.first = .yes ∧ e.happened true check_4604e8b75234_17.first = desired .must) ∧
      (e.applies false check_4604e8b75234_17.second = .yes ∧ e.happened false check_4604e8b75234_17.second = desired .mustNot) :=
  both_iff check_4604e8b75234_17 e
example : tests check_4604e8b75234_17 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
