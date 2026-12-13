import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文节选
第四条（节选）　中小学校、幼儿园的规划和建设，应当纳入本市国民经济和社会发展规划、土地利用总体规划、城市总体规划，
正向行为及其限定核对
-/
def check_913ff38b5243_4 : Rule :=
  ⟨"中小学校、幼儿园的规划和建设，", .duty, none, "纳入", "本市国民经济和社会发展规划、土地利用总体规划、城市总体规划"⟩
theorem rule_913ff38b5243_4 (e : Evidence) :
    review check_913ff38b5243_4 e = .fulfilled ∨ review check_913ff38b5243_4 e = .exercised ∨
      review check_913ff38b5243_4 e = .prohibited ↔ occurred check_913ff38b5243_4 e :=
  event_iff check_913ff38b5243_4 e
example : tests check_913ff38b5243_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第十四条（节选）　国家机关、企业事业单位和其他组织应当组织本单位人员进行工前或者工间操等体育锻炼，
正向行为及其限定核对
-/
def check_4e84499d2e10_14 : Rule :=
  ⟨"国家机关、企业事业单位和其他组织", .duty, none, "组织", "本单位人员进行工前或者工间操等体育锻炼"⟩
theorem rule_4e84499d2e10_14 (e : Evidence) :
    review check_4e84499d2e10_14 e = .fulfilled ∨ review check_4e84499d2e10_14 e = .exercised ∨
      review check_4e84499d2e10_14 e = .prohibited ↔ occurred check_4e84499d2e10_14 e :=
  event_iff check_4e84499d2e10_14 e
example : tests check_4e84499d2e10_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第三十六条（节选）　市、县（市）区人民政府及体育主管部门组织的体育比赛、体育表演等健身活动，可以采取自行承办或者向社会购买服务的方式承办。
可选行为及其限定核对
-/
def check_4e84499d2e10_36 : Rule :=
  ⟨"市、县（市）区人民政府及体育主管部门组织的体育比赛、体育表演等健身活动，", .option, none, "采取", "自行承办或者向社会购买服务的方式承办"⟩
theorem rule_4e84499d2e10_36 (e : Evidence) :
    review check_4e84499d2e10_36 e = .fulfilled ∨ review check_4e84499d2e10_36 e = .exercised ∨
      review check_4e84499d2e10_36 e = .prohibited ↔ occurred check_4e84499d2e10_36 e :=
  event_iff check_4e84499d2e10_36 e
example : tests check_4e84499d2e10_36 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《银川市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825d79b6846
原文节选
第六条（节选）　宾馆、旅店、招待所、培训中心、度假村等提供住宿休息服务的经营场所，应当设置固定的无烟客房或者无烟楼层。
正向行为及其限定核对
-/
def check_ba9a56074b51_6 : Rule :=
  ⟨"宾馆、旅店、招待所、培训中心、度假村等提供住宿休息服务的经营场所，", .duty, none, "设置", "固定的无烟客房或者无烟楼层"⟩
theorem rule_ba9a56074b51_6 (e : Evidence) :
    review check_ba9a56074b51_6 e = .fulfilled ∨ review check_ba9a56074b51_6 e = .exercised ∨
      review check_ba9a56074b51_6 e = .prohibited ↔ occurred check_ba9a56074b51_6 e :=
  event_iff check_ba9a56074b51_6 e
example : tests check_ba9a56074b51_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第十八条（节选）　工业企业选址应当符合国土空间规划以及国民经济和社会发展规划、生态环境保护规划等相关规划要求，
正向行为及其限定核对
-/
def check_7ce56fcc2d7c_18 : Rule :=
  ⟨"工业企业选址", .duty, none, "符合", "国土空间规划以及国民经济和社会发展规划、生态环境保护规划等相关规划要求"⟩
theorem rule_7ce56fcc2d7c_18 (e : Evidence) :
    review check_7ce56fcc2d7c_18 e = .fulfilled ∨ review check_7ce56fcc2d7c_18 e = .exercised ∨
      review check_7ce56fcc2d7c_18 e = .prohibited ↔ occurred check_7ce56fcc2d7c_18 e :=
  event_iff check_7ce56fcc2d7c_18 e
example : tests check_7ce56fcc2d7c_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文节选
第九条（节选）　地下管线的走向、位置、埋深应当符合地下管线综合规划的要求，
正向行为及其限定核对
-/
def check_42b2fb308f78_9 : Rule :=
  ⟨"地下管线的走向、位置、埋深", .duty, none, "符合", "地下管线综合规划的要求"⟩
