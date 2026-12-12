import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《广安市公共餐具饮具消毒管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
原文节选
第七条（节选）　市、县级人民政府应当建立公共餐具饮具清洗消毒投诉举报机制，公布投诉举报渠道和方式。
并列两项任务
-/
def check_b074ccfd5f01_7 : Rule := ⟨"市、县级人民政府", "建立公共餐具饮具清洗消毒投诉举报机制", "公布投诉举报渠道和方式", []⟩
theorem rule_b074ccfd5f01_7 (x : Record) :
    review check_b074ccfd5f01_7 x = .missing ↔ gap check_b074ccfd5f01_7 x :=
  missing_iff check_b074ccfd5f01_7 x
example : tests check_b074ccfd5f01_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文节选
第七条（节选）　市、县（市、区）人民政府以及有关部门应当加强污水处理、资源化利用等相关知识的宣传教育，促进科学、安全、规范排放和处理污水，提高全社会生态环境保护意识。
并列三项任务
-/
def check_7a56283a42de_7 : Rule := ⟨"市、县（市、区）人民政府以及有关部门", "加强污水处理、资源化利用等相关知识的宣传教育", "促进科学、安全、规范排放和处理污水", ["提高全社会生态环境保护意识"]⟩
theorem rule_7a56283a42de_7 (x : Record) :
    review check_7a56283a42de_7 x = .missing ↔ gap check_7a56283a42de_7 x :=
  missing_iff check_7a56283a42de_7 x
example : tests check_7a56283a42de_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文节选
第十七条（节选）　市、县（市、区）人民政府应当统筹规划建设农村污水处理设施，推进农村污水有效治理。
并列两项任务
-/
def check_7a56283a42de_17 : Rule := ⟨"市、县（市、区）人民政府", "统筹规划建设农村污水处理设施", "推进农村污水有效治理", []⟩
theorem rule_7a56283a42de_17 (x : Record) :
    review check_7a56283a42de_17 x = .missing ↔ gap check_7a56283a42de_17 x :=
  missing_iff check_7a56283a42de_17 x
example : tests check_7a56283a42de_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广安市城市公共汽车客运安全规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7988f1c82422
原文节选
第八条（节选）　市、县级人民政府应当落实国家公共交通优先发展战略，加强对城市公共汽车客运安全工作的组织领导，统筹协调，督促落实。
并列四项任务
-/
def check_8c036ffcaf24_8 : Rule := ⟨"市、县级人民政府", "落实国家公共交通优先发展战略", "加强对城市公共汽车客运安全工作的组织领导", ["统筹协调", "督促落实"]⟩
theorem rule_8c036ffcaf24_8 (x : Record) :
    review check_8c036ffcaf24_8 x = .missing ↔ gap check_8c036ffcaf24_8 x :=
  missing_iff check_8c036ffcaf24_8 x
example : tests check_8c036ffcaf24_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第二十五条（节选）　市、县级人民政府及有关部门应当鼓励、支持海绵城市科学技术研究，加强人才队伍建设。
并列两项任务
-/
def check_5e4999fb96d6_25 : Rule := ⟨"市、县级人民政府及有关部门", "鼓励、支持海绵城市科学技术研究", "加强人才队伍建设", []⟩
theorem rule_5e4999fb96d6_25 (x : Record) :
    review check_5e4999fb96d6_25 x = .missing ↔ gap check_5e4999fb96d6_25 x :=
  missing_iff check_5e4999fb96d6_25 x
example : tests check_5e4999fb96d6_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第二十六条（节选）　市、县级人民政府及有关部门应当制定支持政策，鼓励研究、应用、推广海绵城市建设新技术、新工艺、新材料；
并列两项任务
-/
def check_5e4999fb96d6_26 : Rule := ⟨"市、县级人民政府及有关部门", "制定支持政策", "鼓励研究、应用、推广海绵城市建设新技术、新工艺、新材料", []⟩
theorem rule_5e4999fb96d6_26 (x : Record) :
    review check_5e4999fb96d6_26 x = .missing ↔ gap check_5e4999fb96d6_26 x :=
  missing_iff check_5e4999fb96d6_26 x
example : tests check_5e4999fb96d6_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第二十六条（节选）　市、县级职能机构应当支持保护管理责任单位开展纪念地自然资源保护工作，加强统筹协调和监管执法。
并列两项任务
-/
def check_23d23624f703_26 : Rule := ⟨"市、县级职能机构", "支持保护管理责任单位开展纪念地自然资源保护工作", "加强统筹协调和监管执法", []⟩
theorem rule_23d23624f703_26 (x : Record) :
    review check_23d23624f703_26 x = .missing ↔ gap check_23d23624f703_26 x :=
  missing_iff check_23d23624f703_26 x
example : tests check_23d23624f703_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
