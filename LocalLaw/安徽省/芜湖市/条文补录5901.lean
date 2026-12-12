import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_8ab36ce845a7_3 : Rule :=
  ⟨"优化营商环境应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_8ab36ce845a7_3 (e : Evidence) :
    review check_8ab36ce845a7_3 e = .met ↔ confirmed check_8ab36ce845a7_3 e :=
  met_iff check_8ab36ce845a7_3 e
example : tests check_8ab36ce845a7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第四条（节选）　城市管理遵循以人为本、依法治理、源头治理、权责一致、协调创新的原则。
多项原则分项复核
-/
def check_f4b7ae0af577_4 : Rule :=
  ⟨"城市管理", "遵循", "以人为本", "依法治理", ["源头治理", "权责一致", "协调创新"]⟩
theorem rule_f4b7ae0af577_4 (e : Evidence) :
    review check_f4b7ae0af577_4 e = .met ↔ confirmed check_f4b7ae0af577_4 e :=
  met_iff check_f4b7ae0af577_4 e
example : tests check_f4b7ae0af577_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
原文节选
第四条（节选）　建筑垃圾管理实行减量化、无害化、资源化和再利用的原则。
多项原则分项复核
-/
def check_307eb7b3cb39_4 : Rule :=
  ⟨"建筑垃圾管理", "实行", "减量化", "无害化", ["资源化和再利用"]⟩
theorem rule_307eb7b3cb39_4 (e : Evidence) :
    review check_307eb7b3cb39_4 e = .met ↔ confirmed check_307eb7b3cb39_4 e :=
  met_iff check_307eb7b3cb39_4 e
example : tests check_307eb7b3cb39_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《芜湖市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19989c060d2
原文节选
第三条（节选）　爱国卫生工作坚持以人民健康为中心，实行政府主导、部门协作、社会动员、预防为主、群防群治、科学治理、社会监督的原则。
多项原则分项复核
-/
def check_01d12d6e9bbe_3 : Rule :=
  ⟨"爱国卫生工作坚持以人民健康为中心，", "实行", "政府主导", "部门协作", ["社会动员", "预防为主", "群防群治", "科学治理", "社会监督"]⟩
theorem rule_01d12d6e9bbe_3 (e : Evidence) :
    review check_01d12d6e9bbe_3 e = .met ↔ confirmed check_01d12d6e9bbe_3 e :=
  met_iff check_01d12d6e9bbe_3 e
example : tests check_01d12d6e9bbe_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
