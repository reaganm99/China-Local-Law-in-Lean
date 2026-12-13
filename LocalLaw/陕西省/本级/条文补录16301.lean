import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《陕西省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283eb8ea7e32
原文节选
第八条（节选）　专业技术人员接受继续教育享有下列权利：（一）每年脱产接受继续教育的学习时间累计不少于８０小时，在专业技术职务聘任周期内，学习时间可以集中使用，也可以分散使用；（二）连续脱产半年以内、半脱产一年以内接受继续教育享有与在岗人员同等的工资、奖金、福利待遇，单位与个人另有约定的除外；
按引导语核对前两项的归属
-/
def check_83f1a18ed8b6_8 : Rule :=
  ⟨"专业技术人员接受继续教育享有下列权利", .member, "每年脱产接受继续教育的学习时间累计不少于８０小时，在专业技术职务聘任周期内，学习时间可以集中使用，也可以分散使用", "连续脱产半年以内、半脱产一年以内接受继续教育享有与在岗人员同等的工资、奖金、福利待遇，单位与个人另有约定的除外"⟩
theorem rule_83f1a18ed8b6_8 (e : Evidence) (i : Position) :
    review check_83f1a18ed8b6_8 e i = .listed ↔
    e.applies check_83f1a18ed8b6_8 i (words check_83f1a18ed8b6_8 i) = .yes ∧
    e.fact check_83f1a18ed8b6_8 i (words check_83f1a18ed8b6_8 i) = .yes :=
  positive_iff check_83f1a18ed8b6_8 e i
example : tests check_83f1a18ed8b6_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第五十七条（节选）　依法开展下列与中医药有关的评审、评估、鉴定活动，应当成立中医药评审、评估、鉴定的专门组织，或者以中医药专家为主组织开展：（一）中医药科研课题的立项、评审、验收、成果鉴定和评奖；（二）中医药专业技术职务任职资格的评审；
按引导语核对前两项的归属
-/
def check_c552c996af78_57 : Rule :=
  ⟨"依法开展下列与中医药有关的评审、评估、鉴定活动，应当成立中医药评审、评估、鉴定的专门组织，或者以中医药专家为主组织开展", .member, "中医药科研课题的立项、评审、验收、成果鉴定和评奖", "中医药专业技术职务任职资格的评审"⟩
theorem rule_c552c996af78_57 (e : Evidence) (i : Position) :
    review check_c552c996af78_57 e i = .listed ↔
    e.applies check_c552c996af78_57 i (words check_c552c996af78_57 i) = .yes ∧
    e.fact check_c552c996af78_57 i (words check_c552c996af78_57 i) = .yes :=
  positive_iff check_c552c996af78_57 e i
example : tests check_c552c996af78_57 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第二十五条（节选）　违反本条例规定有下列情形之一的，由公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚；构成犯罪的，由司法机关依法追究刑事责任：（一）侵占、破坏校园校产的；（二）在校园内进行迷信活动的；
按引导语核对前两项的归属
-/
def check_4ad3348aae31_25 : Rule :=
  ⟨"违反本条例规定有下列情形之一的，由公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚；构成犯罪的，由司法机关依法追究刑事责任", .member, "侵占、破坏校园校产的", "在校园内进行迷信活动的"⟩
theorem rule_4ad3348aae31_25 (e : Evidence) (i : Position) :
    review check_4ad3348aae31_25 e i = .listed ↔
    e.applies check_4ad3348aae31_25 i (words check_4ad3348aae31_25 i) = .yes ∧
    e.fact check_4ad3348aae31_25 i (words check_4ad3348aae31_25 i) = .yes :=
  positive_iff check_4ad3348aae31_25 e i
example : tests check_4ad3348aae31_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第十四条（节选）　产品质量监督检验的依据是：（一）有关的国家标准、行业标准、地方标准、按国家规定制定的企业标准；（二）合同、产品说明中的质量约定和技术条件；
按引导语核对前两项的归属
-/
def check_e3da6f85d14c_14 : Rule :=
  ⟨"产品质量监督检验的依据是", .member, "有关的国家标准、行业标准、地方标准、按国家规定制定的企业标准", "合同、产品说明中的质量约定和技术条件"⟩
theorem rule_e3da6f85d14c_14 (e : Evidence) (i : Position) :
    review check_e3da6f85d14c_14 e i = .listed ↔
    e.applies check_e3da6f85d14c_14 i (words check_e3da6f85d14c_14 i) = .yes ∧
    e.fact check_e3da6f85d14c_14 i (words check_e3da6f85d14c_14 i) = .yes :=
  positive_iff check_e3da6f85d14c_14 e i
example : tests check_e3da6f85d14c_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第十六条（节选）　生产、销售的产品应当符合下列要求：（一）质量、标识、包装应符合产品质量法第二十六条、第二十七条、第二十八条的规定；（二）产品标识标注按法律、法规和有关规定执行；
按引导语核对前两项义务
-/
def check_e3da6f85d14c_16 : Rule :=
  ⟨"生产、销售的产品应当符合下列要求", .must, "质量、标识、包装应符合产品质量法第二十六条、第二十七条、第二十八条的规定", "产品标识标注按法律、法规和有关规定执行"⟩
theorem rule_e3da6f85d14c_16 (e : Evidence) (i : Position) :
    review check_e3da6f85d14c_16 e i = .fulfilled ↔
    e.applies check_e3da6f85d14c_16 i (words check_e3da6f85d14c_16 i) = .yes ∧
    e.fact check_e3da6f85d14c_16 i (words check_e3da6f85d14c_16 i) = .yes :=
  positive_iff check_e3da6f85d14c_16 e i
example : tests check_e3da6f85d14c_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第四条（节选）　国家权力机关中的下列人员由常务委员会任免：（一）常务委员会副秘书长，常务委员会工作委员会主任、副主任和委员，由主任会议提名，常务委员会会议通过；（二）常务委员会代表资格审查委员会的主任委员、副主任委员和委员，由主任会议在常务委员会组成人员中提名，常务委员会会议通过；
按引导语核对前两项的归属
-/
def check_c57462ae784f_4 : Rule :=
  ⟨"国家权力机关中的下列人员由常务委员会任免", .member, "常务委员会副秘书长，常务委员会工作委员会主任、副主任和委员，由主任会议提名，常务委员会会议通过", "常务委员会代表资格审查委员会的主任委员、副主任委员和委员，由主任会议在常务委员会组成人员中提名，常务委员会会议通过"⟩
theorem rule_c57462ae784f_4 (e : Evidence) (i : Position) :
    review check_c57462ae784f_4 e i = .listed ↔
    e.applies check_c57462ae784f_4 i (words check_c57462ae784f_4 i) = .yes ∧
    e.fact check_c57462ae784f_4 i (words check_c57462ae784f_4 i) = .yes :=
  positive_iff check_c57462ae784f_4 e i
example : tests check_c57462ae784f_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第十三条（节选）　人民调解委员会的工作任务：（一）调解民间纠纷，促进社会和谐；（二）参与社会治安综合治理工作，开展民间纠纷排查，预防民间纠纷激化；
按引导语核对前两项的归属
-/
def check_5f75d21c9deb_13 : Rule :=
  ⟨"人民调解委员会的工作任务", .member, "调解民间纠纷，促进社会和谐", "参与社会治安综合治理工作，开展民间纠纷排查，预防民间纠纷激化"⟩
theorem rule_5f75d21c9deb_13 (e : Evidence) (i : Position) :
    review check_5f75d21c9deb_13 e i = .listed ↔
    e.applies check_5f75d21c9deb_13 i (words check_5f75d21c9deb_13 i) = .yes ∧
    e.fact check_5f75d21c9deb_13 i (words check_5f75d21c9deb_13 i) = .yes :=
  positive_iff check_5f75d21c9deb_13 e i
example : tests check_5f75d21c9deb_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第六十一条（节选）　县级以上人民政府及其主管部门，违反本条例规定有下列行为之一的，由上级机关责令改正，并可以通报批评；对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）超越定价权限和范围擅自制定、调整价格的；（二）对列入定价成本监审目录的商品和服务，未经成本监审，直接制定或者调整价格的；
按引导语核对前两项的归属
-/
def check_1a4f310e09fc_61 : Rule :=
  ⟨"县级以上人民政府及其主管部门，违反本条例规定有下列行为之一的，由上级机关责令改正，并可以通报批评；对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "超越定价权限和范围擅自制定、调整价格的", "对列入定价成本监审目录的商品和服务，未经成本监审，直接制定或者调整价格的"⟩
theorem rule_1a4f310e09fc_61 (e : Evidence) (i : Position) :
    review check_1a4f310e09fc_61 e i = .listed ↔
    e.applies check_1a4f310e09fc_61 i (words check_1a4f310e09fc_61 i) = .yes ∧
    e.fact check_1a4f310e09fc_61 i (words check_1a4f310e09fc_61 i) = .yes :=
  positive_iff check_1a4f310e09fc_61 e i
example : tests check_1a4f310e09fc_61 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第三十七条（节选）　用人单位有下列情形之一的，由人力资源和社会保障部门责令限期支付劳动报酬、加班费或者经济补偿；劳动报酬低于当地最低工资标准的，应当支付其差额部分；逾期不支付的，责令用人单位按应付金额百分之五十以上百分之一百以下的标准向劳动者加付赔偿金：(一)未按照劳动合同的约定或者国家规定及时足额支付劳动者劳动报酬的；(二)低于当地最低工资标准支付劳动者工资的；
按引导语核对前两项的归属
-/
def check_0abbfd823baa_37 : Rule :=
  ⟨"用人单位有下列情形之一的，由人力资源和社会保障部门责令限期支付劳动报酬、加班费或者经济补偿；劳动报酬低于当地最低工资标准的，应当支付其差额部分；逾期不支付的，责令用人单位按应付金额百分之五十以上百分之一百以下的标准向劳动者加付赔偿金", .member, "未按照劳动合同的约定或者国家规定及时足额支付劳动者劳动报酬的", "低于当地最低工资标准支付劳动者工资的"⟩
