import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
原文节选
第十八条（节选）　对市人民政府和县（市）区人民代表大会及其常务委员会报送备案的规范性文件，按照有关法律、法规规定进行备案审查，提出书面审查意见。
两类引用要求核对
-/
def check_0aaffe2a5415_18 : Rule :=
  ⟨"对市人民政府和县（市）区人民代表大会及其常务委员会报送备案的规范性文件，", "按照有关法律、法规规定", .laws, (some .regulations), "进行备案审查，提出书面审查意见"⟩
theorem rule_0aaffe2a5415_18 (e : Evidence) :
    review check_0aaffe2a5415_18 e = .conforms ↔ aligned check_0aaffe2a5415_18 e :=
  aligned_iff check_0aaffe2a5415_18 e
example : tests check_0aaffe2a5415_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
原文节选
第十九条（节选）　根据法律、法规的有关规定，对市国民经济和社会发展计划草案及其执行情况、预算草案及其执行情况、市国民经济和社会发展计划调整方案、预算调整方案、决算草案进行初步审查。
两类引用要求核对
-/
def check_0aaffe2a5415_19 : Rule :=
  ⟨"", "根据法律、法规的有关规定", .laws, (some .regulations), "对市国民经济和社会发展计划草案及其执行情况、预算草案及其执行情况、市国民经济和社会发展计划调整方案、预算调整方案、决算草案进行初步审查"⟩
theorem rule_0aaffe2a5415_19 (e : Evidence) :
    review check_0aaffe2a5415_19 e = .conforms ↔ aligned check_0aaffe2a5415_19 e :=
  aligned_iff check_0aaffe2a5415_19 e
example : tests check_0aaffe2a5415_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第九条（节选）　市、县（市）区人民政府和有关部门对在养老服务工作中取得显著成绩的组织和个人，按照国家和省有关规定给予表彰或者奖励。
两类引用要求核对
-/
def check_1f7058b70cb9_9 : Rule :=
  ⟨"市、县（市）区人民政府和有关部门对在养老服务工作中取得显著成绩的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰或者奖励"⟩
theorem rule_1f7058b70cb9_9 (e : Evidence) :
    review check_1f7058b70cb9_9 e = .conforms ↔ aligned check_1f7058b70cb9_9 e :=
  aligned_iff check_1f7058b70cb9_9 e
example : tests check_1f7058b70cb9_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第六十七条（节选）　对与养老服务机构有关的行政事业性收费，按照国家和省有关规定予以减免。
两类引用要求核对
-/
def check_1f7058b70cb9_67 : Rule :=
  ⟨"对与养老服务机构有关的行政事业性收费，", "按照国家和省有关规定", .national, (some .provincial), "予以减免"⟩
theorem rule_1f7058b70cb9_67 (e : Evidence) :
    review check_1f7058b70cb9_67 e = .conforms ↔ aligned check_1f7058b70cb9_67 e :=
  aligned_iff check_1f7058b70cb9_67 e
example : tests check_1f7058b70cb9_67 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第二十七条（节选）　需要进行环境影响评价的城乡规划经批准后，在实施范围、适用期限、规模、结构和布局等方面进行重大调整或者修订的，组织编制机关应当依照国家有关规定重新或者补充进行环境影响评价。
单类引用要求核对
-/
def check_5152916e18a2_27 : Rule :=
  ⟨"需要进行环境影响评价的城乡规划经批准后，在实施范围、适用期限、规模、结构和布局等方面进行重大调整或者修订的，组织编制机关应当", "依照国家有关规定", .national, none, "重新或者补充进行环境影响评价"⟩
theorem rule_5152916e18a2_27 (e : Evidence) :
    review check_5152916e18a2_27 e = .conforms ↔ aligned check_5152916e18a2_27 e :=
  aligned_iff check_5152916e18a2_27 e
example : tests check_5152916e18a2_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文节选
第三十五条（节选）　房地产权属档案的管理，按照国家有关规定执行。
单类引用要求核对
-/
def check_36271675561a_35 : Rule :=
  ⟨"房地产权属档案的管理，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_36271675561a_35 (e : Evidence) :
    review check_36271675561a_35 e = .conforms ↔ aligned check_36271675561a_35 e :=
  aligned_iff check_36271675561a_35 e
