import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第二十二条（节选）　以招标、拍卖、挂牌、协议等方式出让城市地下空间建设用地使用权的，根据土地估价结果、产业政策和土地市场等情况确定出让起始价，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_54790fd5b64a_22 : Rule := ⟨"以招标、拍卖、挂牌、协议等方式出让城市地下空间建设用地使用权的，根据土地估价结果、产业政策和土地市场等情况确定出让起始价，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_54790fd5b64a_22 (e : Evidence) : review check_54790fd5b64a_22 e = .met ↔ inOrder check_54790fd5b64a_22 e :=
  ordered_iff check_54790fd5b64a_22 e
example : tests check_54790fd5b64a_22 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第二十五条（节选）　市区主要道路行道树的更新、树种的选择，由市园林绿化主管部门向社会公布，公开听取意见，并会同相关管理单位组织听证或者论证，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_8d4a2f4ec2d1_25 : Rule := ⟨"市区主要道路行道树的更新、树种的选择，由市园林绿化主管部门向社会公布，公开听取意见，并会同相关管理单位组织听证或者论证，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_8d4a2f4ec2d1_25 (e : Evidence) : review check_8d4a2f4ec2d1_25 e = .met ↔ inOrder check_8d4a2f4ec2d1_25 e :=
  ordered_iff check_8d4a2f4ec2d1_25 e
example : tests check_8d4a2f4ec2d1_25 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第二十三条（节选）　市水行政主管部门拟定市级管理的河道名录，报市人民政府批准后公布。
报批后单项程序核对
-/
def check_1e49854159e3_23 : Rule := ⟨"市水行政主管部门拟定市级管理的河道名录，", "报", "市人民政府", .approval, .publish, none⟩
theorem rule_1e49854159e3_23 (e : Evidence) : review check_1e49854159e3_23 e = .met ↔ inOrder check_1e49854159e3_23 e :=
  ordered_iff check_1e49854159e3_23 e
example : tests check_1e49854159e3_23 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第九条（节选）　市、县（市）、铜山区、贾汪区人民政府发展改革部门应当会同同级水行政主管部门依据本行政区域年度用水总量和强度控制指标，制定年度用水计划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_0ff0dd7d5023_9 : Rule := ⟨"市、县（市）、铜山区、贾汪区人民政府发展改革部门应当会同同级水行政主管部门依据本行政区域年度用水总量和强度控制指标，制定年度用水计划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_0ff0dd7d5023_9 (e : Evidence) : review check_0ff0dd7d5023_9 e = .met ↔ inOrder check_0ff0dd7d5023_9 e :=
  ordered_iff check_0ff0dd7d5023_9 e
example : tests check_0ff0dd7d5023_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
