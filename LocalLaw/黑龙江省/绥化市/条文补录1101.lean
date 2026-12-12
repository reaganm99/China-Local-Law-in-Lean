import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对中小学校校园周边环境的监督管理工作，建立中小学校校园周边环境安全保障和风险防控联席会议制度，协调解决中小学校校园周边环境综合治理中的重大问题和重大事项。
并列三项任务
-/
def check_3b7ebb80b7b3_4 : Rule := ⟨"市、县（市、区）人民政府", "加强对中小学校校园周边环境的监督管理工作", "建立中小学校校园周边环境安全保障和风险防控联席会议制度", ["协调解决中小学校校园周边环境综合治理中的重大问题和重大事项"]⟩
theorem rule_3b7ebb80b7b3_4 (x : Record) :
    review check_3b7ebb80b7b3_4 x = .missing ↔ gap check_3b7ebb80b7b3_4 x :=
  missing_iff check_3b7ebb80b7b3_4 x
example : tests check_3b7ebb80b7b3_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对停车管理工作的领导，建立综合协调机制，协调解决停车设施规划、建设、经营、使用以及相关管理活动中的重大问题。
并列三项任务
-/
def check_ccd3b0747a7a_4 : Rule := ⟨"市、县（市、区）人民政府", "加强对停车管理工作的领导", "建立综合协调机制", ["协调解决停车设施规划、建设、经营、使用以及相关管理活动中的重大问题"]⟩
theorem rule_ccd3b0747a7a_4 (x : Record) :
    review check_ccd3b0747a7a_4 x = .missing ↔ gap check_ccd3b0747a7a_4 x :=
  missing_iff check_ccd3b0747a7a_4 x
example : tests check_ccd3b0747a7a_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绥化市规模以下畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019467bb0e5e6014
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对规模以下畜禽养殖污染防治工作的组织领导，采取有效措施，加大资金投入，引导和支持规模以下畜禽养殖污染防治和废弃物综合利用。
并列四项任务
-/
def check_7b4c070c6a9b_4 : Rule := ⟨"市、县（市、区）人民政府", "加强对规模以下畜禽养殖污染防治工作的组织领导", "采取有效措施", ["加大资金投入", "引导和支持规模以下畜禽养殖污染防治和废弃物综合利用"]⟩
theorem rule_7b4c070c6a9b_4 (x : Record) :
    review check_7b4c070c6a9b_4 x = .missing ↔ gap check_7b4c070c6a9b_4 x :=
  missing_iff check_7b4c070c6a9b_4 x
example : tests check_7b4c070c6a9b_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文节选
第九条（节选）　消费者协会应当引导消费者树立安全、健康、合理、绿色食品消费理念，倡导节约饮食、理性消费、合理膳食，鼓励消费者对食品浪费现象进行监督。
并列三项任务
-/
def check_da97ba154304_9 : Rule := ⟨"消费者协会", "引导消费者树立安全、健康、合理、绿色食品消费理念", "倡导节约饮食、理性消费、合理膳食", ["鼓励消费者对食品浪费现象进行监督"]⟩
theorem rule_da97ba154304_9 (x : Record) :
    review check_da97ba154304_9 x = .missing ↔ gap check_da97ba154304_9 x :=
  missing_iff check_da97ba154304_9 x
example : tests check_da97ba154304_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
