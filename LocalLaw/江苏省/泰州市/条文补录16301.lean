import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第三十三条（节选）　历史建筑、泰州传统民居的保护责任人应当履行下列保护责任：（一）保持原有的高度、体量、外观和色彩；（二）保护传统格局、历史风貌、特色装饰和历史环境要素的完整性；
按引导语核对前两项义务
-/
def check_906544868dc1_33 : Rule :=
  ⟨"历史建筑、泰州传统民居的保护责任人应当履行下列保护责任", .must, "保持原有的高度、体量、外观和色彩", "保护传统格局、历史风貌、特色装饰和历史环境要素的完整性"⟩
theorem rule_906544868dc1_33 (e : Evidence) (i : Position) :
    review check_906544868dc1_33 e i = .fulfilled ↔
    e.applies check_906544868dc1_33 i (words check_906544868dc1_33 i) = .yes ∧
    e.fact check_906544868dc1_33 i (words check_906544868dc1_33 i) = .yes :=
  positive_iff check_906544868dc1_33 e i
example : tests check_906544868dc1_33 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第十九条（节选）　因工程施工可能导致下列房屋损坏的，建设单位应当在施工前委托房屋安全鉴定机构进行房屋结构安全影响鉴定：（一）挤土桩施工，距最近桩基一倍桩身长度范围内的房屋；（二）开挖深度为三米以上的基坑，距基坑边三倍基坑深度范围内的房屋；
按引导语核对前两项的归属
-/
def check_37e02e8eeca7_19 : Rule :=
  ⟨"因工程施工可能导致下列房屋损坏的，建设单位应当在施工前委托房屋安全鉴定机构进行房屋结构安全影响鉴定", .member, "挤土桩施工，距最近桩基一倍桩身长度范围内的房屋", "开挖深度为三米以上的基坑，距基坑边三倍基坑深度范围内的房屋"⟩
theorem rule_37e02e8eeca7_19 (e : Evidence) (i : Position) :
    review check_37e02e8eeca7_19 e i = .listed ↔
    e.applies check_37e02e8eeca7_19 i (words check_37e02e8eeca7_19 i) = .yes ∧
    e.fact check_37e02e8eeca7_19 i (words check_37e02e8eeca7_19 i) = .yes :=
  positive_iff check_37e02e8eeca7_19 e i
example : tests check_37e02e8eeca7_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第十一条（节选）　公民应当自觉遵守下列公共秩序文明行为规范：（一）在公共场所衣着整洁，言行举止文明，不大声喧哗；（二）等候服务时依次排队，乘坐电梯时先下后上，上下楼梯时靠右侧通行；
按引导语核对前两项义务
-/
def check_d81e3b84bb66_11 : Rule :=
  ⟨"公民应当自觉遵守下列公共秩序文明行为规范", .must, "在公共场所衣着整洁，言行举止文明，不大声喧哗", "等候服务时依次排队，乘坐电梯时先下后上，上下楼梯时靠右侧通行"⟩
theorem rule_d81e3b84bb66_11 (e : Evidence) (i : Position) :
    review check_d81e3b84bb66_11 e i = .fulfilled ↔
    e.applies check_d81e3b84bb66_11 i (words check_d81e3b84bb66_11 i) = .yes ∧
    e.fact check_d81e3b84bb66_11 i (words check_d81e3b84bb66_11 i) = .yes :=
  positive_iff check_d81e3b84bb66_11 e i
example : tests check_d81e3b84bb66_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第四十二条（节选）　本条例下列用语的含义：（一）电力企业，包括发电企业和供电企业。发电企业是指从事电能生产的企业，包括燃煤（气）、风力、太阳能、生物质能等发电企业。供电企业是指电网企业所属各级供电公司和拥有配电网运营权的售电公司；（二）电力普遍服务，是指按照国家规定的业务范围、服务标准和价格标准，为所有公民提供满足基本生活需求的电力服务；
按引导语核对前两项的归属
-/
def check_60f694c8ea35_42 : Rule :=
  ⟨"本条例下列用语的含义", .member, "电力企业，包括发电企业和供电企业。发电企业是指从事电能生产的企业，包括燃煤（气）、风力、太阳能、生物质能等发电企业。供电企业是指电网企业所属各级供电公司和拥有配电网运营权的售电公司", "电力普遍服务，是指按照国家规定的业务范围、服务标准和价格标准，为所有公民提供满足基本生活需求的电力服务"⟩
theorem rule_60f694c8ea35_42 (e : Evidence) (i : Position) :
    review check_60f694c8ea35_42 e i = .listed ↔
    e.applies check_60f694c8ea35_42 i (words check_60f694c8ea35_42 i) = .yes ∧
    e.fact check_60f694c8ea35_42 i (words check_60f694c8ea35_42 i) = .yes :=
  positive_iff check_60f694c8ea35_42 e i
example : tests check_60f694c8ea35_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