example : tests check_36271675561a_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文节选
第十八条（节选）　资本金占项目总投资的比例按照国家规定执行。
单类引用要求核对
-/
def check_f1305c0c50b3_18 : Rule :=
  ⟨"资本金占项目总投资的比例", "按照国家规定", .national, none, "执行"⟩
theorem rule_f1305c0c50b3_18 (e : Evidence) :
    review check_f1305c0c50b3_18 e = .conforms ↔ aligned check_f1305c0c50b3_18 e :=
  aligned_iff check_f1305c0c50b3_18 e
example : tests check_f1305c0c50b3_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第三十五条（节选）　清真食品的生产、储运、销售及监督管理工作，按照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_0f14257b68c7_35 : Rule :=
  ⟨"清真食品的生产、储运、销售及监督管理工作，", "按照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_0f14257b68c7_35 (e : Evidence) :
    review check_0f14257b68c7_35 e = .conforms ↔ aligned check_0f14257b68c7_35 e :=
  aligned_iff check_0f14257b68c7_35 e
example : tests check_0f14257b68c7_35 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第三十八条（节选）　少数民族职工参加本民族重大节日活动，其所在单位应当按照国家有关规定放假，并照发工资。
单类引用要求核对
-/
def check_0f14257b68c7_38 : Rule :=
  ⟨"少数民族职工参加本民族重大节日活动，其所在单位应当", "按照国家有关规定", .national, none, "放假，并照发工资"⟩
theorem rule_0f14257b68c7_38 (e : Evidence) :
    review check_0f14257b68c7_38 e = .conforms ↔ aligned check_0f14257b68c7_38 e :=
  aligned_iff check_0f14257b68c7_38 e
example : tests check_0f14257b68c7_38 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长春市档案征集条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128249bbf66e0
原文节选
第二十条（节选）　给捐赠者和寄存者造成损失的，档案馆应当依据有关法律规定予以赔偿。
单类引用要求核对
-/
def check_7edb59493f97_20 : Rule :=
  ⟨"给捐赠者和寄存者造成损失的，档案馆应当", "依据有关法律规定", .laws, none, "予以赔偿"⟩
theorem rule_7edb59493f97_20 (e : Evidence) :
    review check_7edb59493f97_20 e = .conforms ↔ aligned check_7edb59493f97_20 e :=
  aligned_iff check_7edb59493f97_20 e
example : tests check_7edb59493f97_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第九条（节选）　对在气象灾害防御工作中做出突出贡献的组织和个人，按照国家有关规定给予表彰和奖励。
单类引用要求核对
-/
def check_496f77c7568f_9 : Rule :=
  ⟨"对在气象灾害防御工作中做出突出贡献的组织和个人，", "按照国家有关规定", .national, none, "给予表彰和奖励"⟩
theorem rule_496f77c7568f_9 (e : Evidence) :
    review check_496f77c7568f_9 e = .conforms ↔ aligned check_496f77c7568f_9 e :=
  aligned_iff check_496f77c7568f_9 e
example : tests check_496f77c7568f_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第三十六条（节选）　电信运营商应当按照国家有关规定及时、准确、无偿向灾害预警区域手机用户推送应急短信，提醒社会公众做好防御。
单类引用要求核对
-/
def check_496f77c7568f_36 : Rule :=
  ⟨"电信运营商应当", "按照国家有关规定", .national, none, "及时、准确、无偿向灾害预警区域手机用户推送应急短信，提醒社会公众做好防御"⟩
theorem rule_496f77c7568f_36 (e : Evidence) :
    review check_496f77c7568f_36 e = .conforms ↔ aligned check_496f77c7568f_36 e :=
  aligned_iff check_496f77c7568f_36 e
example : tests check_496f77c7568f_36 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第二十六条（节选）　本市实行以增加知识价值为导向的分配政策，按照国家有关规定推进知识产权归属和权益分配机制改革，探索赋予科技人才职务科技成果所有权或者长期使用权制度。
单类引用要求核对
-/
def check_61cff7ee9619_26 : Rule :=
  ⟨"本市实行以增加知识价值为导向的分配政策，", "按照国家有关规定", .national, none, "推进知识产权归属和权益分配机制改革，探索赋予科技人才职务科技成果所有权或者长期使用权制度"⟩
