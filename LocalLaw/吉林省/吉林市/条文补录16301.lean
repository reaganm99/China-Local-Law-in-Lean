import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第三十五条（节选）　非住宅房屋被征收人选择房屋产权调换，在期限内签订协议并按期搬迁的，按以下办法计算、结清差价：（一）被征收房屋与产权调换房屋为相同建筑结构的，原建筑面积部分互不结算差价；对产权调换房屋建筑面积超出应得面积部分，由被征收人与房屋征收部门按照该房屋的价值结算差价。（二）产权调换房屋建筑结构优于被征收房屋的，对原建筑面积部分，被征收人按每平方米一千元交付差价；对产权调换房屋建筑面积超出应得面积部分，由被征收人与房屋征收部门按该房屋价值结算差价。
按引导语核对前两项的归属
-/
def check_8504fb5c92d5_35 : Rule :=
  ⟨"非住宅房屋被征收人选择房屋产权调换，在期限内签订协议并按期搬迁的，按以下办法计算、结清差价", .member, "被征收房屋与产权调换房屋为相同建筑结构的，原建筑面积部分互不结算差价；对产权调换房屋建筑面积超出应得面积部分，由被征收人与房屋征收部门按照该房屋的价值结算差价", "产权调换房屋建筑结构优于被征收房屋的，对原建筑面积部分，被征收人按每平方米一千元交付差价；对产权调换房屋建筑面积超出应得面积部分，由被征收人与房屋征收部门按该房屋价值结算差价"⟩
theorem rule_8504fb5c92d5_35 (e : Evidence) (i : Position) :
    review check_8504fb5c92d5_35 e i = .listed ↔
    e.applies check_8504fb5c92d5_35 i (words check_8504fb5c92d5_35 i) = .yes ∧
    e.fact check_8504fb5c92d5_35 i (words check_8504fb5c92d5_35 i) = .yes :=
  positive_iff check_8504fb5c92d5_35 e i
example : tests check_8504fb5c92d5_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第四十九条（节选）　征收住宅房屋，房屋征收部门应当按照下列规定向被征收人支付临时安置费（含越冬采暖补助费）：（一）过渡期限内按照被征收房屋建筑面积每月每平方米十四元标准发放。（二）因房屋征收部门的责任延长过渡期限的，自逾期之月起，按月发放违约金。标准为按照被征收房屋建筑面积，第一月至第十二个月，每月每平方米五元；第十三个月至第二十四个月，每月每平方米八元；第二十五个月及以上的，每月每平方米十元。
按引导语核对前两项的归属
-/
def check_8504fb5c92d5_49 : Rule :=
  ⟨"征收住宅房屋，房屋征收部门应当按照下列规定向被征收人支付临时安置费（含越冬采暖补助费）", .member, "过渡期限内按照被征收房屋建筑面积每月每平方米十四元标准发放", "因房屋征收部门的责任延长过渡期限的，自逾期之月起，按月发放违约金。标准为按照被征收房屋建筑面积，第一月至第十二个月，每月每平方米五元；第十三个月至第二十四个月，每月每平方米八元；第二十五个月及以上的，每月每平方米十元"⟩
theorem rule_8504fb5c92d5_49 (e : Evidence) (i : Position) :
    review check_8504fb5c92d5_49 e i = .listed ↔
    e.applies check_8504fb5c92d5_49 i (words check_8504fb5c92d5_49 i) = .yes ∧
    e.fact check_8504fb5c92d5_49 i (words check_8504fb5c92d5_49 i) = .yes :=
  positive_iff check_8504fb5c92d5_49 e i
example : tests check_8504fb5c92d5_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第五十条（节选）　依法取得营业执照记载的营业场所为住宅房屋，正在经营且依法纳税的，除按照住宅房屋予以补偿外，房屋征收部门还应当按照下列规定向被征收人支付一次性停产停业损失补偿：（一）对从事商业、服务业的，在签约期限内签订协议并搬迁的，按照被征收房屋价值的百分之二十补偿；未在签约期限内签订协议或者未按期搬迁的，按照被征收房屋价值的百分之五补偿。（二）对从事生产加工业的，在签约期限内签订协议并搬迁的，按照被征收房屋价值的百分之十五补偿；未在签约期限内签订协议或者未按期搬迁的，按照被征收房屋价值的百分之三补偿。
按引导语核对前两项的归属
-/
def check_8504fb5c92d5_50 : Rule :=
  ⟨"依法取得营业执照记载的营业场所为住宅房屋，正在经营且依法纳税的，除按照住宅房屋予以补偿外，房屋征收部门还应当按照下列规定向被征收人支付一次性停产停业损失补偿", .member, "对从事商业、服务业的，在签约期限内签订协议并搬迁的，按照被征收房屋价值的百分之二十补偿；未在签约期限内签订协议或者未按期搬迁的，按照被征收房屋价值的百分之五补偿", "对从事生产加工业的，在签约期限内签订协议并搬迁的，按照被征收房屋价值的百分之十五补偿；未在签约期限内签订协议或者未按期搬迁的，按照被征收房屋价值的百分之三补偿"⟩
