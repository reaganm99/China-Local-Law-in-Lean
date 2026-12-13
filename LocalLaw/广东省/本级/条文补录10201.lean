import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第四十九条（节选）　违反本条例第二十五条规定，为侵犯专利权行为提供便利条件的，由专利行政部门责令行为人停止该行为。
同版引条前件
-/
def check_507b1c70ffe5_49 : Rule :=
  ⟨⟨"507b1c70ffe5", 25, 0, 0⟩, "为侵犯专利权行为提供便利条件的，由专利行政部门责令行为人停止该行为"⟩
theorem rule_507b1c70ffe5_49 (e : Evidence) :
    review check_507b1c70ffe5_49 e = .triggerMatched ↔
      e.basis = check_507b1c70ffe5_49.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_507b1c70ffe5_49.remainder = .yes :=
  trigger_iff check_507b1c70ffe5_49 e
example : tests check_507b1c70ffe5_49 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第五十三条（节选）　违反本条例第三十条第二款规定，擅自砍伐公路树木的，由县级以上人民政府交通主管部门责令赔偿损失。
同版引款前件
-/
def check_98c9515980b5_53 : Rule :=
  ⟨⟨"98c9515980b5", 30, 2, 0⟩, "擅自砍伐公路树木的，由县级以上人民政府交通主管部门责令赔偿损失"⟩
theorem rule_98c9515980b5_53 (e : Evidence) :
    review check_98c9515980b5_53 e = .triggerMatched ↔
      e.basis = check_98c9515980b5_53.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_98c9515980b5_53.remainder = .yes :=
  trigger_iff check_98c9515980b5_53 e
example : tests check_98c9515980b5_53 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第三十六条（节选）　违反本条例第九条规定，用已预售的商品房项目及其土地使用权设定他项权的，其设定无效。
同版引条前件
-/
def check_104061040fa4_36 : Rule :=
  ⟨⟨"104061040fa4", 9, 0, 0⟩, "用已预售的商品房项目及其土地使用权设定他项权的，其设定无效"⟩
theorem rule_104061040fa4_36 (e : Evidence) :
    review check_104061040fa4_36 e = .triggerMatched ↔
      e.basis = check_104061040fa4_36.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_104061040fa4_36.remainder = .yes :=
  trigger_iff check_104061040fa4_36 e
example : tests check_104061040fa4_36 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第五十四条（节选）　违反本条例第四十九条第三款规定，擅自在有争议的林地上造林，不依照人民政府通知限期迁移的，所造林木归行政裁决确定的林地权利人所有。
同版引款前件
-/
def check_49b213a3db02_54 : Rule :=
  ⟨⟨"49b213a3db02", 49, 3, 0⟩, "擅自在有争议的林地上造林，不依照人民政府通知限期迁移的，所造林木归行政裁决确定的林地权利人所有"⟩
theorem rule_49b213a3db02_54 (e : Evidence) :
    review check_49b213a3db02_54 e = .triggerMatched ↔
      e.basis = check_49b213a3db02_54.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_49b213a3db02_54.remainder = .yes :=
  trigger_iff check_49b213a3db02_54 e
example : tests check_49b213a3db02_54 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第五十五条（节选）　违反本条例第五十条第一款规定，在有争议的林地上从事新的生产经营活动，造成确权后的权利人损失的，依法予以赔偿，并由县级以上林业行政主管部门没收其违法所得。
同版引款前件
-/
def check_49b213a3db02_55 : Rule :=
  ⟨⟨"49b213a3db02", 50, 1, 0⟩, "在有争议的林地上从事新的生产经营活动，造成确权后的权利人损失的，依法予以赔偿，并由县级以上林业行政主管部门没收其违法所得"⟩
theorem rule_49b213a3db02_55 (e : Evidence) :
    review check_49b213a3db02_55 e = .triggerMatched ↔
      e.basis = check_49b213a3db02_55.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_49b213a3db02_55.remainder = .yes :=
  trigger_iff check_49b213a3db02_55 e
example : tests check_49b213a3db02_55 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第四十四条（节选）　违反本条例第十条第二款规定，利用标准实施排除、限制市场竞争行为的，依照《中华人民共和国反垄断法》等法律、行政法规的规定处理。
同版引款前件
-/
def check_847b7b9ab5dc_44 : Rule :=
  ⟨⟨"847b7b9ab5dc", 10, 2, 0⟩, "利用标准实施排除、限制市场竞争行为的，依照《中华人民共和国反垄断法》等法律、行政法规的规定处理"⟩
theorem rule_847b7b9ab5dc_44 (e : Evidence) :
    review check_847b7b9ab5dc_44 e = .triggerMatched ↔
      e.basis = check_847b7b9ab5dc_44.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_847b7b9ab5dc_44.remainder = .yes :=
  trigger_iff check_847b7b9ab5dc_44 e
example : tests check_847b7b9ab5dc_44 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第二十九条（节选）　违反本条例第五条的规定，将水利工程发包给不具备相应资质等级的勘察、设计、施工单位或者委托给不具有相应资质等级的工程监理单位的，以及不具备相应资质的单位从事水利工程勘测、设计、施工、监理的，由建设行政主管部门或者其他有关部门依法予以处罚。
同版引条前件
-/
def check_986893156eb5_29 : Rule :=
  ⟨⟨"986893156eb5", 5, 0, 0⟩, "将水利工程发包给不具备相应资质等级的勘察、设计、施工单位或者委托给不具有相应资质等级的工程监理单位的，以及不具备相应资质的单位从事水利工程勘测、设计、施工、监理的，由建设行政主管部门或者其他有关部门依法予以处罚"⟩
