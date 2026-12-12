import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第五条（节选）　专家咨询委员会的组织形式和工作规程，由市人民政府发展和改革部门拟定，报市人民政府同意后公布实施。
报批后两项程序核对
-/
def check_cc0a9c3d7703_5 : Rule := ⟨"专家咨询委员会的组织形式和工作规程，由市人民政府发展和改革部门拟定，", "报", "市人民政府", .consent, .publish, some .implement⟩
theorem rule_cc0a9c3d7703_5 (e : Evidence) : review check_cc0a9c3d7703_5 e = .met ↔ inOrder check_cc0a9c3d7703_5 e :=
  ordered_iff check_cc0a9c3d7703_5 e
example : tests check_cc0a9c3d7703_5 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第十一条（节选）　园林部门会同有关部门依据国土空间总体规划组织编制公园体系规划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_89b2e074d9b3_11 : Rule := ⟨"园林部门会同有关部门依据国土空间总体规划组织编制公园体系规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_89b2e074d9b3_11 (e : Evidence) : review check_89b2e074d9b3_11 e = .met ↔ inOrder check_89b2e074d9b3_11 e :=
  ordered_iff check_89b2e074d9b3_11 e
example : tests check_89b2e074d9b3_11 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
原文节选
第六条（节选）　再生资源回收管理部门会同县级以上人民政府发展改革、工业和信息化、自然资源和规划、生态环境、住房城乡建设、城市管理综合行政执法等行政部门，按照职责权限组织编制再生资源回收体系建设规划，并报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_ec3a1caf3f7f_6 : Rule := ⟨"再生资源回收管理部门会同县级以上人民政府发展改革、工业和信息化、自然资源和规划、生态环境、住房城乡建设、城市管理综合行政执法等行政部门，按照职责权限组织编制再生资源回收体系建设规划，并", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_ec3a1caf3f7f_6 (e : Evidence) : review check_ec3a1caf3f7f_6 e = .met ↔ inOrder check_ec3a1caf3f7f_6 e :=
  ordered_iff check_ec3a1caf3f7f_6 e
example : tests check_ec3a1caf3f7f_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第七条（节选）　县级以上道路运输管理机构依据人口布局、道路条件、客运需求提出出租汽车行业发展规划，经同级交通运输行政主管部门审核，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_4f130a964b2d_7 : Rule := ⟨"县级以上道路运输管理机构依据人口布局、道路条件、客运需求提出出租汽车行业发展规划，经同级交通运输行政主管部门审核，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_4f130a964b2d_7 (e : Evidence) : review check_4f130a964b2d_7 e = .met ↔ inOrder check_4f130a964b2d_7 e :=
  ordered_iff check_4f130a964b2d_7 e
example : tests check_4f130a964b2d_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第二十五条（节选）　因地质条件等特殊情况确需调整控制保护区和重点保护区范围的，由轨道交通经营单位提出方案，经市自然资源和规划部门审核，报市人民政府批准后执行。
报批后单项程序核对
-/
def check_a4c2352d23d0_25 : Rule := ⟨"因地质条件等特殊情况确需调整控制保护区和重点保护区范围的，由轨道交通经营单位提出方案，经市自然资源和规划部门审核，", "报", "市人民政府", .approval, .execute, none⟩
theorem rule_a4c2352d23d0_25 (e : Evidence) : review check_a4c2352d23d0_25 e = .met ↔ inOrder check_a4c2352d23d0_25 e :=
  ordered_iff check_a4c2352d23d0_25 e
example : tests check_a4c2352d23d0_25 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
