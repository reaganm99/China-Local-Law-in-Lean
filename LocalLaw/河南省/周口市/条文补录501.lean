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

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文节选
第二十七条（节选）　游览结束后，应当自行清理果皮、烟蒂、塑料制品、一次性餐食（饮料）、餐具等废弃物。
阶段义务
-/
def check_e469d20e0ef2_27 : Clause := .duty "游览结束后" "" "自行清理果皮、烟蒂、塑料制品、一次性餐食（饮料）、餐具等废弃物"
theorem rule_e469d20e0ef2_27 (f : Key → Fact) :
    evaluate check_e469d20e0ef2_27 f = .opposed ↔ Opposed check_e469d20e0ef2_27 f :=
  opposed_iff _ _
example : probes check_e469d20e0ef2_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第十八条（节选）　新建、改建、扩建道路时，应当按照国家标准同步规划、设计、建设地下管线。
阶段义务
-/
def check_36b59f62c8a6_18 : Clause := .duty "新建、改建、扩建道路时" "" "按照国家标准同步规划、设计、建设地下管线"
theorem rule_36b59f62c8a6_18 (f : Key → Fact) :
    evaluate check_36b59f62c8a6_18 f = .opposed ↔ Opposed check_36b59f62c8a6_18 f :=
  opposed_iff _ _
example : probes check_36b59f62c8a6_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第三十一条（节选）　新区开发、旧区改造时，应当按照环境卫生专项规划及设置标准配套建设环境卫生设施。
阶段义务
-/
def check_36b59f62c8a6_31 : Clause := .duty "新区开发、旧区改造时" "" "按照环境卫生专项规划及设置标准配套建设环境卫生设施"
theorem rule_36b59f62c8a6_31 (f : Key → Fact) :
    evaluate check_36b59f62c8a6_31 f = .opposed ↔ Opposed check_36b59f62c8a6_31 f :=
  opposed_iff _ _
example : probes check_36b59f62c8a6_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《周口市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a
原文节选
第八条（节选）　水资源综合规划和专项规划经批准后，应当严格执行。
阶段义务
-/
def check_15da487a9699_8 : Clause := .duty "水资源综合规划和专项规划经批准后" "" "严格执行"
theorem rule_15da487a9699_8 (f : Key → Fact) :
    evaluate check_15da487a9699_8 f = .opposed ↔ Opposed check_15da487a9699_8 f :=
  opposed_iff _ _
example : probes check_15da487a9699_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第十八条（节选）　行政审批部门办理有关手续时，应当事先征求港航管理部门意见。
阶段义务
-/
def check_d8893af754f2_18 : Clause := .duty "行政审批部门办理有关手续时" "" "事先征求港航管理部门意见"
theorem rule_d8893af754f2_18 (f : Key → Fact) :
    evaluate check_d8893af754f2_18 f = .opposed ↔ Opposed check_d8893af754f2_18 f :=
  opposed_iff _ _
example : probes check_d8893af754f2_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第四十八条（节选）　船舶事故发生时，应当及时报告事故发生地港航管理部门。
阶段义务
-/
def check_d8893af754f2_48 : Clause := .duty "船舶事故发生时" "" "及时报告事故发生地港航管理部门"
theorem rule_d8893af754f2_48 (f : Key → Fact) :
    evaluate check_d8893af754f2_48 f = .opposed ↔ Opposed check_d8893af754f2_48 f :=
  opposed_iff _ _
example : probes check_d8893af754f2_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《周口市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764
原文节选
第十一条（节选）　新安装的电梯交付使用前，建设单位应当会同电信运营企业完成电梯轿厢和井道的移动通信信号有效覆盖。
阶段义务
-/
def check_088736a29cc9_11 : Clause := .duty "新安装的电梯交付使用前" "建设单位" "会同电信运营企业完成电梯轿厢和井道的移动通信信号有效覆盖"
theorem rule_088736a29cc9_11 (f : Key → Fact) :
    evaluate check_088736a29cc9_11 f = .opposed ↔ Opposed check_088736a29cc9_11 f :=
  opposed_iff _ _
example : probes check_088736a29cc9_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第四十二条（节选）　农高区内的高标准农田建成并验收合格后，市、县人民政府应当与管委会办理移交手续。
阶段义务
-/
def check_35dabc10bc83_42 : Clause := .duty "农高区内的高标准农田建成并验收合格后" "市、县人民政府" "与管委会办理移交手续"
theorem rule_35dabc10bc83_42 (f : Key → Fact) :
    evaluate check_35dabc10bc83_42 f = .opposed ↔ Opposed check_35dabc10bc83_42 f :=
  opposed_iff _ _
example : probes check_35dabc10bc83_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
