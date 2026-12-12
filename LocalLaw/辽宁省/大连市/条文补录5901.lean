import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第四条（节选）　市人民代表大会遵循在中央的统一领导下、充分发挥地方的主动性积极性的原则，
并列原则分项复核
-/
def check_212099df0f53_4 : Rule :=
  ⟨"市人民代表大会", "遵循", "在中央的统一领导下", "充分发挥地方的主动性积极性", []⟩
theorem rule_212099df0f53_4 (e : Evidence) :
    review check_212099df0f53_4 e = .met ↔ confirmed check_212099df0f53_4 e :=
  met_iff check_212099df0f53_4 e
example : tests check_212099df0f53_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《大连市促进科技中介服务发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3
原文节选
第三条（节选）　大连市对科技中介服务实行积极扶持、加强引导、放开搞活、完善服务的原则。
多项原则分项复核
-/
def check_48f4f5e7cbf3_3 : Rule :=
  ⟨"大连市对科技中介服务", "实行", "积极扶持", "加强引导", ["放开搞活", "完善服务"]⟩
theorem rule_48f4f5e7cbf3_3 (e : Evidence) :
    review check_48f4f5e7cbf3_3 e = .met ↔ confirmed check_48f4f5e7cbf3_3 e :=
  met_iff check_48f4f5e7cbf3_3 e
example : tests check_48f4f5e7cbf3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第五条（节选）　城市市政设施管理工作，应当遵循科学规划、统一监管、配套建设、加强养护的原则，
多项原则分项复核
-/
def check_ab2ca66d99b5_5 : Rule :=
  ⟨"城市市政设施管理工作，应当", "遵循", "科学规划", "统一监管", ["配套建设", "加强养护"]⟩
theorem rule_ab2ca66d99b5_5 (e : Evidence) :
    review check_ab2ca66d99b5_5 e = .met ↔ confirmed check_ab2ca66d99b5_5 e :=
  met_iff check_ab2ca66d99b5_5 e
example : tests check_ab2ca66d99b5_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第四十六条（节选）　物业服务收费实行市场调节价的，应当遵循合理、公开以及质价相符的原则，
并列原则分项复核
-/
def check_588eaf6617b7_46 : Rule :=
  ⟨"物业服务收费实行市场调节价的，应当", "遵循", "合理", "公开以及质价相符", []⟩
theorem rule_588eaf6617b7_46 (e : Evidence) :
    review check_588eaf6617b7_46 e = .met ↔ confirmed check_588eaf6617b7_46 e :=
  met_iff check_588eaf6617b7_46 e
example : tests check_588eaf6617b7_46 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《大连市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd
原文节选
第四条（节选）　对风景名胜区实行科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_5dda7c4c56ac_4 : Rule :=
  ⟨"对风景名胜区", "实行", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_5dda7c4c56ac_4 (e : Evidence) :
    review check_5dda7c4c56ac_4 e = .met ↔ confirmed check_5dda7c4c56ac_4 e :=
  met_iff check_5dda7c4c56ac_4 e
example : tests check_5dda7c4c56ac_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第四条（节选）　大连港口管理实行一港一政、科学规划、统一管理、市场运作、规范服务的原则。
多项原则分项复核
-/
def check_073d63c669fb_4 : Rule :=
  ⟨"大连港口管理", "实行", "一港一政", "科学规划", ["统一管理", "市场运作", "规范服务"]⟩
theorem rule_073d63c669fb_4 (e : Evidence) :
    review check_073d63c669fb_4 e = .met ↔ confirmed check_073d63c669fb_4 e :=
  met_iff check_073d63c669fb_4 e
example : tests check_073d63c669fb_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《大连金石滩国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa58327a07133
原文节选
第二条（节选）　经国务院批准设立的大连金石滩国家旅游度假区（以下简称度假区）坚持综合性、生态型、国际化原则，
多项原则分项复核
-/
def check_457948a6f076_2 : Rule :=
  ⟨"经国务院批准设立的大连金石滩国家旅游度假区（以下简称度假区）", "坚持", "综合性", "生态型", ["国际化"]⟩
theorem rule_457948a6f076_2 (e : Evidence) :
    review check_457948a6f076_2 e = .met ↔ confirmed check_457948a6f076_2 e :=
  met_iff check_457948a6f076_2 e
example : tests check_457948a6f076_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
