import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第三十四条（节选）　国有企业、院校、科研院所的职务科技成果转化、转让后，由单位对科技成果完成人、科技成果转化重要贡献人员按照规定给予奖励。
按明文援引核对办理
-/
def check_34d62b761880_34 : Rule :=
  ⟨"国有企业、院校、科研院所的职务科技成果转化、转让后，由单位对科技成果完成人、科技成果转化重要贡献人员", "按照", "规定", "给予奖励", .direct⟩
theorem rule_34d62b761880_34 (e : Evidence) :
    review check_34d62b761880_34 e = success check_34d62b761880_34.mode ↔
    e.scope check_34d62b761880_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_34d62b761880_34.authority = .yes ∧ e.version check_34d62b761880_34.authority = .yes ∧
    route check_34d62b761880_34 e = .yes ∧ e.performed check_34d62b761880_34.act = .yes ∧
    e.conformity check_34d62b761880_34.authority check_34d62b761880_34.act = .yes :=
  success_iff check_34d62b761880_34 e
example : tests check_34d62b761880_34 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第三十五条（节选）　全市国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_cad2e06e1f75_35 : Rule :=
  ⟨"全市国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_cad2e06e1f75_35 (e : Evidence) :
    review check_cad2e06e1f75_35 e = success check_cad2e06e1f75_35.mode ↔
    e.scope check_cad2e06e1f75_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_cad2e06e1f75_35.authority = .yes ∧ e.version check_cad2e06e1f75_35.authority = .yes ∧
    route check_cad2e06e1f75_35 e = .yes ∧ e.performed check_cad2e06e1f75_35.act = .yes ∧
    e.conformity check_cad2e06e1f75_35.authority check_cad2e06e1f75_35.act = .yes :=
  success_iff check_cad2e06e1f75_35 e
example : tests check_cad2e06e1f75_35 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第九条（节选）　在保护水源工作中做出显著成绩或者提供重要信息，避免水源受到严重污染的组织和个人，由市人民政府及其有关主管部门按照规定给予表彰和奖励。
按明文援引核对办理
-/
def check_b376b9c9558a_9 : Rule :=
  ⟨"在保护水源工作中做出显著成绩或者提供重要信息，避免水源受到严重污染的组织和个人，由市人民政府及其有关主管部门", "按照", "规定", "给予表彰和奖励", .direct⟩
theorem rule_b376b9c9558a_9 (e : Evidence) :
    review check_b376b9c9558a_9 e = success check_b376b9c9558a_9.mode ↔
    e.scope check_b376b9c9558a_9.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b376b9c9558a_9.authority = .yes ∧ e.version check_b376b9c9558a_9.authority = .yes ∧
    route check_b376b9c9558a_9 e = .yes ∧ e.performed check_b376b9c9558a_9.act = .yes ∧
    e.conformity check_b376b9c9558a_9.authority check_b376b9c9558a_9.act = .yes :=
  success_iff check_b376b9c9558a_9 e
example : tests check_b376b9c9558a_9 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
