import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第三条（节选）　乡村清洁实行政府主导、村（居）民主体、社会参与的工作机制，坚持因地制宜、分类处置、简便易行、注重实效的原则。
多项原则分项复核
-/
def check_d3b3ec594ca7_3 : Rule :=
  ⟨"乡村清洁实行政府主导、村（居）民主体、社会参与的工作机制，", "坚持", "因地制宜", "分类处置", ["简便易行", "注重实效"]⟩
theorem rule_d3b3ec594ca7_3 (e : Evidence) :
    review check_d3b3ec594ca7_3 e = .met ↔ confirmed check_d3b3ec594ca7_3 e :=
  met_iff check_d3b3ec594ca7_3 e
example : tests check_d3b3ec594ca7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第三条（节选）　本市城市道路交通秩序管理遵循以人为本、基础先行、科学组织、综合治理的原则，
多项原则分项复核
-/
def check_489506208185_3 : Rule :=
  ⟨"本市城市道路交通秩序管理", "遵循", "以人为本", "基础先行", ["科学组织", "综合治理"]⟩
theorem rule_489506208185_3 (e : Evidence) :
    review check_489506208185_3 e = .met ↔ confirmed check_489506208185_3 e :=
  met_iff check_489506208185_3 e
example : tests check_489506208185_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第三条（节选）　扬尘污染防治坚持源头治理、预防为主、防治结合、污染担责的原则，
多项原则分项复核
-/
def check_8e7a61b3b04c_3 : Rule :=
  ⟨"扬尘污染防治", "坚持", "源头治理", "预防为主", ["防治结合", "污染担责"]⟩
theorem rule_8e7a61b3b04c_3 (e : Evidence) :
    review check_8e7a61b3b04c_3 e = .met ↔ confirmed check_8e7a61b3b04c_3 e :=
  met_iff check_8e7a61b3b04c_3 e
example : tests check_8e7a61b3b04c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
原文节选
第三条（节选）　文明行为促进工作在党委的统一领导下，坚持以人为本、德法兼治、正面引导、奖惩结合的原则，
多项原则分项复核
-/
def check_fcefaa2f431f_3 : Rule :=
  ⟨"文明行为促进工作在党委的统一领导下，", "坚持", "以人为本", "德法兼治", ["正面引导", "奖惩结合"]⟩
theorem rule_fcefaa2f431f_3 (e : Evidence) :
    review check_fcefaa2f431f_3 e = .met ↔ confirmed check_fcefaa2f431f_3 e :=
  met_iff check_fcefaa2f431f_3 e
example : tests check_fcefaa2f431f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文节选
第三条（节选）　石窟保护工作应当贯彻保护为主、抢救第一、合理利用、加强管理的方针，遵循科学规划、专门管理、分级保护的原则，
多项原则分项复核
-/
def check_8a715ae5fc2c_3 : Rule :=
  ⟨"石窟保护工作应当贯彻保护为主、抢救第一、合理利用、加强管理的方针，", "遵循", "科学规划", "专门管理", ["分级保护"]⟩
theorem rule_8a715ae5fc2c_3 (e : Evidence) :
    review check_8a715ae5fc2c_3 e = .met ↔ confirmed check_8a715ae5fc2c_3 e :=
  met_iff check_8a715ae5fc2c_3 e
example : tests check_8a715ae5fc2c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第三十七条（节选）　红军文物利用应当在确保红军文物安全的前提下遵循合理、适度、可持续的原则，
多项原则分项复核
-/
def check_05d6aa0fa83f_37 : Rule :=
  ⟨"红军文物利用应当在确保红军文物安全的前提下", "遵循", "合理", "适度", ["可持续"]⟩
theorem rule_05d6aa0fa83f_37 (e : Evidence) :
    review check_05d6aa0fa83f_37 e = .met ↔ confirmed check_05d6aa0fa83f_37 e :=
  met_iff check_05d6aa0fa83f_37 e
example : tests check_05d6aa0fa83f_37 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
