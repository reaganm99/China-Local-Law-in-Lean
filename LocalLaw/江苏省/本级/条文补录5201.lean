import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第十八条（节选）　对外商投资依法实行准入前国民待遇加负面清单管理制度，自贸试验区外商投资负面清单按照国家有关规定执行。
单类引用要求核对
-/
def check_3add263d9e0c_18 : Rule :=
  ⟨"对外商投资依法实行准入前国民待遇加负面清单管理制度，自贸试验区外商投资负面清单", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_3add263d9e0c_18 (e : Evidence) :
    review check_3add263d9e0c_18 e = .conforms ↔ aligned check_3add263d9e0c_18 e :=
  aligned_iff check_3add263d9e0c_18 e
example : tests check_3add263d9e0c_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第五十条（节选）　自贸试验区积极引进银行、保险、证券、基金、持牌资产管理机构等各类金融机构，按照国家规定全面取消在华外资银行、证券公司、基金管理公司等金融机构业务范围限制。
单类引用要求核对
-/
def check_3add263d9e0c_50 : Rule :=
  ⟨"自贸试验区积极引进银行、保险、证券、基金、持牌资产管理机构等各类金融机构，", "按照国家规定", .national, none, "全面取消在华外资银行、证券公司、基金管理公司等金融机构业务范围限制"⟩
theorem rule_3add263d9e0c_50 (e : Evidence) :
    review check_3add263d9e0c_50 e = .conforms ↔ aligned check_3add263d9e0c_50 e :=
  aligned_iff check_3add263d9e0c_50 e
example : tests check_3add263d9e0c_50 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第二十八条（节选）　鼓励金融机构根据国家规定，在试验区开展金融产品、业务、服务和风险管理等方面创新。
单类引用要求核对
-/
def check_7fc69fc23cde_28 : Rule :=
  ⟨"鼓励金融机构", "根据国家规定", .national, none, "在试验区开展金融产品、业务、服务和风险管理等方面创新"⟩
theorem rule_7fc69fc23cde_28 (e : Evidence) :
    review check_7fc69fc23cde_28 e = .conforms ↔ aligned check_7fc69fc23cde_28 e :=
  aligned_iff check_7fc69fc23cde_28 e
example : tests check_7fc69fc23cde_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第三十五条（节选）　支持试验区按照国家规定开展财政政策试点，探索更加有效的促进投资增长、贸易发展、科技进步和金融创新的财政政策。
单类引用要求核对
-/
def check_7fc69fc23cde_35 : Rule :=
  ⟨"支持试验区", "按照国家规定", .national, none, "开展财政政策试点，探索更加有效的促进投资增长、贸易发展、科技进步和金融创新的财政政策"⟩
theorem rule_7fc69fc23cde_35 (e : Evidence) :
    review check_7fc69fc23cde_35 e = .conforms ↔ aligned check_7fc69fc23cde_35 e :=
  aligned_iff check_7fc69fc23cde_35 e
example : tests check_7fc69fc23cde_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第三十四条（节选）　地方各级人民政府按照国家和省有关规定开展文明村镇、文明家庭创建活动，培育文明乡风、良好家风、淳朴民风，建设文明乡村。
两类引用要求核对
-/
def check_5137605e8517_34 : Rule :=
  ⟨"地方各级人民政府", "按照国家和省有关规定", .national, (some .provincial), "开展文明村镇、文明家庭创建活动，培育文明乡风、良好家风、淳朴民风，建设文明乡村"⟩
theorem rule_5137605e8517_34 (e : Evidence) :
    review check_5137605e8517_34 e = .conforms ↔ aligned check_5137605e8517_34 e :=
  aligned_iff check_5137605e8517_34 e
example : tests check_5137605e8517_34 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第八十一条（节选）　本省按照国家规定实行乡村振兴战略实施目标责任制和考核评价制度。
单类引用要求核对
-/
def check_5137605e8517_81 : Rule :=
  ⟨"本省", "按照国家规定", .national, none, "实行乡村振兴战略实施目标责任制和考核评价制度"⟩
theorem rule_5137605e8517_81 (e : Evidence) :
    review check_5137605e8517_81 e = .conforms ↔ aligned check_5137605e8517_81 e :=
  aligned_iff check_5137605e8517_81 e
example : tests check_5137605e8517_81 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第二十二条（节选）　卫生健康主管部门按照国家有关规定实行生育登记服务制度，做好相关服务工作。
单类引用要求核对
-/
def check_eb2e8e50a99c_22 : Rule :=
  ⟨"卫生健康主管部门", "按照国家有关规定", .national, none, "实行生育登记服务制度，做好相关服务工作"⟩
theorem rule_eb2e8e50a99c_22 (e : Evidence) :
    review check_eb2e8e50a99c_22 e = .conforms ↔ aligned check_eb2e8e50a99c_22 e :=
  aligned_iff check_eb2e8e50a99c_22 e
example : tests check_eb2e8e50a99c_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第二十八条（节选）　调解不成的，应当终止调解，并依据有关法律、法规的规定，告知当事人可以依法通过仲裁、行政、司法等途径维护自己的权利。
两类引用要求核对
-/
def check_1ea037ef26d3_28 : Rule :=
  ⟨"调解不成的，应当终止调解，并", "依据有关法律、法规的规定", .laws, (some .regulations), "告知当事人可以依法通过仲裁、行政、司法等途径维护自己的权利"⟩
theorem rule_1ea037ef26d3_28 (e : Evidence) :
    review check_1ea037ef26d3_28 e = .conforms ↔ aligned check_1ea037ef26d3_28 e :=
  aligned_iff check_1ea037ef26d3_28 e
example : tests check_1ea037ef26d3_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931
原文节选
第十五条（节选）　企业引进技术设备、重大技术装备生产企业进口关键原材料和零部件，按照国家有关规定免征进口关税、进口环节增值税。
单类引用要求核对
-/
def check_7dea78ae7455_15 : Rule :=
  ⟨"企业引进技术设备、重大技术装备生产企业进口关键原材料和零部件，", "按照国家有关规定", .national, none, "免征进口关税、进口环节增值税"⟩
theorem rule_7dea78ae7455_15 (e : Evidence) :
    review check_7dea78ae7455_15 e = .conforms ↔ aligned check_7dea78ae7455_15 e :=
  aligned_iff check_7dea78ae7455_15 e
example : tests check_7dea78ae7455_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931
原文节选
第十六条（节选）　企业进行技术转让所得，以及在技术转让过程中发生的与技术转让项目密切相关的技术咨询、技术服务和技术培训所得，按照国家有关规定减征、免征企业所得税。
单类引用要求核对
-/
def check_7dea78ae7455_16 : Rule :=
  ⟨"企业进行技术转让所得，以及在技术转让过程中发生的与技术转让项目密切相关的技术咨询、技术服务和技术培训所得，", "按照国家有关规定", .national, none, "减征、免征企业所得税"⟩
theorem rule_7dea78ae7455_16 (e : Evidence) :
    review check_7dea78ae7455_16 e = .conforms ↔ aligned check_7dea78ae7455_16 e :=
  aligned_iff check_7dea78ae7455_16 e
example : tests check_7dea78ae7455_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文节选
第五条（节选）　本省按照国家规定对外商投资实行准入前国民待遇加负面清单管理制度。
单类引用要求核对
-/
def check_1c670f310d5c_5 : Rule :=
  ⟨"本省", "按照国家规定", .national, none, "对外商投资实行准入前国民待遇加负面清单管理制度"⟩
theorem rule_1c670f310d5c_5 (e : Evidence) :
    review check_1c670f310d5c_5 e = .conforms ↔ aligned check_1c670f310d5c_5 e :=
  aligned_iff check_1c670f310d5c_5 e
example : tests check_1c670f310d5c_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第二十七条（节选）　利用财政性资金设立的研究开发机构、高等学校等单位转化科技成果所获得的收入全部留归本单位，由本单位按照国家和本省有关规定管理和使用。
两类引用要求核对
-/
def check_dffa907e08c8_27 : Rule :=
  ⟨"利用财政性资金设立的研究开发机构、高等学校等单位转化科技成果所获得的收入全部留归本单位，由本单位", "按照国家和本省有关规定", .national, (some .provincial), "管理和使用"⟩
theorem rule_dffa907e08c8_27 (e : Evidence) :
    review check_dffa907e08c8_27 e = .conforms ↔ aligned check_dffa907e08c8_27 e :=
  aligned_iff check_dffa907e08c8_27 e
example : tests check_dffa907e08c8_27 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第二十四条（节选）　省人民政府与上海市、浙江省人民政府按照国家规定，联合制定示范区企业投资项目核准目录。
单类引用要求核对
-/
def check_49cd1e9671ef_24 : Rule :=
  ⟨"省人民政府与上海市、浙江省人民政府", "按照国家规定", .national, none, "联合制定示范区企业投资项目核准目录"⟩
theorem rule_49cd1e9671ef_24 (e : Evidence) :
    review check_49cd1e9671ef_24 e = .conforms ↔ aligned check_49cd1e9671ef_24 e :=
  aligned_iff check_49cd1e9671ef_24 e
example : tests check_49cd1e9671ef_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文节选
第二十八条（节选）　台湾同胞投资者个人及其随行家属和台湾同胞投资企业中的台湾同胞职工及其随行家属，依照国家有关规定享受法律援助服务。
单类引用要求核对
-/
def check_0ceedc21338d_28 : Rule :=
  ⟨"台湾同胞投资者个人及其随行家属和台湾同胞投资企业中的台湾同胞职工及其随行家属，", "依照国家有关规定", .national, none, "享受法律援助服务"⟩