theorem rule_8504fb5c92d5_50 (e : Evidence) (i : Position) :
    review check_8504fb5c92d5_50 e i = .listed ↔
    e.applies check_8504fb5c92d5_50 i (words check_8504fb5c92d5_50 i) = .yes ∧
    e.fact check_8504fb5c92d5_50 i (words check_8504fb5c92d5_50 i) = .yes :=
  positive_iff check_8504fb5c92d5_50 e i
example : tests check_8504fb5c92d5_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第四十三条（节选）　供热设施保修期外的维修养护责任按照下列规定划分，供热合同另有约定的，从其约定：（一）单位热用户，总阀门以外的供热设施（含总阀门）由供热经营企业负责；总阀门以内的供热设施由热用户负责。（二）居民热用户，分户阀门以外的供热设施（含分户阀门）由供热经营企业负责；分户阀门以内的供热设施由热用户负责。
按引导语核对前两项的归属
-/
def check_2e87e7ba3a0c_43 : Rule :=
  ⟨"供热设施保修期外的维修养护责任按照下列规定划分，供热合同另有约定的，从其约定", .member, "单位热用户，总阀门以外的供热设施（含总阀门）由供热经营企业负责；总阀门以内的供热设施由热用户负责", "居民热用户，分户阀门以外的供热设施（含分户阀门）由供热经营企业负责；分户阀门以内的供热设施由热用户负责"⟩
theorem rule_2e87e7ba3a0c_43 (e : Evidence) (i : Position) :
    review check_2e87e7ba3a0c_43 e i = .listed ↔
    e.applies check_2e87e7ba3a0c_43 i (words check_2e87e7ba3a0c_43 i) = .yes ∧
    e.fact check_2e87e7ba3a0c_43 i (words check_2e87e7ba3a0c_43 i) = .yes :=
  positive_iff check_2e87e7ba3a0c_43 e i
example : tests check_2e87e7ba3a0c_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第五十五条（节选）　供热经营企业有下列情形之一的,由市供热主管部门责令改正；逾期未改正的,可以相应调减其供热区域直至依法吊销供热经营许可证:（一）擅自转让、出租供热经营项目的;（二）擅自将运行的主要供热设施变卖的;
按引导语核对前两项的归属
-/
def check_2e87e7ba3a0c_55 : Rule :=
  ⟨"供热经营企业有下列情形之一的,由市供热主管部门责令改正；逾期未改正的,可以相应调减其供热区域直至依法吊销供热经营许可证", .member, "擅自转让、出租供热经营项目的", "擅自将运行的主要供热设施变卖的"⟩
theorem rule_2e87e7ba3a0c_55 (e : Evidence) (i : Position) :
    review check_2e87e7ba3a0c_55 e i = .listed ↔
    e.applies check_2e87e7ba3a0c_55 i (words check_2e87e7ba3a0c_55 i) = .yes ∧
    e.fact check_2e87e7ba3a0c_55 i (words check_2e87e7ba3a0c_55 i) = .yes :=
  positive_iff check_2e87e7ba3a0c_55 e i
example : tests check_2e87e7ba3a0c_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第二十七条（节选）　乘客应文明乘车并遵守下列规定：（一）不在车辆遇红灯停驶时上、下车或在禁止停车的地方拦车；（二）不污损车辆和车内设施；
按引导语核对前两项的归属
-/
def check_0c7313950453_27 : Rule :=
  ⟨"乘客应文明乘车并遵守下列规定", .member, "不在车辆遇红灯停驶时上、下车或在禁止停车的地方拦车", "不污损车辆和车内设施"⟩
theorem rule_0c7313950453_27 (e : Evidence) (i : Position) :
    review check_0c7313950453_27 e i = .listed ↔
    e.applies check_0c7313950453_27 i (words check_0c7313950453_27 i) = .yes ∧
    e.fact check_0c7313950453_27 i (words check_0c7313950453_27 i) = .yes :=
  positive_iff check_0c7313950453_27 e i