theorem rule_0abbfd823baa_37 (e : Evidence) (i : Position) :
    review check_0abbfd823baa_37 e i = .listed ↔
    e.applies check_0abbfd823baa_37 i (words check_0abbfd823baa_37 i) = .yes ∧
    e.fact check_0abbfd823baa_37 i (words check_0abbfd823baa_37 i) = .yes :=
  positive_iff check_0abbfd823baa_37 e i
example : tests check_0abbfd823baa_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第四十一条（节选）　人力资源和社会保障行政部门及其工作人员有下列行为之一的,由人力资源和社会保障行政部门或者行政监察部门给予行政处分;构成犯罪的,由司法机关依法追究刑事责任:(一)依法应当受理的投诉举报不受理的;(二)泄露用人单位商业秘密或者举报人情况的;
按引导语核对前两项的归属
-/
def check_0abbfd823baa_41 : Rule :=
  ⟨"人力资源和社会保障行政部门及其工作人员有下列行为之一的,由人力资源和社会保障行政部门或者行政监察部门给予行政处分;构成犯罪的,由司法机关依法追究刑事责任", .member, "依法应当受理的投诉举报不受理的", "泄露用人单位商业秘密或者举报人情况的"⟩
theorem rule_0abbfd823baa_41 (e : Evidence) (i : Position) :
    review check_0abbfd823baa_41 e i = .listed ↔
    e.applies check_0abbfd823baa_41 i (words check_0abbfd823baa_41 i) = .yes ∧
    e.fact check_0abbfd823baa_41 i (words check_0abbfd823baa_41 i) = .yes :=
  positive_iff check_0abbfd823baa_41 e i
example : tests check_0abbfd823baa_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第三十五条（节选）　〔工会监督〕县级以上地方总工会发现企业有下列侵犯职工民主管理权利情形之一的，可以发出整改意见书，要求企业予以改正；拒不改正的，可以向同级人力资源和社会保障主管部门提出劳动法律监督处理建议书：（一）不按照规定建立企业民主管理制度的；（二）不提交应当提交职工代表大会或者职工大会审议、通过的事项的；
按引导语核对前两项的归属
-/
def check_e69b71c6de7d_35 : Rule :=
  ⟨"〔工会监督〕县级以上地方总工会发现企业有下列侵犯职工民主管理权利情形之一的，可以发出整改意见书，要求企业予以改正；拒不改正的，可以向同级人力资源和社会保障主管部门提出劳动法律监督处理建议书", .member, "不按照规定建立企业民主管理制度的", "不提交应当提交职工代表大会或者职工大会审议、通过的事项的"⟩
theorem rule_e69b71c6de7d_35 (e : Evidence) (i : Position) :
    review check_e69b71c6de7d_35 e i = .listed ↔
    e.applies check_e69b71c6de7d_35 i (words check_e69b71c6de7d_35 i) = .yes ∧
    e.fact check_e69b71c6de7d_35 i (words check_e69b71c6de7d_35 i) = .yes :=
  positive_iff check_e69b71c6de7d_35 e i
example : tests check_e69b71c6de7d_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第三十九条（节选）　〔公职人员责任〕行政机关、公共信用信息工作机构及其他行使管理公共事务职能的组织及其工作人员，在公共信用信息管理工作中有下列情形之一的，由主管部门或者行政监察部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任：（一）以不正当手段采集公共信用信息的；（二）篡改、虚构公共信用信息的；
按引导语核对前两项的归属
-/
def check_dc5012fa6e24_39 : Rule :=
  ⟨"〔公职人员责任〕行政机关、公共信用信息工作机构及其他行使管理公共事务职能的组织及其工作人员，在公共信用信息管理工作中有下列情形之一的，由主管部门或者行政监察部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任", .member, "以不正当手段采集公共信用信息的", "篡改、虚构公共信用信息的"⟩
theorem rule_dc5012fa6e24_39 (e : Evidence) (i : Position) :
    review check_dc5012fa6e24_39 e i = .listed ↔
    e.applies check_dc5012fa6e24_39 i (words check_dc5012fa6e24_39 i) = .yes ∧
    e.fact check_dc5012fa6e24_39 i (words check_dc5012fa6e24_39 i) = .yes :=
  positive_iff check_dc5012fa6e24_39 e i
example : tests check_dc5012fa6e24_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第三十八条（节选）　有下列情形之一的，出租汽车驾驶员可以拒绝或者中止服务；中止服务前的营运费用，乘客应当按计价器显示的金额支付：（一）在禁停路段内拦车的；（二）无人陪同的醉酒者或者无人监护的精神病患者乘车的；
按引导语核对前两项的归属
-/
def check_10a1aa0ae19d_38 : Rule :=
  ⟨"有下列情形之一的，出租汽车驾驶员可以拒绝或者中止服务；中止服务前的营运费用，乘客应当按计价器显示的金额支付", .member, "在禁停路段内拦车的", "无人陪同的醉酒者或者无人监护的精神病患者乘车的"⟩
theorem rule_10a1aa0ae19d_38 (e : Evidence) (i : Position) :
    review check_10a1aa0ae19d_38 e i = .listed ↔
    e.applies check_10a1aa0ae19d_38 i (words check_10a1aa0ae19d_38 i) = .yes ∧
    e.fact check_10a1aa0ae19d_38 i (words check_10a1aa0ae19d_38 i) = .yes :=
  positive_iff check_10a1aa0ae19d_38 e i
example : tests check_10a1aa0ae19d_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第二十八条（节选）　下列情况不予立案：（一）依法应当由劳动争议仲裁机构或者人民法院管辖的案件；（二）已经劳动争议仲裁机构调解、裁决或者人民法院调解、裁定、判决的案件；
按引导语核对前两项的归属
-/
def check_f5b1dab6d0c9_28 : Rule :=
  ⟨"下列情况不予立案", .member, "依法应当由劳动争议仲裁机构或者人民法院管辖的案件", "已经劳动争议仲裁机构调解、裁决或者人民法院调解、裁定、判决的案件"⟩
theorem rule_f5b1dab6d0c9_28 (e : Evidence) (i : Position) :
    review check_f5b1dab6d0c9_28 e i = .listed ↔
    e.applies check_f5b1dab6d0c9_28 i (words check_f5b1dab6d0c9_28 i) = .yes ∧
    e.fact check_f5b1dab6d0c9_28 i (words check_f5b1dab6d0c9_28 i) = .yes :=
  positive_iff check_f5b1dab6d0c9_28 e i
example : tests check_f5b1dab6d0c9_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第三十八条（节选）　劳动保障行政部门工作人员、劳动监察员有下列行为之一的，由劳动保障行政部门或者监察机关给予行政处分；是劳动监察员的，可以由省劳动保障行政部门取消其劳动监察员资格；构成犯罪的，由司法机关依法追究刑事责任：（一）依法应当受理的投诉举报不受理的；（二）泄露用人单位商业秘密的；
按引导语核对前两项的归属
-/
def check_f5b1dab6d0c9_38 : Rule :=
  ⟨"劳动保障行政部门工作人员、劳动监察员有下列行为之一的，由劳动保障行政部门或者监察机关给予行政处分；是劳动监察员的，可以由省劳动保障行政部门取消其劳动监察员资格；构成犯罪的，由司法机关依法追究刑事责任", .member, "依法应当受理的投诉举报不受理的", "泄露用人单位商业秘密的"⟩
theorem rule_f5b1dab6d0c9_38 (e : Evidence) (i : Position) :
    review check_f5b1dab6d0c9_38 e i = .listed ↔
    e.applies check_f5b1dab6d0c9_38 i (words check_f5b1dab6d0c9_38 i) = .yes ∧
    e.fact check_f5b1dab6d0c9_38 i (words check_f5b1dab6d0c9_38 i) = .yes :=
  positive_iff check_f5b1dab6d0c9_38 e i
example : tests check_f5b1dab6d0c9_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第二十四条（节选）　任何单位、个人不得实施下列损害古树名木及其生长环境的行为：（一）买卖、运输、加工非法采伐、移植的古树名木；（二）挖根、剥损树皮、过度修剪枝干；
按引导语核对前两项禁止事项
-/
def check_b81869629ec6_24 : Rule :=
  ⟨"任何单位、个人不得实施下列损害古树名木及其生长环境的行为", .ban, "买卖、运输、加工非法采伐、移植的古树名木", "挖根、剥损树皮、过度修剪枝干"⟩
theorem rule_b81869629ec6_24 (e : Evidence) (i : Position) :
    review check_b81869629ec6_24 e i = .prohibited ↔
    e.applies check_b81869629ec6_24 i (words check_b81869629ec6_24 i) = .yes ∧
    e.fact check_b81869629ec6_24 i (words check_b81869629ec6_24 i) = .yes :=
  positive_iff check_b81869629ec6_24 e i