theorem rule_0ceedc21338d_28 (e : Evidence) :
    review check_0ceedc21338d_28 e = .conforms ↔ aligned check_0ceedc21338d_28 e :=
  aligned_iff check_0ceedc21338d_28 e
example : tests check_0ceedc21338d_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第八条（节选）　对当地经济社会发展有突出贡献的港澳投资者个人及港澳职工，按照国家和本省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_9387840c209b_8 : Rule :=
  ⟨"对当地经济社会发展有突出贡献的港澳投资者个人及港澳职工，", "按照国家和本省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_9387840c209b_8 (e : Evidence) :
    review check_9387840c209b_8 e = .conforms ↔ aligned check_9387840c209b_8 e :=
  aligned_iff check_9387840c209b_8 e
example : tests check_9387840c209b_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第十八条（节选）　鼓励港澳投资者按照国家有关规定在本省设立旅行社，支持在旅游科技研发、景区景点开发、多产业融合发展旅游产品等方面的投资合作。
单类引用要求核对
-/
def check_9387840c209b_18 : Rule :=
  ⟨"鼓励港澳投资者", "按照国家有关规定", .national, none, "在本省设立旅行社，支持在旅游科技研发、景区景点开发、多产业融合发展旅游产品等方面的投资合作"⟩
theorem rule_9387840c209b_18 (e : Evidence) :
    review check_9387840c209b_18 e = .conforms ↔ aligned check_9387840c209b_18 e :=
  aligned_iff check_9387840c209b_18 e
example : tests check_9387840c209b_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第三十条（节选）　港澳投资者以其在境内企业分配的利润进行直接投资，按照国家有关规定享受税收优惠。
单类引用要求核对
-/
def check_9387840c209b_30 : Rule :=
  ⟨"港澳投资者以其在境内企业分配的利润进行直接投资，", "按照国家有关规定", .national, none, "享受税收优惠"⟩
theorem rule_9387840c209b_30 (e : Evidence) :
    review check_9387840c209b_30 e = .conforms ↔ aligned check_9387840c209b_30 e :=
  aligned_iff check_9387840c209b_30 e
example : tests check_9387840c209b_30 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第三十一条（节选）　港澳投资企业在本省从事符合条件的国家重点扶持公共基础设施项目所得，在本省从事研发活动实际发生的费用、委托境外研发的委托方研发费、技术转让所得，按照国家有关规定享受税收优惠。
单类引用要求核对
-/
def check_9387840c209b_31 : Rule :=
  ⟨"港澳投资企业在本省从事符合条件的国家重点扶持公共基础设施项目所得，在本省从事研发活动实际发生的费用、委托境外研发的委托方研发费、技术转让所得，", "按照国家有关规定", .national, none, "享受税收优惠"⟩
theorem rule_9387840c209b_31 (e : Evidence) :
    review check_9387840c209b_31 e = .conforms ↔ aligned check_9387840c209b_31 e :=
  aligned_iff check_9387840c209b_31 e
example : tests check_9387840c209b_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第四十二条（节选）　港澳投资企业、个体工商户中的港澳职工，可以按照国家和本省的有关规定，纳入本省社会保险覆盖范围。
两类引用要求核对
-/
def check_9387840c209b_42 : Rule :=
  ⟨"港澳投资企业、个体工商户中的港澳职工，可以", "按照国家和本省的有关规定", .national, (some .provincial), "纳入本省社会保险覆盖范围"⟩
theorem rule_9387840c209b_42 (e : Evidence) :
    review check_9387840c209b_42 e = .conforms ↔ aligned check_9387840c209b_42 e :=
  aligned_iff check_9387840c209b_42 e
example : tests check_9387840c209b_42 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第十六条（节选）　公共图书馆应当按照国家和省有关规定，根据其功能、馆藏规模、馆舍面积、服务范围及服务人口等因素，合理设置岗位，配备相应的工作人员。
两类引用要求核对
-/
def check_4e288de2f90d_16 : Rule :=
  ⟨"公共图书馆应当", "按照国家和省有关规定", .national, (some .provincial), "根据其功能、馆藏规模、馆舍面积、服务范围及服务人口等因素，合理设置岗位，配备相应的工作人员"⟩
theorem rule_4e288de2f90d_16 (e : Evidence) :
    review check_4e288de2f90d_16 e = .conforms ↔ aligned check_4e288de2f90d_16 e :=
  aligned_iff check_4e288de2f90d_16 e
example : tests check_4e288de2f90d_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第四十九条（节选）　社会力量支持公共文化设施建设和公共文化活动、捐赠公共文化服务设施设备的，按照国家和省相关规定享受税费优惠。
两类引用要求核对
-/
def check_17f09cc88a5e_49 : Rule :=
  ⟨"社会力量支持公共文化设施建设和公共文化活动、捐赠公共文化服务设施设备的，", "按照国家和省相关规定", .national, (some .provincial), "享受税费优惠"⟩
theorem rule_17f09cc88a5e_49 (e : Evidence) :
    review check_17f09cc88a5e_49 e = .conforms ↔ aligned check_17f09cc88a5e_49 e :=
  aligned_iff check_17f09cc88a5e_49 e
example : tests check_17f09cc88a5e_49 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第十条（节选）　对在公共法律服务工作中作出突出贡献的组织和个人，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_0c30386814eb_10 : Rule :=
  ⟨"对在公共法律服务工作中作出突出贡献的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_0c30386814eb_10 (e : Evidence) :
    review check_0c30386814eb_10 e = .conforms ↔ aligned check_0c30386814eb_10 e :=
  aligned_iff check_0c30386814eb_10 e
example : tests check_0c30386814eb_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第二十一条（节选）　船舶应当按照国家规定在相应的记录簿上如实记载船舶污染物、废弃物的送交情况，并妥善保管好本航次船舶污染物、废弃物接收凭证，以备检查。
单类引用要求核对
-/
def check_7881c7da7e2e_21 : Rule :=
  ⟨"船舶应当", "按照国家规定", .national, none, "在相应的记录簿上如实记载船舶污染物、废弃物的送交情况，并妥善保管好本航次船舶污染物、废弃物接收凭证，以备检查"⟩
theorem rule_7881c7da7e2e_21 (e : Evidence) :
    review check_7881c7da7e2e_21 e = .conforms ↔ aligned check_7881c7da7e2e_21 e :=
  aligned_iff check_7881c7da7e2e_21 e
example : tests check_7881c7da7e2e_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第三十三条（节选）　船舶造成渔业水体污染事故的，由渔业渔政主管部门依照有关法律、法规的规定予以处罚。
两类引用要求核对
-/
def check_7881c7da7e2e_33 : Rule :=
  ⟨"船舶造成渔业水体污染事故的，由渔业渔政主管部门", "依照有关法律、法规的规定", .laws, (some .regulations), "予以处罚"⟩
theorem rule_7881c7da7e2e_33 (e : Evidence) :
    review check_7881c7da7e2e_33 e = .conforms ↔ aligned check_7881c7da7e2e_33 e :=
  aligned_iff check_7881c7da7e2e_33 e
example : tests check_7881c7da7e2e_33 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第二十三条（节选）　拖拉机、联合收割机的驾驶人应当按照国家规定经农业机械管理部门考试合格，取得驾驶证后，方可驾驶相应的农业机械。
单类引用要求核对
-/
def check_6b293e4f4efd_23 : Rule :=
  ⟨"拖拉机、联合收割机的驾驶人应当", "按照国家规定", .national, none, "经农业机械管理部门考试合格，取得驾驶证后，方可驾驶相应的农业机械"⟩
theorem rule_6b293e4f4efd_23 (e : Evidence) :
    review check_6b293e4f4efd_23 e = .conforms ↔ aligned check_6b293e4f4efd_23 e :=
  aligned_iff check_6b293e4f4efd_23 e
example : tests check_6b293e4f4efd_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第二十九条（节选）　省生态环境、市场监督管理部门会同农业农村主管部门和其他有关部门，依照国家有关规定，拟定有利于农业生态环境保护的地方环境质量标准和污染物排放标准，报省人民政府批准，并报国家生态环境部门备案。
单类引用要求核对
-/
def check_65d92ce3a959_29 : Rule :=
  ⟨"省生态环境、市场监督管理部门会同农业农村主管部门和其他有关部门，", "依照国家有关规定", .national, none, "拟定有利于农业生态环境保护的地方环境质量标准和污染物排放标准，报省人民政府批准，并报国家生态环境部门备案"⟩
theorem rule_65d92ce3a959_29 (e : Evidence) :
    review check_65d92ce3a959_29 e = .conforms ↔ aligned check_65d92ce3a959_29 e :=
  aligned_iff check_65d92ce3a959_29 e
example : tests check_65d92ce3a959_29 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文节选
第四条（节选）　开发县的新增、暂停、恢复、取消、退出等按照国家和省有关规定执行。
两类引用要求核对
-/
def check_10687ce7411d_4 : Rule :=
  ⟨"开发县的新增、暂停、恢复、取消、退出等", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_10687ce7411d_4 (e : Evidence) :
    review check_10687ce7411d_4 e = .conforms ↔ aligned check_10687ce7411d_4 e :=
  aligned_iff check_10687ce7411d_4 e
example : tests check_10687ce7411d_4 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第五十七条（节选）　农村地区未纳入公路规划的道路、桥梁、隧道，以及与城市道路共线的农村公路，由县（市、区）人民政府按照有关法律、法规的规定确定管理主体，履行管理职责。
两类引用要求核对
-/
def check_d1053381eeca_57 : Rule :=
  ⟨"农村地区未纳入公路规划的道路、桥梁、隧道，以及与城市道路共线的农村公路，由县（市、区）人民政府", "按照有关法律、法规的规定", .laws, (some .regulations), "确定管理主体，履行管理职责"⟩
