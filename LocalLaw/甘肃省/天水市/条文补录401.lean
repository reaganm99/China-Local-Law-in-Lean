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

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第八条（节选）　规章实施满两年需要继续实施规章所规定的行政措施的，应当提请市人民代表大会或者其常务委员会制定地方性法规。
条件义务
-/
def check_ff11cf0aafc1_8 : Clause := .duty "规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请市人民代表大会或者其常务委员会制定地方性法规"
theorem rule_ff11cf0aafc1_8 (f : Key → Fact) :
    evaluate check_ff11cf0aafc1_8 f = .opposed ↔ Opposed check_ff11cf0aafc1_8 f :=
  opposed_iff _ _
example : probes check_ff11cf0aafc1_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第二十四条（节选）　地方性法规案涉及行政许可、行政收费、行政处罚、行政强制等设定以及关系社会公众切身利益等内容的，起草单位应当依法采取听证会、论证会等形式听取意见。
条件义务
-/
def check_ff11cf0aafc1_24 : Clause := .duty "地方性法规案涉及行政许可、行政收费、行政处罚、行政强制等设定以及关系社会公众切身利益等内容的" "起草单位" "依法采取听证会、论证会等形式听取意见"
theorem rule_ff11cf0aafc1_24 (f : Key → Fact) :
    evaluate check_ff11cf0aafc1_24 f = .opposed ↔ Opposed check_ff11cf0aafc1_24 f :=
  opposed_iff _ _
example : probes check_ff11cf0aafc1_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第二十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告并向提案人说明。
条件义务
-/
def check_ff11cf0aafc1_27 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告并向提案人说明"
theorem rule_ff11cf0aafc1_27 (f : Key → Fact) :
    evaluate check_ff11cf0aafc1_27 f = .opposed ↔ Opposed check_ff11cf0aafc1_27 f :=
  opposed_iff _ _
example : probes check_ff11cf0aafc1_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第六十二条（节选）　有关机关在期限内未能作出配套规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_ff11cf0aafc1_62 : Clause := .duty "有关机关在期限内未能作出配套规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_ff11cf0aafc1_62 (f : Key → Fact) :
    evaluate check_ff11cf0aafc1_62 f = .opposed ↔ Opposed check_ff11cf0aafc1_62 f :=
  opposed_iff _ _
example : probes check_ff11cf0aafc1_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第十一条（节选）　市、县（区）人民政府文化和旅游主管部门应当会同有关部门编制伏羲文化保护传承专项规划，并与黄河流域生态保护和高质量发展、华夏文明传承创新区建设等相衔接。
并列义务
-/
def check_ca3df2e419b8_11 : Clause := .both "市、县（区）人民政府文化和旅游主管部门" "会同有关部门编制伏羲文化保护传承专项规划" "与黄河流域生态保护和高质量发展、华夏文明传承创新区建设等相衔接"
theorem rule_ca3df2e419b8_11 (f : Key → Fact) :
    evaluate check_ca3df2e419b8_11 f = .opposed ↔ Opposed check_ca3df2e419b8_11 f :=
  opposed_iff _ _
example : probes check_ca3df2e419b8_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文节选
第三十四条（节选）　未按照规定对适龄犬只进行狂犬病免疫的，不得销售。
条件禁止
-/
def check_00d8551127d1_34 : Clause := .ban "未按照规定对适龄犬只进行狂犬病免疫的" "" "销售"
theorem rule_00d8551127d1_34 (f : Key → Fact) :
    evaluate check_00d8551127d1_34 f = .opposed ↔ Opposed check_00d8551127d1_34 f :=
  opposed_iff _ _
example : probes check_00d8551127d1_34 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天水市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016afc561ad5146a
原文节选
第十五条（节选）　捐献给国家的，应当给予奖励。
条件义务
-/
def check_218e73942c8d_15 : Clause := .duty "捐献给国家的" "" "给予奖励"
theorem rule_218e73942c8d_15 (f : Key → Fact) :
    evaluate check_218e73942c8d_15 f = .opposed ↔ Opposed check_218e73942c8d_15 f :=
  opposed_iff _ _
example : probes check_218e73942c8d_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e
原文节选
第二十条（节选）　因运营维护不当造成海绵城市设施损坏或者无法发挥正常功能的，运营维护单位应当按照海绵城市建设标准及时恢复。
条件义务
-/
def check_3391d8373615_20 : Clause := .duty "因运营维护不当造成海绵城市设施损坏或者无法发挥正常功能的" "运营维护单位" "按照海绵城市建设标准及时恢复"
theorem rule_3391d8373615_20 (f : Key → Fact) :
    evaluate check_3391d8373615_20 f = .opposed ↔ Opposed check_3391d8373615_20 f :=
  opposed_iff _ _
example : probes check_3391d8373615_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第三十四条（节选）　矿产资源开采、地下工程建设疏干排水量达到规模的，应当依法申请取水许可。
条件义务
-/
def check_0deb042d1e21_34 : Clause := .duty "矿产资源开采、地下工程建设疏干排水量达到规模的" "" "依法申请取水许可"
theorem rule_0deb042d1e21_34 (f : Key → Fact) :
    evaluate check_0deb042d1e21_34 f = .opposed ↔ Opposed check_0deb042d1e21_34 f :=
  opposed_iff _ _
example : probes check_0deb042d1e21_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第四十九条（节选）　企业事业单位和其他生产经营者向渭河干流、支流排放污水的，应当按照法律法规和国家有关规定设置和规范建设排污口。
条件义务
-/
def check_0deb042d1e21_49 : Clause := .duty "企业事业单位和其他生产经营者向渭河干流、支流排放污水的" "" "按照法律法规和国家有关规定设置和规范建设排污口"
theorem rule_0deb042d1e21_49 (f : Key → Fact) :
    evaluate check_0deb042d1e21_49 f = .opposed ↔ Opposed check_0deb042d1e21_49 f :=
  opposed_iff _ _
example : probes check_0deb042d1e21_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
