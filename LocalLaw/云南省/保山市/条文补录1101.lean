import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《保山市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a
原文节选
第十四条（节选）　市、县（市、区）、乡（镇）人民政府、街道办事处及其有关部门应当采取措施，推进废旧农膜和农药等农业投入品包装废弃物回收处理。
并列两项任务
-/
def check_84cd01a5f514_14 : Rule := ⟨"市、县（市、区）、乡（镇）人民政府、街道办事处及其有关部门", "采取措施", "推进废旧农膜和农药等农业投入品包装废弃物回收处理", []⟩
theorem rule_84cd01a5f514_14 (x : Record) :
    review check_84cd01a5f514_14 x = .missing ↔ gap check_84cd01a5f514_14 x :=
  missing_iff check_84cd01a5f514_14 x
example : tests check_84cd01a5f514_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第十七条（节选）　市、县（市、区）人民政府应当加强卫生、文化、教育、体育等设施与居家和社区养老服务设施的功能衔接，发挥公共服务设施的养老服务作用。
并列两项任务
-/
def check_a71f237d9f2d_17 : Rule := ⟨"市、县（市、区）人民政府", "加强卫生、文化、教育、体育等设施与居家和社区养老服务设施的功能衔接", "发挥公共服务设施的养老服务作用", []⟩
theorem rule_a71f237d9f2d_17 (x : Record) :
    review check_a71f237d9f2d_17 x = .missing ↔ gap check_a71f237d9f2d_17 x :=
  missing_iff check_a71f237d9f2d_17 x
example : tests check_a71f237d9f2d_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当健全养老服务人才激励评价体系，推动建立养老护理员入职补贴制度。
并列两项任务
-/
def check_a71f237d9f2d_38 : Rule := ⟨"市、县（市、区）人民政府", "健全养老服务人才激励评价体系", "推动建立养老护理员入职补贴制度", []⟩
theorem rule_a71f237d9f2d_38 (x : Record) :
    review check_a71f237d9f2d_38 x = .missing ↔ gap check_a71f237d9f2d_38 x :=
  missing_iff check_a71f237d9f2d_38 x
example : tests check_a71f237d9f2d_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当建立健全老年教育网络，推进老年教育发展；
并列两项任务
-/
def check_a71f237d9f2d_39 : Rule := ⟨"市、县（市、区）人民政府", "建立健全老年教育网络", "推进老年教育发展", []⟩
theorem rule_a71f237d9f2d_39 (x : Record) :
    review check_a71f237d9f2d_39 x = .missing ↔ gap check_a71f237d9f2d_39 x :=
  missing_iff check_a71f237d9f2d_39 x
example : tests check_a71f237d9f2d_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
原文节选
第十八条（节选）　田园镇、漭水镇人民政府应当制定村容村貌治理、村庄环境卫生管理的制度和措施，改善村容村貌和村庄环境卫生条件。
并列两项任务
-/
def check_d7ca7bd1ef78_18 : Rule := ⟨"田园镇、漭水镇人民政府", "制定村容村貌治理、村庄环境卫生管理的制度和措施", "改善村容村貌和村庄环境卫生条件", []⟩
theorem rule_d7ca7bd1ef78_18 (x : Record) :
    review check_d7ca7bd1ef78_18 x = .missing ↔ gap check_d7ca7bd1ef78_18 x :=
  missing_iff check_d7ca7bd1ef78_18 x
example : tests check_d7ca7bd1ef78_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立健全集中式饮用水水源地生态保护补偿机制，统筹安排补偿资金，促进集中式饮用水水源保护区和其他地区的协调发展。
并列三项任务
-/
def check_98ccfe2faed2_6 : Rule := ⟨"市、县（市、区）人民政府", "建立健全集中式饮用水水源地生态保护补偿机制", "统筹安排补偿资金", ["促进集中式饮用水水源保护区和其他地区的协调发展"]⟩
theorem rule_98ccfe2faed2_6 (x : Record) :
    review check_98ccfe2faed2_6 x = .missing ↔ gap check_98ccfe2faed2_6 x :=
  missing_iff check_98ccfe2faed2_6 x
example : tests check_98ccfe2faed2_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当组织编制集中式饮用水安全突发事件应急预案，配备相应的应急救援力量。
并列两项任务
-/
def check_98ccfe2faed2_27 : Rule := ⟨"市、县（市、区）人民政府", "组织编制集中式饮用水安全突发事件应急预案", "配备相应的应急救援力量", []⟩
theorem rule_98ccfe2faed2_27 (x : Record) :
    review check_98ccfe2faed2_27 x = .missing ↔ gap check_98ccfe2faed2_27 x :=
  missing_iff check_98ccfe2faed2_27 x
example : tests check_98ccfe2faed2_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