theorem rule_d1053381eeca_57 (e : Evidence) :
    review check_d1053381eeca_57 e = .conforms ↔ aligned check_d1053381eeca_57 e :=
  aligned_iff check_d1053381eeca_57 e
example : tests check_d1053381eeca_57 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第十四条（节选）　当事人因分户要求分立土地承包经营权的，发包方应当与其分别签订承包合同，并按照国家规定办理土地承包经营权证书。
单类引用要求核对
-/
def check_39d80c234802_14 : Rule :=
  ⟨"当事人因分户要求分立土地承包经营权的，发包方应当与其分别签订承包合同，并", "按照国家规定", .national, none, "办理土地承包经营权证书"⟩
theorem rule_39d80c234802_14 (e : Evidence) :
    review check_39d80c234802_14 e = .conforms ↔ aligned check_39d80c234802_14 e :=
  aligned_iff check_39d80c234802_14 e
example : tests check_39d80c234802_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第十七条（节选）　农村河道河长名单的确定及其公布、河长的工作职责，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_f9e081984c0b_17 : Rule :=
  ⟨"农村河道河长名单的确定及其公布、河长的工作职责，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_f9e081984c0b_17 (e : Evidence) :
    review check_f9e081984c0b_17 e = .conforms ↔ aligned check_f9e081984c0b_17 e :=
  aligned_iff check_f9e081984c0b_17 e
example : tests check_f9e081984c0b_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第六条（节选）　省、设区的市、县（市、区）农村集体资产主管部门依照有关法律、法规的规定，负责本行政区域内农村集体资产管理工作的指导、协调、服务和监督。
两类引用要求核对
-/
def check_59d375b99fa9_6 : Rule :=
  ⟨"省、设区的市、县（市、区）农村集体资产主管部门", "依照有关法律、法规的规定", .laws, (some .regulations), "负责本行政区域内农村集体资产管理工作的指导、协调、服务和监督"⟩
theorem rule_59d375b99fa9_6 (e : Evidence) :
    review check_59d375b99fa9_6 e = .conforms ↔ aligned check_59d375b99fa9_6 e :=
  aligned_iff check_59d375b99fa9_6 e
example : tests check_59d375b99fa9_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文节选
第十条（节选）　捐赠人向境内捐赠的物资，依照法律、行政法规的规定减征或者免征进口关税和进口环节的增值税。
两类引用要求核对
-/
def check_920ea95cbe14_10 : Rule :=
  ⟨"捐赠人向境内捐赠的物资，", "依照法律、行政法规的规定", .laws, (some .administrative), "减征或者免征进口关税和进口环节的增值税"⟩
theorem rule_920ea95cbe14_10 (e : Evidence) :
    review check_920ea95cbe14_10 e = .conforms ↔ aligned check_920ea95cbe14_10 e :=
  aligned_iff check_920ea95cbe14_10 e
example : tests check_920ea95cbe14_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文节选
第十四条（节选）　捐赠人向境内捐赠物资的，由受赠人按照国家有关规定办理入境手续。
单类引用要求核对
-/
def check_920ea95cbe14_14 : Rule :=
  ⟨"捐赠人向境内捐赠物资的，由受赠人", "按照国家有关规定", .national, none, "办理入境手续"⟩
theorem rule_920ea95cbe14_14 (e : Evidence) :
    review check_920ea95cbe14_14 e = .conforms ↔ aligned check_920ea95cbe14_14 e :=
  aligned_iff check_920ea95cbe14_14 e
example : tests check_920ea95cbe14_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第十三条（节选）　国家历史文化名城的申报、确定，按照国家有关规定执行。
单类引用要求核对
-/
def check_2890a8c09f0c_13 : Rule :=
  ⟨"国家历史文化名城的申报、确定，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_2890a8c09f0c_13 (e : Evidence) :
    review check_2890a8c09f0c_13 e = .conforms ↔ aligned check_2890a8c09f0c_13 e :=
  aligned_iff check_2890a8c09f0c_13 e
example : tests check_2890a8c09f0c_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省反间谍安全防范工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a40ca2e3ee6
原文节选
第十条（节选）　涉及国家安全事项的建设项目的具体范围，由省国家安全机关会同有关部门根据国家有关规定在安全评估的基础上确定，报省人民政府批准。
单类引用要求核对
-/
def check_563c5e062326_10 : Rule :=
  ⟨"涉及国家安全事项的建设项目的具体范围，由省国家安全机关会同有关部门", "根据国家有关规定", .national, none, "在安全评估的基础上确定，报省人民政府批准"⟩
theorem rule_563c5e062326_10 (e : Evidence) :
    review check_563c5e062326_10 e = .conforms ↔ aligned check_563c5e062326_10 e :=
  aligned_iff check_563c5e062326_10 e
example : tests check_563c5e062326_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第十七条（节选）　高新技术企业自认定之日起，按照国家和本省有关规定享受相应的优惠政策。
两类引用要求核对
-/
def check_84326c0042c0_17 : Rule :=
  ⟨"高新技术企业自认定之日起，", "按照国家和本省有关规定", .national, (some .provincial), "享受相应的优惠政策"⟩
theorem rule_84326c0042c0_17 (e : Evidence) :
    review check_84326c0042c0_17 e = .conforms ↔ aligned check_84326c0042c0_17 e :=
  aligned_iff check_84326c0042c0_17 e
example : tests check_84326c0042c0_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第七条（节选）　对在哲学社会科学促进工作中做出突出贡献的组织和个人，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_2d0a2d9c3018_7 : Rule :=
  ⟨"对在哲学社会科学促进工作中做出突出贡献的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_2d0a2d9c3018_7 (e : Evidence) :
    review check_2d0a2d9c3018_7 e = .conforms ↔ aligned check_2d0a2d9c3018_7 e :=
  aligned_iff check_2d0a2d9c3018_7 e
example : tests check_2d0a2d9c3018_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第十条（节选）　本省按照国家规定建立国土空间规划体系。
单类引用要求核对
-/
def check_9ab3ca9b6267_10 : Rule :=
  ⟨"本省", "按照国家规定", .national, none, "建立国土空间规划体系"⟩
theorem rule_9ab3ca9b6267_10 (e : Evidence) :
    review check_9ab3ca9b6267_10 e = .conforms ↔ aligned check_9ab3ca9b6267_10 e :=
  aligned_iff check_9ab3ca9b6267_10 e
example : tests check_9ab3ca9b6267_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第三十条（节选）　耕地开垦费、新增建设用地的土地有偿使用费地方人民政府留成部分以及国有土地使用权出让金中用于农业土地开发部分等费用，按照国家和省有关规定用于耕地开发和农田建设与保护、土地综合整治、耕地质量建设和保护、耕作层剥离再利用等。
两类引用要求核对
-/
def check_9ab3ca9b6267_30 : Rule :=
  ⟨"耕地开垦费、新增建设用地的土地有偿使用费地方人民政府留成部分以及国有土地使用权出让金中用于农业土地开发部分等费用，", "按照国家和省有关规定", .national, (some .provincial), "用于耕地开发和农田建设与保护、土地综合整治、耕地质量建设和保护、耕作层剥离再利用等"⟩
theorem rule_9ab3ca9b6267_30 (e : Evidence) :
    review check_9ab3ca9b6267_30 e = .conforms ↔ aligned check_9ab3ca9b6267_30 e :=
  aligned_iff check_9ab3ca9b6267_30 e
example : tests check_9ab3ca9b6267_30 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第三十七条（节选）　本省按照国家规定对农用地实施分类管理。
单类引用要求核对
-/
def check_0a2b1f5bf235_37 : Rule :=
  ⟨"本省", "按照国家规定", .national, none, "对农用地实施分类管理"⟩
theorem rule_0a2b1f5bf235_37 (e : Evidence) :
    review check_0a2b1f5bf235_37 e = .conforms ↔ aligned check_0a2b1f5bf235_37 e :=
  aligned_iff check_0a2b1f5bf235_37 e
example : tests check_0a2b1f5bf235_37 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第七十六条（节选）　地方人民政府依法获得的生态环境损害赔偿资金，按照国家有关规定统筹用于在损害结果发生地开展的生态环境修复相关工作。
单类引用要求核对
-/
def check_0a2b1f5bf235_76 : Rule :=
  ⟨"地方人民政府依法获得的生态环境损害赔偿资金，", "按照国家有关规定", .national, none, "统筹用于在损害结果发生地开展的生态环境修复相关工作"⟩
theorem rule_0a2b1f5bf235_76 (e : Evidence) :
    review check_0a2b1f5bf235_76 e = .conforms ↔ aligned check_0a2b1f5bf235_76 e :=
  aligned_iff check_0a2b1f5bf235_76 e
example : tests check_0a2b1f5bf235_76 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第十九条（节选）　县级以上地方人民政府按照国家和省有关规定建立健全水权交易制度，推进地下水区域水权交易、取水权交易。
两类引用要求核对
-/
def check_3aa230e66e8c_19 : Rule :=
  ⟨"县级以上地方人民政府", "按照国家和省有关规定", .national, (some .provincial), "建立健全水权交易制度，推进地下水区域水权交易、取水权交易"⟩
