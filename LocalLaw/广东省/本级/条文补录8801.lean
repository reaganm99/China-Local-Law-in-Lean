import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第四十一条（节选）　候选人的提名人应当向会议介绍候选人的基本情况，并对代表提出的问题作必要的说明。
明示并列义务同案核对
-/
def check_716516e12e56_41 : Rule :=
  ⟨"候选人的提名人应当", "向会议介绍候选人的基本情况", "对代表提出的问题作必要的说明"⟩
theorem rule_716516e12e56_41 (e : Evidence) :
    review check_716516e12e56_41 e = .both ↔ e.scope = .yes ∧ e.record check_716516e12e56_41.first = .yes ∧
    e.record check_716516e12e56_41.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_716516e12e56_41 e
example : tests check_716516e12e56_41 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第五十三条（节选）　道路保洁应当采用低尘作业道路机械化清扫、市政道路机械化高压冲洗、洒水、喷雾等措施，并根据道路扬尘控制实际情况，
明示并列义务同案核对
-/
def check_2365ca7868c5_53 : Rule :=
  ⟨"道路保洁应当", "采用低尘作业道路机械化清扫、市政道路机械化高压冲洗、洒水、喷雾等措施", "根据道路扬尘控制实际情况"⟩
theorem rule_2365ca7868c5_53 (e : Evidence) :
    review check_2365ca7868c5_53 e = .both ↔ e.scope = .yes ∧ e.record check_2365ca7868c5_53.first = .yes ∧
    e.record check_2365ca7868c5_53.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_2365ca7868c5_53 e
example : tests check_2365ca7868c5_53 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文节选
第二十四条（节选）　从事住宅建筑装饰的经营者，应当与消费者以书面形式约定建筑装饰的项目、数量、标准、价格、施工时限，并按照约定的内容，
明示并列义务同案核对
-/
def check_4b7ae1f89117_24 : Rule :=
  ⟨"从事住宅建筑装饰的经营者，应当", "与消费者以书面形式约定建筑装饰的项目、数量、标准、价格、施工时限", "按照约定的内容"⟩
theorem rule_4b7ae1f89117_24 (e : Evidence) :
    review check_4b7ae1f89117_24 e = .both ↔ e.scope = .yes ∧ e.record check_4b7ae1f89117_24.first = .yes ∧
    e.record check_4b7ae1f89117_24.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_4b7ae1f89117_24 e
example : tests check_4b7ae1f89117_24 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
