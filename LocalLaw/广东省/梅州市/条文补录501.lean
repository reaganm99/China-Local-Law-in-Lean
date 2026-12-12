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

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第三十二条（节选）　监督管理单位接到举报后，应当及时处理。
阶段义务
-/
def check_cf4c0f4f1741_32 : Clause := .duty "监督管理单位接到举报后" "" "及时处理"
theorem rule_cf4c0f4f1741_32 (f : Key → Fact) :
    evaluate check_cf4c0f4f1741_32 f = .opposed ↔ Opposed check_cf4c0f4f1741_32 f :=
  opposed_iff _ _
example : probes check_cf4c0f4f1741_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第十三条（节选）　立法建议项目列入市人民代表大会常务委员会立法规划和年度立法计划前，应当进行立项论证。
阶段义务
-/
def check_91a94061c1d1_13 : Clause := .duty "立法建议项目列入市人民代表大会常务委员会立法规划和年度立法计划前" "" "进行立项论证"
theorem rule_91a94061c1d1_13 (f : Key → Fact) :
    evaluate check_91a94061c1d1_13 f = .opposed ↔ Opposed check_91a94061c1d1_13 f :=
  opposed_iff _ _
example : probes check_91a94061c1d1_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第五十一条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_91a94061c1d1_51 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_91a94061c1d1_51 (f : Key → Fact) :
    evaluate check_91a94061c1d1_51 f = .opposed ↔ Opposed check_91a94061c1d1_51 f :=
  opposed_iff _ _
example : probes check_91a94061c1d1_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第二十三条（节选）　未经市容和环境卫生行政主管部门或者其他有关部门批准，任何单位和个人不得擅自在城市建筑物、设施上张挂、张贴宣传品等。
批准或同意等前提
-/
def check_e4f9fb83b21e_23 : Clause := .ban "未经市容和环境卫生行政主管部门或者其他有关部门批准" "任何单位和个人" "擅自在城市建筑物、设施上张挂、张贴宣传品等"
theorem rule_e4f9fb83b21e_23 (f : Key → Fact) :
    evaluate check_e4f9fb83b21e_23 f = .opposed ↔ Opposed check_e4f9fb83b21e_23 f :=
  opposed_iff _ _
example : probes check_e4f9fb83b21e_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《梅州市客家菜传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f91382d41f6c
原文节选
第四条（节选）　市、县级人民政府有关主管部门在制定客家菜传承发展有关政策措施时，应当听取餐饮、食品等相关行业协会、客家菜企业和从业人员的意见。
阶段义务
-/
def check_825d5d748cb5_4 : Clause := .duty "市、县级人民政府有关主管部门在制定客家菜传承发展有关政策措施时" "" "听取餐饮、食品等相关行业协会、客家菜企业和从业人员的意见"
theorem rule_825d5d748cb5_4 (f : Key → Fact) :
    evaluate check_825d5d748cb5_4 f = .opposed ↔ Opposed check_825d5d748cb5_4 f :=
  opposed_iff _ _
example : probes check_825d5d748cb5_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