theorem rule_3aa230e66e8c_19 (e : Evidence) :
    review check_3aa230e66e8c_19 e = .conforms ↔ aligned check_3aa230e66e8c_19 e :=
  aligned_iff check_3aa230e66e8c_19 e
example : tests check_3aa230e66e8c_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第八条（节选）　县级以上地方人民政府对在地方金融工作中作出突出贡献的组织和个人，可以按照国家和省有关规定给予表彰。
两类引用要求核对
-/
def check_76758f2bcbd7_8 : Rule :=
  ⟨"县级以上地方人民政府对在地方金融工作中作出突出贡献的组织和个人，可以", "按照国家和省有关规定", .national, (some .provincial), "给予表彰"⟩
theorem rule_76758f2bcbd7_8 (e : Evidence) :
    review check_76758f2bcbd7_8 e = .conforms ↔ aligned check_76758f2bcbd7_8 e :=
  aligned_iff check_76758f2bcbd7_8 e
example : tests check_76758f2bcbd7_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第六十九条（节选）　本省实施城市执法体制改革，在有关领域和区域实行相对集中行政许可权、实施综合执法，以及街道办事处、乡镇人民政府承接市容环卫管理有关职权的，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_1761c1f1f33c_69 : Rule :=
  ⟨"本省实施城市执法体制改革，在有关领域和区域实行相对集中行政许可权、实施综合执法，以及街道办事处、乡镇人民政府承接市容环卫管理有关职权的，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_1761c1f1f33c_69 (e : Evidence) :
    review check_1761c1f1f33c_69 e = .conforms ↔ aligned check_1761c1f1f33c_69 e :=
  aligned_iff check_1761c1f1f33c_69 e
example : tests check_1761c1f1f33c_69 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第十五条（节选）　商品房建筑面积由套内建筑面积和分摊的共有建筑面积组成，套内建筑面积部分为独立产权，分摊的共有建筑面积部分为共有产权，购房人按照法律、法规的规定对其享有权利，承担责任。
两类引用要求核对
-/
def check_6f9de4c4238f_15 : Rule :=
  ⟨"商品房建筑面积由套内建筑面积和分摊的共有建筑面积组成，套内建筑面积部分为独立产权，分摊的共有建筑面积部分为共有产权，购房人", "按照法律、法规的规定", .laws, (some .regulations), "对其享有权利，承担责任"⟩
theorem rule_6f9de4c4238f_15 (e : Evidence) :
    review check_6f9de4c4238f_15 e = .conforms ↔ aligned check_6f9de4c4238f_15 e :=
  aligned_iff check_6f9de4c4238f_15 e
example : tests check_6f9de4c4238f_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace
原文节选
第十三条（节选）　城市居住区和单位的绿化标准，由省人民政府建设（园林）行政主管部门根据国家有关规定制订。
单类引用要求核对
-/
def check_bb839f39828d_13 : Rule :=
  ⟨"城市居住区和单位的绿化标准，由省人民政府建设（园林）行政主管部门", "根据国家有关规定", .national, none, "制订"⟩
theorem rule_bb839f39828d_13 (e : Evidence) :
    review check_bb839f39828d_13 e = .conforms ↔ aligned check_bb839f39828d_13 e :=
  aligned_iff check_bb839f39828d_13 e
example : tests check_bb839f39828d_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文节选
第九条（节选）　对在基层卫生工作中做出突出贡献的组织和个人，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_cbe0ac9e59a3_9 : Rule :=
  ⟨"对在基层卫生工作中做出突出贡献的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_cbe0ac9e59a3_9 (e : Evidence) :
    review check_cbe0ac9e59a3_9 e = .conforms ↔ aligned check_cbe0ac9e59a3_9 e :=
  aligned_iff check_cbe0ac9e59a3_9 e
example : tests check_cbe0ac9e59a3_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第九条（节选）　对保障妇女合法权益成绩显著的组织和个人，按照国家和省有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_d09616cdb5f5_9 : Rule :=
  ⟨"对保障妇女合法权益成绩显著的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰和奖励"⟩
theorem rule_d09616cdb5f5_9 (e : Evidence) :
    review check_d09616cdb5f5_9 e = .conforms ↔ aligned check_d09616cdb5f5_9 e :=
  aligned_iff check_d09616cdb5f5_9 e
example : tests check_d09616cdb5f5_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第三十八条（节选）　具体实施办法由省应急管理部门会同有关部门按照国家规定制定。
单类引用要求核对
-/
def check_003a0d56f5bc_38 : Rule :=
  ⟨"具体实施办法由省应急管理部门会同有关部门", "按照国家规定", .national, none, "制定"⟩
theorem rule_003a0d56f5bc_38 (e : Evidence) :
    review check_003a0d56f5bc_38 e = .conforms ↔ aligned check_003a0d56f5bc_38 e :=
  aligned_iff check_003a0d56f5bc_38 e
example : tests check_003a0d56f5bc_38 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第四十三条（节选）　宗教团体、宗教院校、宗教活动场所可以按照国家有关规定，以自养为目的开展与其宗教宗旨、习俗相符的经营活动。
单类引用要求核对
-/
def check_35d9f85b351c_43 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所可以", "按照国家有关规定", .national, none, "以自养为目的开展与其宗教宗旨、习俗相符的经营活动"⟩
theorem rule_35d9f85b351c_43 (e : Evidence) :
    review check_35d9f85b351c_43 e = .conforms ↔ aligned check_35d9f85b351c_43 e :=
  aligned_iff check_35d9f85b351c_43 e
example : tests check_35d9f85b351c_43 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第六十九条（节选）　侨居国外的中国公民和香港特别行政区、澳门特别行政区、台湾地区的居民在本省进行宗教活动，按照国家有关规定执行。
单类引用要求核对
-/
def check_35d9f85b351c_69 : Rule :=
  ⟨"侨居国外的中国公民和香港特别行政区、澳门特别行政区、台湾地区的居民在本省进行宗教活动，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_35d9f85b351c_69 (e : Evidence) :
    review check_35d9f85b351c_69 e = .conforms ↔ aligned check_35d9f85b351c_69 e :=
  aligned_iff check_35d9f85b351c_69 e
example : tests check_35d9f85b351c_69 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第四十四条（节选）　各级税务部门应当足额征收教育费附加、地方教育附加和地方教育基金，各级财政部门应当按照国家和省有关规定将其用于支持义务教育发展。
两类引用要求核对
-/
def check_d8eb20f487d2_44 : Rule :=
  ⟨"各级税务部门应当足额征收教育费附加、地方教育附加和地方教育基金，各级财政部门应当", "按照国家和省有关规定", .national, (some .provincial), "将其用于支持义务教育发展"⟩
theorem rule_d8eb20f487d2_44 (e : Evidence) :
    review check_d8eb20f487d2_44 e = .conforms ↔ aligned check_d8eb20f487d2_44 e :=
  aligned_iff check_d8eb20f487d2_44 e
example : tests check_d8eb20f487d2_44 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第二条（节选）　地方各级人民代表大会代表依照法律规定选举产生，是地方各级国家权力机关组成人员。
单类引用要求核对
-/
def check_082aca1a2496_2 : Rule :=
  ⟨"地方各级人民代表大会代表", "依照法律规定", .laws, none, "选举产生，是地方各级国家权力机关组成人员"⟩
theorem rule_082aca1a2496_2 (e : Evidence) :
    review check_082aca1a2496_2 e = .conforms ↔ aligned check_082aca1a2496_2 e :=
  aligned_iff check_082aca1a2496_2 e
example : tests check_082aca1a2496_2 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
原文节选
第八条（节选）　归侨、侨眷境外亲友捐赠物资用于本省公益事业的，依照法律、行政法规的规定减征或者免征关税和进口环节的增值税。
两类引用要求核对
-/
def check_1b8f62231854_8 : Rule :=
  ⟨"归侨、侨眷境外亲友捐赠物资用于本省公益事业的，", "依照法律、行政法规的规定", .laws, (some .administrative), "减征或者免征关税和进口环节的增值税"⟩
theorem rule_1b8f62231854_8 (e : Evidence) :
    review check_1b8f62231854_8 e = .conforms ↔ aligned check_1b8f62231854_8 e :=
  aligned_iff check_1b8f62231854_8 e
example : tests check_1b8f62231854_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
原文节选
第二十一条（节选）　归侨、侨眷申请自费出国学习、讲学和学成回国要求到本省工作的，按照国家和本省的有关规定办理。
两类引用要求核对
-/
def check_1b8f62231854_21 : Rule :=
  ⟨"归侨、侨眷申请自费出国学习、讲学和学成回国要求到本省工作的，", "按照国家和本省的有关规定", .national, (some .provincial), "办理"⟩
theorem rule_1b8f62231854_21 (e : Evidence) :
    review check_1b8f62231854_21 e = .conforms ↔ aligned check_1b8f62231854_21 e :=
  aligned_iff check_1b8f62231854_21 e
example : tests check_1b8f62231854_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第四条（节选）　学校和其他教育机构根据国家和省有关规定，自主进行教师管理工作。
两类引用要求核对
-/
def check_59e9445b233c_4 : Rule :=
  ⟨"学校和其他教育机构", "根据国家和省有关规定", .national, (some .provincial), "自主进行教师管理工作"⟩
theorem rule_59e9445b233c_4 (e : Evidence) :
    review check_59e9445b233c_4 e = .conforms ↔ aligned check_59e9445b233c_4 e :=
  aligned_iff check_59e9445b233c_4 e
