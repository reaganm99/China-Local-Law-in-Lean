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

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第三十九条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_ceb1fe453721_39 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_ceb1fe453721_39 (f : Key → Fact) :
    evaluate check_ceb1fe453721_39 f = .opposed ↔ Opposed check_ceb1fe453721_39 f :=
  opposed_iff _ _
example : probes check_ceb1fe453721_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第四十六条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_ceb1fe453721_46 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_ceb1fe453721_46 (f : Key → Fact) :
    evaluate check_ceb1fe453721_46 f = .opposed ↔ Opposed check_ceb1fe453721_46 f :=
  opposed_iff _ _
example : probes check_ceb1fe453721_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第三十八条（节选）　财政经济委员会进行初步审查时，应当邀请市人民代表大会代表参加。
阶段义务
-/
def check_62d3c5eccecc_38 : Clause := .duty "财政经济委员会进行初步审查时" "" "邀请市人民代表大会代表参加"
theorem rule_62d3c5eccecc_38 (f : Key → Fact) :
    evaluate check_62d3c5eccecc_38 f = .opposed ↔ Opposed check_62d3c5eccecc_38 f :=
  opposed_iff _ _
example : probes check_62d3c5eccecc_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第四十一条（节选）　未经批准，不得调整预算。
批准或同意等前提
-/
def check_62d3c5eccecc_41 : Clause := .ban "未经批准" "" "调整预算"
theorem rule_62d3c5eccecc_41 (f : Key → Fact) :
    evaluate check_62d3c5eccecc_41 f = .opposed ↔ Opposed check_62d3c5eccecc_41 f :=
  opposed_iff _ _
example : probes check_62d3c5eccecc_41 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第四十七条（节选）　大会全体会议选举时，应当设有秘密写票处。
阶段义务
-/
def check_62d3c5eccecc_47 : Clause := .duty "大会全体会议选举时" "" "设有秘密写票处"
theorem rule_62d3c5eccecc_47 (f : Key → Fact) :
    evaluate check_62d3c5eccecc_47 f = .opposed ↔ Opposed check_62d3c5eccecc_47 f :=
  opposed_iff _ _
example : probes check_62d3c5eccecc_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第三十条（节选）　在乡、村庄规划区内建设工程竣工交付使用前，建设单位或者个人应当向原核发部门申请办理规划核实手续。
阶段义务
-/
def check_afed4ad3c930_30 : Clause := .duty "在乡、村庄规划区内建设工程竣工交付使用前" "建设单位或者个人" "向原核发部门申请办理规划核实手续"
theorem rule_afed4ad3c930_30 (f : Key → Fact) :
    evaluate check_afed4ad3c930_30 f = .opposed ↔ Opposed check_afed4ad3c930_30 f :=
  opposed_iff _ _
example : probes check_afed4ad3c930_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第二十二条（节选）　未经市、县人民政府批准，供热单位不得推迟供热或者提前停热。
批准或同意等前提
-/
def check_428261599381_22 : Clause := .ban "未经市、县人民政府批准" "供热单位" "推迟供热或者提前停热"
theorem rule_428261599381_22 (f : Key → Fact) :
    evaluate check_428261599381_22 f = .opposed ↔ Opposed check_428261599381_22 f :=
  opposed_iff _ _
example : probes check_428261599381_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第四十条（节选）　应急处置期间，公安、交通、城乡建设、水务等有关部门应当予以配合。
阶段义务
-/
def check_428261599381_40 : Clause := .duty "应急处置期间" "公安、交通、城乡建设、水务等有关部门" "予以配合"
theorem rule_428261599381_40 (f : Key → Fact) :
    evaluate check_428261599381_40 f = .opposed ↔ Opposed check_428261599381_40 f :=
  opposed_iff _ _
example : probes check_428261599381_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
