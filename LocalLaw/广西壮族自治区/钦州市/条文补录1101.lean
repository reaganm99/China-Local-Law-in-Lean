import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文节选
第五条（节选）　市、县（区）人民政府应当加强对停车场规划、建设、使用和管理的组织领导，建立健全综合协调机制，制定发展、扶持与鼓励的相关政策。
并列三项任务
-/
def check_4110ab6fce75_5 : Rule := ⟨"市、县（区）人民政府", "加强对停车场规划、建设、使用和管理的组织领导", "建立健全综合协调机制", ["制定发展、扶持与鼓励的相关政策"]⟩
theorem rule_4110ab6fce75_5 (x : Record) :
    review check_4110ab6fce75_5 x = .missing ↔ gap check_4110ab6fce75_5 x :=
  missing_iff check_4110ab6fce75_5 x
example : tests check_4110ab6fce75_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文节选
第八条（节选）　市、县（区）人民政府应当统筹资金支持停车场建设，制定优惠政策，引导和鼓励社会主体采取多种方式投资建设公共停车场、专用停车场。
并列三项任务
-/
def check_4110ab6fce75_8 : Rule := ⟨"市、县（区）人民政府", "统筹资金支持停车场建设", "制定优惠政策", ["引导和鼓励社会主体采取多种方式投资建设公共停车场、专用停车场"]⟩
theorem rule_4110ab6fce75_8 (x : Record) :
    review check_4110ab6fce75_8 x = .missing ↔ gap check_4110ab6fce75_8 x :=
  missing_iff check_4110ab6fce75_8 x
example : tests check_4110ab6fce75_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《钦州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18
原文节选
第三条（节选）　市、县（区）人民政府应当加强对养犬管理工作的领导，建立健全协调机制和信息共享、动态监督、联合执法等制度，协调解决养犬管理工作中的重大问题。
并列三项任务
-/
def check_ac45902f3a66_3 : Rule := ⟨"市、县（区）人民政府", "加强对养犬管理工作的领导", "建立健全协调机制和信息共享、动态监督、联合执法等制度", ["协调解决养犬管理工作中的重大问题"]⟩
theorem rule_ac45902f3a66_3 (x : Record) :
    review check_ac45902f3a66_3 x = .missing ↔ gap check_ac45902f3a66_3 x :=
  missing_iff check_ac45902f3a66_3 x
example : tests check_ac45902f3a66_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第八条（节选）　市容和环境卫生行政主管部门以及其他有关部门应当指导责任人开展工作，监督其履行责任，并定期组织检查。
并列三项任务
-/
def check_b837ab368e97_8 : Rule := ⟨"市容和环境卫生行政主管部门以及其他有关部门", "指导责任人开展工作", "监督其履行责任", ["并定期组织检查"]⟩
theorem rule_b837ab368e97_8 (x : Record) :
    review check_b837ab368e97_8 x = .missing ↔ gap check_b837ab368e97_8 x :=
  missing_iff check_b837ab368e97_8 x
example : tests check_b837ab368e97_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第三十六条（节选）　市、县（区）人民政府应当完善城中村排水排污处理设施建设，实行道路硬底化改造，开展路灯覆盖建设。
并列三项任务
-/
def check_b837ab368e97_36 : Rule := ⟨"市、县（区）人民政府", "完善城中村排水排污处理设施建设", "实行道路硬底化改造", ["开展路灯覆盖建设"]⟩
theorem rule_b837ab368e97_36 (x : Record) :
    review check_b837ab368e97_36 x = .missing ↔ gap check_b837ab368e97_36 x :=
  missing_iff check_b837ab368e97_36 x
example : tests check_b837ab368e97_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