example : tests check_59e9445b233c_4 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第十一条（节选）　教师职务的评审及聘任办法，按照国家有关规定执行。
单类引用要求核对
-/
def check_59e9445b233c_11 : Rule :=
  ⟨"教师职务的评审及聘任办法，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_59e9445b233c_11 (e : Evidence) :
    review check_59e9445b233c_11 e = .conforms ↔ aligned check_59e9445b233c_11 e :=
  aligned_iff check_59e9445b233c_11 e
example : tests check_59e9445b233c_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第二十五条（节选）　作出突出贡献的教师按照国家规定，享受政府特殊津贴。
单类引用要求核对
-/
def check_59e9445b233c_25 : Rule :=
  ⟨"作出突出贡献的教师", "按照国家规定", .national, none, "享受政府特殊津贴"⟩
theorem rule_59e9445b233c_25 (e : Evidence) :
    review check_59e9445b233c_25 e = .conforms ↔ aligned check_59e9445b233c_25 e :=
  aligned_iff check_59e9445b233c_25 e
example : tests check_59e9445b233c_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第二十七条（节选）　取得中级以上职称的教师，其农村户口的配偶和未成年子女可以转为城镇户口，并按照国家和省有关规定办理。
两类引用要求核对
-/
def check_59e9445b233c_27 : Rule :=
  ⟨"取得中级以上职称的教师，其农村户口的配偶和未成年子女可以转为城镇户口，并", "按照国家和省有关规定", .national, (some .provincial), "办理"⟩
theorem rule_59e9445b233c_27 (e : Evidence) :
    review check_59e9445b233c_27 e = .conforms ↔ aligned check_59e9445b233c_27 e :=
  aligned_iff check_59e9445b233c_27 e
example : tests check_59e9445b233c_27 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第三十三条（节选）　民办教师待遇由各级人民政府和有关部门按照国家和省有关规定执行。
两类引用要求核对
-/
def check_59e9445b233c_33 : Rule :=
  ⟨"民办教师待遇由各级人民政府和有关部门", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_59e9445b233c_33 (e : Evidence) :
    review check_59e9445b233c_33 e = .conforms ↔ aligned check_59e9445b233c_33 e :=
  aligned_iff check_59e9445b233c_33 e
example : tests check_59e9445b233c_33 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第二十条（节选）　国有林场、森林公园和自然保护区的建立、撤销、合并，以及林业主管部门管理的国有森林公园和自然保护区隶属关系的改变，按照国家和省有关规定办理。
两类引用要求核对
-/
def check_00d744c7fbe9_20 : Rule :=
  ⟨"国有林场、森林公园和自然保护区的建立、撤销、合并，以及林业主管部门管理的国有森林公园和自然保护区隶属关系的改变，", "按照国家和省有关规定", .national, (some .provincial), "办理"⟩
theorem rule_00d744c7fbe9_20 (e : Evidence) :
    review check_00d744c7fbe9_20 e = .conforms ↔ aligned check_00d744c7fbe9_20 e :=
  aligned_iff check_00d744c7fbe9_20 e
example : tests check_00d744c7fbe9_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第八条（节选）　对在对台经济文化交流合作工作中做出突出贡献的组织和个人，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_d012392b9e7c_8 : Rule :=
  ⟨"对在对台经济文化交流合作工作中做出突出贡献的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_d012392b9e7c_8 (e : Evidence) :
    review check_d012392b9e7c_8 e = .conforms ↔ aligned check_d012392b9e7c_8 e :=
  aligned_iff check_d012392b9e7c_8 e
example : tests check_d012392b9e7c_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第十三条（节选）　台湾同胞投资企业参与国际标准、国家标准、行业标准制定和修订，按照本省规定享受补助。
单类引用要求核对
-/
def check_d012392b9e7c_13 : Rule :=
  ⟨"台湾同胞投资企业参与国际标准、国家标准、行业标准制定和修订，", "按照本省规定", .provincial, none, "享受补助"⟩
theorem rule_d012392b9e7c_13 (e : Evidence) :
    review check_d012392b9e7c_13 e = .conforms ↔ aligned check_d012392b9e7c_13 e :=
  aligned_iff check_d012392b9e7c_13 e
example : tests check_d012392b9e7c_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第八条（节选）　为广播电视发展做出突出贡献的单位和个人，由县级以上地方人民政府或者广播电视行政部门按照国家和省有关规定给予表彰。
两类引用要求核对
-/
def check_5d84512d94fc_8 : Rule :=
  ⟨"为广播电视发展做出突出贡献的单位和个人，由县级以上地方人民政府或者广播电视行政部门", "按照国家和省有关规定", .national, (some .provincial), "给予表彰"⟩
theorem rule_5d84512d94fc_8 (e : Evidence) :
    review check_5d84512d94fc_8 e = .conforms ↔ aligned check_5d84512d94fc_8 e :=
  aligned_iff check_5d84512d94fc_8 e
example : tests check_5d84512d94fc_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第三十五条（节选）　广播电台、电视台、信息网络传播视听节目服务单位、公共视听载体运营单位应当按照国家和省有关规定播放公益广告和公益性信息。
两类引用要求核对
-/
def check_5d84512d94fc_35 : Rule :=
  ⟨"广播电台、电视台、信息网络传播视听节目服务单位、公共视听载体运营单位应当", "按照国家和省有关规定", .national, (some .provincial), "播放公益广告和公益性信息"⟩
theorem rule_5d84512d94fc_35 (e : Evidence) :
    review check_5d84512d94fc_35 e = .conforms ↔ aligned check_5d84512d94fc_35 e :=
  aligned_iff check_5d84512d94fc_35 e
example : tests check_5d84512d94fc_35 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第二十五条（节选）　设区的市、县（市、区）人民政府按照国家和省有关规定，可以将经济管理、投资服务等权限依照法定程序赋予开发区管理机构。
两类引用要求核对
-/
def check_4b9c0512a750_25 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "按照国家和省有关规定", .national, (some .provincial), "可以将经济管理、投资服务等权限依照法定程序赋予开发区管理机构"⟩
theorem rule_4b9c0512a750_25 (e : Evidence) :
    review check_4b9c0512a750_25 e = .conforms ↔ aligned check_4b9c0512a750_25 e :=
  aligned_iff check_4b9c0512a750_25 e
example : tests check_4b9c0512a750_25 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第三十条（节选）　地方各级人民政府及有关部门、单位可以依法通过购买服务等方式，支持志愿服务运营管理，并按照国家有关规定向社会公开购买服务的项目目录、服务标准、资金预算等相关信息。
单类引用要求核对
-/
def check_1baaeea07f40_30 : Rule :=
  ⟨"地方各级人民政府及有关部门、单位可以依法通过购买服务等方式，支持志愿服务运营管理，并", "按照国家有关规定", .national, none, "向社会公开购买服务的项目目录、服务标准、资金预算等相关信息"⟩
theorem rule_1baaeea07f40_30 (e : Evidence) :
    review check_1baaeea07f40_30 e = .conforms ↔ aligned check_1baaeea07f40_30 e :=
  aligned_iff check_1baaeea07f40_30 e
example : tests check_1baaeea07f40_30 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第十九条（节选）　公共机构以及公共场所、公共设施的所有者、管理者或者使用者应当支持通信网络基础设施建设，按照国家和省有关规定开放建筑物、绿地、杆塔等资源，推进智慧杆塔建设和一杆多用。
两类引用要求核对
-/
def check_fbaa91550a49_19 : Rule :=
  ⟨"公共机构以及公共场所、公共设施的所有者、管理者或者使用者应当支持通信网络基础设施建设，", "按照国家和省有关规定", .national, (some .provincial), "开放建筑物、绿地、杆塔等资源，推进智慧杆塔建设和一杆多用"⟩
theorem rule_fbaa91550a49_19 (e : Evidence) :
    review check_fbaa91550a49_19 e = .conforms ↔ aligned check_fbaa91550a49_19 e :=
  aligned_iff check_fbaa91550a49_19 e
example : tests check_fbaa91550a49_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第三十四条（节选）　公共管理和服务机构应当按照国家和省有关规定，通过公共数据平台开放公共数据。
两类引用要求核对
-/
def check_6b8312be9606_34 : Rule :=
  ⟨"公共管理和服务机构应当", "按照国家和省有关规定", .national, (some .provincial), "通过公共数据平台开放公共数据"⟩
theorem rule_6b8312be9606_34 (e : Evidence) :
    review check_6b8312be9606_34 e = .conforms ↔ aligned check_6b8312be9606_34 e :=
  aligned_iff check_6b8312be9606_34 e
example : tests check_6b8312be9606_34 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第六十四条（节选）　省网信部门按照国家有关规定统筹协调全省数据跨境流动安全管理工作，会同数据主管部门、国家安全机关等开展数据出境安全评估和相关监督管理。
单类引用要求核对
-/
def check_6b8312be9606_64 : Rule :=
  ⟨"省网信部门", "按照国家有关规定", .national, none, "统筹协调全省数据跨境流动安全管理工作，会同数据主管部门、国家安全机关等开展数据出境安全评估和相关监督管理"⟩
theorem rule_6b8312be9606_64 (e : Evidence) :
    review check_6b8312be9606_64 e = .conforms ↔ aligned check_6b8312be9606_64 e :=
  aligned_iff check_6b8312be9606_64 e
example : tests check_6b8312be9606_64 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第三十六条（节选）　复制、拓印文物按照国家有关规定办理审批手续。
单类引用要求核对
-/
def check_42e7901bd425_36 : Rule :=
  ⟨"复制、拓印文物", "按照国家有关规定", .national, none, "办理审批手续"⟩
