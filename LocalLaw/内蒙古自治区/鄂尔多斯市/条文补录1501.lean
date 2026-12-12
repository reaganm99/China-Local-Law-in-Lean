import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第七条（节选）　鼓励和支持机关、团体、企业事业单位以及其他组织开展多种形式的不可移动文物保护知识宣传活动。
鼓励与支持事项
-/
def check_d45f46b5e009_7 : Rule := ⟨.both, "", none, "机关、团体、企业事业单位以及其他组织开展多种形式的不可移动文物保护知识宣传活动"⟩
theorem rule_d45f46b5e009_7 (e : Evidence) (c : Claim) :
    review check_d45f46b5e009_7 e c = .matchesText ↔ applies check_d45f46b5e009_7 e c :=
  matches_iff check_d45f46b5e009_7 e c
example : tests check_d45f46b5e009_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文节选
第十六条（节选）　鼓励组织或者个人依法利用待建土地、空闲厂区、边角空地等闲置场所设置临时停车场。
鼓励事项
-/
def check_445459cded0a_16 : Rule := ⟨.encourage, "", none, "组织或者个人依法利用待建土地、空闲厂区、边角空地等闲置场所设置临时停车场"⟩
theorem rule_445459cded0a_16 (e : Evidence) (c : Claim) :
    review check_445459cded0a_16 e c = .matchesText ↔ applies check_445459cded0a_16 e c :=
  matches_iff check_445459cded0a_16 e c
example : tests check_445459cded0a_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文节选
第三十一条（节选）　鼓励商业设施、写字楼、旅游景区、体育场馆等停车场在空闲时段向社会开放。
鼓励事项
-/
def check_445459cded0a_31 : Rule := ⟨.encourage, "", none, "商业设施、写字楼、旅游景区、体育场馆等停车场在空闲时段向社会开放"⟩
theorem rule_445459cded0a_31 (e : Evidence) (c : Claim) :
    review check_445459cded0a_31 e c = .matchesText ↔ applies check_445459cded0a_31 e c :=
  matches_iff check_445459cded0a_31 e c
example : tests check_445459cded0a_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第十一条（节选）　支持高龄、失能或者部分失能、残疾等老年人家庭开展适应老年人生活特点和安全需要的家庭住宅无障碍改造。
支持事项
-/
def check_9f28d338bd12_11 : Rule := ⟨.support, "", none, "高龄、失能或者部分失能、残疾等老年人家庭开展适应老年人生活特点和安全需要的家庭住宅无障碍改造"⟩
theorem rule_9f28d338bd12_11 (e : Evidence) (c : Claim) :
    review check_9f28d338bd12_11 e c = .matchesText ↔ applies check_9f28d338bd12_11 e c :=
  matches_iff check_9f28d338bd12_11 e c
example : tests check_9f28d338bd12_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第十九条（节选）　鼓励个人利用自有房产等资源举办家庭化、小型化互助式的养老机构、老年餐桌和服务站等便民为老服务站点。
鼓励事项
-/
def check_9f28d338bd12_19 : Rule := ⟨.encourage, "", none, "个人利用自有房产等资源举办家庭化、小型化互助式的养老机构、老年餐桌和服务站等便民为老服务站点"⟩
theorem rule_9f28d338bd12_19 (e : Evidence) (c : Claim) :
    review check_9f28d338bd12_19 e c = .matchesText ↔ applies check_9f28d338bd12_19 e c :=
  matches_iff check_9f28d338bd12_19 e c
example : tests check_9f28d338bd12_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第二十四条（节选）　鼓励、支持社会组织、经济组织和个人创办养老机构。
鼓励与支持事项
-/
def check_9f28d338bd12_24 : Rule := ⟨.both, "", none, "社会组织、经济组织和个人创办养老机构"⟩
theorem rule_9f28d338bd12_24 (e : Evidence) (c : Claim) :
    review check_9f28d338bd12_24 e c = .matchesText ↔ applies check_9f28d338bd12_24 e c :=
  matches_iff check_9f28d338bd12_24 e c
example : tests check_9f28d338bd12_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第三十九条（节选）　鼓励、支持蒙中医医疗机构开展老年人养生、医疗、护理、康复服务。
鼓励与支持事项
-/
def check_9f28d338bd12_39 : Rule := ⟨.both, "", none, "蒙中医医疗机构开展老年人养生、医疗、护理、康复服务"⟩
theorem rule_9f28d338bd12_39 (e : Evidence) (c : Claim) :
    review check_9f28d338bd12_39 e c = .matchesText ↔ applies check_9f28d338bd12_39 e c :=
  matches_iff check_9f28d338bd12_39 e c
example : tests check_9f28d338bd12_39 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第四十九条（节选）　鼓励支持社会组织、企业和个人参加扶老助老志愿服务活动。
鼓励与支持事项
-/
def check_9f28d338bd12_49 : Rule := ⟨.both, "", none, "社会组织、企业和个人参加扶老助老志愿服务活动"⟩
theorem rule_9f28d338bd12_49 (e : Evidence) (c : Claim) :
    review check_9f28d338bd12_49 e c = .matchesText ↔ applies check_9f28d338bd12_49 e c :=
  matches_iff check_9f28d338bd12_49 e c
