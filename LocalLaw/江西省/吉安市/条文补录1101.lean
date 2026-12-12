import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第七条（节选）　市、县（市、区）人民政府物业管理主管部门应当建立培训制度，定期组织街道办事处、乡镇人民政府、居（村）民委员会、业主委员会和物业服务企业等单位的相关人员进行物业管理法律、法规和业务知识培训，提高物业管理水平。
并列三项任务
-/
def check_a557d4ea7abe_7 : Rule := ⟨"市、县（市、区）人民政府物业管理主管部门", "建立培训制度", "定期组织街道办事处、乡镇人民政府、居（村）民委员会、业主委员会和物业服务企业等单位的相关人员进行物业管理法律、法规和业务知识培训", ["提高物业管理水平"]⟩
theorem rule_a557d4ea7abe_7 (x : Record) :
    review check_a557d4ea7abe_7 x = .missing ↔ gap check_a557d4ea7abe_7 x :=
  missing_iff check_a557d4ea7abe_7 x
example : tests check_a557d4ea7abe_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立工业固体废物污染环境防治协调机制，组织生态环境、发展改革、工业和信息化、交通运输、公安、财政、自然资源、商务、应急管理、科技等部门，研究、协调、解决工业固体废物污染环境防治中的重大问题。
并列三项任务
-/
def check_eae65785ef36_6 : Rule := ⟨"市、县（市、区）人民政府", "建立工业固体废物污染环境防治协调机制", "组织生态环境、发展改革、工业和信息化、交通运输、公安、财政、自然资源、商务、应急管理、科技等部门", ["研究、协调、解决工业固体废物污染环境防治中的重大问题"]⟩
theorem rule_eae65785ef36_6 (x : Record) :
    review check_eae65785ef36_6 x = .missing ↔ gap check_eae65785ef36_6 x :=
  missing_iff check_eae65785ef36_6 x
example : tests check_eae65785ef36_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文节选
第十条（节选）　市、县（市、区）人民政府应当统筹工业固体废物转运、集中处置等设施布局，加强跨县（市、区）域合作及设施共享共建。
并列两项任务
-/
def check_eae65785ef36_10 : Rule := ⟨"市、县（市、区）人民政府", "统筹工业固体废物转运、集中处置等设施布局", "加强跨县（市、区）域合作及设施共享共建", []⟩
theorem rule_eae65785ef36_10 (x : Record) :
    review check_eae65785ef36_10 x = .missing ↔ gap check_eae65785ef36_10 x :=
  missing_iff check_eae65785ef36_10 x
example : tests check_eae65785ef36_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