theorem rule_42b2fb308f78_9 (e : Evidence) :
    review check_42b2fb308f78_9 e = .fulfilled ∨ review check_42b2fb308f78_9 e = .exercised ∨
      review check_42b2fb308f78_9 e = .prohibited ↔ occurred check_42b2fb308f78_9 e :=
  event_iff check_42b2fb308f78_9 e
example : tests check_42b2fb308f78_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第四十三条（节选）　新建游泳池（馆）和洗车企业（行）应当建设使用循环用水设施。
正向行为及其限定核对
-/
def check_148f56f02fb0_43 : Rule :=
  ⟨"新建游泳池（馆）和洗车企业（行）", .duty, none, "建设", "使用循环用水设施"⟩
theorem rule_148f56f02fb0_43 (e : Evidence) :
    review check_148f56f02fb0_43 e = .fulfilled ∨ review check_148f56f02fb0_43 e = .exercised ∨
      review check_148f56f02fb0_43 e = .prohibited ↔ occurred check_148f56f02fb0_43 e :=
  event_iff check_148f56f02fb0_43 e
example : tests check_148f56f02fb0_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文节选
第十四条（节选）　遇有抢险救灾、救死扶伤等特殊情况，应当服从统一调度和指挥。
正向行为及其限定核对
-/
def check_c8cff48f3701_14 : Rule :=
  ⟨"遇有抢险救灾、救死扶伤等特殊情况，", .duty, none, "服从", "统一调度和指挥"⟩
theorem rule_c8cff48f3701_14 (e : Evidence) :
    review check_c8cff48f3701_14 e = .fulfilled ∨ review check_c8cff48f3701_14 e = .exercised ∨
      review check_c8cff48f3701_14 e = .prohibited ↔ occurred check_c8cff48f3701_14 e :=
  event_iff check_c8cff48f3701_14 e
example : tests check_c8cff48f3701_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第十三条（节选）　临街建筑物上安装空调室外机、排气扇（管）、防盗窗（网）、遮阳篷、太阳能热水器等，应当保持外形整洁、美观，
正向行为及其限定核对
-/
def check_0375b653bad7_13 : Rule :=
  ⟨"临街建筑物上安装空调室外机、排气扇（管）、防盗窗（网）、遮阳篷、太阳能热水器等，", .duty, none, "保持", "外形整洁、美观"⟩
theorem rule_0375b653bad7_13 (e : Evidence) :
    review check_0375b653bad7_13 e = .fulfilled ∨ review check_0375b653bad7_13 e = .exercised ∨
      review check_0375b653bad7_13 e = .prohibited ↔ occurred check_0375b653bad7_13 e :=
  event_iff check_0375b653bad7_13 e
example : tests check_0375b653bad7_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第二十二条（节选）　进入市区行驶的各类交通运输工具，应当保持外型完好、整洁，
正向行为及其限定核对
-/
def check_0375b653bad7_22 : Rule :=
  ⟨"进入市区行驶的各类交通运输工具，", .duty, none, "保持", "外型完好、整洁"⟩
theorem rule_0375b653bad7_22 (e : Evidence) :
    review check_0375b653bad7_22 e = .fulfilled ∨ review check_0375b653bad7_22 e = .exercised ∨
      review check_0375b653bad7_22 e = .prohibited ↔ occurred check_0375b653bad7_22 e :=
  event_iff check_0375b653bad7_22 e
example : tests check_0375b653bad7_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第二十九条（节选）　房地产开发企业预售商品房不得进行虚假广告宣传，
禁止行为与对象同案核对
-/
def check_1b968d79ad37_29 : Rule :=
  ⟨"房地产开发企业预售商品房", .ban, none, "进行", "虚假广告宣传"⟩
theorem rule_1b968d79ad37_29 (e : Evidence) :
    review check_1b968d79ad37_29 e = .fulfilled ∨ review check_1b968d79ad37_29 e = .exercised ∨
      review check_1b968d79ad37_29 e = .prohibited ↔ occurred check_1b968d79ad37_29 e :=
  event_iff check_1b968d79ad37_29 e
example : tests check_1b968d79ad37_29 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第二十二条（节选）　排入城市污水管道的污水水质，应当达到国家污水排放标准。
正向行为及其限定核对
-/
def check_bf4c1a855f11_22 : Rule :=
  ⟨"排入城市污水管道的污水水质，", .duty, none, "达到", "国家污水排放标准"⟩
theorem rule_bf4c1a855f11_22 (e : Evidence) :
    review check_bf4c1a855f11_22 e = .fulfilled ∨ review check_bf4c1a855f11_22 e = .exercised ∨
      review check_bf4c1a855f11_22 e = .prohibited ↔ occurred check_bf4c1a855f11_22 e :=
  event_iff check_bf4c1a855f11_22 e
