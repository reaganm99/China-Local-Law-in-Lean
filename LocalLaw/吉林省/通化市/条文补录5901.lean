import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第三条（节选）　人才发展坚持党管人才、服务发展、分类施策、鼓励创新和优化服务的原则。
多项原则分项复核
-/
def check_34d62b761880_3 : Rule :=
  ⟨"人才发展", "坚持", "党管人才", "服务发展", ["分类施策", "鼓励创新和优化服务"]⟩
theorem rule_34d62b761880_3 (e : Evidence) :
    review check_34d62b761880_3 e = .met ↔ confirmed check_34d62b761880_3 e :=
  met_iff check_34d62b761880_3 e
example : tests check_34d62b761880_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第五十二条（节选）　住宅小区生活垃圾清运，应当按照便捷、环保、安全的原则，
多项原则分项复核
-/
def check_60b93c32470a_52 : Rule :=
  ⟨"住宅小区生活垃圾清运，应当", "按照", "便捷", "环保", ["安全"]⟩
theorem rule_60b93c32470a_52 (e : Evidence) :
    review check_60b93c32470a_52 e = .met ↔ confirmed check_60b93c32470a_52 e :=
  met_iff check_60b93c32470a_52 e
example : tests check_60b93c32470a_52 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第三条（节选）　水源保护坚持科学规划、保护优先、预防为主、综合防治的原则，
多项原则分项复核
-/
def check_b376b9c9558a_3 : Rule :=
  ⟨"水源保护", "坚持", "科学规划", "保护优先", ["预防为主", "综合防治"]⟩
theorem rule_b376b9c9558a_3 (e : Evidence) :
    review check_b376b9c9558a_3 e = .met ↔ confirmed check_b376b9c9558a_3 e :=
  met_iff check_b376b9c9558a_3 e
example : tests check_b376b9c9558a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
