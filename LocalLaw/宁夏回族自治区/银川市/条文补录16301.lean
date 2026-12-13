import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《银川市人民代表大会常务委员会讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b79b3e8c3804
原文节选
第十七条（节选）　对违反本条例的有关机关和市人大常委会任命的人员，市人大常委会可以根据情况作出下列处理：（一）通报批评；（二）责成书面检查；
按引导语核对前两项的归属
-/
def check_65b9e3a65d68_17 : Rule :=
  ⟨"对违反本条例的有关机关和市人大常委会任命的人员，市人大常委会可以根据情况作出下列处理", .member, "通报批评", "责成书面检查"⟩
theorem rule_65b9e3a65d68_17 (e : Evidence) (i : Position) :
    review check_65b9e3a65d68_17 e i = .listed ↔
    e.applies check_65b9e3a65d68_17 i (words check_65b9e3a65d68_17 i) = .yes ∧
    e.fact check_65b9e3a65d68_17 i (words check_65b9e3a65d68_17 i) = .yes :=
  positive_iff check_65b9e3a65d68_17 e i
example : tests check_65b9e3a65d68_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《银川市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825d79b6846
原文节选
第五条（节选）　本条例第四条规定以外的下列场所，可以设置吸烟室或者划定吸烟区，吸烟室或者吸烟区以外的区域禁止吸烟：（一）飞机、火车、长途汽车等公共交通工具的等候室；（二）机关、团体、企业、事业单位内；
按引导语核对前两项的归属
-/
def check_ba9a56074b51_5 : Rule :=
  ⟨"本条例第四条规定以外的下列场所，可以设置吸烟室或者划定吸烟区，吸烟室或者吸烟区以外的区域禁止吸烟", .member, "飞机、火车、长途汽车等公共交通工具的等候室", "机关、团体、企业、事业单位内"⟩
theorem rule_ba9a56074b51_5 (e : Evidence) (i : Position) :
    review check_ba9a56074b51_5 e i = .listed ↔
    e.applies check_ba9a56074b51_5 i (words check_ba9a56074b51_5 i) = .yes ∧
    e.fact check_ba9a56074b51_5 i (words check_ba9a56074b51_5 i) = .yes :=
  positive_iff check_ba9a56074b51_5 e i
example : tests check_ba9a56074b51_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《银川市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7
原文节选
第十二条（节选）　禁止下列损坏古树名木的行为：（一）在树上刻划、钉钉、缠绕绳索、搭设电线(缆)、悬挂广告牌；（二）剥损树皮、折枝、攀树和擅自采摘果实(属个人的经果树木采摘果实除外)；
按引导语核对前两项禁止事项
-/
def check_43ae04c9d50b_12 : Rule :=
  ⟨"禁止下列损坏古树名木的行为", .ban, "在树上刻划、钉钉、缠绕绳索、搭设电线(缆)、悬挂广告牌", "剥损树皮、折枝、攀树和擅自采摘果实(属个人的经果树木采摘果实除外)"⟩
theorem rule_43ae04c9d50b_12 (e : Evidence) (i : Position) :
    review check_43ae04c9d50b_12 e i = .prohibited ↔
    e.applies check_43ae04c9d50b_12 i (words check_43ae04c9d50b_12 i) = .yes ∧
    e.fact check_43ae04c9d50b_12 i (words check_43ae04c9d50b_12 i) = .yes :=
  positive_iff check_43ae04c9d50b_12 e i
example : tests check_43ae04c9d50b_12 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文节选
第二十二条（节选）　禁止以下影响地下管线安全运行的行为：（一）压占地下管线进行建设;（二）损坏、占用或者擅自挪移、拆除地下管线;
按引导语核对前两项禁止事项
-/
def check_42b2fb308f78_22 : Rule :=
  ⟨"禁止以下影响地下管线安全运行的行为", .ban, "压占地下管线进行建设", "损坏、占用或者擅自挪移、拆除地下管线"⟩
theorem rule_42b2fb308f78_22 (e : Evidence) (i : Position) :
    review check_42b2fb308f78_22 e i = .prohibited ↔
    e.applies check_42b2fb308f78_22 i (words check_42b2fb308f78_22 i) = .yes ∧
    e.fact check_42b2fb308f78_22 i (words check_42b2fb308f78_22 i) = .yes :=
  positive_iff check_42b2fb308f78_22 e i
