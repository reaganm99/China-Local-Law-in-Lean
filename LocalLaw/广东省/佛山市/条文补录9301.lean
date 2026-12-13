import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第九条（节选）　物业管理行业协会依法开展下列工作：（一）加强行业自律管理，保障物业服务人依法执业，维护行业合法权益；（二）制定行业服务标准，规范行业行为，总结、交流物业服务工作经验，推广先进物业服务技术；（三）维护市场秩序和公平竞争，建立物业服务人及其从业人员诚信档案，促进行业诚信管理，建立行业规范；（四）组织行业业务培训和职业道德、从业纪律教育。
按项核对列明工作
-/
def check_d79d5dd38fd4_9 : Rule :=
  ⟨"物业管理行业协会依法开展下列工作：", .task, ["加强行业自律管理，保障物业服务人依法执业，维护行业合法权益", "制定行业服务标准，规范行业行为，总结、交流物业服务工作经验，推广先进物业服务技术", "维护市场秩序和公平竞争，建立物业服务人及其从业人员诚信档案，促进行业诚信管理，建立行业规范", "组织行业业务培训和职业道德、从业纪律教育"]⟩
theorem rule_d79d5dd38fd4_9 (i : Nat) (e : Evidence) :
    review check_d79d5dd38fd4_9 i e = positive check_d79d5dd38fd4_9.mode ↔
    e.scope check_d79d5dd38fd4_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d79d5dd38fd4_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d79d5dd38fd4_9 i e
example : tests check_d79d5dd38fd4_9 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第十六条（节选）　下列事项由市人民代表大会制定地方性法规：（一）规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的；（二）规定市人民代表大会及其常务委员会立法程序的；（三）其他必须由市人民代表大会制定地方性法规的。
按项核对地方立法事项
-/
def check_2dca31dee04a_16 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的", "规定市人民代表大会及其常务委员会立法程序的", "其他必须由市人民代表大会制定地方性法规的"]⟩
theorem rule_2dca31dee04a_16 (i : Nat) (e : Evidence) :
    review check_2dca31dee04a_16 i e = positive check_2dca31dee04a_16.mode ↔
    e.scope check_2dca31dee04a_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2dca31dee04a_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2dca31dee04a_16 i e
example : tests check_2dca31dee04a_16 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第二十九条（节选）　下列事项由市人民代表大会常务委员会制定地方性法规：（一）对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作出具体规定的；（二）市人民代表大会授权常务委员会规定的；（三）法律规定可以由设区的市制定地方性法规的。
按项核对地方立法事项
-/
def check_2dca31dee04a_29 : Rule :=
  ⟨"下列事项由市人民代表大会常务委员会制定地方性法规：", .legislation, ["对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作出具体规定的", "市人民代表大会授权常务委员会规定的", "法律规定可以由设区的市制定地方性法规的"]⟩
theorem rule_2dca31dee04a_29 (i : Nat) (e : Evidence) :
    review check_2dca31dee04a_29 i e = positive check_2dca31dee04a_29.mode ↔
    e.scope check_2dca31dee04a_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2dca31dee04a_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2dca31dee04a_29 i e
example : tests check_2dca31dee04a_29 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第四十条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，应当征求下列有关方面的意见：（一）公众；（二）地方性法规草案涉及的行政相对人或者利害关系人；（三）市人民代表大会代表、本市选出的省人民代表大会代表、工作或居住在本市的全国人民代表大会代表，市政协委员；（四）市人民政府及其相关部门、市政协、市中级人民法院、市人民检察院；（五）各区人民代表大会常务委员会、各基层立法联系点；（六）市各民主党派、市工商联、市各有关人民团体、社会组织；（七）市人民代表大会常务委员会立法专家顾问咨询组成员；（八）其他需要征求意见的单位或者个人。
按项核对办理要求
-/
def check_2dca31dee04a_40 : Rule :=
  ⟨"列入市人民代表大会常务委员会会议议程的地方性法规案，应当征求下列有关方面的意见：", .duty, ["公众", "地方性法规草案涉及的行政相对人或者利害关系人", "市人民代表大会代表、本市选出的省人民代表大会代表、工作或居住在本市的全国人民代表大会代表，市政协委员", "市人民政府及其相关部门、市政协、市中级人民法院、市人民检察院", "各区人民代表大会常务委员会、各基层立法联系点", "市各民主党派、市工商联、市各有关人民团体、社会组织", "市人民代表大会常务委员会立法专家顾问咨询组成员", "其他需要征求意见的单位或者个人"]⟩
