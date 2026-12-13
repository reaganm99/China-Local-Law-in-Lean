import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第五十六条（节选）　维护国家统一、民族团结和社会稳定。
条文明列的对象与对应事项
-/
-- 本条末句列明的三个维护目标，不另设行动或处罚。第一项取「维护」这类主体或条件，第二项取「国家统一」这类对应事项。
def listedPair_097263a8fa0a_56 (scope item : String) : Bool :=
  (["维护"] : List String).contains scope && (["国家统一", "民族团结", "社会稳定"] : List String).contains item
theorem rule_097263a8fa0a_56 (s i : String) :
    listedPair_097263a8fa0a_56 s i = true ↔ s ∈ (["维护"] : List String) ∧ i ∈ (["国家统一", "民族团结", "社会稳定"] : List String) := by
  simp only [listedPair_097263a8fa0a_56, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_097263a8fa0a_56 "维护" "国家统一" = true := by decide
example : listedPair_097263a8fa0a_56 "维护" "社会稳定" = true := by decide
example : listedPair_097263a8fa0a_56 "维护" "未列事项" = false := by decide
example : listedPair_097263a8fa0a_56 "未列对象" "社会稳定" = false := by decide

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文节选
第三条（节选）　发现、预防、制止违法犯罪和治安事故，维护社会公共安全的活动。
条文明列的对象与对应事项
-/
-- 仅核对公共安全技术防范定义中的任务与对象，所用手段另计。第一项取「发现」这类主体或条件，第二项取「违法犯罪」这类对应事项。
def listedPair_6747831494dc_3 (scope item : String) : Bool :=
  (["发现", "预防", "制止"] : List String).contains scope && (["违法犯罪", "治安事故"] : List String).contains item
theorem rule_6747831494dc_3 (s i : String) :
    listedPair_6747831494dc_3 s i = true ↔ s ∈ (["发现", "预防", "制止"] : List String) ∧ i ∈ (["违法犯罪", "治安事故"] : List String) := by
  simp only [listedPair_6747831494dc_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6747831494dc_3 "发现" "违法犯罪" = true := by decide
example : listedPair_6747831494dc_3 "制止" "治安事故" = true := by decide
example : listedPair_6747831494dc_3 "发现" "未列事项" = false := by decide
example : listedPair_6747831494dc_3 "未列对象" "治安事故" = false := by decide

/- 《内蒙古自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275
原文节选
第二十一条（节选）　对驾驶员、乘务员、安保人员等从业人员开展常态化反恐怖主义教育、培训和演练，
条文明列的对象与对应事项
-/
-- 仅译条文所列公共交通营运单位对从业人员开展常态化教育等工作的义务。第一项取「驾驶员」这类主体或条件，第二项取「教育」这类对应事项。
def listedPair_54f2369f4c56_21 (scope item : String) : Bool :=
  (["驾驶员", "乘务员", "安保人员"] : List String).contains scope && (["教育", "培训", "演练"] : List String).contains item
theorem rule_54f2369f4c56_21 (s i : String) :
    listedPair_54f2369f4c56_21 s i = true ↔ s ∈ (["驾驶员", "乘务员", "安保人员"] : List String) ∧ i ∈ (["教育", "培训", "演练"] : List String) := by
  simp only [listedPair_54f2369f4c56_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_54f2369f4c56_21 "驾驶员" "教育" = true := by decide
example : listedPair_54f2369f4c56_21 "安保人员" "演练" = true := by decide
example : listedPair_54f2369f4c56_21 "驾驶员" "未列事项" = false := by decide
example : listedPair_54f2369f4c56_21 "未列对象" "演练" = false := by decide

/- 《内蒙古自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275
原文节选
第二十八条（节选）　应对处置恐怖事件，反恐怖主义工作领导机构应当成立由有关部门参加的指挥机构，实行指挥长负责制。
条文明列的对象与对应事项
-/
-- 限应对处置恐怖事件时设立机构及负责制两项组织要求。第一项取「反恐怖主义工作领导机构」这类主体或条件，第二项取「成立由有关部门参加的指挥机构」这类对应事项。
def listedPair_54f2369f4c56_28 (scope item : String) : Bool :=
  (["反恐怖主义工作领导机构"] : List String).contains scope && (["成立由有关部门参加的指挥机构", "实行指挥长负责制"] : List String).contains item
theorem rule_54f2369f4c56_28 (s i : String) :
    listedPair_54f2369f4c56_28 s i = true ↔ s ∈ (["反恐怖主义工作领导机构"] : List String) ∧ i ∈ (["成立由有关部门参加的指挥机构", "实行指挥长负责制"] : List String) := by
  simp only [listedPair_54f2369f4c56_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_54f2369f4c56_28 "反恐怖主义工作领导机构" "成立由有关部门参加的指挥机构" = true := by decide
example : listedPair_54f2369f4c56_28 "反恐怖主义工作领导机构" "实行指挥长负责制" = true := by decide
example : listedPair_54f2369f4c56_28 "反恐怖主义工作领导机构" "未列事项" = false := by decide
example : listedPair_54f2369f4c56_28 "未列对象" "实行指挥长负责制" = false := by decide

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第七十条（节选）　应当按照专业对口、人员精干、应急有效的原则组建专业保障队伍，
条文明列的对象与对应事项
-/
-- 仅译依法担负国防勤务单位组建专业保障队伍的三项原则，所列主体资格由外部核实。第一项取「组建专业保障队伍」这类主体或条件，第二项取「专业对口」这类对应事项。
def listedPair_18b607b76238_70 (scope item : String) : Bool :=
  (["组建专业保障队伍"] : List String).contains scope && (["专业对口", "人员精干", "应急有效"] : List String).contains item
theorem rule_18b607b76238_70 (s i : String) :
    listedPair_18b607b76238_70 s i = true ↔ s ∈ (["组建专业保障队伍"] : List String) ∧ i ∈ (["专业对口", "人员精干", "应急有效"] : List String) := by
  simp only [listedPair_18b607b76238_70, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_18b607b76238_70 "组建专业保障队伍" "专业对口" = true := by decide
example : listedPair_18b607b76238_70 "组建专业保障队伍" "应急有效" = true := by decide
example : listedPair_18b607b76238_70 "组建专业保障队伍" "未列事项" = false := by decide
example : listedPair_18b607b76238_70 "未列对象" "应急有效" = false := by decide

end LocalLaw.Supplement