example : tests check_0c7313950453_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第十六条（节选）　未经批准，任何单位和个人不得实施下列影响房屋安全的行为：（一）非住宅楼拆改承重墙、梁、柱、楼板、基础、剪力墙等结构构件或者主体结构；（二）在楼板、墙体上超过设计标准钻孔、开槽；
按引导语核对前两项的归属
-/
def check_2b4bde82e44b_16 : Rule :=
  ⟨"未经批准，任何单位和个人不得实施下列影响房屋安全的行为", .member, "非住宅楼拆改承重墙、梁、柱、楼板、基础、剪力墙等结构构件或者主体结构", "在楼板、墙体上超过设计标准钻孔、开槽"⟩
theorem rule_2b4bde82e44b_16 (e : Evidence) (i : Position) :
    review check_2b4bde82e44b_16 e i = .listed ↔
    e.applies check_2b4bde82e44b_16 i (words check_2b4bde82e44b_16 i) = .yes ∧
    e.fact check_2b4bde82e44b_16 i (words check_2b4bde82e44b_16 i) = .yes :=
  positive_iff check_2b4bde82e44b_16 e i
example : tests check_2b4bde82e44b_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第四十条（节选）　违反本条例，由县（市）区房屋安全行政主管部门按照下列规定进行处罚；造成他人损害的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：（一）违反第十二条、第十三条规定，房屋所有权人或者使用人、拆迁人、物业服务企业不履行房屋安全责任的，责令其限期改正；对个人处以5000元至10000元的罚款，对单位和其他组织处以10000元至50000元的罚款；（二）违反第十五条规定，损害房屋结构安全的，对个人处以30000元至50000元的罚款，对被雇佣人处以1000元的罚款;对单位和其他组织处以50000元至100000元的罚款，并责令其立即恢复原状；逾期不恢复原状的，由县（市）区房屋安全行政主管部门强制恢复，所需费用由责任人承担；
按引导语核对前两项的归属
-/
def check_2b4bde82e44b_40 : Rule :=
  ⟨"违反本条例，由县（市）区房屋安全行政主管部门按照下列规定进行处罚；造成他人损害的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任", .member, "违反第十二条、第十三条规定，房屋所有权人或者使用人、拆迁人、物业服务企业不履行房屋安全责任的，责令其限期改正；对个人处以5000元至10000元的罚款，对单位和其他组织处以10000元至50000元的罚款", "违反第十五条规定，损害房屋结构安全的，对个人处以30000元至50000元的罚款，对被雇佣人处以1000元的罚款;对单位和其他组织处以50000元至100000元的罚款，并责令其立即恢复原状；逾期不恢复原状的，由县（市）区房屋安全行政主管部门强制恢复，所需费用由责任人承担"⟩
theorem rule_2b4bde82e44b_40 (e : Evidence) (i : Position) :
    review check_2b4bde82e44b_40 e i = .listed ↔
    e.applies check_2b4bde82e44b_40 i (words check_2b4bde82e44b_40 i) = .yes ∧
    e.fact check_2b4bde82e44b_40 i (words check_2b4bde82e44b_40 i) = .yes :=
  positive_iff check_2b4bde82e44b_40 e i
example : tests check_2b4bde82e44b_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176884a39dc067b
原文节选
第十条（节选）　重点鼓励和支持下列文明行为：（一）鼓励和支持公民采取适当的、与自身能力相适应的方式实施见义勇为行为；（二）鼓励和支持开展扶贫、济困、救孤、赈灾、优抚、助学、助医、助残、扶老等慈善活动；
按引导语核对前两项的归属
-/
def check_043e2d3e4340_10 : Rule :=
  ⟨"重点鼓励和支持下列文明行为", .member, "鼓励和支持公民采取适当的、与自身能力相适应的方式实施见义勇为行为", "鼓励和支持开展扶贫、济困、救孤、赈灾、优抚、助学、助医、助残、扶老等慈善活动"⟩
theorem rule_043e2d3e4340_10 (e : Evidence) (i : Position) :
    review check_043e2d3e4340_10 e i = .listed ↔
    e.applies check_043e2d3e4340_10 i (words check_043e2d3e4340_10 i) = .yes ∧
    e.fact check_043e2d3e4340_10 i (words check_043e2d3e4340_10 i) = .yes :=
  positive_iff check_043e2d3e4340_10 e i
