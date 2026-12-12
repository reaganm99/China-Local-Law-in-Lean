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

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第三十九条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_0e62c40738f6_39 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_0e62c40738f6_39 (f : Key → Fact) :
    evaluate check_0e62c40738f6_39 f = .opposed ↔ Opposed check_0e62c40738f6_39 f :=
  opposed_iff _ _
example : probes check_0e62c40738f6_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文节选
第十三条（节选）　未经许可，任何单位和个人不得设置户外广告。
批准或同意等前提
-/
def check_4cf09c1a358b_13 : Clause := .ban "未经许可" "任何单位和个人" "设置户外广告"
theorem rule_4cf09c1a358b_13 (f : Key → Fact) :
    evaluate check_4cf09c1a358b_13 f = .opposed ↔ Opposed check_4cf09c1a358b_13 f :=
  opposed_iff _ _
example : probes check_4cf09c1a358b_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第十三条（节选）　工程竣工验收时，应当有水行政主管部门参加。
阶段义务
-/
def check_749cfb72197b_13 : Clause := .duty "工程竣工验收时" "" "有水行政主管部门参加"
theorem rule_749cfb72197b_13 (f : Key → Fact) :
    evaluate check_749cfb72197b_13 f = .opposed ↔ Opposed check_749cfb72197b_13 f :=
  opposed_iff _ _
example : probes check_749cfb72197b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
