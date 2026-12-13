import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第四十四条（节选）　候选人的提名者应当向会议介绍候选人的基本情况，并对代表提出的问题作必要的说明。
明示并列义务同案核对
-/
def check_c378060d1ceb_44 : Rule :=
  ⟨"候选人的提名者应当", "向会议介绍候选人的基本情况", "对代表提出的问题作必要的说明"⟩
theorem rule_c378060d1ceb_44 (e : Evidence) :
    review check_c378060d1ceb_44 e = .both ↔ e.scope = .yes ∧ e.record check_c378060d1ceb_44.first = .yes ∧
    e.record check_c378060d1ceb_44.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_c378060d1ceb_44 e
example : tests check_c378060d1ceb_44 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第十九条（节选）　船舶应当按照国家规定标明船名、船籍港、载重线，并保持清晰、完整，
明示并列义务同案核对
-/
def check_b99909327e05_19 : Rule :=
  ⟨"船舶应当", "按照国家规定标明船名、船籍港、载重线", "保持清晰、完整"⟩
theorem rule_b99909327e05_19 (e : Evidence) :
    review check_b99909327e05_19 e = .both ↔ e.scope = .yes ∧ e.record check_b99909327e05_19.first = .yes ∧
    e.record check_b99909327e05_19.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_b99909327e05_19 e
example : tests check_b99909327e05_19 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
