import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文节选
第五条（节选）　市、县（市）区民政部门应当依据城乡规划，结合当地自然地理特征、历史沿革、人文背景和城乡建设现状、特点，编制和调整本辖区地名规划，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_9a81fb0719e0_5 : Rule := ⟨"市、县（市）区民政部门应当依据城乡规划，结合当地自然地理特征、历史沿革、人文背景和城乡建设现状、特点，编制和调整本辖区地名规划，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_9a81fb0719e0_5 (e : Evidence) : review check_9a81fb0719e0_5 e = .met ↔ inOrder check_9a81fb0719e0_5 e :=
  ordered_iff check_9a81fb0719e0_5 e
example : tests check_9a81fb0719e0_5 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第九条（节选）　市节约用水行政主管部门根据城市水长期供求计划和水资源统筹规划，制定城市年度用水计划，经市水行政主管部门签署意见，报市人民政府批准后施行。
报批后单项程序核对
-/
def check_fcab172d4a99_9 : Rule := ⟨"市节约用水行政主管部门根据城市水长期供求计划和水资源统筹规划，制定城市年度用水计划，经市水行政主管部门签署意见，", "报", "市人民政府", .approval, .commence, none⟩
theorem rule_fcab172d4a99_9 (e : Evidence) : review check_fcab172d4a99_9 e = .met ↔ inOrder check_fcab172d4a99_9 e :=
  ordered_iff check_fcab172d4a99_9 e
example : tests check_fcab172d4a99_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第二十二条（节选）　市、县（市）和双阳区、九台区水行政主管部门应当根据上一级人民政府节约用水规划以及当地经济社会发展需求、水资源状况和水资源综合规划，会同有关主管部门组织编制本辖区节约用水规划，报同级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_3cc866b87cd9_22 : Rule := ⟨"市、县（市）和双阳区、九台区水行政主管部门应当根据上一级人民政府节约用水规划以及当地经济社会发展需求、水资源状况和水资源综合规划，会同有关主管部门组织编制本辖区节约用水规划，", "报", "同级人民政府", .approval, .organize, none⟩
theorem rule_3cc866b87cd9_22 (e : Evidence) : review check_3cc866b87cd9_22 e = .met ↔ inOrder check_3cc866b87cd9_22 e :=
  ordered_iff check_3cc866b87cd9_22 e
example : tests check_3cc866b87cd9_22 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第十一条（节选）　分散式饮用水水源保护范围（以下简称保护范围）的划定或者调整方案，由乡（镇）人民政府、街道办事处委托具有相应技术能力的第三方编制，由县（市）区生态环境部门会同水行政等部门审核论证，报县（市）或者区人民政府批准后组织实施。
报批后单项程序核对
-/
def check_5c11ad1a5271_11 : Rule := ⟨"分散式饮用水水源保护范围（以下简称保护范围）的划定或者调整方案，由乡（镇）人民政府、街道办事处委托具有相应技术能力的第三方编制，由县（市）区生态环境部门会同水行政等部门审核论证，", "报", "县（市）或者区人民政府", .approval, .organize, none⟩
theorem rule_5c11ad1a5271_11 (e : Evidence) : review check_5c11ad1a5271_11 e = .met ↔ inOrder check_5c11ad1a5271_11 e :=
  ordered_iff check_5c11ad1a5271_11 e
example : tests check_5c11ad1a5271_11 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