example : tests check_42b2fb308f78_22 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文节选
第十五条（节选）　出租汽车驾驶员遇有下列情况之一的可以拒载：（一）所到目的地禁止通行或者停车的；（二）酗酒者、精神病患者在无人监护下要求乘车的；
按引导语核对前两项的归属
-/
def check_c8cff48f3701_15 : Rule :=
  ⟨"出租汽车驾驶员遇有下列情况之一的可以拒载", .member, "所到目的地禁止通行或者停车的", "酗酒者、精神病患者在无人监护下要求乘车的"⟩
theorem rule_c8cff48f3701_15 (e : Evidence) (i : Position) :
    review check_c8cff48f3701_15 e i = .listed ↔
    e.applies check_c8cff48f3701_15 i (words check_c8cff48f3701_15 i) = .yes ∧
    e.fact check_c8cff48f3701_15 i (words check_c8cff48f3701_15 i) = .yes :=
  positive_iff check_c8cff48f3701_15 e i
example : tests check_c8cff48f3701_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文节选
第二十一条（节选）　禁止在下列区域、位置设置户外商业广告设施：（一）有纪念性、代表性的近代建筑以及标志性建筑，学校、历史建筑的建筑控制地带；（二）建（构）筑物屋顶、城市桥梁和立交桥；
按引导语核对前两项禁止事项
-/
def check_eb1a1ed4a351_21 : Rule :=
  ⟨"禁止在下列区域、位置设置户外商业广告设施", .ban, "有纪念性、代表性的近代建筑以及标志性建筑，学校、历史建筑的建筑控制地带", "建（构）筑物屋顶、城市桥梁和立交桥"⟩
theorem rule_eb1a1ed4a351_21 (e : Evidence) (i : Position) :
    review check_eb1a1ed4a351_21 e i = .prohibited ↔
    e.applies check_eb1a1ed4a351_21 i (words check_eb1a1ed4a351_21 i) = .yes ∧
    e.fact check_eb1a1ed4a351_21 i (words check_eb1a1ed4a351_21 i) = .yes :=
  positive_iff check_eb1a1ed4a351_21 e i
example : tests check_eb1a1ed4a351_21 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第七条（节选）　倡导下列文明行为：（一）维护民族团结、相互尊重；（二）遵守市民文明公约、村规民约、业主公约、学生守则、行业规范以及其他行为准则；
按引导语核对前两项的归属
-/
def check_c8cd96b0ebe2_7 : Rule :=
  ⟨"倡导下列文明行为", .member, "维护民族团结、相互尊重", "遵守市民文明公约、村规民约、业主公约、学生守则、行业规范以及其他行为准则"⟩
theorem rule_c8cd96b0ebe2_7 (e : Evidence) (i : Position) :
    review check_c8cd96b0ebe2_7 e i = .listed ↔
    e.applies check_c8cd96b0ebe2_7 i (words check_c8cd96b0ebe2_7 i) = .yes ∧
    e.fact check_c8cd96b0ebe2_7 i (words check_c8cd96b0ebe2_7 i) = .yes :=
  positive_iff check_c8cd96b0ebe2_7 e i
example : tests check_c8cd96b0ebe2_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第八条（节选）　公民应当爱护公共环境卫生，自觉遵守下列规定：（一）不随地吐痰、便溺，不乱扔果皮、纸屑、烟头、塑料制品、一次性餐（饮）具等废弃物；（二）不在建筑物、构筑物的外墙、楼道和树木、电线杆及其他户外设施上涂写、刻画及张贴宣传物品；
按引导语核对前两项义务
-/
def check_c8cd96b0ebe2_8 : Rule :=
  ⟨"公民应当爱护公共环境卫生，自觉遵守下列规定", .must, "不随地吐痰、便溺，不乱扔果皮、纸屑、烟头、塑料制品、一次性餐（饮）具等废弃物", "不在建筑物、构筑物的外墙、楼道和树木、电线杆及其他户外设施上涂写、刻画及张贴宣传物品"⟩
theorem rule_c8cd96b0ebe2_8 (e : Evidence) (i : Position) :
    review check_c8cd96b0ebe2_8 e i = .fulfilled ↔
    e.applies check_c8cd96b0ebe2_8 i (words check_c8cd96b0ebe2_8 i) = .yes ∧
    e.fact check_c8cd96b0ebe2_8 i (words check_c8cd96b0ebe2_8 i) = .yes :=
  positive_iff check_c8cd96b0ebe2_8 e i
