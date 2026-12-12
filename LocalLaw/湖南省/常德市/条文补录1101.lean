import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《常德市促进合成生物制造产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855c3201998f9ab966142f
原文节选
第十一条（节选）　市人民政府有关部门应当建立跨层级申报协调机制，推动解决跨层级审批的相关问题。
并列两项任务
-/
def check_3db92d1e9ae2_11 : Rule := ⟨"市人民政府有关部门", "建立跨层级申报协调机制", "推动解决跨层级审批的相关问题", []⟩
theorem rule_3db92d1e9ae2_11 (x : Record) :
    review check_3db92d1e9ae2_11 x = .missing ↔ gap check_3db92d1e9ae2_11 x :=
  missing_iff check_3db92d1e9ae2_11 x
example : tests check_3db92d1e9ae2_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文节选
第四条（节选）　市、区人民政府应当设立议事协调机构，统筹协调城市河湖环境保护工作中规划、管理、执法等方面的重大事项。
并列两项任务
-/
def check_9be2a5f6bec0_4 : Rule := ⟨"市、区人民政府", "设立议事协调机构", "统筹协调城市河湖环境保护工作中规划、管理、执法等方面的重大事项", []⟩
theorem rule_9be2a5f6bec0_4 (x : Record) :
    review check_9be2a5f6bec0_4 x = .missing ↔ gap check_9be2a5f6bec0_4 x :=
  missing_iff check_9be2a5f6bec0_4 x
example : tests check_9be2a5f6bec0_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
原文节选
第十九条（节选）　市和县（市、区）人民政府应当建立生产、流通、消费等领域生活垃圾源头减量机制，制定可回收物目录和低价值可回收物政府补贴等优惠政策，鼓励企业参与低价值可回收物的回收利用。
并列三项任务
-/
def check_b9067eec8956_19 : Rule := ⟨"市和县（市、区）人民政府", "建立生产、流通、消费等领域生活垃圾源头减量机制", "制定可回收物目录和低价值可回收物政府补贴等优惠政策", ["鼓励企业参与低价值可回收物的回收利用"]⟩
theorem rule_b9067eec8956_19 (x : Record) :
    review check_b9067eec8956_19 x = .missing ↔ gap check_b9067eec8956_19 x :=
  missing_iff check_b9067eec8956_19 x
example : tests check_b9067eec8956_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
