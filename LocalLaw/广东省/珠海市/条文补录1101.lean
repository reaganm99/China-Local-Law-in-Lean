import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第十九条（节选）　道路建设单位应当统筹管理道路工程和管线工程，合理安排地下管线建设工期。
并列两项任务
-/
def check_e5f1db6603dc_19 : Rule := ⟨"道路建设单位", "统筹管理道路工程和管线工程", "合理安排地下管线建设工期", []⟩
theorem rule_e5f1db6603dc_19 (x : Record) :
    review check_e5f1db6603dc_19 x = .missing ↔ gap check_e5f1db6603dc_19 x :=
  missing_iff check_e5f1db6603dc_19 x
example : tests check_e5f1db6603dc_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第三十七条（节选）　市、区人民政府应当加大不文明行为治理力度，统筹协调和推进不文明行为治理工作，建立和完善不文明行为治理体系。
并列三项任务
-/
def check_a7368e6db50d_37 : Rule := ⟨"市、区人民政府", "加大不文明行为治理力度", "统筹协调和推进不文明行为治理工作", ["建立和完善不文明行为治理体系"]⟩
theorem rule_a7368e6db50d_37 (x : Record) :
    review check_a7368e6db50d_37 x = .missing ↔ gap check_a7368e6db50d_37 x :=
  missing_iff check_a7368e6db50d_37 x
example : tests check_a7368e6db50d_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第四条（节选）　市、区人民政府应当加强本行政区域内的水上交通安全管理工作，建立健全水上交通安全管理责任制。
并列两项任务
-/
def check_3c4dcfe661fa_4 : Rule := ⟨"市、区人民政府", "加强本行政区域内的水上交通安全管理工作", "建立健全水上交通安全管理责任制", []⟩
theorem rule_3c4dcfe661fa_4 (x : Record) :
    review check_3c4dcfe661fa_4 x = .missing ↔ gap check_3c4dcfe661fa_4 x :=
  missing_iff check_3c4dcfe661fa_4 x
example : tests check_3c4dcfe661fa_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