example : tests check_c8cd96b0ebe2_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第九条（节选）　公民应当维护公共秩序，自觉遵守下列规定：（一）开展广场舞、露天表演等健身娱乐活动，应当合理选择场地、时间，控制音量，避免干扰他人正常生活；（二）不从建筑物内向外抛掷物品；
按引导语核对前两项义务
-/
def check_c8cd96b0ebe2_9 : Rule :=
  ⟨"公民应当维护公共秩序，自觉遵守下列规定", .must, "开展广场舞、露天表演等健身娱乐活动，应当合理选择场地、时间，控制音量，避免干扰他人正常生活", "不从建筑物内向外抛掷物品"⟩
theorem rule_c8cd96b0ebe2_9 (e : Evidence) (i : Position) :
    review check_c8cd96b0ebe2_9 e i = .fulfilled ↔
    e.applies check_c8cd96b0ebe2_9 i (words check_c8cd96b0ebe2_9 i) = .yes ∧
    e.fact check_c8cd96b0ebe2_9 i (words check_c8cd96b0ebe2_9 i) = .yes :=
  positive_iff check_c8cd96b0ebe2_9 e i
example : tests check_c8cd96b0ebe2_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《银川市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037cb1c2a474b
原文节选
第二十条（节选）　生态环境、公安、市场监管等主管部门及其工作人员有下列行为之一的，由其上级机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对不符合规定排放标准的机动车办理注册登记、转移登记、或者不依法对机动车予以注销登记的；（二）对生产、销售不符合规定标准车用燃料、清净剂及其他添加剂的行为不依法查处的；
按引导语核对前两项的归属
-/
def check_ea280a278b33_20 : Rule :=
  ⟨"生态环境、公安、市场监管等主管部门及其工作人员有下列行为之一的，由其上级机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "对不符合规定排放标准的机动车办理注册登记、转移登记、或者不依法对机动车予以注销登记的", "对生产、销售不符合规定标准车用燃料、清净剂及其他添加剂的行为不依法查处的"⟩
theorem rule_ea280a278b33_20 (e : Evidence) (i : Position) :
    review check_ea280a278b33_20 e i = .listed ↔
    e.applies check_ea280a278b33_20 i (words check_ea280a278b33_20 i) = .yes ∧
    e.fact check_ea280a278b33_20 i (words check_ea280a278b33_20 i) = .yes :=
  positive_iff check_ea280a278b33_20 e i
example : tests check_ea280a278b33_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第三十五条（节选）　下列情形不需要申请领取取水许可证：（一）农村集体经济组织及其成员使用本集体经济组织的水塘、水库中的水的；（二）家庭生活和零星散养、圈养畜禽饮用等少量取水的；
按引导语核对前两项的归属
-/
def check_7a952116babf_35 : Rule :=
  ⟨"下列情形不需要申请领取取水许可证", .member, "农村集体经济组织及其成员使用本集体经济组织的水塘、水库中的水的", "家庭生活和零星散养、圈养畜禽饮用等少量取水的"⟩
theorem rule_7a952116babf_35 (e : Evidence) (i : Position) :
    review check_7a952116babf_35 e i = .listed ↔
    e.applies check_7a952116babf_35 i (words check_7a952116babf_35 i) = .yes ∧
    e.fact check_7a952116babf_35 i (words check_7a952116babf_35 i) = .yes :=
  positive_iff check_7a952116babf_35 e i
example : tests check_7a952116babf_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第三十七条（节选）　除下列情形外，在地下水禁止开采区内禁止取用地下水：（一）为保障地下工程施工安全和生产安全必须进行临时应急取（排）水；（二）为消除对公共安全或者公共利益的危害临时应急取水；
按引导语核对前两项的归属
-/
def check_7a952116babf_37 : Rule :=
  ⟨"除下列情形外，在地下水禁止开采区内禁止取用地下水", .member, "为保障地下工程施工安全和生产安全必须进行临时应急取（排）水", "为消除对公共安全或者公共利益的危害临时应急取水"⟩
theorem rule_7a952116babf_37 (e : Evidence) (i : Position) :
    review check_7a952116babf_37 e i = .listed ↔
    e.applies check_7a952116babf_37 i (words check_7a952116babf_37 i) = .yes ∧
    e.fact check_7a952116babf_37 i (words check_7a952116babf_37 i) = .yes :=
  positive_iff check_7a952116babf_37 e i
example : tests check_7a952116babf_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第十六条（节选）　行政执法主体在行政执法过程中应当做好下列工作：(一)按照法定程序和权限执法，并制作规范的法律文书；(二)严格查处各种违法案件，保证违法行为及时得到追究；
按引导语核对前两项义务
-/
def check_2ce60144cea6_16 : Rule :=
  ⟨"行政执法主体在行政执法过程中应当做好下列工作", .must, "按照法定程序和权限执法，并制作规范的法律文书", "严格查处各种违法案件，保证违法行为及时得到追究"⟩
