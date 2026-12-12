import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第二条（节选）　在本市行政区域内从事人工影响天气及相关活动，应当遵守本条例。
遵守执行核对
-/
def check_b2d3751c88c0_2 : Rule := ⟨"在本市行政区域内从事人工影响天气及相关活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_b2d3751c88c0_2 (e : Evidence) :
    review check_b2d3751c88c0_2 e = .unmet ↔ gap check_b2d3751c88c0_2 e :=
  gap_iff check_b2d3751c88c0_2 e
example : tests check_b2d3751c88c0_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第四十五条（节选）　产生生活垃圾、建筑垃圾的单位或者个人，应当按照发展和改革主管部门核定的标准，缴纳垃圾处理费。
依规办理核对
-/
def check_3dc8d3147aba_45 : Rule := ⟨"产生生活垃圾、建筑垃圾的单位或者个人，", none, .applyRule, "发展和改革主管部门核定的标准",
    "发展和改革主管部门核定的标准", [], some "缴纳垃圾处理费"⟩
theorem rule_3dc8d3147aba_45 (e : Evidence) :
    review check_3dc8d3147aba_45 e = .unmet ↔ gap check_3dc8d3147aba_45 e :=
  gap_iff check_3dc8d3147aba_45 e
example : tests check_3dc8d3147aba_45 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第三条（节选）　城市绿化应当坚持生态优先、因地制宜、政府组织、全民参与、社会监督的原则。
原则适用核对
-/
def check_89070957948b_3 : Rule := ⟨"城市绿化", none, .principle, "生态优先、因地制宜、政府组织、全民参与、社会监督的原则",
    "生态优先、因地制宜、政府组织、全民参与、社会监督的原则", [], none⟩
theorem rule_89070957948b_3 (e : Evidence) :
    review check_89070957948b_3 e = .unmet ↔ gap check_89070957948b_3 e :=
  gap_iff check_89070957948b_3 e
example : tests check_89070957948b_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第三十一条（节选）　对于经济确有困难申请法律援助或者司法救助的妇女，法律援助机构或者人民法院应当依据法律和相关规定提供法律援助或者司法救助。
依规办理核对
-/
def check_7cb2c352e524_31 : Rule := ⟨"对于经济确有困难申请法律援助或者司法救助的妇女，法律援助机构或者人民法院", none, .applyRule, "法律和相关规定",
    "法律和相关规定", [], some "提供法律援助或者司法救助"⟩
theorem rule_7cb2c352e524_31 (e : Evidence) :
    review check_7cb2c352e524_31 e = .unmet ↔ gap check_7cb2c352e524_31 e :=
  gap_iff check_7cb2c352e524_31 e
example : tests check_7cb2c352e524_31 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《哈尔滨市应用散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176266df2bc54a1
原文节选
第二十三条（节选）　散装水泥、预拌混凝土的生产、运输和使用，应当符合环境保护和环境卫生的有关规定。
符合要求核对
-/
def check_09fb2516b39b_23 : Rule := ⟨"散装水泥、预拌混凝土的生产、运输和使用，", none, .matchRule, "环境保护和环境卫生的有关规定",
    "环境保护和环境卫生的有关规定", [], none⟩
theorem rule_09fb2516b39b_23 (e : Evidence) :
    review check_09fb2516b39b_23 e = .unmet ↔ gap check_09fb2516b39b_23 e :=
  gap_iff check_09fb2516b39b_23 e
example : tests check_09fb2516b39b_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第二条（节选）　在本市行政区域内从事建筑市场活动，实施对建筑市场监督管理，应当遵守本规定。
遵守执行核对
-/
def check_8b7cb6ae18ec_2 : Rule := ⟨"在本市行政区域内从事建筑市场活动，实施对建筑市场监督管理，", some "本市行政区域内", .observe, "本规定",
    "本规定", [], none⟩
theorem rule_8b7cb6ae18ec_2 (e : Evidence) :
    review check_8b7cb6ae18ec_2 e = .unmet ↔ gap check_8b7cb6ae18ec_2 e :=
  gap_iff check_8b7cb6ae18ec_2 e
example : tests check_8b7cb6ae18ec_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文节选
第二条（节选）　本市行政区域内的机关、团体、企业事业单位、其他组织和个人，均应当遵守本条例。
遵守执行核对
-/
def check_0dff670eab84_2 : Rule := ⟨"本市行政区域内的机关、团体、企业事业单位、其他组织和个人，均", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_0dff670eab84_2 (e : Evidence) :
    review check_0dff670eab84_2 e = .unmet ↔ gap check_0dff670eab84_2 e :=
  gap_iff check_0dff670eab84_2 e
example : tests check_0dff670eab84_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement
