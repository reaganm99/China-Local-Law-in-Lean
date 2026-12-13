import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第四十九条（节选）　省人民代表大会补选省人民代表大会常务委员会组成人员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，全国人民代表大会代表时，候选人数可以多于应选人数，也可以同应选人数相等。
同句分段核对可选行为与可选行为
-/
def check_812790524f39_49 : Rule :=
  ⟨⟨"省人民代表大会补选省人民代表大会常务委员会组成人员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，全国人民代表大会代表时，候选人数", .option, "多于应选人数"⟩, ⟨"也", .option, "同应选人数相等"⟩⟩
theorem rule_812790524f39_49 (a b : Evidence) :
    review check_812790524f39_49 a b =
      (interpret check_812790524f39_49.first.mode .yes, interpret check_812790524f39_49.second.mode .yes) ↔
      (a.applies check_812790524f39_49.first = .yes ∧ a.occurrence check_812790524f39_49.first = .yes) ∧
      (b.applies check_812790524f39_49.second = .yes ∧ b.occurrence check_812790524f39_49.second = .yes) :=
  review_iff check_812790524f39_49 a b
example : tests check_812790524f39_49 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第十二条（节选）　公共场所和特种行业聘用的从业人员应当持有合法身份证件，境外人员还应当持有国家规定的其他证件。
同句分段核对义务与义务
-/
def check_864f6caba34a_12 : Rule :=
  ⟨⟨"公共场所和特种行业聘用的从业人员", .duty, "持有合法身份证件"⟩, ⟨"境外人员还", .duty, "持有国家规定的其他证件"⟩⟩
theorem rule_864f6caba34a_12 (a b : Evidence) :
    review check_864f6caba34a_12 a b =
      (interpret check_864f6caba34a_12.first.mode .yes, interpret check_864f6caba34a_12.second.mode .yes) ↔
      (a.applies check_864f6caba34a_12.first = .yes ∧ a.occurrence check_864f6caba34a_12.first = .yes) ∧
      (b.applies check_864f6caba34a_12.second = .yes ∧ b.occurrence check_864f6caba34a_12.second = .yes) :=
  review_iff check_864f6caba34a_12 a b
example : tests check_864f6caba34a_12 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第十九条（节选）　县级以上人民政府、监察委员会、人民法院、人民检察院认为本级人民代表大会常务委员会接受备案的规范性文件有本条例第二十八条所列情形之一的，可以书面提出审查要求；设区的市、县（市、区）人民代表大会常务委员会认为上一级人民代表大会常务委员会接受备案的规范性文件有本条例第二十八条所列情形之一的，可以向上一级人民代表大会常务委员会书面提出审查要求。
同句分段核对可选行为与可选行为
-/
def check_f488c3c61add_19 : Rule :=
  ⟨⟨"县级以上人民政府、监察委员会、人民法院、人民检察院认为本级人民代表大会常务委员会接受备案的规范性文件有本条例第二十八条所列情形之一的，", .option, "书面提出审查要求"⟩, ⟨"设区的市、县（市、区）人民代表大会常务委员会认为上一级人民代表大会常务委员会接受备案的规范性文件有本条例第二十八条所列情形之一的，", .option, "向上一级人民代表大会常务委员会书面提出审查要求"⟩⟩
theorem rule_f488c3c61add_19 (a b : Evidence) :
    review check_f488c3c61add_19 a b =
      (interpret check_f488c3c61add_19.first.mode .yes, interpret check_f488c3c61add_19.second.mode .yes) ↔
      (a.applies check_f488c3c61add_19.first = .yes ∧ a.occurrence check_f488c3c61add_19.first = .yes) ∧
      (b.applies check_f488c3c61add_19.second = .yes ∧ b.occurrence check_f488c3c61add_19.second = .yes) :=
  review_iff check_f488c3c61add_19 a b
