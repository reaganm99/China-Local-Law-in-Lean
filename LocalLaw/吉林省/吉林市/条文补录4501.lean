import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第五条（节选）　市交通行政管理部门，应当依据全市经济、社会发展总体规划和计划，会同有关部门编制客运出租汽车的发展规划以及客运出租汽车的数量、乘降点及停车场（站）的年度发展计划，报市人民政府批准后执行。
报批后单项程序核对
-/
def check_0c7313950453_5 : Rule := ⟨"市交通行政管理部门，应当依据全市经济、社会发展总体规划和计划，会同有关部门编制客运出租汽车的发展规划以及客运出租汽车的数量、乘降点及停车场（站）的年度发展计划，", "报", "市人民政府", .approval, .execute, none⟩
theorem rule_0c7313950453_5 (e : Evidence) : review check_0c7313950453_5 e = .met ↔ inOrder check_0c7313950453_5 e :=
  ordered_iff check_0c7313950453_5 e
example : tests check_0c7313950453_5 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《吉林市防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7
原文节选
第六条（节选）　松花江、辉发河、饮马河、拉林河、卡岔河流经本市行政区域内河段的防御洪水方案由市人民政府制定，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_79a6d7b4b86b_6 : Rule := ⟨"松花江、辉发河、饮马河、拉林河、卡岔河流经本市行政区域内河段的防御洪水方案由市人民政府制定，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_79a6d7b4b86b_6 (e : Evidence) : review check_79a6d7b4b86b_6 e = .met ↔ inOrder check_79a6d7b4b86b_6 e :=
  ordered_iff check_79a6d7b4b86b_6 e
example : tests check_79a6d7b4b86b_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