example : tests check_9f28d338bd12_49 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第三十三条（节选）　鼓励秸秆打捆或者青贮（黄贮）进入养殖场、养殖户。
鼓励事项
-/
def check_1a31f5ffe9b1_33 : Rule := ⟨.encourage, "", none, "秸秆打捆或者青贮（黄贮）进入养殖场、养殖户"⟩
theorem rule_1a31f5ffe9b1_33 (e : Evidence) (c : Claim) :
    review check_1a31f5ffe9b1_33 e c = .matchesText ↔ applies check_1a31f5ffe9b1_33 e c :=
  matches_iff check_1a31f5ffe9b1_33 e c
example : tests check_1a31f5ffe9b1_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第九条（节选）　鼓励和支持基层群众性自治组织、社会组织、志愿者开展城市园林绿化、全民义务植树宣传活动。
鼓励与支持事项
-/
def check_0e45be31b32d_9 : Rule := ⟨.both, "", none, "基层群众性自治组织、社会组织、志愿者开展城市园林绿化、全民义务植树宣传活动"⟩
theorem rule_0e45be31b32d_9 (e : Evidence) (c : Claim) :
    review check_0e45be31b32d_9 e c = .matchesText ↔ applies check_0e45be31b32d_9 e c :=
  matches_iff check_0e45be31b32d_9 e c
example : tests check_0e45be31b32d_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第二十五条（节选）　鼓励有条件的露天矿山采用全过程密闭式运输。
鼓励事项
-/
def check_b092dfed780c_25 : Rule := ⟨.encourage, "", some "有条件的", "露天矿山采用全过程密闭式运输"⟩
theorem rule_b092dfed780c_25 (e : Evidence) (c : Claim) :
    review check_b092dfed780c_25 e c = .matchesText ↔ applies check_b092dfed780c_25 e c :=
  matches_iff check_b092dfed780c_25 e c
example : tests check_b092dfed780c_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第四十三条（节选）　鼓励采用集装箱运输。
鼓励事项
-/
def check_b092dfed780c_43 : Rule := ⟨.encourage, "", none, "采用集装箱运输"⟩
theorem rule_b092dfed780c_43 (e : Evidence) (c : Claim) :
    review check_b092dfed780c_43 e c = .matchesText ↔ applies check_b092dfed780c_43 e c :=
  matches_iff check_b092dfed780c_43 e c
example : tests check_b092dfed780c_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第二十条（节选）　鼓励居民家庭配备灭火器、消防自救呼吸器、逃生绳、独立式火灾探测报警器等消防和逃生避难器材。
鼓励事项
-/
def check_15495d608bd7_20 : Rule := ⟨.encourage, "", none, "居民家庭配备灭火器、消防自救呼吸器、逃生绳、独立式火灾探测报警器等消防和逃生避难器材"⟩
theorem rule_15495d608bd7_20 (e : Evidence) (c : Claim) :
    review check_15495d608bd7_20 e c = .matchesText ↔ applies check_15495d608bd7_20 e c :=
  matches_iff check_15495d608bd7_20 e c
example : tests check_15495d608bd7_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第二十一条（节选）　鼓励有关单位和其他组织为开展慈善公益活动提供场所和其他便利条件。
鼓励事项
-/
def check_23258f84f155_21 : Rule := ⟨.encourage, "", none, "有关单位和其他组织为开展慈善公益活动提供场所和其他便利条件"⟩
theorem rule_23258f84f155_21 (e : Evidence) (c : Claim) :
    review check_23258f84f155_21 e c = .matchesText ↔ applies check_23258f84f155_21 e c :=
  matches_iff check_23258f84f155_21 e c
example : tests check_23258f84f155_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第二十二条（节选）　鼓励有关单位和其他组织为开展志愿服务活动提供场所和其他便利条件。
鼓励事项
-/
def check_23258f84f155_22 : Rule := ⟨.encourage, "", none, "有关单位和其他组织为开展志愿服务活动提供场所和其他便利条件"⟩
theorem rule_23258f84f155_22 (e : Evidence) (c : Claim) :
    review check_23258f84f155_22 e c = .matchesText ↔ applies check_23258f84f155_22 e c :=
  matches_iff check_23258f84f155_22 e c
example : tests check_23258f84f155_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第二十四条（节选）　鼓励具备救护技能的公民对需要急救的人员实施紧急现场救护。
鼓励事项
-/
def check_23258f84f155_24 : Rule := ⟨.encourage, "", none, "具备救护技能的公民对需要急救的人员实施紧急现场救护"⟩
theorem rule_23258f84f155_24 (e : Evidence) (c : Claim) :
    review check_23258f84f155_24 e c = .matchesText ↔ applies check_23258f84f155_24 e c :=
  matches_iff check_23258f84f155_24 e c
