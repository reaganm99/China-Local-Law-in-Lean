import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第四条（节选）　公园广场名录、类别和等级的确定和调整，由市园林绿化主管部门根据相关规范和标准提出意见，报市人民政府批准后公布。
报批后单项程序核对
-/
def check_fdcc39418e9d_4 : Rule := ⟨"公园广场名录、类别和等级的确定和调整，由市园林绿化主管部门根据相关规范和标准提出意见，", "报", "市人民政府", .approval, .publish, none⟩
theorem rule_fdcc39418e9d_4 (e : Evidence) : review check_fdcc39418e9d_4 e = .met ↔ inOrder check_fdcc39418e9d_4 e :=
  ordered_iff check_fdcc39418e9d_4 e
example : tests check_fdcc39418e9d_4 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第十六条（节选）　历史地段、历史建筑由市住房和城乡建设主管部门在征求利害关系人意见后，联合市文物主管部门、城乡规划主管部门初审，经组织专家论证、公示等程序，报市人民政府批准后公布。
报批后单项程序核对
-/
def check_9134ee6f3886_16 : Rule := ⟨"历史地段、历史建筑由市住房和城乡建设主管部门在征求利害关系人意见后，联合市文物主管部门、城乡规划主管部门初审，经组织专家论证、公示等程序，", "报", "市人民政府", .approval, .publish, none⟩
theorem rule_9134ee6f3886_16 (e : Evidence) : review check_9134ee6f3886_16 e = .met ↔ inOrder check_9134ee6f3886_16 e :=
  ordered_iff check_9134ee6f3886_16 e
example : tests check_9134ee6f3886_16 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