example : tests check_b81869629ec6_24 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第三十四条（节选）　除下列情形外，在地下水禁止开采区内禁止取用地下水：（一）为保障地下工程施工安全和生产安全必须进行临时应急取（排）水；（二）为消除对公共安全或者公共利益的危害临时应急取水；
按引导语核对前两项的归属
-/
def check_5cbe3c1717c0_34 : Rule :=
  ⟨"除下列情形外，在地下水禁止开采区内禁止取用地下水", .member, "为保障地下工程施工安全和生产安全必须进行临时应急取（排）水", "为消除对公共安全或者公共利益的危害临时应急取水"⟩
theorem rule_5cbe3c1717c0_34 (e : Evidence) (i : Position) :
    review check_5cbe3c1717c0_34 e i = .listed ↔
    e.applies check_5cbe3c1717c0_34 i (words check_5cbe3c1717c0_34 i) = .yes ∧
    e.fact check_5cbe3c1717c0_34 i (words check_5cbe3c1717c0_34 i) = .yes :=
  positive_iff check_5cbe3c1717c0_34 e i
example : tests check_5cbe3c1717c0_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a5036874b5
原文节选
第十四条（节选）　省、设区市和地方病重病区县（市、区）建立防治重大疾病协调工作机制，统筹协调地方病防治工作，研究解决下列事项：（一）宣传贯彻有关地方病防治的法律、法规、规章和政策；（二）拟订本行政区域地方病防治规划，协调有关部门制定地方病重大病情的防范措施和应急对策；
按引导语核对前两项的归属
-/
def check_b07df037f05a_14 : Rule :=
  ⟨"省、设区市和地方病重病区县（市、区）建立防治重大疾病协调工作机制，统筹协调地方病防治工作，研究解决下列事项", .member, "宣传贯彻有关地方病防治的法律、法规、规章和政策", "拟订本行政区域地方病防治规划，协调有关部门制定地方病重大病情的防范措施和应急对策"⟩
theorem rule_b07df037f05a_14 (e : Evidence) (i : Position) :
    review check_b07df037f05a_14 e i = .listed ↔
    e.applies check_b07df037f05a_14 i (words check_b07df037f05a_14 i) = .yes ∧
    e.fact check_b07df037f05a_14 i (words check_b07df037f05a_14 i) = .yes :=
  positive_iff check_b07df037f05a_14 e i
example : tests check_b07df037f05a_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第四十四条（节选）　本省行政区域内发生重大金融风险事件，影响区域金融稳定或者社会秩序的，应当发挥国家有关地方议事协调机制和省政府金融工作议事协调机制作用，推动相关部门按照各自职责依法做好金融风险防范处置工作：（一）地方金融监督管理部门应当加强与所在地国务院金融管理部门分支机构、派出机构的信息共享和协作，按照各自职责依法采取相关措施，防止事态扩大；（二）公安机关负责查处涉嫌金融犯罪活动，依法采取冻结涉案资金、限制相关涉案人员出境等措施；
按引导语核对前两项的归属
-/
def check_7c3dff007c0a_44 : Rule :=
  ⟨"本省行政区域内发生重大金融风险事件，影响区域金融稳定或者社会秩序的，应当发挥国家有关地方议事协调机制和省政府金融工作议事协调机制作用，推动相关部门按照各自职责依法做好金融风险防范处置工作", .member, "地方金融监督管理部门应当加强与所在地国务院金融管理部门分支机构、派出机构的信息共享和协作，按照各自职责依法采取相关措施，防止事态扩大", "公安机关负责查处涉嫌金融犯罪活动，依法采取冻结涉案资金、限制相关涉案人员出境等措施"⟩
theorem rule_7c3dff007c0a_44 (e : Evidence) (i : Position) :
    review check_7c3dff007c0a_44 e i = .listed ↔
    e.applies check_7c3dff007c0a_44 i (words check_7c3dff007c0a_44 i) = .yes ∧
    e.fact check_7c3dff007c0a_44 i (words check_7c3dff007c0a_44 i) = .yes :=
  positive_iff check_7c3dff007c0a_44 e i
example : tests check_7c3dff007c0a_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第二十八条（节选）　突发性地质灾害应急预案包括下列内容：（一）应急机构和有关部门的职责分工；（二）抢险救援人员的组织和应急、救助装备、资金、物资的准备；
按引导语核对前两项的归属
-/
def check_370b732889c7_28 : Rule :=
  ⟨"突发性地质灾害应急预案包括下列内容", .member, "应急机构和有关部门的职责分工", "抢险救援人员的组织和应急、救助装备、资金、物资的准备"⟩
theorem rule_370b732889c7_28 (e : Evidence) (i : Position) :
    review check_370b732889c7_28 e i = .listed ↔
    e.applies check_370b732889c7_28 i (words check_370b732889c7_28 i) = .yes ∧
    e.fact check_370b732889c7_28 i (words check_370b732889c7_28 i) = .yes :=
  positive_iff check_370b732889c7_28 e i
example : tests check_370b732889c7_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第四十五条（节选）　违反本条例规定，有关县级以上人民政府、自然资源主管部门和其他有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予降级或者撤职的行政处分；造成地质灾害导致人员伤亡和重大财产损失的，依法给予开除的行政处分；构成犯罪的，依法追究刑事责任：（一）未按照规定编制地质灾害防治规划、防治方案、应急预案，或者未按照地质灾害防治规划、防治方案、应急预案要求落实防治措施、履行相关责任的；（二）批准未包含地质灾害危险性评估结果的可行性研究报告，或者批准未经地质灾害危险性评估的有关规划、办理土地等有关审批手续的；
按引导语核对前两项的归属
-/
def check_370b732889c7_45 : Rule :=
  ⟨"违反本条例规定，有关县级以上人民政府、自然资源主管部门和其他有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予降级或者撤职的行政处分；造成地质灾害导致人员伤亡和重大财产损失的，依法给予开除的行政处分；构成犯罪的，依法追究刑事责任", .member, "未按照规定编制地质灾害防治规划、防治方案、应急预案，或者未按照地质灾害防治规划、防治方案、应急预案要求落实防治措施、履行相关责任的", "批准未包含地质灾害危险性评估结果的可行性研究报告，或者批准未经地质灾害危险性评估的有关规划、办理土地等有关审批手续的"⟩
theorem rule_370b732889c7_45 (e : Evidence) (i : Position) :
    review check_370b732889c7_45 e i = .listed ↔
    e.applies check_370b732889c7_45 i (words check_370b732889c7_45 i) = .yes ∧
    e.fact check_370b732889c7_45 i (words check_370b732889c7_45 i) = .yes :=
  positive_iff check_370b732889c7_45 e i
example : tests check_370b732889c7_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第十四条（节选）　市容环境卫生责任区要求：（一）保持市容整洁，无占道经营、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放等行为；（二）保持环境卫生整洁，无乱倒的垃圾、污水，无粪便，无污迹，无渣土等；
按引导语核对前两项的归属
-/
def check_2e08932e9c88_14 : Rule :=
  ⟨"市容环境卫生责任区要求", .member, "保持市容整洁，无占道经营、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放等行为", "保持环境卫生整洁，无乱倒的垃圾、污水，无粪便，无污迹，无渣土等"⟩
theorem rule_2e08932e9c88_14 (e : Evidence) (i : Position) :
    review check_2e08932e9c88_14 e i = .listed ↔
    e.applies check_2e08932e9c88_14 i (words check_2e08932e9c88_14 i) = .yes ∧
    e.fact check_2e08932e9c88_14 i (words check_2e08932e9c88_14 i) = .yes :=
  positive_iff check_2e08932e9c88_14 e i
example : tests check_2e08932e9c88_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第三十六条（节选）　市场主体合法处理数据形成的数据产品和服务，可以依法交易，有下列情形之一的除外：（一）交易的数据产品和服务包含未依法获得授权的数据；（二）交易的数据产品和服务包含未依法公开的数据；
按引导语核对前两项的归属
-/
def check_81c10b79a073_36 : Rule :=
  ⟨"市场主体合法处理数据形成的数据产品和服务，可以依法交易，有下列情形之一的除外", .member, "交易的数据产品和服务包含未依法获得授权的数据", "交易的数据产品和服务包含未依法公开的数据"⟩
theorem rule_81c10b79a073_36 (e : Evidence) (i : Position) :
    review check_81c10b79a073_36 e i = .listed ↔
    e.applies check_81c10b79a073_36 i (words check_81c10b79a073_36 i) = .yes ∧
    e.fact check_81c10b79a073_36 i (words check_81c10b79a073_36 i) = .yes :=
  positive_iff check_81c10b79a073_36 e i
example : tests check_81c10b79a073_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第七十九条（节选）　本条例下列用语的含义：（一）数据资源，是指以电子或者其他形式记录和保存的，可供利用的数据集合。（二）数据处理，是指数据的收集、存储、使用、加工、传输、提供、公开等。
按引导语核对前两项的归属
-/
def check_81c10b79a073_79 : Rule :=
  ⟨"本条例下列用语的含义", .member, "数据资源，是指以电子或者其他形式记录和保存的，可供利用的数据集合", "数据处理，是指数据的收集、存储、使用、加工、传输、提供、公开等"⟩
theorem rule_81c10b79a073_79 (e : Evidence) (i : Position) :
    review check_81c10b79a073_79 e i = .listed ↔
    e.applies check_81c10b79a073_79 i (words check_81c10b79a073_79 i) = .yes ∧
    e.fact check_81c10b79a073_79 i (words check_81c10b79a073_79 i) = .yes :=
  positive_iff check_81c10b79a073_79 e i
