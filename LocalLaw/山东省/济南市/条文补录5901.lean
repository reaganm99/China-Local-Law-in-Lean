import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第五条（节选）　市民服务热线工作应当遵循以人民为中心的发展思想，坚持问题导向、依法办理、强化监督、注重实效的原则。
多项原则分项复核
-/
def check_55188a4fd589_5 : Rule :=
  ⟨"市民服务热线工作应当遵循以人民为中心的发展思想，", "坚持", "问题导向", "依法办理", ["强化监督", "注重实效"]⟩
theorem rule_55188a4fd589_5 (e : Evidence) :
    review check_55188a4fd589_5 e = .met ↔ confirmed check_55188a4fd589_5 e :=
  met_iff check_55188a4fd589_5 e
example : tests check_55188a4fd589_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第三条（节选）　优化营商环境工作应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_3f81740941e3_3 : Rule :=
  ⟨"优化营商环境工作应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_3f81740941e3_3 (e : Evidence) :
    review check_3f81740941e3_3 e = .met ↔ confirmed check_3f81740941e3_3 e :=
  met_iff check_3f81740941e3_3 e
example : tests check_3f81740941e3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第六条（节选）　促进企业技术进步应当以企业为主体，遵循市场主导、政府引导、创新引领、开放融合、绿色低碳、安全高效的原则。
多项原则分项复核
-/
def check_0a7fa5f7b162_6 : Rule :=
  ⟨"促进企业技术进步应当以企业为主体，", "遵循", "市场主导", "政府引导", ["创新引领", "开放融合", "绿色低碳", "安全高效"]⟩
theorem rule_0a7fa5f7b162_6 (e : Evidence) :
    review check_0a7fa5f7b162_6 e = .met ↔ confirmed check_0a7fa5f7b162_6 e :=
  met_iff check_0a7fa5f7b162_6 e
example : tests check_0a7fa5f7b162_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《济南市农村成人教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d476861388
原文节选
第三条（节选）　农村成人教育必须贯彻国家教育方针，坚持学用结合、按需施教、注重实效的原则，
多项原则分项复核
-/
def check_90ac9de26bfd_3 : Rule :=
  ⟨"农村成人教育必须贯彻国家教育方针，", "坚持", "学用结合", "按需施教", ["注重实效"]⟩
theorem rule_90ac9de26bfd_3 (e : Evidence) :
    review check_90ac9de26bfd_3 e = .met ↔ confirmed check_90ac9de26bfd_3 e :=
  met_iff check_90ac9de26bfd_3 e
example : tests check_90ac9de26bfd_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
原文节选
第三条（节选）　预付卡管理工作遵循规范发展、协同监管、社会共治、防范风险的原则，
多项原则分项复核
-/
def check_d69e5555fb81_3 : Rule :=
  ⟨"预付卡管理工作", "遵循", "规范发展", "协同监管", ["社会共治", "防范风险"]⟩
theorem rule_d69e5555fb81_3 (e : Evidence) :
    review check_d69e5555fb81_3 e = .met ↔ confirmed check_d69e5555fb81_3 e :=
  met_iff check_d69e5555fb81_3 e
example : tests check_d69e5555fb81_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第三条（节选）　城市更新应当践行人民城市理念，遵循规划引领、统筹协调、系统治理、因地制宜、保护传承、创新发展的原则，
多项原则分项复核
-/
def check_ee104240cedd_3 : Rule :=
  ⟨"城市更新应当践行人民城市理念，", "遵循", "规划引领", "统筹协调", ["系统治理", "因地制宜", "保护传承", "创新发展"]⟩
theorem rule_ee104240cedd_3 (e : Evidence) :
    review check_ee104240cedd_3 e = .met ↔ confirmed check_ee104240cedd_3 e :=
  met_iff check_ee104240cedd_3 e
example : tests check_ee104240cedd_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《济南市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c
原文节选
第四条（节选）　宗教事务管理坚持保护合法、制止非法、遏制极端、抵御渗透、打击犯罪的原则；
多项原则分项复核
-/
def check_4ffb1ac4cf33_4 : Rule :=
  ⟨"宗教事务管理", "坚持", "保护合法", "制止非法", ["遏制极端", "抵御渗透", "打击犯罪"]⟩
theorem rule_4ffb1ac4cf33_4 (e : Evidence) :
    review check_4ffb1ac4cf33_4 e = .met ↔ confirmed check_4ffb1ac4cf33_4 e :=
  met_iff check_4ffb1ac4cf33_4 e
