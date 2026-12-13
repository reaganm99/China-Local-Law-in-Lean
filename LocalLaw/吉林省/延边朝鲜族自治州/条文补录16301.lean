import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第十二条（节选）　养犬登记档案应当记载下列信息:（一）养犬人姓名或者养犬单位名称、地址、联系方式；（二）犬只品种、近期照片、类型、主要体貌特征；
按引导语核对前两项义务
-/
def check_bac08cd5f46c_12 : Rule :=
  ⟨"养犬登记档案应当记载下列信息", .must, "养犬人姓名或者养犬单位名称、地址、联系方式", "犬只品种、近期照片、类型、主要体貌特征"⟩
theorem rule_bac08cd5f46c_12 (e : Evidence) (i : Position) :
    review check_bac08cd5f46c_12 e i = .fulfilled ↔
    e.applies check_bac08cd5f46c_12 i (words check_bac08cd5f46c_12 i) = .yes ∧
    e.fact check_bac08cd5f46c_12 i (words check_bac08cd5f46c_12 i) = .yes :=
  positive_iff check_bac08cd5f46c_12 e i
example : tests check_bac08cd5f46c_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第十六条（节选）　养犬人不得实施下列行为：（一）不得放任犬吠影响他人正常生活；（二）不得放任、驱使犬只恐吓、伤害他人；
按引导语核对前两项禁止事项
-/
def check_bac08cd5f46c_16 : Rule :=
  ⟨"养犬人不得实施下列行为", .ban, "不得放任犬吠影响他人正常生活", "不得放任、驱使犬只恐吓、伤害他人"⟩
theorem rule_bac08cd5f46c_16 (e : Evidence) (i : Position) :
    review check_bac08cd5f46c_16 e i = .prohibited ↔
    e.applies check_bac08cd5f46c_16 i (words check_bac08cd5f46c_16 i) = .yes ∧
    e.fact check_bac08cd5f46c_16 i (words check_bac08cd5f46c_16 i) = .yes :=
  positive_iff check_bac08cd5f46c_16 e i
example : tests check_bac08cd5f46c_16 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第十八条（节选）　携带犬只出户，应当遵守下列规定：（一）为犬只佩戴智能犬只识别牌；（二）用长度二米以下且不具有伸缩性的犬绳牵领犬只；
按引导语核对前两项义务
-/
def check_bac08cd5f46c_18 : Rule :=
  ⟨"携带犬只出户，应当遵守下列规定", .must, "为犬只佩戴智能犬只识别牌", "用长度二米以下且不具有伸缩性的犬绳牵领犬只"⟩
theorem rule_bac08cd5f46c_18 (e : Evidence) (i : Position) :
    review check_bac08cd5f46c_18 e i = .fulfilled ↔
    e.applies check_bac08cd5f46c_18 i (words check_bac08cd5f46c_18 i) = .yes ∧
    e.fact check_bac08cd5f46c_18 i (words check_bac08cd5f46c_18 i) = .yes :=
  positive_iff check_bac08cd5f46c_18 e i
example : tests check_bac08cd5f46c_18 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第十五条（节选）　建设工程施工现场应当遵守下列规定：（一）在施工工地规范设置硬质密闭围挡，不得擅自占用人行道、非机动车道等公共区域；（二）硬化主要通道、进出道路、材料加工区以及办公生活区地面，修建洗车平台，清洗驶离工地的车辆；
按引导语核对前两项的归属
-/
def check_ee8032f9c823_15 : Rule :=
  ⟨"建设工程施工现场应当遵守下列规定", .member, "在施工工地规范设置硬质密闭围挡，不得擅自占用人行道、非机动车道等公共区域", "硬化主要通道、进出道路、材料加工区以及办公生活区地面，修建洗车平台，清洗驶离工地的车辆"⟩
theorem rule_ee8032f9c823_15 (e : Evidence) (i : Position) :
    review check_ee8032f9c823_15 e i = .listed ↔
    e.applies check_ee8032f9c823_15 i (words check_ee8032f9c823_15 i) = .yes ∧
    e.fact check_ee8032f9c823_15 i (words check_ee8032f9c823_15 i) = .yes :=
  positive_iff check_ee8032f9c823_15 e i
example : tests check_ee8032f9c823_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第四十六条（节选）　安全培训机构有下列情形之一的，责令限期改正，处一万元以下的罚款；逾期未改正的，给予警告，处一万元以上三万元以下的罚款：（一）不具备安全培训条件的；（二）未按照统一的培训大纲组织教学培训的；
按引导语核对前两项的归属
-/
def check_485532ed9ccc_46 : Rule :=
  ⟨"安全培训机构有下列情形之一的，责令限期改正，处一万元以下的罚款；逾期未改正的，给予警告，处一万元以上三万元以下的罚款", .member, "不具备安全培训条件的", "未按照统一的培训大纲组织教学培训的"⟩
theorem rule_485532ed9ccc_46 (e : Evidence) (i : Position) :
    review check_485532ed9ccc_46 e i = .listed ↔
    e.applies check_485532ed9ccc_46 i (words check_485532ed9ccc_46 i) = .yes ∧
    e.fact check_485532ed9ccc_46 i (words check_485532ed9ccc_46 i) = .yes :=
  positive_iff check_485532ed9ccc_46 e i
example : tests check_485532ed9ccc_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第十三条（节选）　公民应当文明出行，自觉遵守下列规定：（一）驾驶机动车辆应当安全、文明，礼让行人，禁止以手持方式接打电话，主动避让执行紧急任务的消防车、救护车、工程救险车、警车等特种车辆，规范使用灯光和喇叭，不占用应急出口、通道；（二）公交车、出租车、客运车辆驾驶员在上下客时有序停靠，不甩客、欺客、拒载；
按引导语核对前两项的归属
-/
def check_79ab1049284c_13 : Rule :=
  ⟨"公民应当文明出行，自觉遵守下列规定", .member, "驾驶机动车辆应当安全、文明，礼让行人，禁止以手持方式接打电话，主动避让执行紧急任务的消防车、救护车、工程救险车、警车等特种车辆，规范使用灯光和喇叭，不占用应急出口、通道", "公交车、出租车、客运车辆驾驶员在上下客时有序停靠，不甩客、欺客、拒载"⟩
theorem rule_79ab1049284c_13 (e : Evidence) (i : Position) :
    review check_79ab1049284c_13 e i = .listed ↔
    e.applies check_79ab1049284c_13 i (words check_79ab1049284c_13 i) = .yes ∧
    e.fact check_79ab1049284c_13 i (words check_79ab1049284c_13 i) = .yes :=
  positive_iff check_79ab1049284c_13 e i
example : tests check_79ab1049284c_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