theorem rule_986893156eb5_29 (e : Evidence) :
    review check_986893156eb5_29 e = .triggerMatched ↔
      e.basis = check_986893156eb5_29.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_986893156eb5_29.remainder = .yes :=
  trigger_iff check_986893156eb5_29 e
example : tests check_986893156eb5_29 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第三十六条（节选）　违反本条例第七条规定的，责令停止开发或生产，限期拆除生产设备，没收生产的盐产品和违法所得，并可处以盐产品价值和违法所得三倍以下的罚款。
同版引条前件
-/
def check_c7a0b5ac66f3_36 : Rule :=
  ⟨⟨"c7a0b5ac66f3", 7, 0, 0⟩, "责令停止开发或生产，限期拆除生产设备，没收生产的盐产品和违法所得，并可处以盐产品价值和违法所得三倍以下的罚款"⟩
theorem rule_c7a0b5ac66f3_36 (e : Evidence) :
    review check_c7a0b5ac66f3_36 e = .triggerMatched ↔
      e.basis = check_c7a0b5ac66f3_36.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c7a0b5ac66f3_36.remainder = .yes :=
  trigger_iff check_c7a0b5ac66f3_36 e
example : tests check_c7a0b5ac66f3_36 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第四十三条（节选）　违反本条例第二十七条规定的，没收盐产品和违法所得，并可处以违法购进盐产品价值三倍以下的罚款。
同版引条前件
-/
def check_c7a0b5ac66f3_43 : Rule :=
  ⟨⟨"c7a0b5ac66f3", 27, 0, 0⟩, "没收盐产品和违法所得，并可处以违法购进盐产品价值三倍以下的罚款"⟩
theorem rule_c7a0b5ac66f3_43 (e : Evidence) :
    review check_c7a0b5ac66f3_43 e = .triggerMatched ↔
      e.basis = check_c7a0b5ac66f3_43.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c7a0b5ac66f3_43.remainder = .yes :=
  trigger_iff check_c7a0b5ac66f3_43 e
example : tests check_c7a0b5ac66f3_43 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第五十四条（节选）　违反本条例第十七条第一款规定，未经批准擅自举办职业学校、职业培训机构的，由县级以上人民政府教育、人力资源和社会保障等相关行政部门责令改正或者予以取缔，对职业学校和职业培训机构、直接负责的主管人员和其他直接责任人员依法处理。
同版引款前件
-/
def check_dcad5e46f835_54 : Rule :=
  ⟨⟨"dcad5e46f835", 17, 1, 0⟩, "未经批准擅自举办职业学校、职业培训机构的，由县级以上人民政府教育、人力资源和社会保障等相关行政部门责令改正或者予以取缔，对职业学校和职业培训机构、直接负责的主管人员和其他直接责任人员依法处理"⟩
theorem rule_dcad5e46f835_54 (e : Evidence) :
    review check_dcad5e46f835_54 e = .triggerMatched ↔
      e.basis = check_dcad5e46f835_54.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_dcad5e46f835_54.remainder = .yes :=
  trigger_iff check_dcad5e46f835_54 e
example : tests check_dcad5e46f835_54 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第五十五条（节选）　违反本条例第五十条规定，擅自收取费用或者超标准收取费用的，由教育行政部门或者其他有关行政部门责令退还违法收取的费用，对直接负责的主管人员和其他直接责任人员依法处理。
同版引条前件
-/
def check_dcad5e46f835_55 : Rule :=
  ⟨⟨"dcad5e46f835", 50, 0, 0⟩, "擅自收取费用或者超标准收取费用的，由教育行政部门或者其他有关行政部门责令退还违法收取的费用，对直接负责的主管人员和其他直接责任人员依法处理"⟩
theorem rule_dcad5e46f835_55 (e : Evidence) :
    review check_dcad5e46f835_55 e = .triggerMatched ↔
      e.basis = check_dcad5e46f835_55.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_dcad5e46f835_55.remainder = .yes :=
  trigger_iff check_dcad5e46f835_55 e
example : tests check_dcad5e46f835_55 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第三十条（节选）　违反本条例第二十六条规定，不依法缴纳航道养护费、过闸费或其他航道规费的，按国家有关规定处罚。
同版引条前件
-/
def check_07285a1726b2_30 : Rule :=
  ⟨⟨"07285a1726b2", 26, 0, 0⟩, "不依法缴纳航道养护费、过闸费或其他航道规费的，按国家有关规定处罚"⟩
theorem rule_07285a1726b2_30 (e : Evidence) :
    review check_07285a1726b2_30 e = .triggerMatched ↔
      e.basis = check_07285a1726b2_30.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_07285a1726b2_30.remainder = .yes :=
  trigger_iff check_07285a1726b2_30 e
example : tests check_07285a1726b2_30 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第六十八条（节选）　违反本条例第三十八条规定，汽车租赁经营者提供不符合规定的租赁车辆的，由县级以上人民政府交通运输主管部门责令汽车租赁经营者改正，并处一千元的罚款。
同版引条前件
-/
def check_853061e5b1f4_68 : Rule :=
  ⟨⟨"853061e5b1f4", 38, 0, 0⟩, "汽车租赁经营者提供不符合规定的租赁车辆的，由县级以上人民政府交通运输主管部门责令汽车租赁经营者改正，并处一千元的罚款"⟩
theorem rule_853061e5b1f4_68 (e : Evidence) :
    review check_853061e5b1f4_68 e = .triggerMatched ↔
      e.basis = check_853061e5b1f4_68.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_853061e5b1f4_68.remainder = .yes :=
  trigger_iff check_853061e5b1f4_68 e
example : tests check_853061e5b1f4_68 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
