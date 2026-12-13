import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第四十八条（节选）　违反本条例规定，有下列行为之一的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任：（一）携带易燃、易爆、剧毒等危险品乘车的；（二）强行上下车、抢夺方向盘等严重影响运营安全及妨碍车辆行驶、停靠的；
按共同前提逐项核对前两项归属
-/
def check_d2495461dbe2_48 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任", .member, "携带易燃、易爆、剧毒等危险品乘车的", "强行上下车、抢夺方向盘等严重影响运营安全及妨碍车辆行驶、停靠的"⟩
theorem rule_d2495461dbe2_48 (e : Evidence) (i : Position) :
    review check_d2495461dbe2_48 e i = .listed ↔
    e.applies check_d2495461dbe2_48 i (words check_d2495461dbe2_48 i) = .yes ∧
    e.fact check_d2495461dbe2_48 i (words check_d2495461dbe2_48 i) = .yes :=
  positive_iff check_d2495461dbe2_48 e i
example : tests check_d2495461dbe2_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第二十九条（节选）　任何单位和个人，不得有下列损害城市排水设施的行为：（一）向城市排水设施内倾倒垃圾、渣土、施工泥浆等易堵物或者排放剧毒、易燃易爆物质和有害气体等；（二）在城市排水管网垂直地面上植树、敷设线杆；
按共同前提逐项核对前两项归属
-/
def check_e391dbe112de_29 : Rule :=
  ⟨"任何单位和个人，不得有下列损害城市排水设施的行为", .member, "向城市排水设施内倾倒垃圾、渣土、施工泥浆等易堵物或者排放剧毒、易燃易爆物质和有害气体等", "在城市排水管网垂直地面上植树、敷设线杆"⟩
theorem rule_e391dbe112de_29 (e : Evidence) (i : Position) :
    review check_e391dbe112de_29 e i = .listed ↔
    e.applies check_e391dbe112de_29 i (words check_e391dbe112de_29 i) = .yes ∧
    e.fact check_e391dbe112de_29 i (words check_e391dbe112de_29 i) = .yes :=
  positive_iff check_e391dbe112de_29 e i
example : tests check_e391dbe112de_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第二十三条（节选）　市和区、县（市）人民政府应当对贫困和重度残疾人实施分类救助：（一）对享受最低生活保障待遇的残疾人，按照本地最低生活保障标准上浮适当的比例；（二）对重度残疾人、老年残疾人、一户多残的家庭，享受最低生活保障待遇后生活仍有较大困难的，给予生活费补贴；
按共同前提逐项核对前两项归属
-/
def check_b8507bae058c_23 : Rule :=
  ⟨"市和区、县（市）人民政府应当对贫困和重度残疾人实施分类救助", .member, "对享受最低生活保障待遇的残疾人，按照本地最低生活保障标准上浮适当的比例", "对重度残疾人、老年残疾人、一户多残的家庭，享受最低生活保障待遇后生活仍有较大困难的，给予生活费补贴"⟩
theorem rule_b8507bae058c_23 (e : Evidence) (i : Position) :
    review check_b8507bae058c_23 e i = .listed ↔
    e.applies check_b8507bae058c_23 i (words check_b8507bae058c_23 i) = .yes ∧
    e.fact check_b8507bae058c_23 i (words check_b8507bae058c_23 i) = .yes :=
  positive_iff check_b8507bae058c_23 e i
example : tests check_b8507bae058c_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第十一条（节选）　科普工作的形式：（一）举行科普讲座、专题报告会、研讨会和科普作品展示会；（二）开展科学技术咨询、服务、新技术推广、科学技术信息发布、科学技术示范活动；
按共同前提逐项核对前两项归属
-/
def check_8911e70accc4_11 : Rule :=
  ⟨"科普工作的形式", .member, "举行科普讲座、专题报告会、研讨会和科普作品展示会", "开展科学技术咨询、服务、新技术推广、科学技术信息发布、科学技术示范活动"⟩
theorem rule_8911e70accc4_11 (e : Evidence) (i : Position) :
    review check_8911e70accc4_11 e i = .listed ↔
    e.applies check_8911e70accc4_11 i (words check_8911e70accc4_11 i) = .yes ∧
    e.fact check_8911e70accc4_11 i (words check_8911e70accc4_11 i) = .yes :=
  positive_iff check_8911e70accc4_11 e i
example : tests check_8911e70accc4_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第十五条（节选）　对可能发生急性职业损伤的有毒、有害工作场所，用人单位应当采取以下措施：（一）有毒物品实行分类存放；（二）设置自动报警装置；
按共同前提逐项核对前两项归属
-/
def check_2510e7210ace_15 : Rule :=
  ⟨"对可能发生急性职业损伤的有毒、有害工作场所，用人单位应当采取以下措施", .member, "有毒物品实行分类存放", "设置自动报警装置"⟩
theorem rule_2510e7210ace_15 (e : Evidence) (i : Position) :
    review check_2510e7210ace_15 e i = .listed ↔
    e.applies check_2510e7210ace_15 i (words check_2510e7210ace_15 i) = .yes ∧
    e.fact check_2510e7210ace_15 i (words check_2510e7210ace_15 i) = .yes :=
  positive_iff check_2510e7210ace_15 e i
example : tests check_2510e7210ace_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第十条（节选）　下列场所或者设施，应当按照国家规定的技术标准和技术规范安装防雷装置：（一）易燃易爆等危险化学品的生产、储存场所或者设施；（二）重要的计算机信息系统、电力、广播电视、通信设施，以及易遭受雷击的其他重要公共设施；
按共同前提逐项核对前两项归属
-/
def check_1a042d6476bf_10 : Rule :=
  ⟨"下列场所或者设施，应当按照国家规定的技术标准和技术规范安装防雷装置", .member, "易燃易爆等危险化学品的生产、储存场所或者设施", "重要的计算机信息系统、电力、广播电视、通信设施，以及易遭受雷击的其他重要公共设施"⟩
theorem rule_1a042d6476bf_10 (e : Evidence) (i : Position) :
    review check_1a042d6476bf_10 e i = .listed ↔
    e.applies check_1a042d6476bf_10 i (words check_1a042d6476bf_10 i) = .yes ∧
    e.fact check_1a042d6476bf_10 i (words check_1a042d6476bf_10 i) = .yes :=
  positive_iff check_1a042d6476bf_10 e i
example : tests check_1a042d6476bf_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
