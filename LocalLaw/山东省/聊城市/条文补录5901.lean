import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《聊城市单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11df8045d0c
原文节选
第三条（节选）　预付卡管理坚持规范发展、协同监管、社会共治、防范风险的原则。
多项原则分项复核
-/
def check_e7de2534f5a9_3 : Rule :=
  ⟨"预付卡管理", "坚持", "规范发展", "协同监管", ["社会共治", "防范风险"]⟩
theorem rule_e7de2534f5a9_3 (e : Evidence) :
    review check_e7de2534f5a9_3 e = .met ↔ confirmed check_e7de2534f5a9_3 e :=
  met_iff check_e7de2534f5a9_3 e
example : tests check_e7de2534f5a9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第三条（节选）　历史文化名城、名镇、名村的保护应当遵循科学规划、保护为主、严格管理、合理利用的原则，
多项原则分项复核
-/
def check_3fcc33cad437_3 : Rule :=
  ⟨"历史文化名城、名镇、名村的保护应当", "遵循", "科学规划", "保护为主", ["严格管理", "合理利用"]⟩
theorem rule_3fcc33cad437_3 (e : Evidence) :
    review check_3fcc33cad437_3 e = .met ↔ confirmed check_3fcc33cad437_3 e :=
  met_iff check_3fcc33cad437_3 e
example : tests check_3fcc33cad437_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第三条（节选）　大气污染防治应当以改善大气环境质量为目标，坚持生态优先、源头控制、防治结合、标本兼治、损害担责的原则，
多项原则分项复核
-/
def check_f51297b3b9c9_3 : Rule :=
  ⟨"大气污染防治应当以改善大气环境质量为目标，", "坚持", "生态优先", "源头控制", ["防治结合", "标本兼治", "损害担责"]⟩
theorem rule_f51297b3b9c9_3 (e : Evidence) :
    review check_f51297b3b9c9_3 e = .met ↔ confirmed check_f51297b3b9c9_3 e :=
  met_iff check_f51297b3b9c9_3 e
example : tests check_f51297b3b9c9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文节选
第三条（节选）　大运河文化遗产保护传承利用遵循保护优先、活态传承、合理利用、统筹规划、分级管理的原则。
多项原则分项复核
-/
def check_3f97e241c666_3 : Rule :=
  ⟨"大运河文化遗产保护传承利用", "遵循", "保护优先", "活态传承", ["合理利用", "统筹规划", "分级管理"]⟩
theorem rule_3f97e241c666_3 (e : Evidence) :
    review check_3f97e241c666_3 e = .met ↔ confirmed check_3f97e241c666_3 e :=
  met_iff check_3f97e241c666_3 e
example : tests check_3f97e241c666_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第三条（节选）　户外广告设施和招牌设置，遵循统一规划、合理布局、节能环保、安全美观的原则，
多项原则分项复核
-/
def check_6686af0e959d_3 : Rule :=
  ⟨"户外广告设施和招牌设置，", "遵循", "统一规划", "合理布局", ["节能环保", "安全美观"]⟩
theorem rule_6686af0e959d_3 (e : Evidence) :
    review check_6686af0e959d_3 e = .met ↔ confirmed check_6686af0e959d_3 e :=
  met_iff check_6686af0e959d_3 e
example : tests check_6686af0e959d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第三条（节选）　文物工作贯彻保护为主、抢救第一、合理利用、加强管理的方针，遵循属地管理、分级负责的原则。
并列原则分项复核
-/
def check_306def16cd77_3 : Rule :=
  ⟨"文物工作贯彻保护为主、抢救第一、合理利用、加强管理的方针，", "遵循", "属地管理", "分级负责", []⟩
theorem rule_306def16cd77_3 (e : Evidence) :
    review check_306def16cd77_3 e = .met ↔ confirmed check_306def16cd77_3 e :=
  met_iff check_306def16cd77_3 e
example : tests check_306def16cd77_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
