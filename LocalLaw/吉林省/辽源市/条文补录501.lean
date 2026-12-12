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

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第十六条（节选）　城乡规划、土地管理部门在审批建设项目用地时，应当保证热源厂、热力站、中继泵站和供热管线的建设用地。
阶段义务
-/
def check_8899824e13c3_16 : Clause := .duty "城乡规划、土地管理部门在审批建设项目用地时" "" "保证热源厂、热力站、中继泵站和供热管线的建设用地"
theorem rule_8899824e13c3_16 (f : Key → Fact) :
    evaluate check_8899824e13c3_16 f = .opposed ↔ Opposed check_8899824e13c3_16 f :=
  opposed_iff _ _
example : probes check_8899824e13c3_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第二十六条（节选）　供热期内或者热用户的用热权益不能得到有效保障时，供热经营企业不得退出或者部分退出供热经营活动。
阶段禁止
-/
def check_8899824e13c3_26 : Clause := .ban "供热期内或者热用户的用热权益不能得到有效保障时" "供热经营企业" "退出或者部分退出供热经营活动"
theorem rule_8899824e13c3_26 (f : Key → Fact) :
    evaluate check_8899824e13c3_26 f = .opposed ↔ Opposed check_8899824e13c3_26 f :=
  opposed_iff _ _
example : probes check_8899824e13c3_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第三十五条（节选）　价格主管部门在确定和调整城市供热销售价格时，应当依据相关法律、法规规定和程序开展。
阶段义务
-/
def check_8899824e13c3_35 : Clause := .duty "价格主管部门在确定和调整城市供热销售价格时" "" "依据相关法律、法规规定和程序开展"
theorem rule_8899824e13c3_35 (f : Key → Fact) :
    evaluate check_8899824e13c3_35 f = .opposed ↔ Opposed check_8899824e13c3_35 f :=
  opposed_iff _ _
example : probes check_8899824e13c3_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第四十九条（节选）　供热设施发生突发性故障后，供热经营企业应当立即抢修。
阶段义务
-/
def check_8899824e13c3_49 : Clause := .duty "供热设施发生突发性故障后" "供热经营企业" "立即抢修"
theorem rule_8899824e13c3_49 (f : Key → Fact) :
    evaluate check_8899824e13c3_49 f = .opposed ↔ Opposed check_8899824e13c3_49 f :=
  opposed_iff _ _
example : probes check_8899824e13c3_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文节选
第九条（节选）　竣工验收合格后，任何单位和个人不得擅自改变建筑外立面。
阶段禁止
-/
def check_6e7b49deac7d_9 : Clause := .ban "竣工验收合格后" "任何单位和个人" "擅自改变建筑外立面"
theorem rule_6e7b49deac7d_9 (f : Key → Fact) :
    evaluate check_6e7b49deac7d_9 f = .opposed ↔ Opposed check_6e7b49deac7d_9 f :=
  opposed_iff _ _
example : probes check_6e7b49deac7d_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882825815b0fbe
原文节选
第十二条（节选）　建设工程项目配套建设或者体育行政主管部门配建的室外公共体育设施在工程竣工验收后，管理单位应当将设施、器材的名称、地址、服务项目、质检合格证明等相关数据信息向县或者市体育行政主管部门备案。
阶段义务
-/
def check_bb748823ec89_12 : Clause := .duty "建设工程项目配套建设或者体育行政主管部门配建的室外公共体育设施在工程竣工验收后" "管理单位" "将设施、器材的名称、地址、服务项目、质检合格证明等相关数据信息向县或者市体育行政主管部门备案"
theorem rule_bb748823ec89_12 (f : Key → Fact) :
    evaluate check_bb748823ec89_12 f = .opposed ↔ Opposed check_bb748823ec89_12 f :=
  opposed_iff _ _
example : probes check_bb748823ec89_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽源市电动车停放充电消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410b28f5e484a
原文节选
第十条（节选）　新建住宅小区以及其他建设项目在规划、建设时，应当明确并落实电动车停放场所和充电设施的配置要求。
阶段义务
-/
def check_cf05b6d92fd0_10 : Clause := .duty "新建住宅小区以及其他建设项目在规划、建设时" "" "明确并落实电动车停放场所和充电设施的配置要求"
theorem rule_cf05b6d92fd0_10 (f : Key → Fact) :
    evaluate check_cf05b6d92fd0_10 f = .opposed ↔ Opposed check_cf05b6d92fd0_10 f :=
  opposed_iff _ _
example : probes check_cf05b6d92fd0_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