example : tests check_043e2d3e4340_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176884a39dc067b
原文节选
第十一条（节选）　重点治理下列不文明行为：（一）机动车随意停放，阻碍其他车辆和行人正常通行；驾驶机动车行经人行横道时不减速行驶，雨天驾驶车辆行经积水路段未低速通行、避让行人。（二）出租车驾驶员非法揽客、拒载、甩客、加价、故意绕道行驶；未经乘客同意搭载其他人员；行车时，使用手机、对讲机等手持通讯设备通讯，妨碍安全驾驶。
按引导语核对前两项的归属
-/
def check_043e2d3e4340_11 : Rule :=
  ⟨"重点治理下列不文明行为", .member, "机动车随意停放，阻碍其他车辆和行人正常通行；驾驶机动车行经人行横道时不减速行驶，雨天驾驶车辆行经积水路段未低速通行、避让行人", "出租车驾驶员非法揽客、拒载、甩客、加价、故意绕道行驶；未经乘客同意搭载其他人员；行车时，使用手机、对讲机等手持通讯设备通讯，妨碍安全驾驶"⟩
theorem rule_043e2d3e4340_11 (e : Evidence) (i : Position) :
    review check_043e2d3e4340_11 e i = .listed ↔
    e.applies check_043e2d3e4340_11 i (words check_043e2d3e4340_11 i) = .yes ∧
    e.fact check_043e2d3e4340_11 i (words check_043e2d3e4340_11 i) = .yes :=
  positive_iff check_043e2d3e4340_11 e i
example : tests check_043e2d3e4340_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第二十九条（节选）　有下列情形之一的，由市、县级档案行政主管部门给予警告，责令限期改正；无法改正或者逾期拒不改正的，建议有关单位对相关人员给予行政处分；构成犯罪的，依法追究刑事责任：（一）违反第十一条第二款规定，隐匿或者拒不归档应当归档的资料的；（二）违反第十四条规定，发生所列情形前未办理档案事前备案的；
按引导语核对前两项的归属
-/
def check_b19f1ba95a1e_29 : Rule :=
  ⟨"有下列情形之一的，由市、县级档案行政主管部门给予警告，责令限期改正；无法改正或者逾期拒不改正的，建议有关单位对相关人员给予行政处分；构成犯罪的，依法追究刑事责任", .member, "违反第十一条第二款规定，隐匿或者拒不归档应当归档的资料的", "违反第十四条规定，发生所列情形前未办理档案事前备案的"⟩
theorem rule_b19f1ba95a1e_29 (e : Evidence) (i : Position) :
    review check_b19f1ba95a1e_29 e i = .listed ↔
    e.applies check_b19f1ba95a1e_29 i (words check_b19f1ba95a1e_29 i) = .yes ∧
    e.fact check_b19f1ba95a1e_29 i (words check_b19f1ba95a1e_29 i) = .yes :=
  positive_iff check_b19f1ba95a1e_29 e i
example : tests check_b19f1ba95a1e_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第三十六条（节选）　违反本条例规定的，由市、县（市）气象主管机构按下列规定予以处罚；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：（一）违反第十四条第一款规定，擅自向社会发布灾害性天气预警预报或气象衍生灾害预报的，给予警告，与气象主管机构所属气象台（站）最新预报、预警信息不一致的，对个人可以处1000元至2000元的罚款，对责任单位可以处5000元至10000元的罚款；通过传播气象信息获得收益的，没收违法所得，对个人可以处2000元至5000元的罚款，对责任单位可处以30000元以上至50000元的罚款；（二）违反第十六条第二款、第十七条规定，未按照有关标准、规范、规程编制论证报告，或者进行气候可行性论证，未使用气象主管机构所属的气象台站直接提供或者经当地气象主管机构审查的气象资料的，责令限期改正，给予警告；逾期不改正的，处5000元至10000元的罚款；
按引导语核对前两项的归属
-/
def check_bc61d3ffe012_36 : Rule :=
  ⟨"违反本条例规定的，由市、县（市）气象主管机构按下列规定予以处罚；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任", .member, "违反第十四条第一款规定，擅自向社会发布灾害性天气预警预报或气象衍生灾害预报的，给予警告，与气象主管机构所属气象台（站）最新预报、预警信息不一致的，对个人可以处1000元至2000元的罚款，对责任单位可以处5000元至10000元的罚款；通过传播气象信息获得收益的，没收违法所得，对个人可以处2000元至5000元的罚款，对责任单位可处以30000元以上至50000元的罚款", "违反第十六条第二款、第十七条规定，未按照有关标准、规范、规程编制论证报告，或者进行气候可行性论证，未使用气象主管机构所属的气象台站直接提供或者经当地气象主管机构审查的气象资料的，责令限期改正，给予警告；逾期不改正的，处5000元至10000元的罚款"⟩