example : tests check_bf4c1a855f11_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文节选
第二十一条（节选）　建筑垃圾运输车辆进入消纳场，应当服从消纳场管理人员的指挥，
正向行为及其限定核对
-/
def check_254ddd4837d0_21 : Rule :=
  ⟨"建筑垃圾运输车辆进入消纳场，", .duty, none, "服从", "消纳场管理人员的指挥"⟩
theorem rule_254ddd4837d0_21 (e : Evidence) :
    review check_254ddd4837d0_21 e = .fulfilled ∨ review check_254ddd4837d0_21 e = .exercised ∨
      review check_254ddd4837d0_21 e = .prohibited ↔ occurred check_254ddd4837d0_21 e :=
  event_iff check_254ddd4837d0_21 e
example : tests check_254ddd4837d0_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第二十六条（节选）　对实行集中供热的建筑进行节能改造，应当安装供热系统调控装置、室内温度调控装置和用热计量装置；
正向行为及其限定核对
-/
def check_7a9044e63150_26 : Rule :=
  ⟨"对实行集中供热的建筑进行节能改造，", .duty, none, "安装", "供热系统调控装置、室内温度调控装置和用热计量装置"⟩
theorem rule_7a9044e63150_26 (e : Evidence) :
    review check_7a9044e63150_26 e = .fulfilled ∨ review check_7a9044e63150_26 e = .exercised ∨
      review check_7a9044e63150_26 e = .prohibited ↔ occurred check_7a9044e63150_26 e :=
  event_iff check_7a9044e63150_26 e
example : tests check_7a9044e63150_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《银川市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5
原文节选
第二十一条（节选）　旅游景区（点）应当采用国际标准的公共信息图形符号，
正向行为及其限定核对
-/
def check_1f28022bcdd8_21 : Rule :=
  ⟨"旅游景区（点）", .duty, none, "采用", "国际标准的公共信息图形符号"⟩
theorem rule_1f28022bcdd8_21 (e : Evidence) :
    review check_1f28022bcdd8_21 e = .fulfilled ∨ review check_1f28022bcdd8_21 e = .exercised ∨
      review check_1f28022bcdd8_21 e = .prohibited ↔ occurred check_1f28022bcdd8_21 e :=
  event_iff check_1f28022bcdd8_21 e
example : tests check_1f28022bcdd8_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《银川市治理乱涂写乱刻画乱张贴办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152dc555dc
原文节选
第八条（节选）　沿街商铺经营者应当保持店铺外立面的整洁，
正向行为及其限定核对
-/
def check_c15825dd3461_8 : Rule :=
  ⟨"沿街商铺经营者", .duty, none, "保持", "店铺外立面的整洁"⟩
theorem rule_c15825dd3461_8 (e : Evidence) :
    review check_c15825dd3461_8 e = .fulfilled ∨ review check_c15825dd3461_8 e = .exercised ∨
      review check_c15825dd3461_8 e = .prohibited ↔ occurred check_c15825dd3461_8 e :=
  event_iff check_c15825dd3461_8 e
example : tests check_c15825dd3461_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第二十七条（节选）　燃气燃烧器具安装、维修企业应当具备相关资质，
正向行为及其限定核对
-/
def check_874ad26f884a_27 : Rule :=
  ⟨"燃气燃烧器具安装、维修企业", .duty, none, "具备", "相关资质"⟩
theorem rule_874ad26f884a_27 (e : Evidence) :
    review check_874ad26f884a_27 e = .fulfilled ∨ review check_874ad26f884a_27 e = .exercised ∨
      review check_874ad26f884a_27 e = .prohibited ↔ occurred check_874ad26f884a_27 e :=
  event_iff check_874ad26f884a_27 e
example : tests check_874ad26f884a_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《银川市牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820fa2d62a4
原文节选
第五条（节选）　牌匾标识的设置规划应当适应街区文化特点，
正向行为及其限定核对
-/
def check_246ce45bf2fa_5 : Rule :=
  ⟨"牌匾标识的设置规划", .duty, none, "适应", "街区文化特点"⟩
theorem rule_246ce45bf2fa_5 (e : Evidence) :
    review check_246ce45bf2fa_5 e = .fulfilled ∨ review check_246ce45bf2fa_5 e = .exercised ∨
      review check_246ce45bf2fa_5 e = .prohibited ↔ occurred check_246ce45bf2fa_5 e :=
  event_iff check_246ce45bf2fa_5 e
