import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文节选
第二十六条（节选）　在公共资源交易项目评标评审过程中，专家成员应当按照交易文件规定的标准和方法进行评标评审，不得有下列行为：（一）应当回避而不回避;（二）擅离职守;
按引导语核对前两项的归属
-/
def check_93f837e9c1b0_26 : Rule :=
  ⟨"在公共资源交易项目评标评审过程中，专家成员应当按照交易文件规定的标准和方法进行评标评审，不得有下列行为", .member, "应当回避而不回避", "擅离职守"⟩
theorem rule_93f837e9c1b0_26 (e : Evidence) (i : Position) :
    review check_93f837e9c1b0_26 e i = .listed ↔
    e.applies check_93f837e9c1b0_26 i (words check_93f837e9c1b0_26 i) = .yes ∧
    e.fact check_93f837e9c1b0_26 i (words check_93f837e9c1b0_26 i) = .yes :=
  positive_iff check_93f837e9c1b0_26 e i
example : tests check_93f837e9c1b0_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第十七条（节选）　历史建筑保护责任人应当与住房城乡建设主管部门签订历史建筑保护责任书，履行下列保护责任：（一）按照规定进行日常维护和修缮，保持原有历史建筑的外部造型、风貌特征和具有时代印记的标识、标语等核心要素；（二）维护建筑结构安全，保障消防、防灾等公共设施和设备的正常使用，发现安全隐患或者险情时及时采取排险措施，并向所在地住房城乡建设、消防救援等相关部门和机构报告；
按引导语核对前两项义务
-/
def check_453af2a7422d_17 : Rule :=
  ⟨"历史建筑保护责任人应当与住房城乡建设主管部门签订历史建筑保护责任书，履行下列保护责任", .must, "按照规定进行日常维护和修缮，保持原有历史建筑的外部造型、风貌特征和具有时代印记的标识、标语等核心要素", "维护建筑结构安全，保障消防、防灾等公共设施和设备的正常使用，发现安全隐患或者险情时及时采取排险措施，并向所在地住房城乡建设、消防救援等相关部门和机构报告"⟩
theorem rule_453af2a7422d_17 (e : Evidence) (i : Position) :
    review check_453af2a7422d_17 e i = .fulfilled ↔
    e.applies check_453af2a7422d_17 i (words check_453af2a7422d_17 i) = .yes ∧
    e.fact check_453af2a7422d_17 i (words check_453af2a7422d_17 i) = .yes :=
  positive_iff check_453af2a7422d_17 e i
example : tests check_453af2a7422d_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第二十六条（节选）　供水企业应当根据供用水合同约定，按照规范、安全、便民的原则，提供供水服务，履行下列义务：（一）保障稳定、不间断供水；（二）供水应当符合国家规定的水质、水压标准；
按引导语核对前两项的归属
-/
def check_076c07539ec0_26 : Rule :=
  ⟨"供水企业应当根据供用水合同约定，按照规范、安全、便民的原则，提供供水服务，履行下列义务", .member, "保障稳定、不间断供水", "供水应当符合国家规定的水质、水压标准"⟩
theorem rule_076c07539ec0_26 (e : Evidence) (i : Position) :
    review check_076c07539ec0_26 e i = .listed ↔
    e.applies check_076c07539ec0_26 i (words check_076c07539ec0_26 i) = .yes ∧
    e.fact check_076c07539ec0_26 i (words check_076c07539ec0_26 i) = .yes :=
  positive_iff check_076c07539ec0_26 e i
example : tests check_076c07539ec0_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文节选
第十五条（节选）　基层网格化服务管理事项清单主要包括以下内容：（一）政策法律法规宣传。宣传党的路线方针政策，宣传劳动就业、社会保障、教育医疗、治安管理、婚姻家庭等方面的法律、法规，弘扬社会主义核心价值观；（二）基础信息采集。依法采集、录入、更新网格内人、地、事、组织等基本数据、动态信息；
按引导语核对前两项的归属
-/
def check_049aef27d1f1_15 : Rule :=
  ⟨"基层网格化服务管理事项清单主要包括以下内容", .member, "政策法律法规宣传。宣传党的路线方针政策，宣传劳动就业、社会保障、教育医疗、治安管理、婚姻家庭等方面的法律、法规，弘扬社会主义核心价值观", "基础信息采集。依法采集、录入、更新网格内人、地、事、组织等基本数据、动态信息"⟩
