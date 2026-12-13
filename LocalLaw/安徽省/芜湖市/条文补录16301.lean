import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《芜湖市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019081aeae3a2acc
原文节选
第二十五条（节选）　本条例下列用语的含义：（一）海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。（二）海绵城市设施，是指具有“渗、滞、蓄、净、用、排”功能的设施，包括透水路面、绿色屋顶、生物滞留设施、植草沟、渗透塘、湿塘、雨水湿地等。
按引导语核对前两项的归属
-/
def check_20a3838f59d5_25 : Rule :=
  ⟨"本条例下列用语的含义", .member, "海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式", "海绵城市设施，是指具有“渗、滞、蓄、净、用、排”功能的设施，包括透水路面、绿色屋顶、生物滞留设施、植草沟、渗透塘、湿塘、雨水湿地等"⟩
theorem rule_20a3838f59d5_25 (e : Evidence) (i : Position) :
    review check_20a3838f59d5_25 e i = .listed ↔
    e.applies check_20a3838f59d5_25 i (words check_20a3838f59d5_25 i) = .yes ∧
    e.fact check_20a3838f59d5_25 i (words check_20a3838f59d5_25 i) = .yes :=
  positive_iff check_20a3838f59d5_25 e i
example : tests check_20a3838f59d5_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文节选
第三十四条（节选）　本条例下列用语的含义：（一）安装，是指采用组装、固定、调试等一系列作业方法，将电梯部件组合为具有使用价值的电梯整机的活动。（二）改造，是指采用更换、调整、加装等作业方法，改变原电梯主要受力结构、机构（传动系统）或者控制系统，致使电梯性能参数与技术指标发生改变的活动。
按引导语核对前两项的归属
-/
def check_6ff06faa899d_34 : Rule :=
  ⟨"本条例下列用语的含义", .member, "安装，是指采用组装、固定、调试等一系列作业方法，将电梯部件组合为具有使用价值的电梯整机的活动", "改造，是指采用更换、调整、加装等作业方法，改变原电梯主要受力结构、机构（传动系统）或者控制系统，致使电梯性能参数与技术指标发生改变的活动"⟩
theorem rule_6ff06faa899d_34 (e : Evidence) (i : Position) :
    review check_6ff06faa899d_34 e i = .listed ↔
    e.applies check_6ff06faa899d_34 i (words check_6ff06faa899d_34 i) = .yes ∧
    e.fact check_6ff06faa899d_34 i (words check_6ff06faa899d_34 i) = .yes :=
  positive_iff check_6ff06faa899d_34 e i
example : tests check_6ff06faa899d_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