theorem rule_2ce60144cea6_16 (e : Evidence) (i : Position) :
    review check_2ce60144cea6_16 e i = .fulfilled ↔
    e.applies check_2ce60144cea6_16 i (words check_2ce60144cea6_16 i) = .yes ∧
    e.fact check_2ce60144cea6_16 i (words check_2ce60144cea6_16 i) = .yes :=
  positive_iff check_2ce60144cea6_16 e i
example : tests check_2ce60144cea6_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《银川市贺兰山岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
原文节选
第九条（节选）　贺兰山岩画是不可再生的文化遗存，禁止任何单位和个人有下列行为：（一）盗窃、哄抢、私分或者非法侵占贺兰山岩画；（二）买卖贺兰山岩画；
按引导语核对前两项禁止事项
-/
def check_00cc04e32c86_9 : Rule :=
  ⟨"贺兰山岩画是不可再生的文化遗存，禁止任何单位和个人有下列行为", .ban, "盗窃、哄抢、私分或者非法侵占贺兰山岩画", "买卖贺兰山岩画"⟩
theorem rule_00cc04e32c86_9 (e : Evidence) (i : Position) :
    review check_00cc04e32c86_9 e i = .prohibited ↔
    e.applies check_00cc04e32c86_9 i (words check_00cc04e32c86_9 i) = .yes ∧
    e.fact check_00cc04e32c86_9 i (words check_00cc04e32c86_9 i) = .yes :=
  positive_iff check_00cc04e32c86_9 e i
example : tests check_00cc04e32c86_9 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《银川市青年志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
原文节选
第二十二条（节选）　青年志愿者协会的经费来源：(一)政府资助；(二)自然人、法人或者其他组织的捐赠；
按引导语核对前两项的归属
-/
def check_c05034812ede_22 : Rule :=
  ⟨"青年志愿者协会的经费来源", .member, "政府资助", "自然人、法人或者其他组织的捐赠"⟩
theorem rule_c05034812ede_22 (e : Evidence) (i : Position) :
    review check_c05034812ede_22 e i = .listed ↔
    e.applies check_c05034812ede_22 i (words check_c05034812ede_22 i) = .yes ∧
    e.fact check_c05034812ede_22 i (words check_c05034812ede_22 i) = .yes :=
  positive_iff check_c05034812ede_22 e i
example : tests check_c05034812ede_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《银川市青年志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
原文节选
第二十五条（节选）　市青年志愿者协会可以对成绩优秀的青年志愿者按照下列规定授予奖章：(一)志愿服务时间累计四百小时的授予铜奖奖章；(二)志愿服务时间累计六百小时的授予银奖奖章；
按引导语核对前两项的归属
-/
def check_c05034812ede_25 : Rule :=
  ⟨"市青年志愿者协会可以对成绩优秀的青年志愿者按照下列规定授予奖章", .member, "志愿服务时间累计四百小时的授予铜奖奖章", "志愿服务时间累计六百小时的授予银奖奖章"⟩
theorem rule_c05034812ede_25 (e : Evidence) (i : Position) :
    review check_c05034812ede_25 e i = .listed ↔
    e.applies check_c05034812ede_25 i (words check_c05034812ede_25 i) = .yes ∧
    e.fact check_c05034812ede_25 i (words check_c05034812ede_25 i) = .yes :=
  positive_iff check_c05034812ede_25 e i
example : tests check_c05034812ede_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文节选
第三十一条（节选）　从事餐厨垃圾经营性收集、运输服务的企业违反本条例第十七条规定的，由县（市、区）餐厨垃圾主管部门按照以下规定予以处罚：（一）违反第一项规定的，责令改正，处二百元罚款；（二）违反第二项规定的，责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担；
按引导语核对前两项的归属
-/
def check_9ae426393193_31 : Rule :=
  ⟨"从事餐厨垃圾经营性收集、运输服务的企业违反本条例第十七条规定的，由县（市、区）餐厨垃圾主管部门按照以下规定予以处罚", .member, "违反第一项规定的，责令改正，处二百元罚款", "违反第二项规定的，责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担"⟩
theorem rule_9ae426393193_31 (e : Evidence) (i : Position) :
    review check_9ae426393193_31 e i = .listed ↔
    e.applies check_9ae426393193_31 i (words check_9ae426393193_31 i) = .yes ∧
    e.fact check_9ae426393193_31 i (words check_9ae426393193_31 i) = .yes :=
  positive_iff check_9ae426393193_31 e i
example : tests check_9ae426393193_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
