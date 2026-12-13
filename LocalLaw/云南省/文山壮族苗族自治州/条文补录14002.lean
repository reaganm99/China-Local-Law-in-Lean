import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第三十五条（节选）　州、县（市）人民政府应当制定并公布本地基本养老服务清单，将养老服务纳入政府购买服务指导性目录。
同一义务下的连续要求记录
-/
def check_c051385cd0d4_35 : Rule :=
  ⟨"州、县（市）人民政府", ["制定并公布本地基本养老服务清单", "将养老服务纳入政府购买服务指导性目录"]⟩
theorem rule_c051385cd0d4_35 (e : Evidence) :
    complete check_c051385cd0d4_35 e = true ↔ e.sameCase = true ∧ e.context check_c051385cd0d4_35.subject = .yes ∧
      (∃ a ∈ check_c051385cd0d4_35.actions, documented check_c051385cd0d4_35 e a = true) ∧
      ∀ a ∈ check_c051385cd0d4_35.actions, e.applicable a = .no ∨ documented check_c051385cd0d4_35 e a = true :=
  complete_iff check_c051385cd0d4_35 e
set_option maxRecDepth 4096 in
example : tests check_c051385cd0d4_35 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第二十二条（节选）　公共场所的广告设施和公共交通工具的广告媒介应当设置一定比例的公益广告，加强文明行为宣传。
同一义务下的连续要求记录
-/
def check_118e54c98881_22 : Rule :=
  ⟨"公共场所的广告设施和公共交通工具的广告媒介", ["设置一定比例的公益广告", "加强文明行为宣传"]⟩
theorem rule_118e54c98881_22 (e : Evidence) :
    complete check_118e54c98881_22 e = true ↔ e.sameCase = true ∧ e.context check_118e54c98881_22.subject = .yes ∧
      (∃ a ∈ check_118e54c98881_22.actions, documented check_118e54c98881_22 e a = true) ∧
      ∀ a ∈ check_118e54c98881_22.actions, e.applicable a = .no ∨ documented check_118e54c98881_22 e a = true :=
  complete_iff check_118e54c98881_22 e
set_option maxRecDepth 4096 in
example : tests check_118e54c98881_22 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第三条（节选）　河道管理应当遵循河道的自然属性，坚持全面规划、保护优先、综合治理、合理利用的原则，完善河道分级管理制度和行政首长负责制，处理好保护与利用、兴利与除害、流域与区域、当前与长远的关系。
同一义务下的连续要求记录
-/
def check_9f296c1890c0_3 : Rule :=
  ⟨"河道管理", ["遵循河道的自然属性", "坚持全面规划、保护优先、综合治理、合理利用的原则", "完善河道分级管理制度和行政首长负责制", "处理好保护与利用、兴利与除害、流域与区域、当前与长远的关系"]⟩
theorem rule_9f296c1890c0_3 (e : Evidence) :
    complete check_9f296c1890c0_3 e = true ↔ e.sameCase = true ∧ e.context check_9f296c1890c0_3.subject = .yes ∧
      (∃ a ∈ check_9f296c1890c0_3.actions, documented check_9f296c1890c0_3 e a = true) ∧
      ∀ a ∈ check_9f296c1890c0_3.actions, e.applicable a = .no ∨ documented check_9f296c1890c0_3 e a = true :=
  complete_iff check_9f296c1890c0_3 e
set_option maxRecDepth 4096 in
example : tests check_9f296c1890c0_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第十八条（节选）　自治州、县（市）生态环境主管部门应当核定河道水域纳污能力，提出该水域的限制排污总量意见。
同一义务下的连续要求记录
-/
def check_9f296c1890c0_18 : Rule :=
  ⟨"自治州、县（市）生态环境主管部门", ["核定河道水域纳污能力", "提出该水域的限制排污总量意见"]⟩
theorem rule_9f296c1890c0_18 (e : Evidence) :
    complete check_9f296c1890c0_18 e = true ↔ e.sameCase = true ∧ e.context check_9f296c1890c0_18.subject = .yes ∧
      (∃ a ∈ check_9f296c1890c0_18.actions, documented check_9f296c1890c0_18 e a = true) ∧
      ∀ a ∈ check_9f296c1890c0_18.actions, e.applicable a = .no ∨ documented check_9f296c1890c0_18 e a = true :=
  complete_iff check_9f296c1890c0_18 e
set_option maxRecDepth 4096 in
example : tests check_9f296c1890c0_18 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