theorem rule_bc61d3ffe012_36 (e : Evidence) (i : Position) :
    review check_bc61d3ffe012_36 e i = .listed ↔
    e.applies check_bc61d3ffe012_36 i (words check_bc61d3ffe012_36 i) = .yes ∧
    e.fact check_bc61d3ffe012_36 i (words check_bc61d3ffe012_36 i) = .yes :=
  positive_iff check_bc61d3ffe012_36 e i
example : tests check_bc61d3ffe012_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第九条（节选）　其主要职责是：（一）贯彻实施爱国卫生相关法律、法规、规章和政策；（二）编制爱国卫生工作规划、计划，经本级人民政府批准后组织实施，推进爱国卫生工作网格化管理体系建设；
按引导语核对前两项义务
-/
def check_331f7a43daa4_9 : Rule :=
  ⟨"其主要职责是", .must, "贯彻实施爱国卫生相关法律、法规、规章和政策", "编制爱国卫生工作规划、计划，经本级人民政府批准后组织实施，推进爱国卫生工作网格化管理体系建设"⟩
theorem rule_331f7a43daa4_9 (e : Evidence) (i : Position) :
    review check_331f7a43daa4_9 e i = .fulfilled ↔
    e.applies check_331f7a43daa4_9 i (words check_331f7a43daa4_9 i) = .yes ∧
    e.fact check_331f7a43daa4_9 i (words check_331f7a43daa4_9 i) = .yes :=
  positive_iff check_331f7a43daa4_9 e i
example : tests check_331f7a43daa4_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第七十四条（节选）　公有住房售房单位须将收取和提取的物业专项维修资金交存至市、县（市）物业行政主管部门设立的专用账户，交存标准为：（一）购房人应当按房改成本价格2%的比例缴存物业专项维修资金；（二）售房单位应当按多层住宅售房款的20%、高层住宅售房款30%的比例，一次性从售房款中提取物业专项维修资金。
按引导语核对前两项的归属
-/
def check_eb7a7c354e0f_74 : Rule :=
  ⟨"公有住房售房单位须将收取和提取的物业专项维修资金交存至市、县（市）物业行政主管部门设立的专用账户，交存标准为", .member, "购房人应当按房改成本价格2%的比例缴存物业专项维修资金", "售房单位应当按多层住宅售房款的20%、高层住宅售房款30%的比例，一次性从售房款中提取物业专项维修资金"⟩
theorem rule_eb7a7c354e0f_74 (e : Evidence) (i : Position) :
    review check_eb7a7c354e0f_74 e i = .listed ↔
    e.applies check_eb7a7c354e0f_74 i (words check_eb7a7c354e0f_74 i) = .yes ∧
    e.fact check_eb7a7c354e0f_74 i (words check_eb7a7c354e0f_74 i) = .yes :=
  positive_iff check_eb7a7c354e0f_74 e i
example : tests check_eb7a7c354e0f_74 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第八十四条（节选）　市、县（市）区物业行政主管部门对下列投诉不予受理：（一）投诉要求不明确的；（二）投诉人与被投诉人已达成调解协议并已执行的；
按引导语核对前两项的归属
-/
def check_eb7a7c354e0f_84 : Rule :=
  ⟨"市、县（市）区物业行政主管部门对下列投诉不予受理", .member, "投诉要求不明确的", "投诉人与被投诉人已达成调解协议并已执行的"⟩
theorem rule_eb7a7c354e0f_84 (e : Evidence) (i : Position) :
    review check_eb7a7c354e0f_84 e i = .listed ↔
    e.applies check_eb7a7c354e0f_84 i (words check_eb7a7c354e0f_84 i) = .yes ∧
    e.fact check_eb7a7c354e0f_84 i (words check_eb7a7c354e0f_84 i) = .yes :=
  positive_iff check_eb7a7c354e0f_84 e i
example : tests check_eb7a7c354e0f_84 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e713971d3
原文节选
第十七条（节选）　科协的经费来源是：(一)财政拨款；(二)团体会员缴纳的会费；
按引导语核对前两项的归属
-/
def check_5f03ad9ae78d_17 : Rule :=
  ⟨"科协的经费来源是", .member, "财政拨款", "团体会员缴纳的会费"⟩
theorem rule_5f03ad9ae78d_17 (e : Evidence) (i : Position) :
    review check_5f03ad9ae78d_17 e i = .listed ↔
    e.applies check_5f03ad9ae78d_17 i (words check_5f03ad9ae78d_17 i) = .yes ∧
    e.fact check_5f03ad9ae78d_17 i (words check_5f03ad9ae78d_17 i) = .yes :=
  positive_iff check_5f03ad9ae78d_17 e i
example : tests check_5f03ad9ae78d_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