theorem rule_2dca31dee04a_40 (i : Nat) (e : Evidence) :
    review check_2dca31dee04a_40 i e = positive check_2dca31dee04a_40.mode ↔
    e.scope check_2dca31dee04a_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2dca31dee04a_40 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2dca31dee04a_40 i e
example : tests check_2dca31dee04a_40 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文节选
第十五条（节选）　税务机关应当通过下列方式为市场主体提供持续优化的税费服务，切实减轻市场主体办税缴费负担：（一）推广电子证照应用，精简办税缴费资料，压缩办税流程，全面推行税务证明事项告知承诺制，涉税资料由市场主体留存备查；（二）减少纳税缴费次数和时间，提供税费合并申报服务，明确正常出口退税的办理时限；（三）实行纳税业务线上集约处理，提供“非接触式”办税缴费服务；（四）提供税费优惠政策直达快享服务，构建网络化征纳互动群组，智能识别个性需求，精准提供线上服务。
按项核对办理要求
-/
def check_72e00d8bb50e_15 : Rule :=
  ⟨"税务机关应当通过下列方式为市场主体提供持续优化的税费服务，切实减轻市场主体办税缴费负担：", .duty, ["推广电子证照应用，精简办税缴费资料，压缩办税流程，全面推行税务证明事项告知承诺制，涉税资料由市场主体留存备查", "减少纳税缴费次数和时间，提供税费合并申报服务，明确正常出口退税的办理时限", "实行纳税业务线上集约处理，提供“非接触式”办税缴费服务", "提供税费优惠政策直达快享服务，构建网络化征纳互动群组，智能识别个性需求，精准提供线上服务"]⟩
theorem rule_72e00d8bb50e_15 (i : Nat) (e : Evidence) :
    review check_72e00d8bb50e_15 i e = positive check_72e00d8bb50e_15.mode ↔
    e.scope check_72e00d8bb50e_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_72e00d8bb50e_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_72e00d8bb50e_15 i e
example : tests check_72e00d8bb50e_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第十二条（节选）　在文明经营方面，自觉遵守下列文明行为规范：（一）诚信经营，明码标价，礼貌服务，不得强制交易；（二）维护市场竞争秩序，不得作虚假或者引人误解的宣传，不得销售假冒伪劣商品和侵权商品；（三）遵守市容环境卫生责任区制度，保持经营场所门前整洁卫生，不得占用经营场所门店外区域及人行道等公共区域经营；（四）网络交易经营者应当全面、真实、准确、及时地披露商品或者服务信息，保障消费者的知情权和选择权，不得欺骗、误导消费者；（五）依法保护经营活动中知悉的商业秘密和个人信息；（六）依法依规摆摊设点；（七）不得在商业经营活动中使用高音喇叭或者采用其他发出高噪声的方法招揽顾客，不得超标排放餐饮油烟；（八）其他文明经营的行为规范。
按项核对办理规定
-/
def check_8449a2a20fc1_12 : Rule :=
  ⟨"在文明经营方面，自觉遵守下列文明行为规范：", .standard, ["诚信经营，明码标价，礼貌服务，不得强制交易", "维护市场竞争秩序，不得作虚假或者引人误解的宣传，不得销售假冒伪劣商品和侵权商品", "遵守市容环境卫生责任区制度，保持经营场所门前整洁卫生，不得占用经营场所门店外区域及人行道等公共区域经营", "网络交易经营者应当全面、真实、准确、及时地披露商品或者服务信息，保障消费者的知情权和选择权，不得欺骗、误导消费者", "依法保护经营活动中知悉的商业秘密和个人信息", "依法依规摆摊设点", "不得在商业经营活动中使用高音喇叭或者采用其他发出高噪声的方法招揽顾客，不得超标排放餐饮油烟", "其他文明经营的行为规范"]⟩
theorem rule_8449a2a20fc1_12 (i : Nat) (e : Evidence) :
    review check_8449a2a20fc1_12 i e = positive check_8449a2a20fc1_12.mode ↔
    e.scope check_8449a2a20fc1_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8449a2a20fc1_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8449a2a20fc1_12 i e
