import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第十五条（节选）　市、县区人民政府应当坚持便民、惠民原则，
并列原则分项复核
-/
def check_48c4a5102875_15 : Rule :=
  ⟨"市、县区人民政府应当", "坚持", "便民", "惠民", []⟩
theorem rule_48c4a5102875_15 (e : Evidence) :
    review check_48c4a5102875_15 e = .met ↔ confirmed check_48c4a5102875_15 e :=
  met_iff check_48c4a5102875_15 e
example : tests check_48c4a5102875_15 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《临沧市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a9be2f726a
原文节选
第三条（节选）　爱国卫生工作应当以人民健康为中心，坚持党委领导、政府主导、跨部门协作、全社会动员、预防为主、群防群控、依法科学治理、全民共建共享的原则。
多项原则分项复核
-/
def check_4811a425e0f0_3 : Rule :=
  ⟨"爱国卫生工作应当以人民健康为中心，", "坚持", "党委领导", "政府主导", ["跨部门协作", "全社会动员", "预防为主", "群防群控", "依法科学治理", "全民共建共享"]⟩
theorem rule_4811a425e0f0_3 (e : Evidence) :
    review check_4811a425e0f0_3 e = .met ↔ confirmed check_4811a425e0f0_3 e :=
  met_iff check_4811a425e0f0_3 e
example : tests check_4811a425e0f0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文节选
第四条（节选）　集中式饮用水水源地保护应当遵循以人为本、科学规划、保护优先、属地管理、分级负责、综合治理、确保安全的原则。
多项原则分项复核
-/
def check_4911e91e39dc_4 : Rule :=
  ⟨"集中式饮用水水源地保护应当", "遵循", "以人为本", "科学规划", ["保护优先", "属地管理", "分级负责", "综合治理", "确保安全"]⟩
theorem rule_4911e91e39dc_4 (e : Evidence) :
    review check_4911e91e39dc_4 e = .met ↔ confirmed check_4911e91e39dc_4 e :=
  met_iff check_4911e91e39dc_4 e
example : tests check_4911e91e39dc_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
