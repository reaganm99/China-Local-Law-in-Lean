import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文节选
第二十二条（节选）　古梨树利用应当尊重古梨树所有者的意愿，维护古梨树所有者及经营者的合法权益。
并列行动分别核对
-/
def check_452a65d7b3fd_22 : Rule :=
  ⟨"古梨树利用应当", "尊重古梨树所有者的意愿", "", "维护古梨树所有者及经营者的合法权益", .must⟩
theorem rule_452a65d7b3fd_22 (e : Evidence) :
    review check_452a65d7b3fd_22 e = .met ↔ complete check_452a65d7b3fd_22 e :=
  met_iff check_452a65d7b3fd_22 e
example : tests check_452a65d7b3fd_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第二十条（节选）　规划编制单位编制规划、进行城市设计应当采取论证会、听证会、座谈会、调查问卷、访谈等方式充分征求公众和专家的意见，并在报送组织编制机关的材料中附具意见采纳情况的说明和理由。
同案两步履行核对
-/
def check_63e4f5ba690c_20 : Rule :=
  ⟨"规划编制单位编制规划、进行城市设计应当", "采取论证会、听证会、座谈会、调查问卷、访谈等方式充分征求公众和专家的意见", "并", "在报送组织编制机关的材料中附具意见采纳情况的说明和理由", .must⟩
theorem rule_63e4f5ba690c_20 (e : Evidence) :
    review check_63e4f5ba690c_20 e = .met ↔ complete check_63e4f5ba690c_20 e :=
  met_iff check_63e4f5ba690c_20 e
example : tests check_63e4f5ba690c_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《兰州市城市节约用水管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1135451b19a0
原文节选
第十五条（节选）　城市新建、扩建、改建工程项目，应当配套建设相应的节约用水设施，并与主体工程同时设计、同时施工、同时投入使用。
同案两步履行核对
-/
def check_56c3efcd5cb8_15 : Rule :=
  ⟨"城市新建、扩建、改建工程项目，应当", "配套建设相应的节约用水设施", "并", "与主体工程同时设计、同时施工、同时投入使用", .must⟩
theorem rule_56c3efcd5cb8_15 (e : Evidence) :
    review check_56c3efcd5cb8_15 e = .met ↔ complete check_56c3efcd5cb8_15 e :=
  met_iff check_56c3efcd5cb8_15 e
example : tests check_56c3efcd5cb8_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第四十六条（节选）　新时代文明实践中心、文明实践所、文明实践站应当落实好学习实践科学理论、宣传宣讲党的政策、培育践行主流价值、丰富活跃文化生活、持续深入移风易俗等工作任务，引导公众提高思想觉悟、道德水准和文明素养。
并列行动分别核对
-/
def check_24ab4220355f_46 : Rule :=
  ⟨"新时代文明实践中心、文明实践所、文明实践站应当", "落实好学习实践科学理论、宣传宣讲党的政策、培育践行主流价值、丰富活跃文化生活、持续深入移风易俗等工作任务", "", "引导公众提高思想觉悟、道德水准和文明素养", .must⟩
theorem rule_24ab4220355f_46 (e : Evidence) :
    review check_24ab4220355f_46 e = .met ↔ complete check_24ab4220355f_46 e :=
  met_iff check_24ab4220355f_46 e
example : tests check_24ab4220355f_46 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第十三条（节选）　相关部门组织编制航运、水力发电、渔业养殖、湿地等规划应当与河道整治规划相衔接，并按照河道管理权限征求水行政主管部门或者流域管理机构的意见。
同案两步履行核对
-/
def check_f772148ff8c2_13 : Rule :=
  ⟨"相关部门组织编制航运、水力发电、渔业养殖、湿地等规划应当", "与河道整治规划相衔接", "并", "按照河道管理权限征求水行政主管部门或者流域管理机构的意见", .must⟩
theorem rule_f772148ff8c2_13 (e : Evidence) :
    review check_f772148ff8c2_13 e = .met ↔ complete check_f772148ff8c2_13 e :=
  met_iff check_f772148ff8c2_13 e
example : tests check_f772148ff8c2_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第二十八条（节选）　黄河风情线大景区管理范围内建设项目外观风貌应当体现黄河历史文化特色，并与周围景观相协调。
同案两步履行核对
-/
def check_f772148ff8c2_28 : Rule :=
  ⟨"黄河风情线大景区管理范围内建设项目外观风貌应当", "体现黄河历史文化特色", "并", "与周围景观相协调", .must⟩
theorem rule_f772148ff8c2_28 (e : Evidence) :
    review check_f772148ff8c2_28 e = .met ↔ complete check_f772148ff8c2_28 e :=
  met_iff check_f772148ff8c2_28 e
example : tests check_f772148ff8c2_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第二十九条（节选）　高新区的土地开发应当服从全市统一规划，建设用地由高新区管委会会同土地行政管理部门按有关规定办理。
并列行动分别核对
-/
def check_946244cafcce_29 : Rule :=
  ⟨"高新区的土地开发应当", "服从全市统一规划", "", "建设用地由高新区管委会会同土地行政管理部门按有关规定办理", .must⟩
theorem rule_946244cafcce_29 (e : Evidence) :
    review check_946244cafcce_29 e = .met ↔ complete check_946244cafcce_29 e :=
  met_iff check_946244cafcce_29 e
example : tests check_946244cafcce_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
