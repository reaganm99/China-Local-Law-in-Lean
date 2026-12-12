import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第三十七条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_8d26e9c8970b_37 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_8d26e9c8970b_37 (f : Key → Fact) :
    evaluate check_8d26e9c8970b_37 f = .opposed ↔ Opposed check_8d26e9c8970b_37 f :=
  opposed_iff _ _
example : probes check_8d26e9c8970b_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第六十条（节选）　有关国家机关未能在期限内作出配套规定的，应当向常务委员会报告。
条件义务
-/
def check_8d26e9c8970b_60 : Clause := .duty "有关国家机关未能在期限内作出配套规定的" "" "向常务委员会报告"
theorem rule_8d26e9c8970b_60 (f : Key → Fact) :
    evaluate check_8d26e9c8970b_60 f = .opposed ↔ Opposed check_8d26e9c8970b_60 f :=
  opposed_iff _ _
example : probes check_8d26e9c8970b_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第六十一条（节选）　制定和修改后的法规实施满一年的，法规主要实施机关应当向常务委员会报告法规实施情况。
条件义务
-/
def check_8d26e9c8970b_61 : Clause := .duty "制定和修改后的法规实施满一年的" "法规主要实施机关" "向常务委员会报告法规实施情况"
theorem rule_8d26e9c8970b_61 (f : Key → Fact) :
    evaluate check_8d26e9c8970b_61 f = .opposed ↔ Opposed check_8d26e9c8970b_61 f :=
  opposed_iff _ _
example : probes check_8d26e9c8970b_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第十三条（节选）　采用电子投票的，应当通过住房和城乡建设主管部门建立或者认可的平台进行。
条件义务
-/
def check_f1658a0f6288_13 : Clause := .duty "采用电子投票的" "" "通过住房和城乡建设主管部门建立或者认可的平台进行"
theorem rule_f1658a0f6288_13 (f : Key → Fact) :
    evaluate check_f1658a0f6288_13 f = .opposed ↔ Opposed check_f1658a0f6288_13 f :=
  opposed_iff _ _
example : probes check_f1658a0f6288_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第三十三条（节选）　业主、物业使用人在住宅小区内饲养犬只的，应当依法实施犬只狂犬病免疫接种。
条件义务
-/
def check_f1658a0f6288_33 : Clause := .duty "业主、物业使用人在住宅小区内饲养犬只的" "" "依法实施犬只狂犬病免疫接种"
theorem rule_f1658a0f6288_33 (f : Key → Fact) :
    evaluate check_f1658a0f6288_33 f = .opposed ↔ Opposed check_f1658a0f6288_33 f :=
  opposed_iff _ _
example : probes check_f1658a0f6288_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第三十九条（节选）　业主分户账面住宅专项维修资金余额不足首期交存额百分之三十的，应当及时续交。
条件义务
-/
def check_f1658a0f6288_39 : Clause := .duty "业主分户账面住宅专项维修资金余额不足首期交存额百分之三十的" "" "及时续交"
theorem rule_f1658a0f6288_39 (f : Key → Fact) :
    evaluate check_f1658a0f6288_39 f = .opposed ↔ Opposed check_f1658a0f6288_39 f :=
  opposed_iff _ _
example : probes check_f1658a0f6288_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第十条（节选）　旧城区和已建住宅区无养老服务设施或者养老服务设施未达到规划要求和建设标准的，市和县（市、区）人民政府应当通过购置、置换、租赁等方式进行配置。
条件义务
-/
def check_2fd93f15a258_10 : Clause := .duty "旧城区和已建住宅区无养老服务设施或者养老服务设施未达到规划要求和建设标准的" "市和县（市、区）人民政府" "通过购置、置换、租赁等方式进行配置"
theorem rule_2fd93f15a258_10 (f : Key → Fact) :
    evaluate check_2fd93f15a258_10 f = .opposed ↔ Opposed check_2fd93f15a258_10 f :=
  opposed_iff _ _
example : probes check_2fd93f15a258_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第四十三条（节选）　市和县（市、区）人民政府应当将本级留成用于社会福利的福利彩票公益金按照不低于国家和省定比例集中用于养老服务，并随着老年人口的增加逐步提高投入比例。
并列义务
-/
def check_2fd93f15a258_43 : Clause := .both "市和县（市、区）人民政府" "将本级留成用于社会福利的福利彩票公益金按照不低于国家和省定比例集中用于养老服务" "随着老年人口的增加逐步提高投入比例"
theorem rule_2fd93f15a258_43 (f : Key → Fact) :
    evaluate check_2fd93f15a258_43 f = .opposed ↔ Opposed check_2fd93f15a258_43 f :=
  opposed_iff _ _
example : probes check_2fd93f15a258_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第四条（节选）　村（居）民委员会应当加强文明行为宣传、教育和引导，并协助做好文明行为促进工作。
并列义务
-/
def check_32969c8180e7_4 : Clause := .both "村（居）民委员会" "加强文明行为宣传、教育和引导" "协助做好文明行为促进工作"
theorem rule_32969c8180e7_4 (f : Key → Fact) :
    evaluate check_32969c8180e7_4 f = .opposed ↔ Opposed check_32969c8180e7_4 f :=
  opposed_iff _ _
example : probes check_32969c8180e7_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文节选
第十九条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_9b64ef0f7cd7_19 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_9b64ef0f7cd7_19 (f : Key → Fact) :
    evaluate check_9b64ef0f7cd7_19 f = .opposed ↔ Opposed check_9b64ef0f7cd7_19 f :=
  opposed_iff _ _
example : probes check_9b64ef0f7cd7_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第七条（节选）　发现本区域内畜禽养殖污染行为的，应当及时制止并向乡（镇）人民政府、街道办事处或者有关部门报告。
条件义务
-/
def check_6d3924ce6023_7 : Clause := .duty "发现本区域内畜禽养殖污染行为的" "" "及时制止并向乡（镇）人民政府、街道办事处或者有关部门报告"
theorem rule_6d3924ce6023_7 (f : Key → Fact) :
    evaluate check_6d3924ce6023_7 f = .opposed ↔ Opposed check_6d3924ce6023_7 f :=
  opposed_iff _ _
example : probes check_6d3924ce6023_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第十四条（节选）　未自行建设综合利用和无害化处理设施的，应当委托第三方代为处理。
条件义务
-/
def check_6d3924ce6023_14 : Clause := .duty "未自行建设综合利用和无害化处理设施的" "" "委托第三方代为处理"
theorem rule_6d3924ce6023_14 (f : Key → Fact) :
    evaluate check_6d3924ce6023_14 f = .opposed ↔ Opposed check_6d3924ce6023_14 f :=
  opposed_iff _ _
example : probes check_6d3924ce6023_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄冈市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709
原文节选
第十九条（节选）　在建设或经营活动中发现疑似革命遗址遗迹的，应当保护现场并立即报告当地人民政府或者文物主管部门。
条件义务
-/
def check_4b8fcd4debff_19 : Clause := .duty "在建设或经营活动中发现疑似革命遗址遗迹的" "" "保护现场并立即报告当地人民政府或者文物主管部门"
theorem rule_4b8fcd4debff_19 (f : Key → Fact) :
    evaluate check_4b8fcd4debff_19 f = .opposed ↔ Opposed check_4b8fcd4debff_19 f :=
  opposed_iff _ _
example : probes check_4b8fcd4debff_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