example : tests check_81c10b79a073_79 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第五十二条（节选）　餐饮业经营者必须采取下列措施，防止对大气环境造成污染：（一）使用清洁能源；（二）油烟不得排入下水管道；
按引导语核对前两项的归属
-/
def check_580eaeaf8397_52 : Rule :=
  ⟨"餐饮业经营者必须采取下列措施，防止对大气环境造成污染", .member, "使用清洁能源", "油烟不得排入下水管道"⟩
theorem rule_580eaeaf8397_52 (e : Evidence) (i : Position) :
    review check_580eaeaf8397_52 e i = .listed ↔
    e.applies check_580eaeaf8397_52 i (words check_580eaeaf8397_52 i) = .yes ∧
    e.fact check_580eaeaf8397_52 i (words check_580eaeaf8397_52 i) = .yes :=
  positive_iff check_580eaeaf8397_52 e i
example : tests check_580eaeaf8397_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第十七条（节选）　天然林保护修复应当采取以下措施：（一）禁止天然林商业性采伐；（二）严格控制天然林地转为其他用途；
按引导语核对前两项的归属
-/
def check_06f6b2a2872b_17 : Rule :=
  ⟨"天然林保护修复应当采取以下措施", .member, "禁止天然林商业性采伐", "严格控制天然林地转为其他用途"⟩
theorem rule_06f6b2a2872b_17 (e : Evidence) (i : Position) :
    review check_06f6b2a2872b_17 e i = .listed ↔
    e.applies check_06f6b2a2872b_17 i (words check_06f6b2a2872b_17 i) = .yes ∧
    e.fact check_06f6b2a2872b_17 i (words check_06f6b2a2872b_17 i) = .yes :=
  positive_iff check_06f6b2a2872b_17 e i
example : tests check_06f6b2a2872b_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第十六条（节选）　见义勇为人员的医疗费、交通住宿费、住院伙食补助费、误工费、护理费、康复费、残疾辅助器具费、劳动能力鉴定费、丧葬费等合理费用，由责任人、加害人或者其监护人依法承担赔偿责任；没有责任人、加害人，或者不能确定责任人、加害人以及责任人、加害人或者其监护人无力支付的，依据有关法律、法规由以下各方承担:（一）由社会保险机构按规定支付；（二）由受益人适当补偿；
按引导语核对前两项的归属
-/
def check_4ca281ff9f8d_16 : Rule :=
  ⟨"见义勇为人员的医疗费、交通住宿费、住院伙食补助费、误工费、护理费、康复费、残疾辅助器具费、劳动能力鉴定费、丧葬费等合理费用，由责任人、加害人或者其监护人依法承担赔偿责任；没有责任人、加害人，或者不能确定责任人、加害人以及责任人、加害人或者其监护人无力支付的，依据有关法律、法规由以下各方承担", .member, "由社会保险机构按规定支付", "由受益人适当补偿"⟩
theorem rule_4ca281ff9f8d_16 (e : Evidence) (i : Position) :
    review check_4ca281ff9f8d_16 e i = .listed ↔
    e.applies check_4ca281ff9f8d_16 i (words check_4ca281ff9f8d_16 i) = .yes ∧
    e.fact check_4ca281ff9f8d_16 i (words check_4ca281ff9f8d_16 i) = .yes :=
  positive_iff check_4ca281ff9f8d_16 e i
example : tests check_4ca281ff9f8d_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第二十九条（节选）　见义勇为基金来源是：（一）政府财政拨款；（二）社会捐赠；
按引导语核对前两项的归属
-/
def check_4ca281ff9f8d_29 : Rule :=
  ⟨"见义勇为基金来源是", .member, "政府财政拨款", "社会捐赠"⟩
theorem rule_4ca281ff9f8d_29 (e : Evidence) (i : Position) :
    review check_4ca281ff9f8d_29 e i = .listed ↔
    e.applies check_4ca281ff9f8d_29 i (words check_4ca281ff9f8d_29 i) = .yes ∧
    e.fact check_4ca281ff9f8d_29 i (words check_4ca281ff9f8d_29 i) = .yes :=
  positive_iff check_4ca281ff9f8d_29 e i
example : tests check_4ca281ff9f8d_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f625b7edd
原文节选
第十六条（节选）　下列情形，应当以规范汉字为基本用字：（一）各类名称牌、指示牌、标志牌、招牌、标语（牌）等牌匾用字；（二）各类公文、公务印章、信笺、信封、档案、合同、广告、公务名片、票据、报表、宣传材料等用字；
按引导语核对前两项的归属
-/
def check_c41f018e438d_16 : Rule :=
  ⟨"下列情形，应当以规范汉字为基本用字", .member, "各类名称牌、指示牌、标志牌、招牌、标语（牌）等牌匾用字", "各类公文、公务印章、信笺、信封、档案、合同、广告、公务名片、票据、报表、宣传材料等用字"⟩
theorem rule_c41f018e438d_16 (e : Evidence) (i : Position) :
    review check_c41f018e438d_16 e i = .listed ↔
    e.applies check_c41f018e438d_16 i (words check_c41f018e438d_16 i) = .yes ∧
    e.fact check_c41f018e438d_16 i (words check_c41f018e438d_16 i) = .yes :=
  positive_iff check_c41f018e438d_16 e i
example : tests check_c41f018e438d_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文节选
第三条（节选）　居民委员会的任务是：（一）召集和主持居民会议；（二）宣传宪法、法律、法规和国家的政策，维护居民的合法权益，教育和推动居民依法履行应尽的义务；
按引导语核对前两项的归属
-/
def check_2d59d7ef1b29_3 : Rule :=
  ⟨"居民委员会的任务是", .member, "召集和主持居民会议", "宣传宪法、法律、法规和国家的政策，维护居民的合法权益，教育和推动居民依法履行应尽的义务"⟩
theorem rule_2d59d7ef1b29_3 (e : Evidence) (i : Position) :
    review check_2d59d7ef1b29_3 e i = .listed ↔
    e.applies check_2d59d7ef1b29_3 i (words check_2d59d7ef1b29_3 i) = .yes ∧
    e.fact check_2d59d7ef1b29_3 i (words check_2d59d7ef1b29_3 i) = .yes :=
  positive_iff check_2d59d7ef1b29_3 e i
example : tests check_2d59d7ef1b29_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第十二条（节选）　交通、能源、水利、信息产业等基础设施项目进行招标的标准为：（一）施工单项合同估算价在二百万元以上的；（二）设备、材料等货物的采购，单项合同估算价在一百万元以上的；
按引导语核对前两项的归属
-/
def check_cea0dbc5abea_12 : Rule :=
  ⟨"交通、能源、水利、信息产业等基础设施项目进行招标的标准为", .member, "施工单项合同估算价在二百万元以上的", "设备、材料等货物的采购，单项合同估算价在一百万元以上的"⟩
theorem rule_cea0dbc5abea_12 (e : Evidence) (i : Position) :
    review check_cea0dbc5abea_12 e i = .listed ↔
    e.applies check_cea0dbc5abea_12 i (words check_cea0dbc5abea_12 i) = .yes ∧
    e.fact check_cea0dbc5abea_12 i (words check_cea0dbc5abea_12 i) = .yes :=
  positive_iff check_cea0dbc5abea_12 e i
example : tests check_cea0dbc5abea_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第十三条（节选）　房屋建筑和市政基础设施等项目进行招标的标准为：（一）施工单项合同估算价在一百万元以上的；（二）设备、材料等货物的采购，单项合同估算价在五十万元以上的；
按引导语核对前两项的归属
-/
def check_cea0dbc5abea_13 : Rule :=
  ⟨"房屋建筑和市政基础设施等项目进行招标的标准为", .member, "施工单项合同估算价在一百万元以上的", "设备、材料等货物的采购，单项合同估算价在五十万元以上的"⟩
theorem rule_cea0dbc5abea_13 (e : Evidence) (i : Position) :
    review check_cea0dbc5abea_13 e i = .listed ↔
    e.applies check_cea0dbc5abea_13 i (words check_cea0dbc5abea_13 i) = .yes ∧
    e.fact check_cea0dbc5abea_13 i (words check_cea0dbc5abea_13 i) = .yes :=
  positive_iff check_cea0dbc5abea_13 e i
example : tests check_cea0dbc5abea_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第四十四条（节选）　下列人员不得担任评标委员会成员，并应当主动提出回避：（一）投标人或者投标人主要负责人的近亲属；（二）项目主管部门或者行政监督部门的人员；
按引导语核对前两项的归属
-/
def check_cea0dbc5abea_44 : Rule :=
  ⟨"下列人员不得担任评标委员会成员，并应当主动提出回避", .member, "投标人或者投标人主要负责人的近亲属", "项目主管部门或者行政监督部门的人员"⟩
theorem rule_cea0dbc5abea_44 (e : Evidence) (i : Position) :
    review check_cea0dbc5abea_44 e i = .listed ↔
    e.applies check_cea0dbc5abea_44 i (words check_cea0dbc5abea_44 i) = .yes ∧
    e.fact check_cea0dbc5abea_44 i (words check_cea0dbc5abea_44 i) = .yes :=
  positive_iff check_cea0dbc5abea_44 e i
example : tests check_cea0dbc5abea_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第八条（节选）　教师资格由教育行政部门或者有认定权的学校分级认定：（一）幼儿园、小学和初级中学教师资格，由县级教育行政部门认定；（二）高级中学教师资格，中等职业学校实习指导教师资格，由县级教育行政部门审核后，报设区的市教育行政部门认定，或者由设区的市教育行政部门会同有关部门认定；
按引导语核对前两项的归属
-/
def check_e0bc554e1d1d_8 : Rule :=
  ⟨"教师资格由教育行政部门或者有认定权的学校分级认定", .member, "幼儿园、小学和初级中学教师资格，由县级教育行政部门认定", "高级中学教师资格，中等职业学校实习指导教师资格，由县级教育行政部门审核后，报设区的市教育行政部门认定，或者由设区的市教育行政部门会同有关部门认定"⟩
