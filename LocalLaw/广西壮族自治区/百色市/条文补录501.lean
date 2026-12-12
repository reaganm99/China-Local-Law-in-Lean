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

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第三十一条（节选）　流域内航运枢纽工程、水电站取水量、取水方式发生重大变更时，应当重新核定最小下泄生态流量。
阶段义务
-/
def check_61ffad8d2e7d_31 : Clause := .duty "流域内航运枢纽工程、水电站取水量、取水方式发生重大变更时" "" "重新核定最小下泄生态流量"
theorem rule_61ffad8d2e7d_31 (f : Key → Fact) :
    evaluate check_61ffad8d2e7d_31 f = .opposed ↔ Opposed check_61ffad8d2e7d_31 f :=
  opposed_iff _ _
example : probes check_61ffad8d2e7d_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文节选
第十条（节选）　自然资源行政主管部门出具建设用地规划条件时，应当明确绿地率等指标。
阶段义务
-/
def check_b254d3e25eaa_10 : Clause := .duty "自然资源行政主管部门出具建设用地规划条件时" "" "明确绿地率等指标"
theorem rule_b254d3e25eaa_10 (f : Key → Fact) :
    evaluate check_b254d3e25eaa_10 f = .opposed ↔ Opposed check_b254d3e25eaa_10 f :=
  opposed_iff _ _
example : probes check_b254d3e25eaa_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文节选
第十一条（节选）　建设单位向自然资源行政主管部门报送建设工程设计方案时，应当同时报送附属绿化工程设计方案。
阶段义务
-/
def check_b254d3e25eaa_11 : Clause := .duty "建设单位向自然资源行政主管部门报送建设工程设计方案时" "" "同时报送附属绿化工程设计方案"
theorem rule_b254d3e25eaa_11 (f : Key → Fact) :
    evaluate check_b254d3e25eaa_11 f = .opposed ↔ Opposed check_b254d3e25eaa_11 f :=
  opposed_iff _ _
example : probes check_b254d3e25eaa_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文节选
第十三条（节选）　未经许可，任何单位和个人不得占用城市道路、桥涵、人行天桥、广场、公园、河堤步道等公共场所或者在道路规划红线、现状道路边线与建筑物外缘之间的开放式场地从事商品宣传促销、摆摊兜售等经营活动。
批准或同意等前提
-/
def check_5e148edcf900_13 : Clause := .ban "未经许可" "任何单位和个人" "占用城市道路、桥涵、人行天桥、广场、公园、河堤步道等公共场所或者在道路规划红线、现状道路边线与建筑物外缘之间的开放式场地从事商品宣传促销、摆摊兜售等经营活动"
theorem rule_5e148edcf900_13 (f : Key → Fact) :
    evaluate check_5e148edcf900_13 f = .opposed ↔ Opposed check_5e148edcf900_13 f :=
  opposed_iff _ _
example : probes check_5e148edcf900_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文节选
第二十三条（节选）　旧石器时代遗址出现险情或者存在重大安全隐患需要采取保护措施时，遗址所在地县（市、区）文物行政主管部门应当及时启动应急预案并向县（市、区）人民政府和市文物行政主管部门报告。
阶段义务
-/
def check_751e73347d25_23 : Clause := .duty "旧石器时代遗址出现险情或者存在重大安全隐患需要采取保护措施时" "遗址所在地县（市、区）文物行政主管部门" "及时启动应急预案并向县（市、区）人民政府和市文物行政主管部门报告"
theorem rule_751e73347d25_23 (f : Key → Fact) :
    evaluate check_751e73347d25_23 f = .opposed ↔ Opposed check_751e73347d25_23 f :=
  opposed_iff _ _
example : probes check_751e73347d25_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《百色市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a255dc4127fb9
原文节选
第八条（节选）　市、县（市、区）人民政府自然资源主管部门在供应建设工程项目用地时，应当将详细规划中海绵城市建设有关内容纳入规划条件。
阶段义务
-/
def check_0201aaa4c06d_8 : Clause := .duty "市、县（市、区）人民政府自然资源主管部门在供应建设工程项目用地时" "" "将详细规划中海绵城市建设有关内容纳入规划条件"
theorem rule_0201aaa4c06d_8 (f : Key → Fact) :
    evaluate check_0201aaa4c06d_8 f = .opposed ↔ Opposed check_0201aaa4c06d_8 f :=
  opposed_iff _ _
example : probes check_0201aaa4c06d_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第四十六条（节选）　法制委员会与有关的专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_a34a827487c2_46 : Clause := .duty "法制委员会与有关的专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_a34a827487c2_46 (f : Key → Fact) :
    evaluate check_a34a827487c2_46 f = .opposed ↔ Opposed check_a34a827487c2_46 f :=
  opposed_iff _ _
example : probes check_a34a827487c2_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