example : tests check_8449a2a20fc1_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第十五条（节选）　在旅游文明方面，自觉遵守下列文明行为规范：（一）尊重当地风俗习惯、文化传统、宗教信仰和礼仪禁忌，遵守道观、寺庙、教堂等宗教活动场所的管理规定，不得违规拍照、焚烧香烛；（二）遵守景区秩序，服从景区引导和管理，不得损害当地居民的合法权益，不得干扰他人的旅游活动；（三）爱护景区文物古迹、设备设施，维护景区环境，不得攀爬文物古迹，不得刻划、涂污或者以其他方式损坏旅游地文物古迹及其他设备设施；（四）保护英雄烈士纪念设施，不得在英雄烈士纪念设施保护范围内从事有损纪念英雄烈士环境和氛围的活动，不得破坏、污损英雄烈士纪念设施；（五）其他文明旅游的行为规范。
按项核对办理规定
-/
def check_8449a2a20fc1_15 : Rule :=
  ⟨"在旅游文明方面，自觉遵守下列文明行为规范：", .standard, ["尊重当地风俗习惯、文化传统、宗教信仰和礼仪禁忌，遵守道观、寺庙、教堂等宗教活动场所的管理规定，不得违规拍照、焚烧香烛", "遵守景区秩序，服从景区引导和管理，不得损害当地居民的合法权益，不得干扰他人的旅游活动", "爱护景区文物古迹、设备设施，维护景区环境，不得攀爬文物古迹，不得刻划、涂污或者以其他方式损坏旅游地文物古迹及其他设备设施", "保护英雄烈士纪念设施，不得在英雄烈士纪念设施保护范围内从事有损纪念英雄烈士环境和氛围的活动，不得破坏、污损英雄烈士纪念设施", "其他文明旅游的行为规范"]⟩
theorem rule_8449a2a20fc1_15 (i : Nat) (e : Evidence) :
    review check_8449a2a20fc1_15 i e = positive check_8449a2a20fc1_15.mode ↔
    e.scope check_8449a2a20fc1_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8449a2a20fc1_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8449a2a20fc1_15 i e
example : tests check_8449a2a20fc1_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第十八条（节选）　在维护校园文明方面，自觉遵守下列文明行为规范：（一）立德树人，促进文明行为习惯养成，培育健康向上的校园文化；（二）建立学生欺凌防控工作制度，加强教育宣传引导，提高学生预防和应对校园欺凌的意识和能力；（三）加强法治宣传教育，培养学生法治意识；（四）教师应当遵守教师职业道德规范，关心爱护学生，尊重学生人格，不得歧视、侮辱、体罚学生；（五）学生应当遵守学生守则，践行社会主义核心价值观，尊重师长，友爱同学；（六）其他维护校园文明的行为规范。
按项核对办理规定
-/
def check_8449a2a20fc1_18 : Rule :=
  ⟨"在维护校园文明方面，自觉遵守下列文明行为规范：", .standard, ["立德树人，促进文明行为习惯养成，培育健康向上的校园文化", "建立学生欺凌防控工作制度，加强教育宣传引导，提高学生预防和应对校园欺凌的意识和能力", "加强法治宣传教育，培养学生法治意识", "教师应当遵守教师职业道德规范，关心爱护学生，尊重学生人格，不得歧视、侮辱、体罚学生", "学生应当遵守学生守则，践行社会主义核心价值观，尊重师长，友爱同学", "其他维护校园文明的行为规范"]⟩
theorem rule_8449a2a20fc1_18 (i : Nat) (e : Evidence) :
    review check_8449a2a20fc1_18 i e = positive check_8449a2a20fc1_18.mode ↔
    e.scope check_8449a2a20fc1_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8449a2a20fc1_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8449a2a20fc1_18 i e
example : tests check_8449a2a20fc1_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文节选
第九条（节选）　居所报送人应当报送非本市户籍人口的下列居住信息：（一）姓名、身份证件种类和号码、联系方式等个人信息；（二）居所地址、类型；（三）入住、搬离时间。
按项核对办理要求
-/
def check_3f45855cd70b_9 : Rule :=
  ⟨"居所报送人应当报送非本市户籍人口的下列居住信息：", .duty, ["姓名、身份证件种类和号码、联系方式等个人信息", "居所地址、类型", "入住、搬离时间"]⟩
theorem rule_3f45855cd70b_9 (i : Nat) (e : Evidence) :
    review check_3f45855cd70b_9 i e = positive check_3f45855cd70b_9.mode ↔
    e.scope check_3f45855cd70b_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3f45855cd70b_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3f45855cd70b_9 i e
example : tests check_3f45855cd70b_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