theorem rule_42e7901bd425_36 (e : Evidence) :
    review check_42e7901bd425_36 e = .conforms ↔ aligned check_42e7901bd425_36 e :=
  aligned_iff check_42e7901bd425_36 e
example : tests check_42e7901bd425_36 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第二十九条（节选）　宾馆饭店的用水、用气、用电、用热收费标准，按照国家规定与工业企业同价。
单类引用要求核对
-/
def check_744ed1c0d3b9_29 : Rule :=
  ⟨"宾馆饭店的用水、用气、用电、用热收费标准，", "按照国家规定", .national, none, "与工业企业同价"⟩
theorem rule_744ed1c0d3b9_29 (e : Evidence) :
    review check_744ed1c0d3b9_29 e = .conforms ↔ aligned check_744ed1c0d3b9_29 e :=
  aligned_iff check_744ed1c0d3b9_29 e
example : tests check_744ed1c0d3b9_29 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第十条（节选）　使用无线电频率应当依法取得许可，许可的范围、条件、程序等按照国家有关规定执行。
单类引用要求核对
-/
def check_e2af60b177f9_10 : Rule :=
  ⟨"使用无线电频率应当依法取得许可，许可的范围、条件、程序等", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_e2af60b177f9_10 (e : Evidence) :
    review check_e2af60b177f9_10 e = .conforms ↔ aligned check_e2af60b177f9_10 e :=
  aligned_iff check_e2af60b177f9_10 e
example : tests check_e2af60b177f9_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第二十五条（节选）　无线电管理部门根据国家有关规定开展无线电领域失信行为认定和信用评价，依法依规实施分级分类监管和失信惩戒。
单类引用要求核对
-/
def check_e2af60b177f9_25 : Rule :=
  ⟨"无线电管理部门", "根据国家有关规定", .national, none, "开展无线电领域失信行为认定和信用评价，依法依规实施分级分类监管和失信惩戒"⟩
theorem rule_e2af60b177f9_25 (e : Evidence) :
    review check_e2af60b177f9_25 e = .conforms ↔ aligned check_e2af60b177f9_25 e :=
  aligned_iff check_e2af60b177f9_25 e
example : tests check_e2af60b177f9_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第四十四条（节选）　对经济困难的村，按照国家和省有关规定给予补助，补助经费列入县（市、区）、乡镇财政预算。
两类引用要求核对
-/
def check_64d5cea611c1_44 : Rule :=
  ⟨"对经济困难的村，", "按照国家和省有关规定", .national, (some .provincial), "给予补助，补助经费列入县（市、区）、乡镇财政预算"⟩
theorem rule_64d5cea611c1_44 (e : Evidence) :
    review check_64d5cea611c1_44 e = .conforms ↔ aligned check_64d5cea611c1_44 e :=
  aligned_iff check_64d5cea611c1_44 e
example : tests check_64d5cea611c1_44 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第三十三条（节选）　核事故应急响应启动后，负责核事故信息发布的部门应当按照国家和省有关规定，通过发布新闻通稿、召开新闻发布会、组织新闻媒体采访、利用官方信息平台等方式，及时组织发布相关信息，做好舆情引导和公众沟通等工作。
两类引用要求核对
-/
def check_933d4736365f_33 : Rule :=
  ⟨"核事故应急响应启动后，负责核事故信息发布的部门应当", "按照国家和省有关规定", .national, (some .provincial), "通过发布新闻通稿、召开新闻发布会、组织新闻媒体采访、利用官方信息平台等方式，及时组织发布相关信息，做好舆情引导和公众沟通等工作"⟩
theorem rule_933d4736365f_33 (e : Evidence) :
    review check_933d4736365f_33 e = .conforms ↔ aligned check_933d4736365f_33 e :=
  aligned_iff check_933d4736365f_33 e
example : tests check_933d4736365f_33 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第五条（节选）　对在档案工作中做出显著成绩或者向国家捐献重要、珍贵档案的单位和个人，按照国家有关规定给予表彰、奖励。
单类引用要求核对
-/
def check_65364a9ef3d4_5 : Rule :=
  ⟨"对在档案工作中做出显著成绩或者向国家捐献重要、珍贵档案的单位和个人，", "按照国家有关规定", .national, none, "给予表彰、奖励"⟩
theorem rule_65364a9ef3d4_5 (e : Evidence) :
    review check_65364a9ef3d4_5 e = .conforms ↔ aligned check_65364a9ef3d4_5 e :=
  aligned_iff check_65364a9ef3d4_5 e
example : tests check_65364a9ef3d4_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第十五条（节选）　重大科学技术研究项目建档工作，应当与项目立项、计划进度、成果验收鉴定和评审同步，各类档案按照国家有关规定保存。
单类引用要求核对
-/
def check_65364a9ef3d4_15 : Rule :=
  ⟨"重大科学技术研究项目建档工作，应当与项目立项、计划进度、成果验收鉴定和评审同步，各类档案", "按照国家有关规定", .national, none, "保存"⟩
theorem rule_65364a9ef3d4_15 (e : Evidence) :
    review check_65364a9ef3d4_15 e = .conforms ↔ aligned check_65364a9ef3d4_15 e :=
  aligned_iff check_65364a9ef3d4_15 e
example : tests check_65364a9ef3d4_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第二十四条（节选）　各级国家档案馆应当建立馆藏档案开放审核协同机制，会同档案形成单位或者移交单位进行开放审核，分期分批公布开放档案目录，根据国家有关规定向社会开放档案。
单类引用要求核对
-/
def check_65364a9ef3d4_24 : Rule :=
  ⟨"各级国家档案馆应当建立馆藏档案开放审核协同机制，会同档案形成单位或者移交单位进行开放审核，分期分批公布开放档案目录，", "根据国家有关规定", .national, none, "向社会开放档案"⟩
theorem rule_65364a9ef3d4_24 (e : Evidence) :
    review check_65364a9ef3d4_24 e = .conforms ↔ aligned check_65364a9ef3d4_24 e :=
  aligned_iff check_65364a9ef3d4_24 e
example : tests check_65364a9ef3d4_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a
原文节选
第十八条（节选）　预备役部队的组织建设，预备役军官的选拔、管理、任免按照国家有关规定执行。
单类引用要求核对
-/
def check_3c2745aeaba3_18 : Rule :=
  ⟨"预备役部队的组织建设，预备役军官的选拔、管理、任免", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_3c2745aeaba3_18 (e : Evidence) :
    review check_3c2745aeaba3_18 e = .conforms ↔ aligned check_3c2745aeaba3_18 e :=
  aligned_iff check_3c2745aeaba3_18 e
example : tests check_3c2745aeaba3_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第四十三条（节选）　遇险财产的救助，按照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_87c1b1e47fd8_43 : Rule :=
  ⟨"遇险财产的救助，", "按照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_87c1b1e47fd8_43 (e : Evidence) :
    review check_87c1b1e47fd8_43 e = .conforms ↔ aligned check_87c1b1e47fd8_43 e :=
  aligned_iff check_87c1b1e47fd8_43 e
example : tests check_87c1b1e47fd8_43 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a
原文节选
第十九条（节选）　水土保持方案报告形式分为水土保持方案报告书和水土保持方案报告表，具体编报情形按照国家有关规定执行。
单类引用要求核对
-/
def check_b711265250c9_19 : Rule :=
  ⟨"水土保持方案报告形式分为水土保持方案报告书和水土保持方案报告表，具体编报情形", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_b711265250c9_19 (e : Evidence) :
    review check_b711265250c9_19 e = .conforms ↔ aligned check_b711265250c9_19 e :=
  aligned_iff check_b711265250c9_19 e
example : tests check_b711265250c9_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第二十三条（节选）　水库运行调度方案的编制、审批和实施，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_d62f180aa3a4_23 : Rule :=
  ⟨"水库运行调度方案的编制、审批和实施，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_d62f180aa3a4_23 (e : Evidence) :
    review check_d62f180aa3a4_23 e = .conforms ↔ aligned check_d62f180aa3a4_23 e :=
  aligned_iff check_d62f180aa3a4_23 e
example : tests check_d62f180aa3a4_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第三十六条（节选）　餐饮、洗车、洗衣、洗浴、美容美发等行业经营者应当按照国家有关规定将污水排入城镇排水设施，有关主管部门应当推动行业经营者设置隔油池等污水预处理设施。
单类引用要求核对
-/
def check_68c7c935e7ba_36 : Rule :=
  ⟨"餐饮、洗车、洗衣、洗浴、美容美发等行业经营者应当", "按照国家有关规定", .national, none, "将污水排入城镇排水设施，有关主管部门应当推动行业经营者设置隔油池等污水预处理设施"⟩
theorem rule_68c7c935e7ba_36 (e : Evidence) :
    review check_68c7c935e7ba_36 e = .conforms ↔ aligned check_68c7c935e7ba_36 e :=
  aligned_iff check_68c7c935e7ba_36 e
example : tests check_68c7c935e7ba_36 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第三十六条（节选）　其中用于矿泉水生产、地热发电、地热温泉等经营活动的，还应当依照有关法律、行政法规的规定办理相关手续。
两类引用要求核对
-/
def check_2ec49ccdef84_36 : Rule :=
  ⟨"其中用于矿泉水生产、地热发电、地热温泉等经营活动的，还应当", "依照有关法律、行政法规的规定", .laws, (some .administrative), "办理相关手续"⟩
theorem rule_2ec49ccdef84_36 (e : Evidence) :
    review check_2ec49ccdef84_36 e = .conforms ↔ aligned check_2ec49ccdef84_36 e :=
  aligned_iff check_2ec49ccdef84_36 e
