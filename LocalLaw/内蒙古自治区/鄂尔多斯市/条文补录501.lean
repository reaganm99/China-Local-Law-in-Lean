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

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第二十一条（节选）　市、旗区人民政府在土地出让、划拨前，应当依法事先报请自治区人民政府文物行政部门进行考古调查、勘探。
阶段义务
-/
def check_d45f46b5e009_21 : Clause := .duty "市、旗区人民政府在土地出让、划拨前" "" "依法事先报请自治区人民政府文物行政部门进行考古调查、勘探"
theorem rule_d45f46b5e009_21 (f : Key → Fact) :
    evaluate check_d45f46b5e009_21 f = .opposed ↔ Opposed check_d45f46b5e009_21 f :=
  opposed_iff _ _
example : probes check_d45f46b5e009_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第九条（节选）　编制城镇国土空间详细规划和中小学校、幼儿园布局专项规划时，应当优先预留足量、适宜的中小学校、幼儿园建设用地。
阶段义务
-/
def check_b76a7efce8a9_9 : Clause := .duty "编制城镇国土空间详细规划和中小学校、幼儿园布局专项规划时" "" "优先预留足量、适宜的中小学校、幼儿园建设用地"
theorem rule_b76a7efce8a9_9 (f : Key → Fact) :
    evaluate check_b76a7efce8a9_9 f = .opposed ↔ Opposed check_b76a7efce8a9_9 f :=
  opposed_iff _ _
example : probes check_b76a7efce8a9_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第十一条（节选）　各有关机关或者部门提出立法建议项目时，应当同时提出立法建议项目草案及其说明。
阶段义务
-/
def check_9a8ce6c14dde_11 : Clause := .duty "各有关机关或者部门提出立法建议项目时" "" "同时提出立法建议项目草案及其说明"
theorem rule_9a8ce6c14dde_11 (f : Key → Fact) :
    evaluate check_9a8ce6c14dde_11 f = .opposed ↔ Opposed check_9a8ce6c14dde_11 f :=
  opposed_iff _ _
example : probes check_9a8ce6c14dde_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第十四条（节选）　立法计划公布后，起草单位、提案人、调研单位应当遵照执行。
阶段义务
-/
def check_9a8ce6c14dde_14 : Clause := .duty "立法计划公布后" "起草单位、提案人、调研单位" "遵照执行"
theorem rule_9a8ce6c14dde_14 (f : Key → Fact) :
    evaluate check_9a8ce6c14dde_14 f = .opposed ↔ Opposed check_9a8ce6c14dde_14 f :=
  opposed_iff _ _
example : probes check_9a8ce6c14dde_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文节选
第九条（节选）　在城市新区开发、旧区改造和城市道路建设时，应当同时规划建设公共停车场。
阶段义务
-/
def check_445459cded0a_9 : Clause := .duty "在城市新区开发、旧区改造和城市道路建设时" "" "同时规划建设公共停车场"
theorem rule_445459cded0a_9 (f : Key → Fact) :
    evaluate check_445459cded0a_9 f = .opposed ↔ Opposed check_445459cded0a_9 f :=
  opposed_iff _ _
example : probes check_445459cded0a_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第五十一条（节选）　老年人患病住院治疗期间，其子女所在单位应当给予其陪护假。
阶段义务
-/
def check_9f28d338bd12_51 : Clause := .duty "老年人患病住院治疗期间" "其子女所在单位" "给予其陪护假"
theorem rule_9f28d338bd12_51 (f : Key → Fact) :
    evaluate check_9f28d338bd12_51 f = .opposed ↔ Opposed check_9f28d338bd12_51 f :=
  opposed_iff _ _
example : probes check_9f28d338bd12_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第二十五条（节选）　在设计中和施工前，建设单位应当采取保护措施。
阶段义务
-/
def check_0e45be31b32d_25 : Clause := .duty "在设计中和施工前" "建设单位" "采取保护措施"
theorem rule_0e45be31b32d_25 (f : Key → Fact) :
    evaluate check_0e45be31b32d_25 f = .opposed ↔ Opposed check_0e45be31b32d_25 f :=
  opposed_iff _ _
example : probes check_0e45be31b32d_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
原文节选
第九条（节选）　市、旗区人民政府自然资源部门在供应城市建设用地时，应当依据详细规划将海绵城市建设主要指标纳入规划条件。
阶段义务
-/
def check_3c3d3079b2da_9 : Clause := .duty "市、旗区人民政府自然资源部门在供应城市建设用地时" "" "依据详细规划将海绵城市建设主要指标纳入规划条件"
theorem rule_3c3d3079b2da_9 (f : Key → Fact) :
    evaluate check_3c3d3079b2da_9 f = .opposed ↔ Opposed check_3c3d3079b2da_9 f :=
  opposed_iff _ _
example : probes check_3c3d3079b2da_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第三十一条（节选）　工业项目具备使用非常规水资源条件时，市、旗区人民政府水行政主管部门应当优先配置。
阶段义务
-/
def check_acf0f3999ed2_31 : Clause := .duty "工业项目具备使用非常规水资源条件时" "市、旗区人民政府水行政主管部门" "优先配置"
theorem rule_acf0f3999ed2_31 (f : Key → Fact) :
    evaluate check_acf0f3999ed2_31 f = .opposed ↔ Opposed check_acf0f3999ed2_31 f :=
  opposed_iff _ _
example : probes check_acf0f3999ed2_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第十五条（节选）　电梯投入使用前，应当确定电梯使用管理单位。
阶段义务
-/
def check_7071c553e9c2_15 : Clause := .duty "电梯投入使用前" "" "确定电梯使用管理单位"
theorem rule_7071c553e9c2_15 (f : Key → Fact) :
    evaluate check_7071c553e9c2_15 f = .opposed ↔ Opposed check_7071c553e9c2_15 f :=
  opposed_iff _ _
example : probes check_7071c553e9c2_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第四十条（节选）　电梯维护保养单位接到电梯困人故障或者事故通知后，维护保养人员应当在三十分钟内抵达现场实施救援。
阶段义务
-/
def check_7071c553e9c2_40 : Clause := .duty "电梯维护保养单位接到电梯困人故障或者事故通知后" "维护保养人员" "在三十分钟内抵达现场实施救援"
theorem rule_7071c553e9c2_40 (f : Key → Fact) :
    evaluate check_7071c553e9c2_40 f = .opposed ↔ Opposed check_7071c553e9c2_40 f :=
  opposed_iff _ _
example : probes check_7071c553e9c2_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第四十一条（节选）　维护保养单位无法实施救援或者电梯发生事故后，消防救援机构应当立即派出救援人员赶赴现场实施救援。
阶段义务
-/
def check_7071c553e9c2_41 : Clause := .duty "维护保养单位无法实施救援或者电梯发生事故后" "消防救援机构" "立即派出救援人员赶赴现场实施救援"
theorem rule_7071c553e9c2_41 (f : Key → Fact) :
    evaluate check_7071c553e9c2_41 f = .opposed ↔ Opposed check_7071c553e9c2_41 f :=
  opposed_iff _ _
example : probes check_7071c553e9c2_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第九条（节选）　河道管理范围划定后，应当设立界桩。
阶段义务
-/
def check_149fc2916d13_9 : Clause := .duty "河道管理范围划定后" "" "设立界桩"
theorem rule_149fc2916d13_9 (f : Key → Fact) :
    evaluate check_149fc2916d13_9 f = .opposed ↔ Opposed check_149fc2916d13_9 f :=
  opposed_iff _ _
example : probes check_149fc2916d13_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
