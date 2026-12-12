import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第三条（节选）　优化营商环境应当遵循市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_23826127f011_3 : Rule :=
  ⟨"优化营商环境应当", "遵循", "市场化", "法治化", ["国际化"]⟩
theorem rule_23826127f011_3 (e : Evidence) :
    review check_23826127f011_3 e = .met ↔ confirmed check_23826127f011_3 e :=
  met_iff check_23826127f011_3 e
example : tests check_23826127f011_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第三条（节选）　全民健身应当坚持以人民为中心，遵循便民惠民、共建共享、绿色发展、科学文明、因地制宜的原则，
多项原则分项复核
-/
def check_0bd4a23a317b_3 : Rule :=
  ⟨"全民健身应当坚持以人民为中心，", "遵循", "便民惠民", "共建共享", ["绿色发展", "科学文明", "因地制宜"]⟩
theorem rule_0bd4a23a317b_3 (e : Evidence) :
    review check_0bd4a23a317b_3 e = .met ↔ confirmed check_0bd4a23a317b_3 e :=
  met_iff check_0bd4a23a317b_3 e
example : tests check_0bd4a23a317b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第三条（节选）　海上交通安全工作坚持中国共产党的领导，遵循安全第一、预防为主、便利通行、综合治理、绿色发展的原则，
多项原则分项复核
-/
def check_2e3bed6c48d0_3 : Rule :=
  ⟨"海上交通安全工作坚持中国共产党的领导，", "遵循", "安全第一", "预防为主", ["便利通行", "综合治理", "绿色发展"]⟩
theorem rule_2e3bed6c48d0_3 (e : Evidence) :
    review check_2e3bed6c48d0_3 e = .met ↔ confirmed check_2e3bed6c48d0_3 e :=
  met_iff check_2e3bed6c48d0_3 e
example : tests check_2e3bed6c48d0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《东营市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
原文节选
第三条（节选）　爱国卫生工作以人民健康为中心，坚持党委领导、政府主导、部门协作、属地管理、社会动员、预防为主、群防群控的原则。
多项原则分项复核
-/
def check_43baf589ed49_3 : Rule :=
  ⟨"爱国卫生工作以人民健康为中心，", "坚持", "党委领导", "政府主导", ["部门协作", "属地管理", "社会动员", "预防为主", "群防群控"]⟩
theorem rule_43baf589ed49_3 (e : Evidence) :
    review check_43baf589ed49_3 e = .met ↔ confirmed check_43baf589ed49_3 e :=
  met_iff check_43baf589ed49_3 e
example : tests check_43baf589ed49_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第四十七条（节选）　市、县（区）人民政府应当按照谁损害、谁赔偿的原则，
并列原则分项复核
-/
def check_5658314f30bb_47 : Rule :=
  ⟨"市、县（区）人民政府应当", "按照", "谁损害", "谁赔偿", []⟩
theorem rule_5658314f30bb_47 (e : Evidence) :
    review check_5658314f30bb_47 e = .met ↔ confirmed check_5658314f30bb_47 e :=
  met_iff check_5658314f30bb_47 e
example : tests check_5658314f30bb_47 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
