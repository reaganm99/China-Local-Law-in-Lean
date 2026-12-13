import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第四条（节选）　立法应当严格遵循立法法规定的各项基本原则，
正向行为及其限定核对
-/
def check_1da5582e4105_4 : Rule :=
  ⟨"立法", .duty, (some "严格"), "遵循", "立法法规定的各项基本原则"⟩
theorem rule_1da5582e4105_4 (e : Evidence) :
    review check_1da5582e4105_4 e = .fulfilled ∨ review check_1da5582e4105_4 e = .exercised ∨
      review check_1da5582e4105_4 e = .prohibited ↔ occurred check_1da5582e4105_4 e :=
  event_iff check_1da5582e4105_4 e
example : tests check_1da5582e4105_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第二十三条（节选）　各项建设用地和建设工程，应当符合城乡规划和规划管理的技术规定，
正向行为及其限定核对
-/
def check_480b70ef33e5_23 : Rule :=
  ⟨"各项建设用地和建设工程，", .duty, none, "符合", "城乡规划和规划管理的技术规定"⟩
theorem rule_480b70ef33e5_23 (e : Evidence) :
    review check_480b70ef33e5_23 e = .fulfilled ∨ review check_480b70ef33e5_23 e = .exercised ∨
      review check_480b70ef33e5_23 e = .prohibited ↔ occurred check_480b70ef33e5_23 e :=
  event_iff check_480b70ef33e5_23 e
example : tests check_480b70ef33e5_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第五十条（节选）　中山路、思明北路、思明南路镇海路口以北路段、集美学村以及由规划确定的保护范围内的建设，应当保持原历史风貌。
正向行为及其限定核对
-/
def check_480b70ef33e5_50 : Rule :=
  ⟨"中山路、思明北路、思明南路镇海路口以北路段、集美学村以及由规划确定的保护范围内的建设，", .duty, none, "保持", "原历史风貌"⟩
theorem rule_480b70ef33e5_50 (e : Evidence) :
    review check_480b70ef33e5_50 e = .fulfilled ∨ review check_480b70ef33e5_50 e = .exercised ∨
      review check_480b70ef33e5_50 e = .prohibited ↔ occurred check_480b70ef33e5_50 e :=
  event_iff check_480b70ef33e5_50 e
example : tests check_480b70ef33e5_50 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第二十一条（节选）　市政工程设施养护、维修的专用车辆应当使用统一标志；
正向行为及其限定核对
-/
def check_18b1a9e58074_21 : Rule :=
  ⟨"市政工程设施养护、维修的专用车辆", .duty, none, "使用", "统一标志"⟩
theorem rule_18b1a9e58074_21 (e : Evidence) :
    review check_18b1a9e58074_21 e = .fulfilled ∨ review check_18b1a9e58074_21 e = .exercised ∨
      review check_18b1a9e58074_21 e = .prohibited ↔ occurred check_18b1a9e58074_21 e :=
  event_iff check_18b1a9e58074_21 e
example : tests check_18b1a9e58074_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《厦门市无居民海岛保护与利用管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfec4acf6338
原文节选
第五条（节选）　无居民海岛不得作为公民户籍登记的地址和企业登记注册的地址。
禁止行为与对象同案核对
-/
def check_43da844c8fe7_5 : Rule :=
  ⟨"无居民海岛", .ban, none, "作为", "公民户籍登记的地址和企业登记注册的地址"⟩
theorem rule_43da844c8fe7_5 (e : Evidence) :
    review check_43da844c8fe7_5 e = .fulfilled ∨ review check_43da844c8fe7_5 e = .exercised ∨
      review check_43da844c8fe7_5 e = .prohibited ↔ occurred check_43da844c8fe7_5 e :=
  event_iff check_43da844c8fe7_5 e
example : tests check_43da844c8fe7_5 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《厦门市无居民海岛保护与利用管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfec4acf6338
原文节选
第十条（节选）　利用无居民海岛及周围海域的资源，应当进行科学论证，
正向行为及其限定核对
-/
def check_43da844c8fe7_10 : Rule :=
  ⟨"利用无居民海岛及周围海域的资源，", .duty, none, "进行", "科学论证"⟩
theorem rule_43da844c8fe7_10 (e : Evidence) :
    review check_43da844c8fe7_10 e = .fulfilled ∨ review check_43da844c8fe7_10 e = .exercised ∨
      review check_43da844c8fe7_10 e = .prohibited ↔ occurred check_43da844c8fe7_10 e :=
  event_iff check_43da844c8fe7_10 e