example : tests check_f488c3c61add_19 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第二十一条（节选）　国家机关、企事业单位应当结合各自实际开展哲学社会科学普及活动，具备条件的可以面向公众开放活动场馆、设施。
同句分段核对义务与可选行为
-/
def check_0f36afe8b8b3_21 : Rule :=
  ⟨⟨"国家机关、企事业单位", .duty, "结合各自实际开展哲学社会科学普及活动"⟩, ⟨"具备条件的", .option, "面向公众开放活动场馆、设施"⟩⟩
theorem rule_0f36afe8b8b3_21 (a b : Evidence) :
    review check_0f36afe8b8b3_21 a b =
      (interpret check_0f36afe8b8b3_21.first.mode .yes, interpret check_0f36afe8b8b3_21.second.mode .yes) ↔
      (a.applies check_0f36afe8b8b3_21.first = .yes ∧ a.occurrence check_0f36afe8b8b3_21.first = .yes) ∧
      (b.applies check_0f36afe8b8b3_21.second = .yes ∧ b.occurrence check_0f36afe8b8b3_21.second = .yes) :=
  review_iff check_0f36afe8b8b3_21 a b
example : tests check_0f36afe8b8b3_21 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第十七条（节选）　工业废水处理产生的污泥不得随意堆放，对其资源化利用和无害化处置应当符合有关规定。
同句分段核对禁止与义务
-/
def check_9e85cf7fb87a_17 : Rule :=
  ⟨⟨"工业废水处理产生的污泥", .ban, "随意堆放"⟩, ⟨"对其资源化利用和无害化处置", .duty, "符合有关规定"⟩⟩
theorem rule_9e85cf7fb87a_17 (a b : Evidence) :
    review check_9e85cf7fb87a_17 a b =
      (interpret check_9e85cf7fb87a_17.first.mode .yes, interpret check_9e85cf7fb87a_17.second.mode .yes) ↔
      (a.applies check_9e85cf7fb87a_17.first = .yes ∧ a.occurrence check_9e85cf7fb87a_17.first = .yes) ∧
      (b.applies check_9e85cf7fb87a_17.second = .yes ∧ b.occurrence check_9e85cf7fb87a_17.second = .yes) :=
  review_iff check_9e85cf7fb87a_17 a b
example : tests check_9e85cf7fb87a_17 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第十四条（节选）　新建、改建建筑物，应当按照设计标准统一设置阳台、护栏、设备托架等设施；原有建筑物设置的阳台、护栏、设备托架等设施不符合城市容貌标准的，应当按照城市人民政府的统一要求，逐步改装或者拆除。
同句分段核对义务与义务
-/
def check_0de4efdd2590_14 : Rule :=
  ⟨⟨"新建、改建建筑物，", .duty, "按照设计标准统一设置阳台、护栏、设备托架等设施"⟩, ⟨"原有建筑物设置的阳台、护栏、设备托架等设施不符合城市容貌标准的，", .duty, "按照城市人民政府的统一要求，逐步改装或者拆除"⟩⟩
theorem rule_0de4efdd2590_14 (a b : Evidence) :
    review check_0de4efdd2590_14 a b =
      (interpret check_0de4efdd2590_14.first.mode .yes, interpret check_0de4efdd2590_14.second.mode .yes) ↔
      (a.applies check_0de4efdd2590_14.first = .yes ∧ a.occurrence check_0de4efdd2590_14.first = .yes) ∧
      (b.applies check_0de4efdd2590_14.second = .yes ∧ b.occurrence check_0de4efdd2590_14.second = .yes) :=
  review_iff check_0de4efdd2590_14 a b
example : tests check_0de4efdd2590_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第二十五条（节选）　行业开展的其他建设活动可以作为文明单位建设中的具体内容，命名时应当使用本行业的专用名称。
同句分段核对可选行为与义务
-/
def check_199f3cada03f_25 : Rule :=
  ⟨⟨"行业开展的其他建设活动", .option, "作为文明单位建设中的具体内容"⟩, ⟨"命名时", .duty, "使用本行业的专用名称"⟩⟩
