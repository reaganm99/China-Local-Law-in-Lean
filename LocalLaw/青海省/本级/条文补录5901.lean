import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_b0874dab98fa_3 : Rule :=
  ⟨"优化营商环境应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_b0874dab98fa_3 (e : Evidence) :
    review check_b0874dab98fa_3 e = .met ↔ confirmed check_b0874dab98fa_3 e :=
  met_iff check_b0874dab98fa_3 e
example : tests check_b0874dab98fa_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第三条（节选）　科技成果转化活动应当遵守法律法规，尊重科技创新规律和市场规律，发挥企业的主体作用和政府的引导作用，遵循自愿、互利、公平、诚实信用的原则，
多项原则分项复核
-/
def check_ea0b539ec18d_3 : Rule :=
  ⟨"科技成果转化活动应当遵守法律法规，尊重科技创新规律和市场规律，发挥企业的主体作用和政府的引导作用，", "遵循", "自愿", "互利", ["公平", "诚实信用"]⟩
theorem rule_ea0b539ec18d_3 (e : Evidence) :
    review check_ea0b539ec18d_3 e = .met ↔ confirmed check_ea0b539ec18d_3 e :=
  met_iff check_ea0b539ec18d_3 e
example : tests check_ea0b539ec18d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文节选
第三条（节选）　全民健身坚持以人民健康为中心，遵循科学文明、因地制宜、共建共享、方便群众的原则，
多项原则分项复核
-/
def check_525242599ec7_3 : Rule :=
  ⟨"全民健身坚持以人民健康为中心，", "遵循", "科学文明", "因地制宜", ["共建共享", "方便群众"]⟩
theorem rule_525242599ec7_3 (e : Evidence) :
    review check_525242599ec7_3 e = .met ↔ confirmed check_525242599ec7_3 e :=
  met_iff check_525242599ec7_3 e
example : tests check_525242599ec7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第三条（节选）　公路路政实行统一管理、分级负责、综合治理的原则。
多项原则分项复核
-/
def check_15f3f914075c_3 : Rule :=
  ⟨"公路路政", "实行", "统一管理", "分级负责", ["综合治理"]⟩
theorem rule_15f3f914075c_3 (e : Evidence) :
    review check_15f3f914075c_3 e = .met ↔ confirmed check_15f3f914075c_3 e :=
  met_iff check_15f3f914075c_3 e
example : tests check_15f3f914075c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《青海省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741063653960fa
原文节选
第七条（节选）　劳动保障监察遵循公正、公开、高效、便民的原则。
多项原则分项复核
-/
def check_8f6298c8bfef_7 : Rule :=
  ⟨"劳动保障监察", "遵循", "公正", "公开", ["高效", "便民"]⟩
theorem rule_8f6298c8bfef_7 (e : Evidence) :
    review check_8f6298c8bfef_7 e = .met ↔ confirmed check_8f6298c8bfef_7 e :=
  met_iff check_8f6298c8bfef_7 e
example : tests check_8f6298c8bfef_7 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《青海省包虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b09001663f6
原文节选
第三条（节选）　包虫病防治遵循预防为主、防治结合的方针，坚持源头管控、宣传教育、综合治理、因人施治的原则，
多项原则分项复核
-/
def check_98067b9f4748_3 : Rule :=
  ⟨"包虫病防治遵循预防为主、防治结合的方针，", "坚持", "源头管控", "宣传教育", ["综合治理", "因人施治"]⟩
theorem rule_98067b9f4748_3 (e : Evidence) :
    review check_98067b9f4748_3 e = .met ↔ confirmed check_98067b9f4748_3 e :=
  met_iff check_98067b9f4748_3 e
example : tests check_98067b9f4748_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第四条（节选）　司法鉴定遵循科学、客观、独立、公正的原则，
多项原则分项复核
-/
def check_10e746c3e530_4 : Rule :=
  ⟨"司法鉴定", "遵循", "科学", "客观", ["独立", "公正"]⟩
theorem rule_10e746c3e530_4 (e : Evidence) :
    review check_10e746c3e530_4 e = .met ↔ confirmed check_10e746c3e530_4 e :=
  met_iff check_10e746c3e530_4 e
