import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文节选
第十一条（节选）　中小企业发展专项资金管理使用坚持公开透明、定向使用、科学管理、注重效益的原则，
多项原则分项复核
-/
def check_b953d58365b5_11 : Rule :=
  ⟨"中小企业发展专项资金管理使用", "坚持", "公开透明", "定向使用", ["科学管理", "注重效益"]⟩
theorem rule_b953d58365b5_11 (e : Evidence) :
    review check_b953d58365b5_11 e = .met ↔ confirmed check_b953d58365b5_11 e :=
  met_iff check_b953d58365b5_11 e
example : tests check_b953d58365b5_11 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第三条（节选）　井冈山风景名胜区遵循科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_764ab554921e_3 : Rule :=
  ⟨"井冈山风景名胜区", "遵循", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_764ab554921e_3 (e : Evidence) :
    review check_764ab554921e_3 e = .met ↔ confirmed check_764ab554921e_3 e :=
  met_iff check_764ab554921e_3 e
example : tests check_764ab554921e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第三条（节选）　优化营商环境应当遵循市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_abfeea60a4d5_3 : Rule :=
  ⟨"优化营商环境应当", "遵循", "市场化", "法治化", ["国际化"]⟩
theorem rule_abfeea60a4d5_3 (e : Evidence) :
    review check_abfeea60a4d5_3 e = .met ↔ confirmed check_abfeea60a4d5_3 e :=
  met_iff check_abfeea60a4d5_3 e
example : tests check_abfeea60a4d5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第五十五条（节选）　县级以上人民政府及有关部门应当按照鼓励创新创业、坚守质量和安全底线原则，
并列原则分项复核
-/
def check_abfeea60a4d5_55 : Rule :=
  ⟨"县级以上人民政府及有关部门应当", "按照", "鼓励创新创业", "坚守质量和安全底线", []⟩
theorem rule_abfeea60a4d5_55 (e : Evidence) :
    review check_abfeea60a4d5_55 e = .met ↔ confirmed check_abfeea60a4d5_55 e :=
  met_iff check_abfeea60a4d5_55 e
example : tests check_abfeea60a4d5_55 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江西省保护性开采的特定矿种管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9936e7c0833
原文节选
第四条（节选）　对保护性矿种的管理实行统一规划、总量控制、规范经营、重点保护的原则。
多项原则分项复核
-/
def check_8c0f1066c9fe_4 : Rule :=
  ⟨"对保护性矿种的管理", "实行", "统一规划", "总量控制", ["规范经营", "重点保护"]⟩
theorem rule_8c0f1066c9fe_4 (e : Evidence) :
    review check_8c0f1066c9fe_4 e = .met ↔ confirmed check_8c0f1066c9fe_4 e :=
  met_iff check_8c0f1066c9fe_4 e
example : tests check_8c0f1066c9fe_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文节选
第十条（节选）　城市、县人民政府城乡规划行政主管部门和镇人民政府应当按照公开、公正、公平的原则，
多项原则分项复核
-/
def check_466bca7dd46a_10 : Rule :=
  ⟨"城市、县人民政府城乡规划行政主管部门和镇人民政府应当", "按照", "公开", "公正", ["公平"]⟩
theorem rule_466bca7dd46a_10 (e : Evidence) :
    review check_466bca7dd46a_10 e = .met ↔ confirmed check_466bca7dd46a_10 e :=
  met_iff check_466bca7dd46a_10 e
example : tests check_466bca7dd46a_10 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第三条（节选）　水土保持工作实行预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针，坚持谁开发利用水土资源谁负责保护、谁造成水土流失谁负责治理的原则。
并列原则分项复核
-/
def check_9635c3aa9001_3 : Rule :=
  ⟨"水土保持工作实行预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针，", "坚持", "谁开发利用水土资源谁负责保护", "谁造成水土流失谁负责治理", []⟩
theorem rule_9635c3aa9001_3 (e : Evidence) :
    review check_9635c3aa9001_3 e = .met ↔ confirmed check_9635c3aa9001_3 e :=
  met_iff check_9635c3aa9001_3 e
example : tests check_9635c3aa9001_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第三条（节选）　防洪工作实行全面规划、统筹兼顾、预防为主、综合治理、局部利益服从全局利益的原则。
多项原则分项复核
-/
def check_b5d1a5ca8b9e_3 : Rule :=
  ⟨"防洪工作", "实行", "全面规划", "统筹兼顾", ["预防为主", "综合治理", "局部利益服从全局利益"]⟩
theorem rule_b5d1a5ca8b9e_3 (e : Evidence) :
    review check_b5d1a5ca8b9e_3 e = .met ↔ confirmed check_b5d1a5ca8b9e_3 e :=
  met_iff check_b5d1a5ca8b9e_3 e
example : tests check_b5d1a5ca8b9e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第三条（节选）　风景区的保护和建设应当符合《庐山风景名胜区总体规划》，坚持山城湖联动、山上山下一体，遵循科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_7ccb75805a56_3 : Rule :=
  ⟨"风景区的保护和建设应当符合《庐山风景名胜区总体规划》，坚持山城湖联动、山上山下一体，", "遵循", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_7ccb75805a56_3 (e : Evidence) :
    review check_7ccb75805a56_3 e = .met ↔ confirmed check_7ccb75805a56_3 e :=
  met_iff check_7ccb75805a56_3 e
example : tests check_7ccb75805a56_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第三条（节选）　开发区的建设和发展应当树立新发展理念，坚持改革创新、规划引领、集群发展、节约集约、特色发展的原则，
多项原则分项复核
-/
def check_6acfc96cd556_3 : Rule :=
  ⟨"开发区的建设和发展应当树立新发展理念，", "坚持", "改革创新", "规划引领", ["集群发展", "节约集约", "特色发展"]⟩
theorem rule_6acfc96cd556_3 (e : Evidence) :
    review check_6acfc96cd556_3 e = .met ↔ confirmed check_6acfc96cd556_3 e :=
  met_iff check_6acfc96cd556_3 e
example : tests check_6acfc96cd556_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文节选
第三条（节选）　技术市场必须贯彻放开、搞活、扶植、引导的方针，按照统一管理、多家经营、管理与经营分开、为基层服务的原则，
多项原则分项复核
-/
def check_36dcc2842532_3 : Rule :=
  ⟨"技术市场必须贯彻放开、搞活、扶植、引导的方针，", "按照", "统一管理", "多家经营", ["管理与经营分开", "为基层服务"]⟩
theorem rule_36dcc2842532_3 (e : Evidence) :
    review check_36dcc2842532_3 e = .met ↔ confirmed check_36dcc2842532_3 e :=
  met_iff check_36dcc2842532_3 e
example : tests check_36dcc2842532_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第三条（节选）　抗旱工作应当坚持以人为本、预防为主、防抗结合和因地制宜、统筹兼顾、局部利益服从全局利益的原则，
多项原则分项复核
-/
def check_71cb889bf1d7_3 : Rule :=
  ⟨"抗旱工作应当", "坚持", "以人为本", "预防为主", ["防抗结合和因地制宜", "统筹兼顾", "局部利益服从全局利益"]⟩
theorem rule_71cb889bf1d7_3 (e : Evidence) :
    review check_71cb889bf1d7_3 e = .met ↔ confirmed check_71cb889bf1d7_3 e :=
  met_iff check_71cb889bf1d7_3 e
example : tests check_71cb889bf1d7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第三条（节选）　无障碍环境建设应当与经济社会发展水平相适应、与适老化改造相结合，遵循安全便利、实用易行、广泛受益的原则。
多项原则分项复核
-/
def check_5a223fca4f85_3 : Rule :=
  ⟨"无障碍环境建设应当与经济社会发展水平相适应、与适老化改造相结合，", "遵循", "安全便利", "实用易行", ["广泛受益"]⟩
theorem rule_5a223fca4f85_3 (e : Evidence) :
    review check_5a223fca4f85_3 e = .met ↔ confirmed check_5a223fca4f85_3 e :=
  met_iff check_5a223fca4f85_3 e
example : tests check_5a223fca4f85_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第三条（节选）　机动车排气污染防治应当坚持预防为主、防治结合的原则，
并列原则分项复核
-/
def check_3ba297b75882_3 : Rule :=
  ⟨"机动车排气污染防治应当", "坚持", "预防为主", "防治结合", []⟩
theorem rule_3ba297b75882_3 (e : Evidence) :
    review check_3ba297b75882_3 e = .met ↔ confirmed check_3ba297b75882_3 e :=
  met_iff check_3ba297b75882_3 e