example : tests check_2ec49ccdef84_36 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第十条（节选）　对在法律援助工作中做出突出贡献的组织和个人，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_32614bfcebe5_10 : Rule :=
  ⟨"对在法律援助工作中做出突出贡献的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_32614bfcebe5_10 (e : Evidence) :
    review check_32614bfcebe5_10 e = .conforms ↔ aligned check_32614bfcebe5_10 e :=
  aligned_iff check_32614bfcebe5_10 e
example : tests check_32614bfcebe5_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第四十七条（节选）　测绘资质审查、测绘资质证书发放的条件和程序按照国家和省有关规定执行。
两类引用要求核对
-/
def check_c6c452e0011e_47 : Rule :=
  ⟨"测绘资质审查、测绘资质证书发放的条件和程序", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_c6c452e0011e_47 (e : Evidence) :
    review check_c6c452e0011e_47 e = .conforms ↔ aligned check_c6c452e0011e_47 e :=
  aligned_iff check_c6c452e0011e_47 e
example : tests check_c6c452e0011e_47 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第九十二条（节选）　铁路、港航、民航、林业系统的消防工作，按照国家有关规定执行。
单类引用要求核对
-/
def check_01a9c73ee46d_92 : Rule :=
  ⟨"铁路、港航、民航、林业系统的消防工作，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_01a9c73ee46d_92 (e : Evidence) :
    review check_01a9c73ee46d_92 e = .conforms ↔ aligned check_01a9c73ee46d_92 e :=
  aligned_iff check_01a9c73ee46d_92 e
example : tests check_01a9c73ee46d_92 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第三十六条（节选）　渔业船舶安全事故的调查处理，依照国家有关规定执行。
单类引用要求核对
-/
def check_8b440ac3f355_36 : Rule :=
  ⟨"渔业船舶安全事故的调查处理，", "依照国家有关规定", .national, none, "执行"⟩
theorem rule_8b440ac3f355_36 (e : Evidence) :
    review check_8b440ac3f355_36 e = .conforms ↔ aligned check_8b440ac3f355_36 e :=
  aligned_iff check_8b440ac3f355_36 e
example : tests check_8b440ac3f355_36 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第四十五条（节选）　县级以上地方人民政府有关部门按照国家和省有关规定，及时将生态产品信息录入生态产品经营管理平台。
两类引用要求核对
-/
def check_494db03361b4_45 : Rule :=
  ⟨"县级以上地方人民政府有关部门", "按照国家和省有关规定", .national, (some .provincial), "及时将生态产品信息录入生态产品经营管理平台"⟩
theorem rule_494db03361b4_45 (e : Evidence) :
    review check_494db03361b4_45 e = .conforms ↔ aligned check_494db03361b4_45 e :=
  aligned_iff check_494db03361b4_45 e
example : tests check_494db03361b4_45 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第二十三条（节选）　企业发生的知识产权申请费、注册费、代理费、研发成果的检索和评议费用，以及与研发活动直接相关的其他费用，按照国家有关规定享受研发费用加计扣除优惠。
单类引用要求核对
-/
def check_62f02681b3e1_23 : Rule :=
  ⟨"企业发生的知识产权申请费、注册费、代理费、研发成果的检索和评议费用，以及与研发活动直接相关的其他费用，", "按照国家有关规定", .national, none, "享受研发费用加计扣除优惠"⟩
theorem rule_62f02681b3e1_23 (e : Evidence) :
    review check_62f02681b3e1_23 e = .conforms ↔ aligned check_62f02681b3e1_23 e :=
  aligned_iff check_62f02681b3e1_23 e
example : tests check_62f02681b3e1_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第六十一条（节选）　相关行政部门查办的社会保险基金违法违规案件，依法应当由任免机关或者司法机关处理的，应当按照相关法律、法规的规定及时移交。
两类引用要求核对
-/
def check_c4ffbea6240c_61 : Rule :=
  ⟨"相关行政部门查办的社会保险基金违法违规案件，依法应当由任免机关或者司法机关处理的，应当", "按照相关法律、法规的规定", .laws, (some .regulations), "及时移交"⟩
theorem rule_c4ffbea6240c_61 (e : Evidence) :
    review check_c4ffbea6240c_61 e = .conforms ↔ aligned check_c4ffbea6240c_61 e :=
  aligned_iff check_c4ffbea6240c_61 e
example : tests check_c4ffbea6240c_61 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文节选
第三十四条（节选）　外籍员工和香港、澳门、台湾员工的社会保险，按照国家有关规定执行。
单类引用要求核对
-/
def check_5503d16dbad6_34 : Rule :=
  ⟨"外籍员工和香港、澳门、台湾员工的社会保险，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_5503d16dbad6_34 (e : Evidence) :
    review check_5503d16dbad6_34 e = .conforms ↔ aligned check_5503d16dbad6_34 e :=
  aligned_iff check_5503d16dbad6_34 e
example : tests check_5503d16dbad6_34 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第二十五条（节选）　信用主体受到国家机关、法律法规授权的具有管理公共事务职能的组织和人民团体表彰、奖励，获得荣誉称号等能够反映其守法诚信状态的信息，按照国家和省有关规定记入信用记录。
两类引用要求核对
-/
def check_1e7b9c7ee0a1_25 : Rule :=
  ⟨"信用主体受到国家机关、法律法规授权的具有管理公共事务职能的组织和人民团体表彰、奖励，获得荣誉称号等能够反映其守法诚信状态的信息，", "按照国家和省有关规定", .national, (some .provincial), "记入信用记录"⟩
theorem rule_1e7b9c7ee0a1_25 (e : Evidence) :
    review check_1e7b9c7ee0a1_25 e = .conforms ↔ aligned check_1e7b9c7ee0a1_25 e :=
  aligned_iff check_1e7b9c7ee0a1_25 e
example : tests check_1e7b9c7ee0a1_25 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第八条（节选）　对在社区矫正工作中做出突出贡献的组织、个人，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_a6691669b07e_8 : Rule :=
  ⟨"对在社区矫正工作中做出突出贡献的组织、个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_a6691669b07e_8 (e : Evidence) :
    review check_a6691669b07e_8 e = .conforms ↔ aligned check_a6691669b07e_8 e :=
  aligned_iff check_a6691669b07e_8 e
example : tests check_a6691669b07e_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第二十三条（节选）　种子生产经营许可证由农业、林业主管部门按照国家相关规定核发。
单类引用要求核对
-/
def check_29db3561825c_23 : Rule :=
  ⟨"种子生产经营许可证由农业、林业主管部门", "按照国家相关规定", .national, none, "核发"⟩
theorem rule_29db3561825c_23 (e : Evidence) :
    review check_29db3561825c_23 e = .conforms ↔ aligned check_29db3561825c_23 e :=
  aligned_iff check_29db3561825c_23 e
example : tests check_29db3561825c_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第七十八条（节选）　科学技术研究开发机构、高等学校、企业事业单位等应当履行科技伦理管理主体责任，按照国家有关规定建立健全科技伦理审查机制，对涉及生命健康、人工智能等方面的科学技术活动开展科技伦理风险评估或者审查。
单类引用要求核对
-/
def check_1ee820d50066_78 : Rule :=
  ⟨"科学技术研究开发机构、高等学校、企业事业单位等应当履行科技伦理管理主体责任，", "按照国家有关规定", .national, none, "建立健全科技伦理审查机制，对涉及生命健康、人工智能等方面的科学技术活动开展科技伦理风险评估或者审查"⟩
theorem rule_1ee820d50066_78 (e : Evidence) :
    review check_1ee820d50066_78 e = .conforms ↔ aligned check_1ee820d50066_78 e :=
  aligned_iff check_1ee820d50066_78 e
example : tests check_1ee820d50066_78 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第二十八条（节选）　县级以上地方红十字会接受、使用捐赠财产开展人道救助工作所产生的实际成本，可以按照国家规定在捐赠财产中据实列支并向社会公开。
单类引用要求核对
-/
def check_b65dfe32da79_28 : Rule :=
  ⟨"县级以上地方红十字会接受、使用捐赠财产开展人道救助工作所产生的实际成本，可以", "按照国家规定", .national, none, "在捐赠财产中据实列支并向社会公开"⟩
theorem rule_b65dfe32da79_28 (e : Evidence) :
    review check_b65dfe32da79_28 e = .conforms ↔ aligned check_b65dfe32da79_28 e :=
  aligned_iff check_b65dfe32da79_28 e
example : tests check_b65dfe32da79_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第四十八条（节选）　涉外民间统计调查活动，按照国家有关规定执行。
单类引用要求核对
-/
def check_b2af5621c42d_48 : Rule :=
  ⟨"涉外民间统计调查活动，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_b2af5621c42d_48 (e : Evidence) :
    review check_b2af5621c42d_48 e = .conforms ↔ aligned check_b2af5621c42d_48 e :=
  aligned_iff check_b2af5621c42d_48 e
example : tests check_b2af5621c42d_48 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c
原文节选
第四十五条（节选）　引进先进节能技术和设备的，按照国家和省有关规定给予税收等政策扶持。
两类引用要求核对
-/
def check_aab5993d91c1_45 : Rule :=
  ⟨"引进先进节能技术和设备的，", "按照国家和省有关规定", .national, (some .provincial), "给予税收等政策扶持"⟩
theorem rule_aab5993d91c1_45 (e : Evidence) :
    review check_aab5993d91c1_45 e = .conforms ↔ aligned check_aab5993d91c1_45 e :=
  aligned_iff check_aab5993d91c1_45 e