example : tests check_10e746c3e530_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第五条（节选）　宗教事务管理坚持保护合法、制止非法、遏制极端、抵御渗透、打击犯罪的原则。
多项原则分项复核
-/
def check_f3c20823b84a_5 : Rule :=
  ⟨"宗教事务管理", "坚持", "保护合法", "制止非法", ["遏制极端", "抵御渗透", "打击犯罪"]⟩
theorem rule_f3c20823b84a_5 (e : Evidence) :
    review check_f3c20823b84a_5 e = .met ↔ confirmed check_f3c20823b84a_5 e :=
  met_iff check_f3c20823b84a_5 e
example : tests check_f3c20823b84a_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第十八条（节选）　捕捞渔业按照有利于保护、增殖和合理利用资源的原则，
并列原则分项复核
-/
def check_a0f29f0a6fec_18 : Rule :=
  ⟨"捕捞渔业", "按照", "有利于保护", "增殖和合理利用资源", []⟩
theorem rule_a0f29f0a6fec_18 (e : Evidence) :
    review check_a0f29f0a6fec_18 e = .met ↔ confirmed check_a0f29f0a6fec_18 e :=
  met_iff check_a0f29f0a6fec_18 e
example : tests check_a0f29f0a6fec_18 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第三条（节选）　气象灾害防御工作坚持以人为本、科学防御、预防为主的原则，
多项原则分项复核
-/
def check_6da46b3c6fbf_3 : Rule :=
  ⟨"气象灾害防御工作", "坚持", "以人为本", "科学防御", ["预防为主"]⟩
theorem rule_6da46b3c6fbf_3 (e : Evidence) :
    review check_6da46b3c6fbf_3 e = .met ↔ confirmed check_6da46b3c6fbf_3 e :=
  met_iff check_6da46b3c6fbf_3 e
example : tests check_6da46b3c6fbf_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第三条（节选）　湟水流域水污染防治坚持统一规划、预防为主、防治结合、综合治理的原则，
多项原则分项复核
-/
def check_886bc59cec07_3 : Rule :=
  ⟨"湟水流域水污染防治", "坚持", "统一规划", "预防为主", ["防治结合", "综合治理"]⟩
theorem rule_886bc59cec07_3 (e : Evidence) :
    review check_886bc59cec07_3 e = .met ↔ confirmed check_886bc59cec07_3 e :=
  met_iff check_886bc59cec07_3 e
example : tests check_886bc59cec07_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《青海省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e2e84483
原文节选
第三条（节选）　社会科学普及工作坚持政府主导、社会支持、公众参与和资源共享的原则。
多项原则分项复核
-/
def check_5d4de8d3b67a_3 : Rule :=
  ⟨"社会科学普及工作", "坚持", "政府主导", "社会支持", ["公众参与和资源共享"]⟩
theorem rule_5d4de8d3b67a_3 (e : Evidence) :
    review check_5d4de8d3b67a_3 e = .met ↔ confirmed check_5d4de8d3b67a_3 e :=
  met_iff check_5d4de8d3b67a_3 e
example : tests check_5d4de8d3b67a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文节选
第三条（节选）　行政机构设置和编制管理，应当根据政治、经济和社会发展的需要，坚持精简、统一、效能的原则，
多项原则分项复核
-/
def check_889904a46535_3 : Rule :=
  ⟨"行政机构设置和编制管理，应当根据政治、经济和社会发展的需要，", "坚持", "精简", "统一", ["效能"]⟩
theorem rule_889904a46535_3 (e : Evidence) :
    review check_889904a46535_3 e = .met ↔ confirmed check_889904a46535_3 e :=
  met_iff check_889904a46535_3 e
example : tests check_889904a46535_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第三条（节选）　高原美丽城镇建设坚持生态保护优先、节约集约用地的方针，遵循以人为本、科学规划、统筹推进、协调发展、突出特色、因地制宜的原则。
多项原则分项复核
-/
def check_c25e3eea7ada_3 : Rule :=
  ⟨"高原美丽城镇建设坚持生态保护优先、节约集约用地的方针，", "遵循", "以人为本", "科学规划", ["统筹推进", "协调发展", "突出特色", "因地制宜"]⟩
theorem rule_c25e3eea7ada_3 (e : Evidence) :
    review check_c25e3eea7ada_3 e = .met ↔ confirmed check_c25e3eea7ada_3 e :=
  met_iff check_c25e3eea7ada_3 e
example : tests check_c25e3eea7ada_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
