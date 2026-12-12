import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第八十九条（节选）　常务委员会对其他规范性文件的备案审查，按照有关法律、法规规定执行。
两类引用要求核对
-/
def check_36c6976a8d08_89 : Rule :=
  ⟨"常务委员会对其他规范性文件的备案审查，", "按照有关法律、法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_36c6976a8d08_89 (e : Evidence) :
    review check_36c6976a8d08_89 e = .conforms ↔ aligned check_36c6976a8d08_89 e :=
  aligned_iff check_36c6976a8d08_89 e
example : tests check_36c6976a8d08_89 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大连市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
原文节选
第二十一条（节选）　公积金管理中心应当按照国家有关规定，在中国人民银行指定的商业银行办理住房公积金贷款、结算等金融业务和住房公积金账户的设立、缴存、归还等手续。
单类引用要求核对
-/
def check_13fe8609b061_21 : Rule :=
  ⟨"公积金管理中心应当", "按照国家有关规定", .national, none, "在中国人民银行指定的商业银行办理住房公积金贷款、结算等金融业务和住房公积金账户的设立、缴存、归还等手续"⟩
theorem rule_13fe8609b061_21 (e : Evidence) :
    review check_13fe8609b061_21 e = .conforms ↔ aligned check_13fe8609b061_21 e :=
  aligned_iff check_13fe8609b061_21 e
example : tests check_13fe8609b061_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大连市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
原文节选
第二十二条（节选）　住房公积金增值收益应当严格按照国家有关规定，用于建立住房公积金贷款风险准备金、公积金管理中心的管理费用和建设城市廉租住房的补充资金。
单类引用要求核对
-/
def check_13fe8609b061_22 : Rule :=
  ⟨"住房公积金增值收益应当严格", "按照国家有关规定", .national, none, "用于建立住房公积金贷款风险准备金、公积金管理中心的管理费用和建设城市廉租住房的补充资金"⟩
theorem rule_13fe8609b061_22 (e : Evidence) :
    review check_13fe8609b061_22 e = .conforms ↔ aligned check_13fe8609b061_22 e :=
  aligned_iff check_13fe8609b061_22 e
example : tests check_13fe8609b061_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大连市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197
原文节选
第二十二条（节选）　市体育主管部门根据国家有关规定，对体育经营活动制定具体的管理和服务规范。
单类引用要求核对
-/
def check_94c101192deb_22 : Rule :=
  ⟨"市体育主管部门", "根据国家有关规定", .national, none, "对体育经营活动制定具体的管理和服务规范"⟩
theorem rule_94c101192deb_22 (e : Evidence) :
    review check_94c101192deb_22 e = .conforms ↔ aligned check_94c101192deb_22 e :=
  aligned_iff check_94c101192deb_22 e
example : tests check_94c101192deb_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大连市促进科技中介服务发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3
原文节选
第十三条（节选）　对符合条件的科技企业孵化器，自认定之日起，按照国家规定免征营业税、所得税、房产税和城镇土地使用税。
单类引用要求核对
-/
def check_48f4f5e7cbf3_13 : Rule :=
  ⟨"对符合条件的科技企业孵化器，自认定之日起，", "按照国家规定", .national, none, "免征营业税、所得税、房产税和城镇土地使用税"⟩
theorem rule_48f4f5e7cbf3_13 (e : Evidence) :
    review check_48f4f5e7cbf3_13 e = .conforms ↔ aligned check_48f4f5e7cbf3_13 e :=
  aligned_iff check_48f4f5e7cbf3_13 e
example : tests check_48f4f5e7cbf3_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第十三条（节选）　华侨在国内的眷属，因私事短期出国向所在单位申请事假，其假期及工资等按照国家有关规定执行。
单类引用要求核对
-/
def check_54ae7fbd9045_13 : Rule :=
  ⟨"华侨在国内的眷属，因私事短期出国向所在单位申请事假，其假期及工资等", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_54ae7fbd9045_13 (e : Evidence) :
    review check_54ae7fbd9045_13 e = .conforms ↔ aligned check_54ae7fbd9045_13 e :=
  aligned_iff check_54ae7fbd9045_13 e
example : tests check_54ae7fbd9045_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第九条（节选）　历史文化名城、历史文化名镇、历史文化名村、历史文化街区的申报按照国家和省的有关规定执行。
两类引用要求核对
-/
def check_2028b2c6187d_9 : Rule :=
  ⟨"历史文化名城、历史文化名镇、历史文化名村、历史文化街区的申报", "按照国家和省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_2028b2c6187d_9 (e : Evidence) :
    review check_2028b2c6187d_9 e = .conforms ↔ aligned check_2028b2c6187d_9 e :=
  aligned_iff check_2028b2c6187d_9 e
example : tests check_2028b2c6187d_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第十三条（节选）　总体规划、详细规划和相关专项规划内容一般包括规划的目标任务、范围期限、功能布局、用地用海结构、分区分类、控制指标、管控引导要求、要素配置、国土空间开发保护、战略留白控制、国土空间综合整治、生态保护修复及实施措施等，具体按照国家和省有关规定执行。
两类引用要求核对
-/
def check_a10de80f26eb_13 : Rule :=
  ⟨"总体规划、详细规划和相关专项规划内容一般包括规划的目标任务、范围期限、功能布局、用地用海结构、分区分类、控制指标、管控引导要求、要素配置、国土空间开发保护、战略留白控制、国土空间综合整治、生态保护修复及实施措施等，具体", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_a10de80f26eb_13 (e : Evidence) :
    review check_a10de80f26eb_13 e = .conforms ↔ aligned check_a10de80f26eb_13 e :=
  aligned_iff check_a10de80f26eb_13 e
