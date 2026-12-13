import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《梧州市藤县狮舞传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198caee829e547b
原文节选
第二十三条（节选）　梧州市、藤县人民政府及有关部门应当扶持藤县狮舞艺术创作，鼓励新编原创和整理改编优秀表演套路，支持狮舞团队、从业人员参加各级专业赛事，对项目获奖者和获奖团队，按照国家和自治区有关规定给予扶持。
按明文援引核对办理
-/
def check_e83b47643908_23 : Rule :=
  ⟨"梧州市、藤县人民政府及有关部门应当扶持藤县狮舞艺术创作，鼓励新编原创和整理改编优秀表演套路，支持狮舞团队、从业人员参加各级专业赛事，对项目获奖者和获奖团队，", "按照", "国家和自治区有关规定", "给予扶持", .direct⟩
theorem rule_e83b47643908_23 (e : Evidence) :
    review check_e83b47643908_23 e = success check_e83b47643908_23.mode ↔
    e.scope check_e83b47643908_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e83b47643908_23.authority = .yes ∧ e.version check_e83b47643908_23.authority = .yes ∧
    route check_e83b47643908_23 e = .yes ∧ e.performed check_e83b47643908_23.act = .yes ∧
    e.conformity check_e83b47643908_23.authority check_e83b47643908_23.act = .yes :=
  success_iff check_e83b47643908_23 e
example : tests check_e83b47643908_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