example : tests check_3ba297b75882_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第四条（节选）　档案工作实行统一领导、分级管理的原则，
并列原则分项复核
-/
def check_df63097d177b_4 : Rule :=
  ⟨"档案工作", "实行", "统一领导", "分级管理", []⟩
theorem rule_df63097d177b_4 (e : Evidence) :
    review check_df63097d177b_4 e = .met ↔ confirmed check_df63097d177b_4 e :=
  met_iff check_df63097d177b_4 e
example : tests check_df63097d177b_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第四条（节选）　建设森林公园应当保持森林风景资源的完整性，坚持严格保护、科学管理、统筹规划、合理开发、可持续发展的原则，
多项原则分项复核
-/
def check_afc61c98027f_4 : Rule :=
  ⟨"建设森林公园应当保持森林风景资源的完整性，", "坚持", "严格保护", "科学管理", ["统筹规划", "合理开发", "可持续发展"]⟩
theorem rule_afc61c98027f_4 (e : Evidence) :
    review check_afc61c98027f_4 e = .met ↔ confirmed check_afc61c98027f_4 e :=
  met_iff check_afc61c98027f_4 e
example : tests check_afc61c98027f_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第二十八条（节选）　武夷山国家公园管理机构按照依法、自愿、有偿的原则，
多项原则分项复核
-/
def check_48e7f3ed55fa_28 : Rule :=
  ⟨"武夷山国家公园管理机构", "按照", "依法", "自愿", ["有偿"]⟩
theorem rule_48e7f3ed55fa_28 (e : Evidence) :
    review check_48e7f3ed55fa_28 e = .met ↔ confirmed check_48e7f3ed55fa_28 e :=
  met_iff check_48e7f3ed55fa_28 e
example : tests check_48e7f3ed55fa_28 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第三条（节选）　促进民营经济发展工作坚持中国共产党的领导，坚持平等对待、公平竞争、同等保护、共同发展的原则，
多项原则分项复核
-/
def check_5d38638ae8f6_3 : Rule :=
  ⟨"促进民营经济发展工作坚持中国共产党的领导，", "坚持", "平等对待", "公平竞争", ["同等保护", "共同发展"]⟩
theorem rule_5d38638ae8f6_3 (e : Evidence) :
    review check_5d38638ae8f6_3 e = .met ↔ confirmed check_5d38638ae8f6_3 e :=
  met_iff check_5d38638ae8f6_3 e
example : tests check_5d38638ae8f6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江西省法制宣传教育工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5db15308c2
原文节选
第四条（节选）　法制宣传教育工作实行全面规划、统一管理、分别实施、条块结合、以块为主、分类指导的原则，
多项原则分项复核
-/
def check_cfff438c4e64_4 : Rule :=
  ⟨"法制宣传教育工作", "实行", "全面规划", "统一管理", ["分别实施", "条块结合", "以块为主", "分类指导"]⟩
theorem rule_cfff438c4e64_4 (e : Evidence) :
    review check_cfff438c4e64_4 e = .met ↔ confirmed check_cfff438c4e64_4 e :=
  met_iff check_cfff438c4e64_4 e
example : tests check_cfff438c4e64_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第十九条（节选）　灌区用水按照统一调度、分级管理的原则，
并列原则分项复核
-/
def check_8b6d3b098901_19 : Rule :=
  ⟨"灌区用水", "按照", "统一调度", "分级管理", []⟩
theorem rule_8b6d3b098901_19 (e : Evidence) :
    review check_8b6d3b098901_19 e = .met ↔ confirmed check_8b6d3b098901_19 e :=
  met_iff check_8b6d3b098901_19 e
example : tests check_8b6d3b098901_19 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江西省非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f26209317ff
原文节选
第三条（节选）　非道路移动机械排气污染防治坚持政府主导、源头防范、标本兼治、突出重点、共同防治的原则。
多项原则分项复核
-/
def check_272ee52d9bcb_3 : Rule :=
  ⟨"非道路移动机械排气污染防治", "坚持", "政府主导", "源头防范", ["标本兼治", "突出重点", "共同防治"]⟩
theorem rule_272ee52d9bcb_3 (e : Evidence) :
    review check_272ee52d9bcb_3 e = .met ↔ confirmed check_272ee52d9bcb_3 e :=
  met_iff check_272ee52d9bcb_3 e
example : tests check_272ee52d9bcb_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