example : tests check_246ce45bf2fa_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《银川市牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820fa2d62a4
原文节选
第十一条（节选）　牌匾标识的设置单位应当加强对牌匾标识的日常维护管理，
正向行为及其限定核对
-/
def check_246ce45bf2fa_11 : Rule :=
  ⟨"牌匾标识的设置单位", .duty, none, "加强", "对牌匾标识的日常维护管理"⟩
theorem rule_246ce45bf2fa_11 (e : Evidence) :
    review check_246ce45bf2fa_11 e = .fulfilled ∨ review check_246ce45bf2fa_11 e = .exercised ∨
      review check_246ce45bf2fa_11 e = .prohibited ↔ occurred check_246ce45bf2fa_11 e :=
  event_iff check_246ce45bf2fa_11 e
example : tests check_246ce45bf2fa_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文节选
第六条（节选）　电梯行业协会应当加强行业自律，
正向行为及其限定核对
-/
def check_5d1210f9f77a_6 : Rule :=
  ⟨"电梯行业协会", .duty, none, "加强", "行业自律"⟩
theorem rule_5d1210f9f77a_6 (e : Evidence) :
    review check_5d1210f9f77a_6 e = .fulfilled ∨ review check_5d1210f9f77a_6 e = .exercised ∨
      review check_5d1210f9f77a_6 e = .prohibited ↔ occurred check_5d1210f9f77a_6 e :=
  event_iff check_5d1210f9f77a_6 e
example : tests check_5d1210f9f77a_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《银川市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128131272539d
原文节选
第六条（节选）　对荣誉市民的事迹应当予以宣传报道。
正向行为及其限定核对
-/
def check_a1a482f196f5_6 : Rule :=
  ⟨"对荣誉市民的事迹", .duty, none, "予以", "宣传报道"⟩
theorem rule_a1a482f196f5_6 (e : Evidence) :
    review check_a1a482f196f5_6 e = .fulfilled ∨ review check_a1a482f196f5_6 e = .exercised ∨
      review check_a1a482f196f5_6 e = .prohibited ↔ occurred check_a1a482f196f5_6 e :=
  event_iff check_a1a482f196f5_6 e
example : tests check_a1a482f196f5_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《银川市贺兰山岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
原文节选
第十二条（节选）　经批准在贺兰山岩画保护范围内进行的道路、供电、供水、防洪、通讯等公共建设工程项目，施工过程中，施工单位不得危及贺兰山岩画及其他文物的安全，
禁止行为与对象同案核对
-/
def check_00cc04e32c86_12 : Rule :=
  ⟨"经批准在贺兰山岩画保护范围内进行的道路、供电、供水、防洪、通讯等公共建设工程项目，施工过程中，施工单位", .ban, none, "危及", "贺兰山岩画及其他文物的安全"⟩
theorem rule_00cc04e32c86_12 (e : Evidence) :
    review check_00cc04e32c86_12 e = .fulfilled ∨ review check_00cc04e32c86_12 e = .exercised ∨
      review check_00cc04e32c86_12 e = .prohibited ↔ occurred check_00cc04e32c86_12 e :=
  event_iff check_00cc04e32c86_12 e
example : tests check_00cc04e32c86_12 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《银川市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820586761ed
原文节选
第十条（节选）　新闻媒体应当宣传健康文明的家庭风尚，
正向行为及其限定核对
-/
def check_ca49136fdf95_10 : Rule :=
  ⟨"新闻媒体", .duty, none, "宣传", "健康文明的家庭风尚"⟩
theorem rule_ca49136fdf95_10 (e : Evidence) :
    review check_ca49136fdf95_10 e = .fulfilled ∨ review check_ca49136fdf95_10 e = .exercised ∨
      review check_ca49136fdf95_10 e = .prohibited ↔ occurred check_ca49136fdf95_10 e :=
  event_iff check_ca49136fdf95_10 e
example : tests check_ca49136fdf95_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文节选
第九条（节选）　从事餐厨垃圾经营性收集、运输、处置的企业，应当取得城市生活垃圾经营性收集、运输、处置服务许可证。
正向行为及其限定核对
-/
def check_9ae426393193_9 : Rule :=
  ⟨"从事餐厨垃圾经营性收集、运输、处置的企业，", .duty, none, "取得", "城市生活垃圾经营性收集、运输、处置服务许可证"⟩
theorem rule_9ae426393193_9 (e : Evidence) :
    review check_9ae426393193_9 e = .fulfilled ∨ review check_9ae426393193_9 e = .exercised ∨
      review check_9ae426393193_9 e = .prohibited ↔ occurred check_9ae426393193_9 e :=
  event_iff check_9ae426393193_9 e
example : tests check_9ae426393193_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
