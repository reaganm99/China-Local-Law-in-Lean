import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文节选
第十四条（节选）　大型户外广告设施应当按照许可位置、形式、规格等设置，不得擅自变更。
同案履行及禁止核对
-/
def check_fc82d0858a7d_14 : Rule :=
  ⟨"大型户外广告设施应当", "按照许可位置、形式、规格等设置", "不得", "擅自变更", .mustNot⟩
theorem rule_fc82d0858a7d_14 (e : Evidence) :
    review check_fc82d0858a7d_14 e = .met ↔ complete check_fc82d0858a7d_14 e :=
  met_iff check_fc82d0858a7d_14 e
example : tests check_fc82d0858a7d_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《自贡市机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220
原文节选
第十一条（节选）　新建、改建、扩建的公共建筑、商业街区等建设项目，应当按照配建标准和规划设计配建、增（扩）建公共停车场，并与主体工程同步规划、同步设计、同步施工、同步验收交付使用。
同案两步履行核对
-/
def check_dea53478dd04_11 : Rule :=
  ⟨"新建、改建、扩建的公共建筑、商业街区等建设项目，应当", "按照配建标准和规划设计配建、增（扩）建公共停车场", "并", "与主体工程同步规划、同步设计、同步施工、同步验收交付使用", .must⟩
theorem rule_dea53478dd04_11 (e : Evidence) :
    review check_dea53478dd04_11 e = .met ↔ complete check_dea53478dd04_11 e :=
  met_iff check_dea53478dd04_11 e
example : tests check_dea53478dd04_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《自贡市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603
原文节选
第十一条（节选）　污染防治配套设施应当与主体工程同时设计、同时施工、同时投入使用，并确保其正常运行。
同案两步履行核对
-/
def check_a80637c54d00_11 : Rule :=
  ⟨"污染防治配套设施应当", "与主体工程同时设计、同时施工、同时投入使用", "并", "确保其正常运行", .must⟩
theorem rule_a80637c54d00_11 (e : Evidence) :
    review check_a80637c54d00_11 e = .met ↔ complete check_a80637c54d00_11 e :=
  met_iff check_a80637c54d00_11 e
example : tests check_a80637c54d00_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
