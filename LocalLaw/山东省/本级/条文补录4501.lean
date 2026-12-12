import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第二十三条（节选）　因生源不足、办学条件不符合规定标准等原因，确需撤销或者合并学校的，由县级以上人民政府教育行政部门提出方案，报本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_98ff8c4e68c3_23 : Rule := ⟨"因生源不足、办学条件不符合规定标准等原因，确需撤销或者合并学校的，由县级以上人民政府教育行政部门提出方案，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_98ff8c4e68c3_23 (e : Evidence) : review check_98ff8c4e68c3_23 e = .met ↔ inOrder check_98ff8c4e68c3_23 e :=
  ordered_iff check_98ff8c4e68c3_23 e
example : tests check_98ff8c4e68c3_23 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《山东省地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc10fa1adc
原文节选
第十二条（节选）　承担省、设区的市、县(市、区)三级志书编写任务的部门、企业事业单位和其他组织应当根据地方史志工作规划，明确相关编写单位或者编写人员，拟定编写方案报同级人民政府史志工作机构批准后实施。
报批后单项程序核对
-/
def check_c0ce3d3cc229_12 : Rule := ⟨"承担省、设区的市、县(市、区)三级志书编写任务的部门、企业事业单位和其他组织应当根据地方史志工作规划，明确相关编写单位或者编写人员，拟定编写方案", "报", "同级人民政府史志工作机构", .approval, .implement, none⟩
theorem rule_c0ce3d3cc229_12 (e : Evidence) : review check_c0ce3d3cc229_12 e = .met ↔ inOrder check_c0ce3d3cc229_12 e :=
  ordered_iff check_c0ce3d3cc229_12 e
example : tests check_c0ce3d3cc229_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第五十八条（节选）　设区的市的人民代表大会及其常务委员会制定、修改、废止地方性法规，须报省人民代表大会常务委员会批准后施行。
报批后单项程序核对
-/
def check_0a3ad8d73c99_58 : Rule := ⟨"设区的市的人民代表大会及其常务委员会制定、修改、废止地方性法规，须", "报", "省人民代表大会常务委员会", .approval, .commence, none⟩
theorem rule_0a3ad8d73c99_58 (e : Evidence) : review check_0a3ad8d73c99_58 e = .met ↔ inOrder check_0a3ad8d73c99_58 e :=
  ordered_iff check_0a3ad8d73c99_58 e
example : tests check_0a3ad8d73c99_58 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第十八条（节选）　乡镇行政区域界线的标准画法图，由省民政部门和自然资源主管部门拟定，报省人民政府批准后公布。
报批后单项程序核对
-/
def check_c01ec17fe3ce_18 : Rule := ⟨"乡镇行政区域界线的标准画法图，由省民政部门和自然资源主管部门拟定，", "报", "省人民政府", .approval, .publish, none⟩
theorem rule_c01ec17fe3ce_18 (e : Evidence) : review check_c01ec17fe3ce_18 e = .met ↔ inOrder check_c01ec17fe3ce_18 e :=
  ordered_iff check_c01ec17fe3ce_18 e
example : tests check_c01ec17fe3ce_18 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