theorem rule_e0bc554e1d1d_8 (e : Evidence) (i : Position) :
    review check_e0bc554e1d1d_8 e i = .listed ↔
    e.applies check_e0bc554e1d1d_8 i (words check_e0bc554e1d1d_8 i) = .yes ∧
    e.fact check_e0bc554e1d1d_8 i (words check_e0bc554e1d1d_8 i) = .yes :=
  positive_iff check_e0bc554e1d1d_8 e i
example : tests check_e0bc554e1d1d_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第二十二条（节选）　在本省审定通过的农作物品种和林木良种，有下列情形之一的，经原审定委员会审核确认后，撤销审定，由原公告部门发布公告，停止推广、销售:（一）在展示示范跟踪评价或者生产实践过程中，出现不可克服严重缺陷的；（二）品种性状严重退化或者失去生产利用价值的；
按引导语核对前两项的归属
-/
def check_ca61f025824a_22 : Rule :=
  ⟨"在本省审定通过的农作物品种和林木良种，有下列情形之一的，经原审定委员会审核确认后，撤销审定，由原公告部门发布公告，停止推广、销售", .member, "在展示示范跟踪评价或者生产实践过程中，出现不可克服严重缺陷的", "品种性状严重退化或者失去生产利用价值的"⟩
theorem rule_ca61f025824a_22 (e : Evidence) (i : Position) :
    review check_ca61f025824a_22 e i = .listed ↔
    e.applies check_ca61f025824a_22 i (words check_ca61f025824a_22 i) = .yes ∧
    e.fact check_ca61f025824a_22 i (words check_ca61f025824a_22 i) = .yes :=
  positive_iff check_ca61f025824a_22 e i
example : tests check_ca61f025824a_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第三十八条（节选）　〔信息报告规定〕县级以上人民政府及其有关部门、乡镇人民政府、街道办事处、专业机构应当按照国家有关规定、上级人民政府的要求和下列规定报告突发事件信息：（一）发生较大、重大和特别重大突发事件，或者即将发生和已经发生的社会安全事件，应当立即报告上一级人民政府及其有关主管部门，必要时可越级上报；（二）可能引发重大和特别重大突发事件的预测、预警信息，应当立即报告上一级人民政府及其有关主管部门；
按引导语核对前两项的归属
-/
def check_8aee92e0b832_38 : Rule :=
  ⟨"〔信息报告规定〕县级以上人民政府及其有关部门、乡镇人民政府、街道办事处、专业机构应当按照国家有关规定、上级人民政府的要求和下列规定报告突发事件信息", .member, "发生较大、重大和特别重大突发事件，或者即将发生和已经发生的社会安全事件，应当立即报告上一级人民政府及其有关主管部门，必要时可越级上报", "可能引发重大和特别重大突发事件的预测、预警信息，应当立即报告上一级人民政府及其有关主管部门"⟩
theorem rule_8aee92e0b832_38 (e : Evidence) (i : Position) :
    review check_8aee92e0b832_38 e i = .listed ↔
    e.applies check_8aee92e0b832_38 i (words check_8aee92e0b832_38 i) = .yes ∧
    e.fact check_8aee92e0b832_38 i (words check_8aee92e0b832_38 i) = .yes :=
  positive_iff check_8aee92e0b832_38 e i
example : tests check_8aee92e0b832_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第四十八条（节选）　自然人、法人或者其他组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）冒用、滥用、篡改红十字标志和名称的；（二）利用红十字标志和名称牟利的；
按引导语核对前两项的归属
-/
def check_16098ed68b90_48 : Rule :=
  ⟨"自然人、法人或者其他组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "冒用、滥用、篡改红十字标志和名称的", "利用红十字标志和名称牟利的"⟩
theorem rule_16098ed68b90_48 (e : Evidence) (i : Position) :
    review check_16098ed68b90_48 e i = .listed ↔
    e.applies check_16098ed68b90_48 i (words check_16098ed68b90_48 i) = .yes ∧
    e.fact check_16098ed68b90_48 i (words check_16098ed68b90_48 i) = .yes :=
  positive_iff check_16098ed68b90_48 e i
example : tests check_16098ed68b90_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第四十一条（节选）　车辆应当各行其道，并遵守下列规定：（一）道路同方向有两条以上机动车道的，大客车、货运汽车、摩托车、拖拉机、低速载货汽车、三轮汽车、轮式机械，应当在慢速车道行驶，但超越前方车辆时除外；（二）道路设有主路、辅路的，拖拉机、低速载货汽车、三轮汽车、轮式机械和摩托车，应当在辅路上行驶；
按引导语核对前两项义务
-/
def check_d4eb0b0ee6bd_41 : Rule :=
  ⟨"车辆应当各行其道，并遵守下列规定", .must, "道路同方向有两条以上机动车道的，大客车、货运汽车、摩托车、拖拉机、低速载货汽车、三轮汽车、轮式机械，应当在慢速车道行驶，但超越前方车辆时除外", "道路设有主路、辅路的，拖拉机、低速载货汽车、三轮汽车、轮式机械和摩托车，应当在辅路上行驶"⟩
theorem rule_d4eb0b0ee6bd_41 (e : Evidence) (i : Position) :
    review check_d4eb0b0ee6bd_41 e i = .fulfilled ↔
    e.applies check_d4eb0b0ee6bd_41 i (words check_d4eb0b0ee6bd_41 i) = .yes ∧
    e.fact check_d4eb0b0ee6bd_41 i (words check_d4eb0b0ee6bd_41 i) = .yes :=
  positive_iff check_d4eb0b0ee6bd_41 e i
example : tests check_d4eb0b0ee6bd_41 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第八十八条（节选）　机动车驾驶人有下列违反道路交通安全行为之一的，由县级以上公安机关交通管理部门处二百元罚款：（一）驾驶无牌证机动车的；（二）已注册登记的机动车更换发动机、加装其他燃料系统、更换车身或者车架、改变车身颜色、改变营运或者非营运性质的，机动车所有人未在规定时限内申请变更登记、交验机动车的；
按引导语核对前两项的归属
-/
def check_d4eb0b0ee6bd_88 : Rule :=
  ⟨"机动车驾驶人有下列违反道路交通安全行为之一的，由县级以上公安机关交通管理部门处二百元罚款", .member, "驾驶无牌证机动车的", "已注册登记的机动车更换发动机、加装其他燃料系统、更换车身或者车架、改变车身颜色、改变营运或者非营运性质的，机动车所有人未在规定时限内申请变更登记、交验机动车的"⟩
theorem rule_d4eb0b0ee6bd_88 (e : Evidence) (i : Position) :
    review check_d4eb0b0ee6bd_88 e i = .listed ↔
    e.applies check_d4eb0b0ee6bd_88 i (words check_d4eb0b0ee6bd_88 i) = .yes ∧
    e.fact check_d4eb0b0ee6bd_88 i (words check_d4eb0b0ee6bd_88 i) = .yes :=
  positive_iff check_d4eb0b0ee6bd_88 e i
example : tests check_d4eb0b0ee6bd_88 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第九十四条（节选）　驾驶机动车超过规定时速的，按下列规定处罚：（一）超过规定时速不足百分之二十的，处一百元罚款；（二）超过规定时速百分之二十以上不足百分之五十的，处二百元罚款；
按引导语核对前两项的归属
-/
def check_d4eb0b0ee6bd_94 : Rule :=
  ⟨"驾驶机动车超过规定时速的，按下列规定处罚", .member, "超过规定时速不足百分之二十的，处一百元罚款", "超过规定时速百分之二十以上不足百分之五十的，处二百元罚款"⟩
theorem rule_d4eb0b0ee6bd_94 (e : Evidence) (i : Position) :
    review check_d4eb0b0ee6bd_94 e i = .listed ↔
    e.applies check_d4eb0b0ee6bd_94 i (words check_d4eb0b0ee6bd_94 i) = .yes ∧
    e.fact check_d4eb0b0ee6bd_94 i (words check_d4eb0b0ee6bd_94 i) = .yes :=
  positive_iff check_d4eb0b0ee6bd_94 e i
example : tests check_d4eb0b0ee6bd_94 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
原文节选
第十六条（节选）　集会、游行、示威应当按照许可的目的、方式、标语、口号、起止时间、地点和路线和平进行，参加人员应当遵守下列事项：（一）不得诽谤、侮辱他人，或者造谣惑众，煽动破坏国家安全和统一；（二）不得包围、冲击国家机关、要害部门，扰乱正常的生产秩序、工作秩序、教学和科研秩序；
按引导语核对前两项的归属
-/
def check_a67d45cffd37_16 : Rule :=
  ⟨"集会、游行、示威应当按照许可的目的、方式、标语、口号、起止时间、地点和路线和平进行，参加人员应当遵守下列事项", .member, "不得诽谤、侮辱他人，或者造谣惑众，煽动破坏国家安全和统一", "不得包围、冲击国家机关、要害部门，扰乱正常的生产秩序、工作秩序、教学和科研秩序"⟩
theorem rule_a67d45cffd37_16 (e : Evidence) (i : Position) :
    review check_a67d45cffd37_16 e i = .listed ↔
    e.applies check_a67d45cffd37_16 i (words check_a67d45cffd37_16 i) = .yes ∧
    e.fact check_a67d45cffd37_16 i (words check_a67d45cffd37_16 i) = .yes :=
  positive_iff check_a67d45cffd37_16 e i