example : tests check_23258f84f155_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第二十四条（节选）　支持功能型无人车的产品和服务全域应用。
支持事项
-/
def check_f34818534d4b_24 : Rule := ⟨.support, "", none, "功能型无人车的产品和服务全域应用"⟩
theorem rule_f34818534d4b_24 (e : Evidence) (c : Claim) :
    review check_f34818534d4b_24 e c = .matchesText ↔ applies check_f34818534d4b_24 e c :=
  matches_iff check_f34818534d4b_24 e c
example : tests check_f34818534d4b_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第四十二条（节选）　鼓励智能网联汽车以及功能型无人车的应用主体、社会组织等联合设立社会风险基金。
鼓励事项
-/
def check_f34818534d4b_42 : Rule := ⟨.encourage, "", none, "智能网联汽车以及功能型无人车的应用主体、社会组织等联合设立社会风险基金"⟩
theorem rule_f34818534d4b_42 (e : Evidence) (c : Claim) :
    review check_f34818534d4b_42 e c = .matchesText ↔ applies check_f34818534d4b_42 e c :=
  matches_iff check_f34818534d4b_42 e c
example : tests check_f34818534d4b_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第十七条（节选）　鼓励和支持地方金融组织为民营经济组织提供融资服务。
鼓励与支持事项
-/
def check_031a5ec38e46_17 : Rule := ⟨.both, "", none, "地方金融组织为民营经济组织提供融资服务"⟩
theorem rule_031a5ec38e46_17 (e : Evidence) (c : Claim) :
    review check_031a5ec38e46_17 e c = .matchesText ↔ applies check_031a5ec38e46_17 e c :=
  matches_iff check_031a5ec38e46_17 e c
example : tests check_031a5ec38e46_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第四条（节选）　鼓励将生态环境保护的相关内容纳入村规民约、居民公约。
鼓励事项
-/
def check_acf0f3999ed2_4 : Rule := ⟨.encourage, "", none, "将生态环境保护的相关内容纳入村规民约、居民公约"⟩
theorem rule_acf0f3999ed2_4 (e : Evidence) (c : Claim) :
    review check_acf0f3999ed2_4 e c = .matchesText ↔ applies check_acf0f3999ed2_4 e c :=
  matches_iff check_acf0f3999ed2_4 e c
example : tests check_acf0f3999ed2_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第六条（节选）　鼓励电梯生产、使用、维护保养等单位和检验检测机构投保电梯安全责任保险。
鼓励事项
-/
def check_7071c553e9c2_6 : Rule := ⟨.encourage, "", none, "电梯生产、使用、维护保养等单位和检验检测机构投保电梯安全责任保险"⟩
theorem rule_7071c553e9c2_6 (e : Evidence) (c : Claim) :
    review check_7071c553e9c2_6 e c = .matchesText ↔ applies check_7071c553e9c2_6 e c :=
  matches_iff check_7071c553e9c2_6 e c
example : tests check_7071c553e9c2_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第十八条（节选）　鼓励电梯使用管理单位为电梯配置双回路供电系统、备用电源或者自动救援操作装置等停电应急设施设备。
鼓励事项
-/
def check_7071c553e9c2_18 : Rule := ⟨.encourage, "", none, "电梯使用管理单位为电梯配置双回路供电系统、备用电源或者自动救援操作装置等停电应急设施设备"⟩
theorem rule_7071c553e9c2_18 (e : Evidence) (c : Claim) :
    review check_7071c553e9c2_18 e c = .matchesText ↔ applies check_7071c553e9c2_18 e c :=
  matches_iff check_7071c553e9c2_18 e c
example : tests check_7071c553e9c2_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第三十条（节选）　鼓励既有住宅加装电梯工作探索代建租赁、委托运营、共享电梯等市场化运作模式。
鼓励事项
-/
def check_7071c553e9c2_30 : Rule := ⟨.encourage, "", none, "既有住宅加装电梯工作探索代建租赁、委托运营、共享电梯等市场化运作模式"⟩
theorem rule_7071c553e9c2_30 (e : Evidence) (c : Claim) :
    review check_7071c553e9c2_30 e c = .matchesText ↔ applies check_7071c553e9c2_30 e c :=
  matches_iff check_7071c553e9c2_30 e c
example : tests check_7071c553e9c2_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文节选
第十六条（节选）　鼓励和支持企业、科研机构、行业协会等承担或者参与国家标准、行业标准、地方标准、团体标准的制定和实施工作。
鼓励与支持事项
-/
def check_64b1d751ff19_16 : Rule := ⟨.both, "", none, "企业、科研机构、行业协会等承担或者参与国家标准、行业标准、地方标准、团体标准的制定和实施工作"⟩
theorem rule_64b1d751ff19_16 (e : Evidence) (c : Claim) :
    review check_64b1d751ff19_16 e c = .matchesText ↔ applies check_64b1d751ff19_16 e c :=
  matches_iff check_64b1d751ff19_16 e c
example : tests check_64b1d751ff19_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