example : tests check_43da844c8fe7_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第十二条（节选）　拖带船队在航行时，应当具有足以保证安全的避让和控制能力，
正向行为及其限定核对
-/
def check_476dde04e2fc_12 : Rule :=
  ⟨"拖带船队在航行时，", .duty, none, "具有", "足以保证安全的避让和控制能力"⟩
theorem rule_476dde04e2fc_12 (e : Evidence) :
    review check_476dde04e2fc_12 e = .fulfilled ∨ review check_476dde04e2fc_12 e = .exercised ∨
      review check_476dde04e2fc_12 e = .prohibited ↔ occurred check_476dde04e2fc_12 e :=
  event_iff check_476dde04e2fc_12 e
example : tests check_476dde04e2fc_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第十三条（节选）　候补委员可以列席业主委员会会议，
可选行为及其限定核对
-/
def check_19c266686d9d_13 : Rule :=
  ⟨"候补委员", .option, none, "列席", "业主委员会会议"⟩
theorem rule_19c266686d9d_13 (e : Evidence) :
    review check_19c266686d9d_13 e = .fulfilled ∨ review check_19c266686d9d_13 e = .exercised ∨
      review check_19c266686d9d_13 e = .prohibited ↔ occurred check_19c266686d9d_13 e :=
  event_iff check_19c266686d9d_13 e
example : tests check_19c266686d9d_13 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第九条（节选）　社会保障性住房建设用地应当纳入本市年度土地供应计划，
正向行为及其限定核对
-/
def check_8714938a5e45_9 : Rule :=
  ⟨"社会保障性住房建设用地", .duty, none, "纳入", "本市年度土地供应计划"⟩
theorem rule_8714938a5e45_9 (e : Evidence) :
    review check_8714938a5e45_9 e = .fulfilled ∨ review check_8714938a5e45_9 e = .exercised ∨
      review check_8714938a5e45_9 e = .prohibited ↔ occurred check_8714938a5e45_9 e :=
  event_iff check_8714938a5e45_9 e
example : tests check_8714938a5e45_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第三十五条（节选）　社会保障性住房住户不得改变房屋用途，
禁止行为与对象同案核对
-/
def check_8714938a5e45_35 : Rule :=
  ⟨"社会保障性住房住户", .ban, none, "改变", "房屋用途"⟩
theorem rule_8714938a5e45_35 (e : Evidence) :
    review check_8714938a5e45_35 e = .fulfilled ∨ review check_8714938a5e45_35 e = .exercised ∨
      review check_8714938a5e45_35 e = .prohibited ↔ occurred check_8714938a5e45_35 e :=
  event_iff check_8714938a5e45_35 e
example : tests check_8714938a5e45_35 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第二十五条（节选）　公共机构车辆应当使用低能耗、低污染、小排量、清洁能源车辆。
正向行为及其限定核对
-/
def check_ea9fad361c4a_25 : Rule :=
  ⟨"公共机构车辆", .duty, none, "使用", "低能耗、低污染、小排量、清洁能源车辆"⟩
theorem rule_ea9fad361c4a_25 (e : Evidence) :
    review check_ea9fad361c4a_25 e = .fulfilled ∨ review check_ea9fad361c4a_25 e = .exercised ∨
      review check_ea9fad361c4a_25 e = .prohibited ↔ occurred check_ea9fad361c4a_25 e :=
  event_iff check_ea9fad361c4a_25 e
example : tests check_ea9fad361c4a_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第三十条（节选）　单位和个人使用煤、电、天然气、液化石油气、煤气等能源，应当安装合格的能源计量器具，
正向行为及其限定核对
-/
def check_ea9fad361c4a_30 : Rule :=
  ⟨"单位和个人使用煤、电、天然气、液化石油气、煤气等能源，", .duty, none, "安装", "合格的能源计量器具"⟩
theorem rule_ea9fad361c4a_30 (e : Evidence) :
    review check_ea9fad361c4a_30 e = .fulfilled ∨ review check_ea9fad361c4a_30 e = .exercised ∨
      review check_ea9fad361c4a_30 e = .prohibited ↔ occurred check_ea9fad361c4a_30 e :=
  event_iff check_ea9fad361c4a_30 e
example : tests check_ea9fad361c4a_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