example : tests check_a67d45cffd37_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第五十三条（节选）　在正常使用条件下，建设工程的最低保修期限为：（一）基础设施工程、房屋建筑的地基基础工程和主体结构工程，为设计文件规定的该工程的合理使用年限；（二）建筑保温工程，为五年；
按引导语核对前两项的归属
-/
def check_942a65b11222_53 : Rule :=
  ⟨"在正常使用条件下，建设工程的最低保修期限为", .member, "基础设施工程、房屋建筑的地基基础工程和主体结构工程，为设计文件规定的该工程的合理使用年限", "建筑保温工程，为五年"⟩
theorem rule_942a65b11222_53 (e : Evidence) (i : Position) :
    review check_942a65b11222_53 e i = .listed ↔
    e.applies check_942a65b11222_53 i (words check_942a65b11222_53 i) = .yes ∧
    e.fact check_942a65b11222_53 i (words check_942a65b11222_53 i) = .yes :=
  positive_iff check_942a65b11222_53 e i
example : tests check_942a65b11222_53 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第四十三条（节选）　国家工作人员在征兵工作中，有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）贪污贿赂的；（二）滥用职权或者玩忽职守的；
按引导语核对前两项的归属
-/
def check_bdb3d05b3392_43 : Rule :=
  ⟨"国家工作人员在征兵工作中，有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "贪污贿赂的", "滥用职权或者玩忽职守的"⟩
theorem rule_bdb3d05b3392_43 (e : Evidence) (i : Position) :
    review check_bdb3d05b3392_43 e i = .listed ↔
    e.applies check_bdb3d05b3392_43 i (words check_bdb3d05b3392_43 i) = .yes ∧
    e.fact check_bdb3d05b3392_43 i (words check_bdb3d05b3392_43 i) = .yes :=
  positive_iff check_bdb3d05b3392_43 e i
example : tests check_bdb3d05b3392_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第四十三条（节选）　本条例下列用语的含义：（一）无线电，是对无线电波使用的通称。无线电波是指不用人工波导而在空间传播的、频率规定在3000GHz以下的电磁波。（二）无线电频谱，是指3000GHz以下范围内电磁波频率的集合。无线电频谱是一种自然资源，具有有限性、非耗竭性、传播固有性、易受污染性等特征。
按引导语核对前两项的归属
-/
def check_7b73e7fdc556_43 : Rule :=
  ⟨"本条例下列用语的含义", .member, "无线电，是对无线电波使用的通称。无线电波是指不用人工波导而在空间传播的、频率规定在3000GHz以下的电磁波", "无线电频谱，是指3000GHz以下范围内电磁波频率的集合。无线电频谱是一种自然资源，具有有限性、非耗竭性、传播固有性、易受污染性等特征"⟩
theorem rule_7b73e7fdc556_43 (e : Evidence) (i : Position) :
    review check_7b73e7fdc556_43 e i = .listed ↔
    e.applies check_7b73e7fdc556_43 i (words check_7b73e7fdc556_43 i) = .yes ∧
    e.fact check_7b73e7fdc556_43 i (words check_7b73e7fdc556_43 i) = .yes :=
  positive_iff check_7b73e7fdc556_43 e i
example : tests check_7b73e7fdc556_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第十六条（节选）　禁止下列毁坏林木和林地的行为：（一）毁林开垦、采石、采砂、采土；（二）非法采脂、割漆、剥皮、挖根等毁林行为；
按引导语核对前两项禁止事项
-/
def check_d5a3e04a9e1a_16 : Rule :=
  ⟨"禁止下列毁坏林木和林地的行为", .ban, "毁林开垦、采石、采砂、采土", "非法采脂、割漆、剥皮、挖根等毁林行为"⟩
theorem rule_d5a3e04a9e1a_16 (e : Evidence) (i : Position) :
    review check_d5a3e04a9e1a_16 e i = .prohibited ↔
    e.applies check_d5a3e04a9e1a_16 i (words check_d5a3e04a9e1a_16 i) = .yes ∧
    e.fact check_d5a3e04a9e1a_16 i (words check_d5a3e04a9e1a_16 i) = .yes :=
  positive_iff check_d5a3e04a9e1a_16 e i
example : tests check_d5a3e04a9e1a_16 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第三十条（节选）　除已划定为国家级公益林外，本省下列区域的林地和林地上的森林依法划定为地方级公益林：（一）黄河、渭河、无定河、延河、泾河、洛河，汉江、嘉陵江、丹江等江河干流两岸山地及其支流上游发源地汇水地区第一层山脊以内；（二）国家和省级重要湿地，饮用水水源保护区，大、中型水库主要集水区第一层山脊以内；
按引导语核对前两项的归属
-/
def check_d5a3e04a9e1a_30 : Rule :=
  ⟨"除已划定为国家级公益林外，本省下列区域的林地和林地上的森林依法划定为地方级公益林", .member, "黄河、渭河、无定河、延河、泾河、洛河，汉江、嘉陵江、丹江等江河干流两岸山地及其支流上游发源地汇水地区第一层山脊以内", "国家和省级重要湿地，饮用水水源保护区，大、中型水库主要集水区第一层山脊以内"⟩
theorem rule_d5a3e04a9e1a_30 (e : Evidence) (i : Position) :
    review check_d5a3e04a9e1a_30 e i = .listed ↔
    e.applies check_d5a3e04a9e1a_30 i (words check_d5a3e04a9e1a_30 i) = .yes ∧
    e.fact check_d5a3e04a9e1a_30 i (words check_d5a3e04a9e1a_30 i) = .yes :=
  positive_iff check_d5a3e04a9e1a_30 e i
example : tests check_d5a3e04a9e1a_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第四十五条（节选）　违反本条例规定，县级以上人民政府及其有关部门、气象主管机构及其工作人员，有下列行为之一的，由其上级机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未及时提供监测信息、发布气象灾害预报预警信息的；（二）未按照规定启动相应的气象灾害应急预案的；
按引导语核对前两项的归属
-/
def check_12e4d23439a2_45 : Rule :=
  ⟨"违反本条例规定，县级以上人民政府及其有关部门、气象主管机构及其工作人员，有下列行为之一的，由其上级机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "未及时提供监测信息、发布气象灾害预报预警信息的", "未按照规定启动相应的气象灾害应急预案的"⟩
theorem rule_12e4d23439a2_45 (e : Evidence) (i : Position) :
    review check_12e4d23439a2_45 e i = .listed ↔
    e.applies check_12e4d23439a2_45 i (words check_12e4d23439a2_45 i) = .yes ∧
    e.fact check_12e4d23439a2_45 i (words check_12e4d23439a2_45 i) = .yes :=
  positive_iff check_12e4d23439a2_45 e i
example : tests check_12e4d23439a2_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第二十七条（节选）　水文监测环境保护范围内，禁止下列活动：（一）种植树木、高秆作物；（二）倾倒废弃物，堆放物料，设置渔具、锚锭，在水尺（桩）上拴系牲畜、停靠船只等；
按引导语核对前两项禁止事项
-/
def check_8b6c80f213af_27 : Rule :=
  ⟨"水文监测环境保护范围内，禁止下列活动", .ban, "种植树木、高秆作物", "倾倒废弃物，堆放物料，设置渔具、锚锭，在水尺（桩）上拴系牲畜、停靠船只等"⟩
theorem rule_8b6c80f213af_27 (e : Evidence) (i : Position) :
    review check_8b6c80f213af_27 e i = .prohibited ↔
    e.applies check_8b6c80f213af_27 i (words check_8b6c80f213af_27 i) = .yes ∧
    e.fact check_8b6c80f213af_27 i (words check_8b6c80f213af_27 i) = .yes :=
  positive_iff check_8b6c80f213af_27 e i
example : tests check_8b6c80f213af_27 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《陕西省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128408974000a
原文节选
第八条（节选）　法制宣传教育的重点对象及对其的要求是：（一）担任各级领导职务的国家工作人员应当学习宪法和基本法律，熟练地掌握履行领导职务相关的法律、法规，增强法制观念，提高依法决策、依法管理的能力；（二）行政执法人员、司法人员应当熟练地掌握和运用与本职工作相关的法律、法规，提高自身法律素质，依法履行职责，做到依法行政、公正司法；
按引导语核对前两项的归属
-/
def check_c5a4f7aee71e_8 : Rule :=
  ⟨"法制宣传教育的重点对象及对其的要求是", .member, "担任各级领导职务的国家工作人员应当学习宪法和基本法律，熟练地掌握履行领导职务相关的法律、法规，增强法制观念，提高依法决策、依法管理的能力", "行政执法人员、司法人员应当熟练地掌握和运用与本职工作相关的法律、法规，提高自身法律素质，依法履行职责，做到依法行政、公正司法"⟩
theorem rule_c5a4f7aee71e_8 (e : Evidence) (i : Position) :
    review check_c5a4f7aee71e_8 e i = .listed ↔
    e.applies check_c5a4f7aee71e_8 i (words check_c5a4f7aee71e_8 i) = .yes ∧
    e.fact check_c5a4f7aee71e_8 i (words check_c5a4f7aee71e_8 i) = .yes :=
  positive_iff check_c5a4f7aee71e_8 e i