example : tests check_a10de80f26eb_13 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第三十六条（节选）　环境卫生主管部门应当在城市道路、广场等地按照国家规定设置公共厕所、封闭式垃圾收集容器、果皮箱等环境卫生设施，设置的公共厕所应当免费向公众开放。
单类引用要求核对
-/
def check_48e1b85af5a7_36 : Rule :=
  ⟨"环境卫生主管部门应当在城市道路、广场等地", "按照国家规定", .national, none, "设置公共厕所、封闭式垃圾收集容器、果皮箱等环境卫生设施，设置的公共厕所应当免费向公众开放"⟩
theorem rule_48e1b85af5a7_36 (e : Evidence) :
    review check_48e1b85af5a7_36 e = .conforms ↔ aligned check_48e1b85af5a7_36 e :=
  aligned_iff check_48e1b85af5a7_36 e
example : tests check_48e1b85af5a7_36 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大连市外商投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32
原文节选
第三条（节选）　本市根据国家规定，在设立、运营、处置等各阶段给予外国投资者及其投资不低于类似情形下给予本国投资者及其投资的待遇。
单类引用要求核对
-/
def check_f976b1814a85_3 : Rule :=
  ⟨"本市", "根据国家规定", .national, none, "在设立、运营、处置等各阶段给予外国投资者及其投资不低于类似情形下给予本国投资者及其投资的待遇"⟩
theorem rule_f976b1814a85_3 (e : Evidence) :
    review check_f976b1814a85_3 e = .conforms ↔ aligned check_f976b1814a85_3 e :=
  aligned_iff check_f976b1814a85_3 e
example : tests check_f976b1814a85_3 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第三十三条（节选）　企业使用或者生产列入国家清洁生产、资源综合利用等鼓励名录的技术、工艺、设备或者产品的，按照国家有关规定享受税收优惠。
单类引用要求核对
-/
def check_97356cbeecd9_33 : Rule :=
  ⟨"企业使用或者生产列入国家清洁生产、资源综合利用等鼓励名录的技术、工艺、设备或者产品的，", "按照国家有关规定", .national, none, "享受税收优惠"⟩
theorem rule_97356cbeecd9_33 (e : Evidence) :
    review check_97356cbeecd9_33 e = .conforms ↔ aligned check_97356cbeecd9_33 e :=
  aligned_iff check_97356cbeecd9_33 e
example : tests check_97356cbeecd9_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文节选
第二十六条（节选）　受援人在接受法律援助过程中所涉及的诉讼费、公证费、鉴定费以及法律援助人员在办案中查阅档案资料、从事调查取证活动所涉及的相关费用，按照国家规定予以免收、减收或者缓收。
单类引用要求核对
-/
def check_ba7f9f4980ba_26 : Rule :=
  ⟨"受援人在接受法律援助过程中所涉及的诉讼费、公证费、鉴定费以及法律援助人员在办案中查阅档案资料、从事调查取证活动所涉及的相关费用，", "按照国家规定", .national, none, "予以免收、减收或者缓收"⟩
theorem rule_ba7f9f4980ba_26 (e : Evidence) :
    review check_ba7f9f4980ba_26 e = .conforms ↔ aligned check_ba7f9f4980ba_26 e :=
  aligned_iff check_ba7f9f4980ba_26 e
example : tests check_ba7f9f4980ba_26 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文节选
第三十二条（节选）　基层法律服务工作者拒绝履行法律援助义务的，按照国家有关规定处理。
单类引用要求核对
-/
def check_ba7f9f4980ba_32 : Rule :=
  ⟨"基层法律服务工作者拒绝履行法律援助义务的，", "按照国家有关规定", .national, none, "处理"⟩
theorem rule_ba7f9f4980ba_32 (e : Evidence) :
    review check_ba7f9f4980ba_32 e = .conforms ↔ aligned check_ba7f9f4980ba_32 e :=
  aligned_iff check_ba7f9f4980ba_32 e
example : tests check_ba7f9f4980ba_32 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大连市经营主体服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0
原文节选
第七条（节选）　外商投资进入本市，按照法律、行政法规有关规定执行。
两类引用要求核对
-/
def check_7ac28435bc4a_7 : Rule :=
  ⟨"外商投资进入本市，", "按照法律、行政法规有关规定", .laws, (some .administrative), "执行"⟩
theorem rule_7ac28435bc4a_7 (e : Evidence) :
    review check_7ac28435bc4a_7 e = .conforms ↔ aligned check_7ac28435bc4a_7 e :=
  aligned_iff check_7ac28435bc4a_7 e
example : tests check_7ac28435bc4a_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《大连市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd
原文节选
第七条（节选）　经批准使用风景名胜区土地的单位和个人出租、转让其土地使用权或者改变土地使用性质的，应当经风景名胜区主管部门或者管理机构审核后，依照有关法律、法规的规定办理手续。
两类引用要求核对
-/
def check_5dda7c4c56ac_7 : Rule :=
  ⟨"经批准使用风景名胜区土地的单位和个人出租、转让其土地使用权或者改变土地使用性质的，应当经风景名胜区主管部门或者管理机构审核后，", "依照有关法律、法规的规定", .laws, (some .regulations), "办理手续"⟩
theorem rule_5dda7c4c56ac_7 (e : Evidence) :
    review check_5dda7c4c56ac_7 e = .conforms ↔ aligned check_5dda7c4c56ac_7 e :=
  aligned_iff check_5dda7c4c56ac_7 e
example : tests check_5dda7c4c56ac_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