theorem rule_199f3cada03f_25 (a b : Evidence) :
    review check_199f3cada03f_25 a b =
      (interpret check_199f3cada03f_25.first.mode .yes, interpret check_199f3cada03f_25.second.mode .yes) ↔
      (a.applies check_199f3cada03f_25.first = .yes ∧ a.occurrence check_199f3cada03f_25.first = .yes) ∧
      (b.applies check_199f3cada03f_25.second = .yes ∧ b.occurrence check_199f3cada03f_25.second = .yes) :=
  review_iff check_199f3cada03f_25 a b
example : tests check_199f3cada03f_25 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第二十五条（节选）　调解纠纷应当适用法律、法规、政策，在不违背法律、法规、政策的情况下可以适用行业规范、习惯和村规民约。
同句分段核对义务与可选行为
-/
def check_982cf178c284_25 : Rule :=
  ⟨⟨"调解纠纷", .duty, "适用法律、法规、政策"⟩, ⟨"在不违背法律、法规、政策的情况下", .option, "适用行业规范、习惯和村规民约"⟩⟩
theorem rule_982cf178c284_25 (a b : Evidence) :
    review check_982cf178c284_25 a b =
      (interpret check_982cf178c284_25.first.mode .yes, interpret check_982cf178c284_25.second.mode .yes) ↔
      (a.applies check_982cf178c284_25.first = .yes ∧ a.occurrence check_982cf178c284_25.first = .yes) ∧
      (b.applies check_982cf178c284_25.second = .yes ∧ b.occurrence check_982cf178c284_25.second = .yes) :=
  review_iff check_982cf178c284_25 a b
example : tests check_982cf178c284_25 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第二十二条（节选）　遗体接受机构应当尊重并妥善保存接受的遗体，在首次利用遗体前应当以适当的方式举行尊重遗体的仪式。
同句分段核对义务与义务
-/
def check_2890d68474e8_22 : Rule :=
  ⟨⟨"遗体接受机构", .duty, "尊重并妥善保存接受的遗体"⟩, ⟨"在首次利用遗体前", .duty, "以适当的方式举行尊重遗体的仪式"⟩⟩
theorem rule_2890d68474e8_22 (a b : Evidence) :
    review check_2890d68474e8_22 a b =
      (interpret check_2890d68474e8_22.first.mode .yes, interpret check_2890d68474e8_22.second.mode .yes) ↔
      (a.applies check_2890d68474e8_22.first = .yes ∧ a.occurrence check_2890d68474e8_22.first = .yes) ∧
      (b.applies check_2890d68474e8_22.second = .yes ∧ b.occurrence check_2890d68474e8_22.second = .yes) :=
  review_iff check_2890d68474e8_22 a b
example : tests check_2890d68474e8_22 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第十一条（节选）　双方协商代表不得相互兼任，专职或者兼职工会工作人员不得担任用人单位的协商代表。
同句分段核对禁止与禁止
-/
def check_13379cd1c1cf_11 : Rule :=
  ⟨⟨"双方协商代表", .ban, "相互兼任"⟩, ⟨"专职或者兼职工会工作人员", .ban, "担任用人单位的协商代表"⟩⟩
theorem rule_13379cd1c1cf_11 (a b : Evidence) :
    review check_13379cd1c1cf_11 a b =
      (interpret check_13379cd1c1cf_11.first.mode .yes, interpret check_13379cd1c1cf_11.second.mode .yes) ↔
      (a.applies check_13379cd1c1cf_11.first = .yes ∧ a.occurrence check_13379cd1c1cf_11.first = .yes) ∧
      (b.applies check_13379cd1c1cf_11.second = .yes ∧ b.occurrence check_13379cd1c1cf_11.second = .yes) :=
  review_iff check_13379cd1c1cf_11 a b
example : tests check_13379cd1c1cf_11 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