example : tests check_c5a4f7aee71e_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第二十七条（节选）　法律援助申请人有材料证明属于下列人员之一的，免予核查经济困难状况：（一）无固定生活来源的未成年人、老年人等特定群体；（二）司法救助对象、优抚对象或者民政部门认定的低收入人口；
按引导语核对前两项的归属
-/
def check_2567c2f6331b_27 : Rule :=
  ⟨"法律援助申请人有材料证明属于下列人员之一的，免予核查经济困难状况", .member, "无固定生活来源的未成年人、老年人等特定群体", "司法救助对象、优抚对象或者民政部门认定的低收入人口"⟩
theorem rule_2567c2f6331b_27 (e : Evidence) (i : Position) :
    review check_2567c2f6331b_27 e i = .listed ↔
    e.applies check_2567c2f6331b_27 i (words check_2567c2f6331b_27 i) = .yes ∧
    e.fact check_2567c2f6331b_27 i (words check_2567c2f6331b_27 i) = .yes :=
  positive_iff check_2567c2f6331b_27 e i
example : tests check_2567c2f6331b_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第二十九条（节选）　经营者向消费者提供商品或者服务使用格式条款、通知、声明、店堂告示等的，应当以显著方式提请消费者注意商品或者服务的数量和质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、民事责任等与消费者有重大利害关系的内容，并按照消费者的要求予以说明，不得含有下列内容：（一）免除或者部分免除经营者对其所提供的商品或者服务应当承担的修理、重作、更换、退货、补足商品数量、退还货款和服务费用、赔偿损失等责任；（二）排除或者限制消费者提出修理、更换、退货、赔偿损失以及获得违约金和其他合理赔偿的权利；
按引导语核对前两项的归属
-/
def check_79513a30ca8f_29 : Rule :=
  ⟨"经营者向消费者提供商品或者服务使用格式条款、通知、声明、店堂告示等的，应当以显著方式提请消费者注意商品或者服务的数量和质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、民事责任等与消费者有重大利害关系的内容，并按照消费者的要求予以说明，不得含有下列内容", .member, "免除或者部分免除经营者对其所提供的商品或者服务应当承担的修理、重作、更换、退货、补足商品数量、退还货款和服务费用、赔偿损失等责任", "排除或者限制消费者提出修理、更换、退货、赔偿损失以及获得违约金和其他合理赔偿的权利"⟩
theorem rule_79513a30ca8f_29 (e : Evidence) (i : Position) :
    review check_79513a30ca8f_29 e i = .listed ↔
    e.applies check_79513a30ca8f_29 i (words check_79513a30ca8f_29 i) = .yes ∧
    e.fact check_79513a30ca8f_29 i (words check_79513a30ca8f_29 i) = .yes :=
  positive_iff check_79513a30ca8f_29 e i
example : tests check_79513a30ca8f_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第十七条（节选）　县级以上人民政府有关部门按照职责分工，履行消防工作职责：（一）发展改革部门应当将公共消防基础设施建设列入地方固定资产投资计划；（二）财政部门按照规定做好消防资金保障工作；
按引导语核对前两项义务
-/
def check_a983eb2c3aed_17 : Rule :=
  ⟨"县级以上人民政府有关部门按照职责分工，履行消防工作职责", .must, "发展改革部门应当将公共消防基础设施建设列入地方固定资产投资计划", "财政部门按照规定做好消防资金保障工作"⟩
theorem rule_a983eb2c3aed_17 (e : Evidence) (i : Position) :
    review check_a983eb2c3aed_17 e i = .fulfilled ↔
    e.applies check_a983eb2c3aed_17 i (words check_a983eb2c3aed_17 i) = .yes ∧
    e.fact check_a983eb2c3aed_17 i (words check_a983eb2c3aed_17 i) = .yes :=
  positive_iff check_a983eb2c3aed_17 e i
example : tests check_a983eb2c3aed_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第二十四条（节选）　公民应当履行下列消防安全义务：（一）遵守消防法律法规和有关消防安全规定；（二）安全用火、用电、用油、用气；
按引导语核对前两项义务
-/
def check_a983eb2c3aed_24 : Rule :=
  ⟨"公民应当履行下列消防安全义务", .must, "遵守消防法律法规和有关消防安全规定", "安全用火、用电、用油、用气"⟩
theorem rule_a983eb2c3aed_24 (e : Evidence) (i : Position) :
    review check_a983eb2c3aed_24 e i = .fulfilled ↔
    e.applies check_a983eb2c3aed_24 i (words check_a983eb2c3aed_24 i) = .yes ∧
    e.fact check_a983eb2c3aed_24 i (words check_a983eb2c3aed_24 i) = .yes :=
  positive_iff check_a983eb2c3aed_24 e i
example : tests check_a983eb2c3aed_24 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第十条（节选）　县级以上爱卫会的主要职责是：（一）宣传贯彻有关爱国卫生工作的法律、法规、规章和政策；（二）组织和规划本行政区域内的爱国卫生工作，指导、协调、督促各部门、各单位履行所承担的爱国卫生职责和任务，对社会卫生状况进行监督、检查和评价；
按引导语核对前两项义务
-/
def check_ac633ebc2004_10 : Rule :=
  ⟨"县级以上爱卫会的主要职责是", .must, "宣传贯彻有关爱国卫生工作的法律、法规、规章和政策", "组织和规划本行政区域内的爱国卫生工作，指导、协调、督促各部门、各单位履行所承担的爱国卫生职责和任务，对社会卫生状况进行监督、检查和评价"⟩
theorem rule_ac633ebc2004_10 (e : Evidence) (i : Position) :
    review check_ac633ebc2004_10 e i = .fulfilled ↔
    e.applies check_ac633ebc2004_10 i (words check_ac633ebc2004_10 i) = .yes ∧
    e.fact check_ac633ebc2004_10 i (words check_ac633ebc2004_10 i) = .yes :=
  positive_iff check_ac633ebc2004_10 e i
example : tests check_ac633ebc2004_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第一百一十六条（节选）　本条例中有关的专业用语含义：（一）专有部分，是指门户以内业主使用的房间、阳台、天井、庭院以及室内墙面等部位；（二）专有设施设备，是指门户以内业主自用的门窗、卫生洁具和通向总管的供水、排水、供热、燃气的管道，电线以及水、电、气户表等设备；
按引导语核对前两项的归属
-/
def check_8fbd45f5ed53_116 : Rule :=
  ⟨"本条例中有关的专业用语含义", .member, "专有部分，是指门户以内业主使用的房间、阳台、天井、庭院以及室内墙面等部位", "专有设施设备，是指门户以内业主自用的门窗、卫生洁具和通向总管的供水、排水、供热、燃气的管道，电线以及水、电、气户表等设备"⟩
theorem rule_8fbd45f5ed53_116 (e : Evidence) (i : Position) :
    review check_8fbd45f5ed53_116 e i = .listed ↔
    e.applies check_8fbd45f5ed53_116 i (words check_8fbd45f5ed53_116 i) = .yes ∧
    e.fact check_8fbd45f5ed53_116 i (words check_8fbd45f5ed53_116 i) = .yes :=
  positive_iff check_8fbd45f5ed53_116 e i
example : tests check_8fbd45f5ed53_116 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第二十六条（节选）　移动式压力容器、气瓶充装单位应当遵守国家有关安全规定，不得有下列行为：（一）充装无电子标识的移动式压力容器、气瓶；（二）对非重复充装气瓶再次进行充装；
按引导语核对前两项的归属
-/
def check_0d63188a0bfd_26 : Rule :=
  ⟨"移动式压力容器、气瓶充装单位应当遵守国家有关安全规定，不得有下列行为", .member, "充装无电子标识的移动式压力容器、气瓶", "对非重复充装气瓶再次进行充装"⟩
theorem rule_0d63188a0bfd_26 (e : Evidence) (i : Position) :
    review check_0d63188a0bfd_26 e i = .listed ↔
    e.applies check_0d63188a0bfd_26 i (words check_0d63188a0bfd_26 i) = .yes ∧
    e.fact check_0d63188a0bfd_26 i (words check_0d63188a0bfd_26 i) = .yes :=
  positive_iff check_0d63188a0bfd_26 e i
example : tests check_0d63188a0bfd_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第二十三条（节选）　申请开采下列矿产资源，由市（地区）人民政府自然资源行政主管部门审批登记，并颁发采矿许可证：（一）本条例第二十二条规定以外的储量规模为小型的矿产资源，但储量规模为小型的只能用作普通建筑材料的砂、石、黏土除外；（二）本条例第二十四条规定中，矿区范围跨本市（地区）行政区域所辖县（市、区）的；
按引导语核对前两项的归属
-/
def check_eca64a133a9b_23 : Rule :=
  ⟨"申请开采下列矿产资源，由市（地区）人民政府自然资源行政主管部门审批登记，并颁发采矿许可证", .member, "本条例第二十二条规定以外的储量规模为小型的矿产资源，但储量规模为小型的只能用作普通建筑材料的砂、石、黏土除外", "本条例第二十四条规定中，矿区范围跨本市（地区）行政区域所辖县（市、区）的"⟩
theorem rule_eca64a133a9b_23 (e : Evidence) (i : Position) :
    review check_eca64a133a9b_23 e i = .listed ↔
    e.applies check_eca64a133a9b_23 i (words check_eca64a133a9b_23 i) = .yes ∧
    e.fact check_eca64a133a9b_23 i (words check_eca64a133a9b_23 i) = .yes :=
  positive_iff check_eca64a133a9b_23 e i
