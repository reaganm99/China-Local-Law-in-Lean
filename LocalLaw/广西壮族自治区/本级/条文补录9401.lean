import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第四十条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_b0c84ee8f95e_40 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_b0c84ee8f95e_40 (e : Evidence) :
    review check_b0c84ee8f95e_40 e = success check_b0c84ee8f95e_40.mode ↔
    e.scope check_b0c84ee8f95e_40.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b0c84ee8f95e_40.authority = .yes ∧ e.version check_b0c84ee8f95e_40.authority = .yes ∧
    route check_b0c84ee8f95e_40 e = .yes ∧ e.performed check_b0c84ee8f95e_40.act = .yes ∧
    e.conformity check_b0c84ee8f95e_40.authority check_b0c84ee8f95e_40.act = .yes :=
  success_iff check_b0c84ee8f95e_40 e
example : tests check_b0c84ee8f95e_40 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第六十七条（节选）　预备会议、主席团会议表决的方式，依照前款规定执行。
按明文援引核对办理
-/
def check_b0c84ee8f95e_67 : Rule :=
  ⟨"预备会议、主席团会议表决的方式，", "依照", "前款规定", "执行", .direct⟩
theorem rule_b0c84ee8f95e_67 (e : Evidence) :
    review check_b0c84ee8f95e_67 e = success check_b0c84ee8f95e_67.mode ↔
    e.scope check_b0c84ee8f95e_67.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b0c84ee8f95e_67.authority = .yes ∧ e.version check_b0c84ee8f95e_67.authority = .yes ∧
    route check_b0c84ee8f95e_67 e = .yes ∧ e.performed check_b0c84ee8f95e_67.act = .yes ∧
    e.conformity check_b0c84ee8f95e_67.authority check_b0c84ee8f95e_67.act = .yes :=
  success_iff check_b0c84ee8f95e_67 e
example : tests check_b0c84ee8f95e_67 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第五十七条（节选）　自治区自治条例和单行条例案的提出、审议和表决程序，参照本条例第四章的规定执行。
按参照援引核对办理
-/
def check_0c4bde179be1_57 : Rule :=
  ⟨"自治区自治条例和单行条例案的提出、审议和表决程序，", "参照", "本条例第四章的规定", "执行", .analogous⟩
theorem rule_0c4bde179be1_57 (e : Evidence) :
    review check_0c4bde179be1_57 e = success check_0c4bde179be1_57.mode ↔
    e.scope check_0c4bde179be1_57.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0c4bde179be1_57.authority = .yes ∧ e.version check_0c4bde179be1_57.authority = .yes ∧
    route check_0c4bde179be1_57 e = .yes ∧ e.performed check_0c4bde179be1_57.act = .yes ∧
    e.conformity check_0c4bde179be1_57.authority check_0c4bde179be1_57.act = .yes :=
  success_iff check_0c4bde179be1_57 e
example : tests check_0c4bde179be1_57 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第七十六条（节选）　设区的市人民代表大会常务委员会参照本条第三款、第四款、第五款规定处理。
按参照援引核对办理
-/
def check_0c4bde179be1_76 : Rule :=
  ⟨"设区的市人民代表大会常务委员会", "参照", "本条第三款、第四款、第五款规定", "处理", .analogous⟩
theorem rule_0c4bde179be1_76 (e : Evidence) :
    review check_0c4bde179be1_76 e = success check_0c4bde179be1_76.mode ↔
    e.scope check_0c4bde179be1_76.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0c4bde179be1_76.authority = .yes ∧ e.version check_0c4bde179be1_76.authority = .yes ∧
    route check_0c4bde179be1_76 e = .yes ∧ e.performed check_0c4bde179be1_76.act = .yes ∧
    e.conformity check_0c4bde179be1_76.authority check_0c4bde179be1_76.act = .yes :=
  success_iff check_0c4bde179be1_76 e
example : tests check_0c4bde179be1_76 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第八十五条（节选）　对食用农产品集中交易市场内有固定摊点的食用农产品销售者的监督管理，参照《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》有关食品摊贩的规定执行。
按参照援引核对办理
-/
def check_17b6ffb4d880_85 : Rule :=
  ⟨"对食用农产品集中交易市场内有固定摊点的食用农产品销售者的监督管理，", "参照", "《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》有关食品摊贩的规定", "执行", .analogous⟩
theorem rule_17b6ffb4d880_85 (e : Evidence) :
    review check_17b6ffb4d880_85 e = success check_17b6ffb4d880_85.mode ↔
    e.scope check_17b6ffb4d880_85.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_17b6ffb4d880_85.authority = .yes ∧ e.version check_17b6ffb4d880_85.authority = .yes ∧
    route check_17b6ffb4d880_85 e = .yes ∧ e.performed check_17b6ffb4d880_85.act = .yes ∧
    e.conformity check_17b6ffb4d880_85.authority check_17b6ffb4d880_85.act = .yes :=
  success_iff check_17b6ffb4d880_85 e
example : tests check_17b6ffb4d880_85 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
