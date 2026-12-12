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

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第四十二条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_0bcc604ae9f4_42 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_0bcc604ae9f4_42 (f : Key → Fact) :
    evaluate check_0bcc604ae9f4_42 f = .opposed ↔ Opposed check_0bcc604ae9f4_42 f :=
  opposed_iff _ _
example : probes check_0bcc604ae9f4_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第四十九条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_0bcc604ae9f4_49 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_0bcc604ae9f4_49 (f : Key → Fact) :
    evaluate check_0bcc604ae9f4_49 f = .opposed ↔ Opposed check_0bcc604ae9f4_49 f :=
  opposed_iff _ _
example : probes check_0bcc604ae9f4_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第二十条（节选）　未经市、县（市）区人民政府批准，供热单位不得推迟供热或者提前停热。
批准或同意等前提
-/
def check_1c75d3640d9e_20 : Clause := .ban "未经市、县（市）区人民政府批准" "供热单位" "推迟供热或者提前停热"
theorem rule_1c75d3640d9e_20 (f : Key → Fact) :
    evaluate check_1c75d3640d9e_20 f = .opposed ↔ Opposed check_1c75d3640d9e_20 f :=
  opposed_iff _ _
example : probes check_1c75d3640d9e_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第三十七条（节选）　应急处置期间，公安、交通等有关部门应当予以配合。
阶段义务
-/
def check_1c75d3640d9e_37 : Clause := .duty "应急处置期间" "公安、交通等有关部门" "予以配合"
theorem rule_1c75d3640d9e_37 (f : Key → Fact) :
    evaluate check_1c75d3640d9e_37 f = .opposed ↔ Opposed check_1c75d3640d9e_37 f :=
  opposed_iff _ _
example : probes check_1c75d3640d9e_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文节选
第二十六条（节选）　在城市开发建设过程中，不得减少现有公共厕所数量和面积。
阶段禁止
-/
def check_b26aa68bdaf5_26 : Clause := .ban "在城市开发建设过程中" "" "减少现有公共厕所数量和面积"
theorem rule_b26aa68bdaf5_26 (f : Key → Fact) :
    evaluate check_b26aa68bdaf5_26 f = .opposed ↔ Opposed check_b26aa68bdaf5_26 f :=
  opposed_iff _ _
example : probes check_b26aa68bdaf5_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第十二条（节选）　未达到国家大气环境质量标准时，市人民政府应当依法编制大气环境质量限期达标规划并组织实施。
阶段义务
-/
def check_326ad5b7b7fa_12 : Clause := .duty "未达到国家大气环境质量标准时" "市人民政府" "依法编制大气环境质量限期达标规划并组织实施"
theorem rule_326ad5b7b7fa_12 (f : Key → Fact) :
    evaluate check_326ad5b7b7fa_12 f = .opposed ↔ Opposed check_326ad5b7b7fa_12 f :=
  opposed_iff _ _
example : probes check_326ad5b7b7fa_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第二十一条（节选）　生态环境主管部门和其他负有大气环境保护监督管理职责的部门接到举报后，应当按照规定进行登记、核实并处理。
阶段义务
-/
def check_326ad5b7b7fa_21 : Clause := .duty "生态环境主管部门和其他负有大气环境保护监督管理职责的部门接到举报后" "" "按照规定进行登记、核实并处理"
theorem rule_326ad5b7b7fa_21 (f : Key → Fact) :
    evaluate check_326ad5b7b7fa_21 f = .opposed ↔ Opposed check_326ad5b7b7fa_21 f :=
  opposed_iff _ _
example : probes check_326ad5b7b7fa_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第十七条（节选）　在接到举报后，应当按照规定进行登记、核实并处理。
阶段义务
-/
def check_9fe317f3f6e9_17 : Clause := .duty "在接到举报后" "" "按照规定进行登记、核实并处理"
theorem rule_9fe317f3f6e9_17 (f : Key → Fact) :
    evaluate check_9fe317f3f6e9_17 f = .opposed ↔ Opposed check_9fe317f3f6e9_17 f :=
  opposed_iff _ _
example : probes check_9fe317f3f6e9_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