example : tests check_eca64a133a9b_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第二十四条（节选）　申请开采下列矿产资源，由县（市、区）人民政府自然资源行政主管部门审批登记，并颁发采矿许可证：（一）本条例第二十二条、第二十三条规定以外的零星分散矿产资源；（二）储量规模为小型的只能用作普通建筑材料的砂、石、黏土；
按引导语核对前两项的归属
-/
def check_eca64a133a9b_24 : Rule :=
  ⟨"申请开采下列矿产资源，由县（市、区）人民政府自然资源行政主管部门审批登记，并颁发采矿许可证", .member, "本条例第二十二条、第二十三条规定以外的零星分散矿产资源", "储量规模为小型的只能用作普通建筑材料的砂、石、黏土"⟩
theorem rule_eca64a133a9b_24 (e : Evidence) (i : Position) :
    review check_eca64a133a9b_24 e i = .listed ↔
    e.applies check_eca64a133a9b_24 i (words check_eca64a133a9b_24 i) = .yes ∧
    e.fact check_eca64a133a9b_24 i (words check_eca64a133a9b_24 i) = .yes :=
  positive_iff check_eca64a133a9b_24 e i
example : tests check_eca64a133a9b_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第十二条（节选）　司法行政部门在社会治安综合治理工作中的主要职责是：（一）依法制定和实施普法工作规划，开展法制宣传教育，提高全民法制观念；（二）依法开展人民调解工作，调解民间纠纷，防止矛盾激化；
按引导语核对前两项义务
-/
def check_ef23a25d815c_12 : Rule :=
  ⟨"司法行政部门在社会治安综合治理工作中的主要职责是", .must, "依法制定和实施普法工作规划，开展法制宣传教育，提高全民法制观念", "依法开展人民调解工作，调解民间纠纷，防止矛盾激化"⟩
theorem rule_ef23a25d815c_12 (e : Evidence) (i : Position) :
    review check_ef23a25d815c_12 e i = .fulfilled ↔
    e.applies check_ef23a25d815c_12 i (words check_ef23a25d815c_12 i) = .yes ∧
    e.fact check_ef23a25d815c_12 i (words check_ef23a25d815c_12 i) = .yes :=
  positive_iff check_ef23a25d815c_12 e i
example : tests check_ef23a25d815c_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第二十一条（节选）　居民委员会、村民委员会在社会治安综合治理工作中的具体职责是：（一）宣传有关社会治安综合治理的法律、法规；（二）组织居民、村民参与社会治安综合治理活动，协助公安部门和司法机关查处违法犯罪案件；
按引导语核对前两项义务
-/
def check_ef23a25d815c_21 : Rule :=
  ⟨"居民委员会、村民委员会在社会治安综合治理工作中的具体职责是", .must, "宣传有关社会治安综合治理的法律、法规", "组织居民、村民参与社会治安综合治理活动，协助公安部门和司法机关查处违法犯罪案件"⟩
theorem rule_ef23a25d815c_21 (e : Evidence) (i : Position) :
    review check_ef23a25d815c_21 e i = .fulfilled ↔
    e.applies check_ef23a25d815c_21 i (words check_ef23a25d815c_21 i) = .yes ∧
    e.fact check_ef23a25d815c_21 i (words check_ef23a25d815c_21 i) = .yes :=
  positive_iff check_ef23a25d815c_21 e i
example : tests check_ef23a25d815c_21 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第三十三条（节选）　违反本条例规定，有下列情形之一的，对单位直接负责的主管人员和其他直接责任人员由其上级主管部门或者监察机关给予行政处分；情节严重构成犯罪的，由司法机关依法追究刑事责任：（一）因工作不负责任、玩忽职守，造成本辖区、本单位治安秩序严重混乱或者发生重大特大刑事案件、恶性事故的；（二）对社会治安综合治理机构和司法机关提出存在的治安隐患和管理工作中的疏漏不及时治理，致使国家、集体财产和公民生命财产造成严重损失的；
按引导语核对前两项的归属
-/
def check_ef23a25d815c_33 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的，对单位直接负责的主管人员和其他直接责任人员由其上级主管部门或者监察机关给予行政处分；情节严重构成犯罪的，由司法机关依法追究刑事责任", .member, "因工作不负责任、玩忽职守，造成本辖区、本单位治安秩序严重混乱或者发生重大特大刑事案件、恶性事故的", "对社会治安综合治理机构和司法机关提出存在的治安隐患和管理工作中的疏漏不及时治理，致使国家、集体财产和公民生命财产造成严重损失的"⟩
theorem rule_ef23a25d815c_33 (e : Evidence) (i : Position) :
    review check_ef23a25d815c_33 e i = .listed ↔
    e.applies check_ef23a25d815c_33 i (words check_ef23a25d815c_33 i) = .yes ∧
    e.fact check_ef23a25d815c_33 i (words check_ef23a25d815c_33 i) = .yes :=
  positive_iff check_ef23a25d815c_33 e i
example : tests check_ef23a25d815c_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第五条（节选）　行政事业性收费的依据：（一）法律、行政法规和地方性法规；（二）国务院财政部门、价格主管部门规章；
按引导语核对前两项的归属
-/
def check_3a6329e2eed0_5 : Rule :=
  ⟨"行政事业性收费的依据", .member, "法律、行政法规和地方性法规", "国务院财政部门、价格主管部门规章"⟩
theorem rule_3a6329e2eed0_5 (e : Evidence) (i : Position) :
    review check_3a6329e2eed0_5 e i = .listed ↔
    e.applies check_3a6329e2eed0_5 i (words check_3a6329e2eed0_5 i) = .yes ∧
    e.fact check_3a6329e2eed0_5 i (words check_3a6329e2eed0_5 i) = .yes :=
  positive_iff check_3a6329e2eed0_5 e i
example : tests check_3a6329e2eed0_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第六条（节选）　从事下列活动必须使用国家法定计量单位：（一）制发公文、公报、统计报表；（二）制定标准、规程及技术文件；
按引导语核对前两项的归属
-/
def check_8f2b8b2069c3_6 : Rule :=
  ⟨"从事下列活动必须使用国家法定计量单位", .member, "制发公文、公报、统计报表", "制定标准、规程及技术文件"⟩
theorem rule_8f2b8b2069c3_6 (e : Evidence) (i : Position) :
    review check_8f2b8b2069c3_6 e i = .listed ↔
    e.applies check_8f2b8b2069c3_6 i (words check_8f2b8b2069c3_6 i) = .yes ∧
    e.fact check_8f2b8b2069c3_6 i (words check_8f2b8b2069c3_6 i) = .yes :=
  positive_iff check_8f2b8b2069c3_6 e i
example : tests check_8f2b8b2069c3_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第六十九条（节选）　县级以上人民政府应当依法加强防震减灾工作，组织有关部门对下列事项进行监督检查：（一）防震减灾规划的编制与实施；（二）地震应急预案的编制；
按引导语核对前两项的归属
-/
def check_0e4ea36d8450_69 : Rule :=
  ⟨"县级以上人民政府应当依法加强防震减灾工作，组织有关部门对下列事项进行监督检查", .member, "防震减灾规划的编制与实施", "地震应急预案的编制"⟩
theorem rule_0e4ea36d8450_69 (e : Evidence) (i : Position) :
    review check_0e4ea36d8450_69 e i = .listed ↔
    e.applies check_0e4ea36d8450_69 i (words check_0e4ea36d8450_69 i) = .yes ∧
    e.fact check_0e4ea36d8450_69 i (words check_0e4ea36d8450_69 i) = .yes :=
  positive_iff check_0e4ea36d8450_69 e i
example : tests check_0e4ea36d8450_69 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第十二条（节选）　食品小作坊、小餐饮和食品摊贩生产经营食品应当符合国家规定和食品安全标准，并遵守下列规定：（一）食品原料、食品相关产品符合国家规定和食品安全标准；（二）用水符合国家规定的生活饮用水卫生标准;
按引导语核对前两项义务
-/
def check_24bcf4fbd2f5_12 : Rule :=
  ⟨"食品小作坊、小餐饮和食品摊贩生产经营食品应当符合国家规定和食品安全标准，并遵守下列规定", .must, "食品原料、食品相关产品符合国家规定和食品安全标准", "用水符合国家规定的生活饮用水卫生标准"⟩
theorem rule_24bcf4fbd2f5_12 (e : Evidence) (i : Position) :
    review check_24bcf4fbd2f5_12 e i = .fulfilled ↔
    e.applies check_24bcf4fbd2f5_12 i (words check_24bcf4fbd2f5_12 i) = .yes ∧
    e.fact check_24bcf4fbd2f5_12 i (words check_24bcf4fbd2f5_12 i) = .yes :=
  positive_iff check_24bcf4fbd2f5_12 e i
example : tests check_24bcf4fbd2f5_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第二十四条（节选）　在地表水饮用水水源二级保护区内，除第二十三条禁止的行为外，还禁止下列行为：（一）设置排污口；（二）新建、改建、扩建排放污染物的建设项目；
按引导语核对前两项的归属
-/
def check_0d6822fc71dd_24 : Rule :=
  ⟨"在地表水饮用水水源二级保护区内，除第二十三条禁止的行为外，还禁止下列行为", .member, "设置排污口", "新建、改建、扩建排放污染物的建设项目"⟩
theorem rule_0d6822fc71dd_24 (e : Evidence) (i : Position) :
    review check_0d6822fc71dd_24 e i = .listed ↔
    e.applies check_0d6822fc71dd_24 i (words check_0d6822fc71dd_24 i) = .yes ∧
    e.fact check_0d6822fc71dd_24 i (words check_0d6822fc71dd_24 i) = .yes :=
  positive_iff check_0d6822fc71dd_24 e i
example : tests check_0d6822fc71dd_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