example : tests check_aab5993d91c1_45 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第十二条（节选）　本省行政区域内经依法批准设立的开发区、国家级新区、自由贸易试验区，其管理机构依照法律、法规的规定行使行政职权。
两类引用要求核对
-/
def check_9058c6e11002_12 : Rule :=
  ⟨"本省行政区域内经依法批准设立的开发区、国家级新区、自由贸易试验区，其管理机构", "依照法律、法规的规定", .laws, (some .regulations), "行使行政职权"⟩
theorem rule_9058c6e11002_12 (e : Evidence) :
    review check_9058c6e11002_12 e = .conforms ↔ aligned check_9058c6e11002_12 e :=
  aligned_iff check_9058c6e11002_12 e
example : tests check_9058c6e11002_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第六十九条（节选）　行政规范性文件的集体讨论决定以及签署公布，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_9058c6e11002_69 : Rule :=
  ⟨"行政规范性文件的集体讨论决定以及签署公布，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_9058c6e11002_69 (e : Evidence) :
    review check_9058c6e11002_69 e = .conforms ↔ aligned check_9058c6e11002_69 e :=
  aligned_iff check_9058c6e11002_69 e
example : tests check_9058c6e11002_69 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第九十四条（节选）　土地和房屋的征收依照法律、法规规定执行。
两类引用要求核对
-/
def check_9058c6e11002_94 : Rule :=
  ⟨"土地和房屋的征收", "依照法律、法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_9058c6e11002_94 (e : Evidence) :
    review check_9058c6e11002_94 e = .conforms ↔ aligned check_9058c6e11002_94 e :=
  aligned_iff check_9058c6e11002_94 e
example : tests check_9058c6e11002_94 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第四条（节选）　县级以上地方人民政府有关行政主管部门依照法律、法规的规定，在各自职责范围内，做好对计量工作的管理和监督。
两类引用要求核对
-/
def check_cd12087beec2_4 : Rule :=
  ⟨"县级以上地方人民政府有关行政主管部门", "依照法律、法规的规定", .laws, (some .regulations), "在各自职责范围内，做好对计量工作的管理和监督"⟩
theorem rule_cd12087beec2_4 (e : Evidence) :
    review check_cd12087beec2_4 e = .conforms ↔ aligned check_cd12087beec2_4 e :=
  aligned_iff check_cd12087beec2_4 e
example : tests check_cd12087beec2_4 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第四十六条（节选）　从事公路客运联网售票、公共交通卡等经营活动的相关经营者应当按照国家和省有关规定，及时向交通运输主管部门以及有关部门提供有关数据。
两类引用要求核对
-/
def check_11c787d5efb1_46 : Rule :=
  ⟨"从事公路客运联网售票、公共交通卡等经营活动的相关经营者应当", "按照国家和省有关规定", .national, (some .provincial), "及时向交通运输主管部门以及有关部门提供有关数据"⟩
theorem rule_11c787d5efb1_46 (e : Evidence) :
    review check_11c787d5efb1_46 e = .conforms ↔ aligned check_11c787d5efb1_46 e :=
  aligned_iff check_11c787d5efb1_46 e
example : tests check_11c787d5efb1_46 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第二十四条（节选）　无法投递又无法退回的邮件，按照国家有关规定处理。
单类引用要求核对
-/
def check_9bfbcb0f3f29_24 : Rule :=
  ⟨"无法投递又无法退回的邮件，", "按照国家有关规定", .national, none, "处理"⟩
theorem rule_9bfbcb0f3f29_24 (e : Evidence) :
    review check_9bfbcb0f3f29_24 e = .conforms ↔ aligned check_9bfbcb0f3f29_24 e :=
  aligned_iff check_9bfbcb0f3f29_24 e
example : tests check_9bfbcb0f3f29_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第二十条（节选）　野生动物保护主管部门应当按照国家有关规定及时处理。
单类引用要求核对
-/
def check_cb938474e9d3_20 : Rule :=
  ⟨"野生动物保护主管部门应当", "按照国家有关规定", .national, none, "及时处理"⟩
theorem rule_cb938474e9d3_20 (e : Evidence) :
    review check_cb938474e9d3_20 e = .conforms ↔ aligned check_cb938474e9d3_20 e :=
  aligned_iff check_cb938474e9d3_20 e
example : tests check_cb938474e9d3_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第五十条（节选）　铁路交通事故的应急救援和调查处理，按照国家有关规定执行。
单类引用要求核对
-/
def check_3dd2126df802_50 : Rule :=
  ⟨"铁路交通事故的应急救援和调查处理，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_3dd2126df802_50 (e : Evidence) :
    review check_3dd2126df802_50 e = .conforms ↔ aligned check_3dd2126df802_50 e :=
  aligned_iff check_3dd2126df802_50 e
example : tests check_3dd2126df802_50 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第三十三条（节选）　具备岸电供应能力的港口经营人、岸电供电企业应当按照国家规定为具备岸电使用条件的船舶提供岸电，并可以对使用岸电的船舶实施优先靠泊、减免岸电使用服务费等措施。
单类引用要求核对
-/
def check_f7c43b52ef60_33 : Rule :=
  ⟨"具备岸电供应能力的港口经营人、岸电供电企业应当", "按照国家规定", .national, none, "为具备岸电使用条件的船舶提供岸电，并可以对使用岸电的船舶实施优先靠泊、减免岸电使用服务费等措施"⟩
theorem rule_f7c43b52ef60_33 (e : Evidence) :
    review check_f7c43b52ef60_33 e = .conforms ↔ aligned check_f7c43b52ef60_33 e :=
  aligned_iff check_f7c43b52ef60_33 e
example : tests check_f7c43b52ef60_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第五十条（节选）　船舶污染事故的调查处理，按照国家有关规定执行。
单类引用要求核对
-/
def check_f7c43b52ef60_50 : Rule :=
  ⟨"船舶污染事故的调查处理，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_f7c43b52ef60_50 (e : Evidence) :
    review check_f7c43b52ef60_50 e = .conforms ↔ aligned check_f7c43b52ef60_50 e :=
  aligned_iff check_f7c43b52ef60_50 e
example : tests check_f7c43b52ef60_50 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第四十二条（节选）　具体办法按照国家和省有关规定执行。
两类引用要求核对
-/
def check_3790a84de09f_42 : Rule :=
  ⟨"具体办法", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_3790a84de09f_42 (e : Evidence) :
    review check_3790a84de09f_42 e = .conforms ↔ aligned check_3790a84de09f_42 e :=
  aligned_iff check_3790a84de09f_42 e
example : tests check_3790a84de09f_42 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第四十九条（节选）　公民、法人和其他组织向非物质文化遗产保护事业捐赠的，按照国家和省有关规定享受税收等优惠。
两类引用要求核对
-/
def check_3790a84de09f_49 : Rule :=
  ⟨"公民、法人和其他组织向非物质文化遗产保护事业捐赠的，", "按照国家和省有关规定", .national, (some .provincial), "享受税收等优惠"⟩
theorem rule_3790a84de09f_49 (e : Evidence) :
    review check_3790a84de09f_49 e = .conforms ↔ aligned check_3790a84de09f_49 e :=
  aligned_iff check_3790a84de09f_49 e
example : tests check_3790a84de09f_49 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第九条（节选）　建设高速公路征收土地、房屋的补偿、安置，按照法律、法规的规定执行。
两类引用要求核对
-/
def check_c88e4faede7c_9 : Rule :=
  ⟨"建设高速公路征收土地、房屋的补偿、安置，", "按照法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_c88e4faede7c_9 (e : Evidence) :
    review check_c88e4faede7c_9 e = .conforms ↔ aligned check_c88e4faede7c_9 e :=
  aligned_iff check_c88e4faede7c_9 e
example : tests check_c88e4faede7c_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第十九条（节选）　对符合条件的高等院校、研究开发机构等单位进口国内不能生产或者性能不能满足需要的科学研究、科技开发和教学用品，按照国家规定免征进口关税和进口环节增值税、消费税。
单类引用要求核对
-/
def check_b469cd6bb122_19 : Rule :=
  ⟨"对符合条件的高等院校、研究开发机构等单位进口国内不能生产或者性能不能满足需要的科学研究、科技开发和教学用品，", "按照国家规定", .national, none, "免征进口关税和进口环节增值税、消费税"⟩
theorem rule_b469cd6bb122_19 (e : Evidence) :
    review check_b469cd6bb122_19 e = .conforms ↔ aligned check_b469cd6bb122_19 e :=
  aligned_iff check_b469cd6bb122_19 e
example : tests check_b469cd6bb122_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第二十四条（节选）　科技成果转化活动按照国家规定实行税收优惠。
单类引用要求核对
-/
def check_b469cd6bb122_24 : Rule :=
  ⟨"科技成果转化活动", "按照国家规定", .national, none, "实行税收优惠"⟩
theorem rule_b469cd6bb122_24 (e : Evidence) :
    review check_b469cd6bb122_24 e = .conforms ↔ aligned check_b469cd6bb122_24 e :=
  aligned_iff check_b469cd6bb122_24 e
example : tests check_b469cd6bb122_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第五十条（节选）　外商投资准入负面清单按照国家规定执行。
单类引用要求核对
-/
def check_b469cd6bb122_50 : Rule :=
  ⟨"外商投资准入负面清单", "按照国家规定", .national, none, "执行"⟩
theorem rule_b469cd6bb122_50 (e : Evidence) :
    review check_b469cd6bb122_50 e = .conforms ↔ aligned check_b469cd6bb122_50 e :=
  aligned_iff check_b469cd6bb122_50 e
example : tests check_b469cd6bb122_50 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