theorem rule_61cff7ee9619_26 (e : Evidence) :
    review check_61cff7ee9619_26 e = .conforms ↔ aligned check_61cff7ee9619_26 e :=
  aligned_iff check_61cff7ee9619_26 e
example : tests check_61cff7ee9619_26 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第七十六条（节选）　高等学校、研究开发机构、企业事业单位等应当履行科技伦理管理主体责任，按照国家有关规定建立健全科技伦理审查机制，对科学技术活动开展科技伦理审查。
单类引用要求核对
-/
def check_61cff7ee9619_76 : Rule :=
  ⟨"高等学校、研究开发机构、企业事业单位等应当履行科技伦理管理主体责任，", "按照国家有关规定", .national, none, "建立健全科技伦理审查机制，对科学技术活动开展科技伦理审查"⟩
theorem rule_61cff7ee9619_76 (e : Evidence) :
    review check_61cff7ee9619_76 e = .conforms ↔ aligned check_61cff7ee9619_76 e :=
  aligned_iff check_61cff7ee9619_76 e
example : tests check_61cff7ee9619_76 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第二十八条（节选）　按照国家、省有关规定，符合国家联网直报统计调查范围的统计调查对象，应当按照规定向市、县（市）区人民政府统计机构报送相关材料。
两类引用要求核对
-/
def check_b878de13e74a_28 : Rule :=
  ⟨"", "按照国家、省有关规定", .national, (some .provincial), "符合国家联网直报统计调查范围的统计调查对象，应当按照规定向市、县（市）区人民政府统计机构报送相关材料"⟩
theorem rule_b878de13e74a_28 (e : Evidence) :
    review check_b878de13e74a_28 e = .conforms ↔ aligned check_b878de13e74a_28 e :=
  aligned_iff check_b878de13e74a_28 e
example : tests check_b878de13e74a_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第二十九条（节选）　养老机构的建设和运营按照国家的有关规定，享受相应的税费减免和优惠政策。
单类引用要求核对
-/
def check_9463d9cc8fa7_29 : Rule :=
  ⟨"养老机构的建设和运营", "按照国家的有关规定", .national, none, "享受相应的税费减免和优惠政策"⟩
theorem rule_9463d9cc8fa7_29 (e : Evidence) :
    review check_9463d9cc8fa7_29 e = .conforms ↔ aligned check_9463d9cc8fa7_29 e :=
  aligned_iff check_9463d9cc8fa7_29 e
example : tests check_9463d9cc8fa7_29 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第七条（节选）　在肉品管理工作中做出突出贡献的组织和个人，按照国家和省有关规定给予表彰或者奖励。
两类引用要求核对
-/
def check_d77b6c85b624_7 : Rule :=
  ⟨"在肉品管理工作中做出突出贡献的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰或者奖励"⟩
theorem rule_d77b6c85b624_7 (e : Evidence) :
    review check_d77b6c85b624_7 e = .conforms ↔ aligned check_d77b6c85b624_7 e :=
  aligned_iff check_d77b6c85b624_7 e
example : tests check_d77b6c85b624_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文节选
第三十八条（节选）　邮政特殊服务，是指邮政企业按照国家规定办理机要通信、国家规定报刊的发行，以及义务兵平常信函、盲人读物和革命烈士遗物的免费寄递等特殊服务业务。
单类引用要求核对
-/
def check_ecc38452e79c_38 : Rule :=
  ⟨"邮政特殊服务，是指邮政企业", "按照国家规定", .national, none, "办理机要通信、国家规定报刊的发行，以及义务兵平常信函、盲人读物和革命烈士遗物的免费寄递等特殊服务业务"⟩
theorem rule_ecc38452e79c_38 (e : Evidence) :
    review check_ecc38452e79c_38 e = .conforms ↔ aligned check_ecc38452e79c_38 e :=
  aligned_iff check_ecc38452e79c_38 e
example : tests check_ecc38452e79c_38 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