theorem rule_049aef27d1f1_15 (e : Evidence) (i : Position) :
    review check_049aef27d1f1_15 e i = .listed ↔
    e.applies check_049aef27d1f1_15 i (words check_049aef27d1f1_15 i) = .yes ∧
    e.fact check_049aef27d1f1_15 i (words check_049aef27d1f1_15 i) = .yes :=
  positive_iff check_049aef27d1f1_15 e i
example : tests check_049aef27d1f1_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《濮阳市居家社区养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7ad89fb72da4
原文节选
第十条（节选）　新建城镇居住区配套养老服务设施应当按照国家、省和市有关标准规范建设，并符合下列要求：（一）与社区卫生、文化、健身、娱乐等公共服务设施统筹规划，集中或者邻近设置；（二）与污染源、噪声源及危险品生产、储运区域保持合理间距；
按引导语核对前两项的归属
-/
def check_5d1db6630303_10 : Rule :=
  ⟨"新建城镇居住区配套养老服务设施应当按照国家、省和市有关标准规范建设，并符合下列要求", .member, "与社区卫生、文化、健身、娱乐等公共服务设施统筹规划，集中或者邻近设置", "与污染源、噪声源及危险品生产、储运区域保持合理间距"⟩
theorem rule_5d1db6630303_10 (e : Evidence) (i : Position) :
    review check_5d1db6630303_10 e i = .listed ↔
    e.applies check_5d1db6630303_10 i (words check_5d1db6630303_10 i) = .yes ∧
    e.fact check_5d1db6630303_10 i (words check_5d1db6630303_10 i) = .yes :=
  positive_iff check_5d1db6630303_10 e i
example : tests check_5d1db6630303_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文节选
第九条（节选）　公民应当爱护公共环境卫生，自觉遵守下列规定：（一）爱护公共卫生设施，维护公共场所干净整洁；（二）文明如厕，不占用残疾人士专用卫生设施；
按引导语核对前两项义务
-/
def check_1c24497c05ff_9 : Rule :=
  ⟨"公民应当爱护公共环境卫生，自觉遵守下列规定", .must, "爱护公共卫生设施，维护公共场所干净整洁", "文明如厕，不占用残疾人士专用卫生设施"⟩
theorem rule_1c24497c05ff_9 (e : Evidence) (i : Position) :
    review check_1c24497c05ff_9 e i = .fulfilled ↔
    e.applies check_1c24497c05ff_9 i (words check_1c24497c05ff_9 i) = .yes ∧
    e.fact check_1c24497c05ff_9 i (words check_1c24497c05ff_9 i) = .yes :=
  positive_iff check_1c24497c05ff_9 e i
example : tests check_1c24497c05ff_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文节选
第十条（节选）　公民应当文明出行，自觉遵守下列规定：（一）按照道路标志、标线、交通信号指示通行；（二）安全、文明驾驶车辆，礼让行人，不追逐竞驶，积水路段低速通行防止溅污他人；
按引导语核对前两项义务
-/
def check_1c24497c05ff_10 : Rule :=
  ⟨"公民应当文明出行，自觉遵守下列规定", .must, "按照道路标志、标线、交通信号指示通行", "安全、文明驾驶车辆，礼让行人，不追逐竞驶，积水路段低速通行防止溅污他人"⟩
theorem rule_1c24497c05ff_10 (e : Evidence) (i : Position) :
    review check_1c24497c05ff_10 e i = .fulfilled ↔
    e.applies check_1c24497c05ff_10 i (words check_1c24497c05ff_10 i) = .yes ∧
    e.fact check_1c24497c05ff_10 i (words check_1c24497c05ff_10 i) = .yes :=
  positive_iff check_1c24497c05ff_10 e i
example : tests check_1c24497c05ff_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文节选
第十一条（节选）　公民应当参与文明社区建设，自觉遵守下列规定：（一）不违法搭建建筑物、构筑物、障碍物；（二）不占用公共设施，不在楼梯间等公共区域堆放杂物；
按引导语核对前两项义务
-/
def check_1c24497c05ff_11 : Rule :=
  ⟨"公民应当参与文明社区建设，自觉遵守下列规定", .must, "不违法搭建建筑物、构筑物、障碍物", "不占用公共设施，不在楼梯间等公共区域堆放杂物"⟩
theorem rule_1c24497c05ff_11 (e : Evidence) (i : Position) :
    review check_1c24497c05ff_11 e i = .fulfilled ↔
    e.applies check_1c24497c05ff_11 i (words check_1c24497c05ff_11 i) = .yes ∧
    e.fact check_1c24497c05ff_11 i (words check_1c24497c05ff_11 i) = .yes :=
  positive_iff check_1c24497c05ff_11 e i
example : tests check_1c24497c05ff_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