example : tests check_4ffb1ac4cf33_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《济南市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f042173005
原文节选
第四条（节选）　教育督导必须依法进行，坚持实事求是、客观公正的原则。
并列原则分项复核
-/
def check_193bb6ef1ee3_4 : Rule :=
  ⟨"教育督导必须依法进行，", "坚持", "实事求是", "客观公正", []⟩
theorem rule_193bb6ef1ee3_4 (e : Evidence) :
    review check_193bb6ef1ee3_4 e = .met ↔ confirmed check_193bb6ef1ee3_4 e :=
  met_iff check_193bb6ef1ee3_4 e
example : tests check_193bb6ef1ee3_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第三条（节选）　文明行为促进工作实行法治与德治相结合，坚持以人为本、社会共治、奖惩结合、系统推进的原则，
多项原则分项复核
-/
def check_4a785150e67e_3 : Rule :=
  ⟨"文明行为促进工作实行法治与德治相结合，", "坚持", "以人为本", "社会共治", ["奖惩结合", "系统推进"]⟩
theorem rule_4a785150e67e_3 (e : Evidence) :
    review check_4a785150e67e_3 e = .met ↔ confirmed check_4a785150e67e_3 e :=
  met_iff check_4a785150e67e_3 e
example : tests check_4a785150e67e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第三条（节选）　机动车和非道路移动机械排气污染防治坚持源头治理、防治结合、信息公开、社会共治的原则。
多项原则分项复核
-/
def check_e93ddb2ef599_3 : Rule :=
  ⟨"机动车和非道路移动机械排气污染防治", "坚持", "源头治理", "防治结合", ["信息公开", "社会共治"]⟩
theorem rule_e93ddb2ef599_3 (e : Evidence) :
    review check_e93ddb2ef599_3 e = .met ↔ confirmed check_e93ddb2ef599_3 e :=
  met_iff check_e93ddb2ef599_3 e
example : tests check_e93ddb2ef599_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第三条（节选）　气象灾害防御工作应当遵循以人为本、预防为主、科学防御、防治结合的原则，
多项原则分项复核
-/
def check_556720ee47d8_3 : Rule :=
  ⟨"气象灾害防御工作应当", "遵循", "以人为本", "预防为主", ["科学防御", "防治结合"]⟩
theorem rule_556720ee47d8_3 (e : Evidence) :
    review check_556720ee47d8_3 e = .met ↔ confirmed check_556720ee47d8_3 e :=
  met_iff check_556720ee47d8_3 e
example : tests check_556720ee47d8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第三条（节选）　水土保持工作坚持政府主导、谁开发利用水土资源谁负责保护、谁造成水土流失谁负责治理和补偿的原则。
多项原则分项复核
-/
def check_3c9b7394c1ce_3 : Rule :=
  ⟨"水土保持工作", "坚持", "政府主导", "谁开发利用水土资源谁负责保护", ["谁造成水土流失谁负责治理和补偿"]⟩
theorem rule_3c9b7394c1ce_3 (e : Evidence) :
    review check_3c9b7394c1ce_3 e = .met ↔ confirmed check_3c9b7394c1ce_3 e :=
  met_iff check_3c9b7394c1ce_3 e
example : tests check_3c9b7394c1ce_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第三条（节选）　节约用水坚持统筹规划、科学管控、合理开发、高效利用的原则，
多项原则分项复核
-/
def check_284707f7a9b2_3 : Rule :=
  ⟨"节约用水", "坚持", "统筹规划", "科学管控", ["合理开发", "高效利用"]⟩
theorem rule_284707f7a9b2_3 (e : Evidence) :
    review check_284707f7a9b2_3 e = .met ↔ confirmed check_284707f7a9b2_3 e :=
  met_iff check_284707f7a9b2_3 e
example : tests check_284707f7a9b2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《济南市黄河流域水资源节约集约利用规定》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11a84145c09
原文节选
第三条（节选）　水资源的节约集约利用应当服从黄河流域生态保护要求，与经济社会高质量发展相协调，遵循节水优先、统筹兼顾、集约使用、精打细算的原则，
多项原则分项复核
-/
def check_52433873a7c3_3 : Rule :=
  ⟨"水资源的节约集约利用应当服从黄河流域生态保护要求，与经济社会高质量发展相协调，", "遵循", "节水优先", "统筹兼顾", ["集约使用", "精打细算"]⟩
theorem rule_52433873a7c3_3 (e : Evidence) :
    review check_52433873a7c3_3 e = .met ↔ confirmed check_52433873a7c3_3 e :=
  met_iff check_52433873a7c3_3 e
example : tests check_52433873a7c3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
