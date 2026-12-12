import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《南京市企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c59d059b
原文节选
第三条（节选）　市、区人民政府按照政企分开、政府公共管理职能与国有资产出资人职能分开的原则，
并列原则分项复核
-/
def check_7eb19cb50f17_3 : Rule :=
  ⟨"市、区人民政府", "按照", "政企分开", "政府公共管理职能与国有资产出资人职能分开", []⟩
theorem rule_7eb19cb50f17_3 (e : Evidence) :
    review check_7eb19cb50f17_3 e = .met ↔ confirmed check_7eb19cb50f17_3 e :=
  met_iff check_7eb19cb50f17_3 e
example : tests check_7eb19cb50f17_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第三条（节选）　物业管理坚持党委领导、政府组织、部门协同、属地管理、业主自治、行业自律、专业服务、科技支撑的原则。
多项原则分项复核
-/
def check_0d36b2fd5de1_3 : Rule :=
  ⟨"物业管理", "坚持", "党委领导", "政府组织", ["部门协同", "属地管理", "业主自治", "行业自律", "专业服务", "科技支撑"]⟩
theorem rule_0d36b2fd5de1_3 (e : Evidence) :
    review check_0d36b2fd5de1_3 e = .met ↔ confirmed check_0d36b2fd5de1_3 e :=
  met_iff check_0d36b2fd5de1_3 e
example : tests check_0d36b2fd5de1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第二十二条（节选）　公共供水、自建设施供水价格根据国家、省有关规定，按照补偿成本、合理收益、优质优价、公平负担的原则，
多项原则分项复核
-/
def check_489c86034bc0_22 : Rule :=
  ⟨"公共供水、自建设施供水价格根据国家、省有关规定，", "按照", "补偿成本", "合理收益", ["优质优价", "公平负担"]⟩
theorem rule_489c86034bc0_22 (e : Evidence) :
    review check_489c86034bc0_22 e = .met ↔ confirmed check_489c86034bc0_22 e :=
  met_iff check_489c86034bc0_22 e
example : tests check_489c86034bc0_22 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第九条（节选）　编制公共客运发展规划应当从经济社会发展的实际需要出发，按照统筹协调、适度超前、方便出行的原则，
多项原则分项复核
-/
def check_ea838167428b_9 : Rule :=
  ⟨"编制公共客运发展规划应当从经济社会发展的实际需要出发，", "按照", "统筹协调", "适度超前", ["方便出行"]⟩
theorem rule_ea838167428b_9 (e : Evidence) :
    review check_ea838167428b_9 e = .met ↔ confirmed check_ea838167428b_9 e :=
  met_iff check_ea838167428b_9 e
example : tests check_ea838167428b_9 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文节选
第十七条（节选）　农田水利工程实行谁投资、谁管理、谁使用、谁受益的原则。
多项原则分项复核
-/
def check_48671c1c494c_17 : Rule :=
  ⟨"农田水利工程", "实行", "谁投资", "谁管理", ["谁使用", "谁受益"]⟩
theorem rule_48671c1c494c_17 (e : Evidence) :
    review check_48671c1c494c_17 e = .met ↔ confirmed check_48671c1c494c_17 e :=
  met_iff check_48671c1c494c_17 e
example : tests check_48671c1c494c_17 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南京市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b72195d92540f
原文节选
第三条（节选）　南朝陵墓石刻保护，遵循统筹规划、科学保护、合理利用、深化研究、注重传承的原则，
多项原则分项复核
-/
def check_d871679cdd1c_3 : Rule :=
  ⟨"南朝陵墓石刻保护，", "遵循", "统筹规划", "科学保护", ["合理利用", "深化研究", "注重传承"]⟩
theorem rule_d871679cdd1c_3 (e : Evidence) :
    review check_d871679cdd1c_3 e = .met ↔ confirmed check_d871679cdd1c_3 e :=
  met_iff check_d871679cdd1c_3 e
example : tests check_d871679cdd1c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文节选
第六条（节选）　市场经营者、场内经营者从事经营活动，应当遵守法律、法规，遵循自愿、公平、诚实信用的原则，
多项原则分项复核
-/
def check_6b0c94a089c5_6 : Rule :=
  ⟨"市场经营者、场内经营者从事经营活动，应当遵守法律、法规，", "遵循", "自愿", "公平", ["诚实信用"]⟩
theorem rule_6b0c94a089c5_6 (e : Evidence) :
    review check_6b0c94a089c5_6 e = .met ↔ confirmed check_6b0c94a089c5_6 e :=
  met_iff check_6b0c94a089c5_6 e
example : tests check_6b0c94a089c5_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第三条（节选）　固体废物污染环境防治坚持减量化、资源化、无害化和污染担责原则，
多项原则分项复核
-/
def check_121b064c85d5_3 : Rule :=
  ⟨"固体废物污染环境防治", "坚持", "减量化", "资源化", ["无害化和污染担责"]⟩
theorem rule_121b064c85d5_3 (e : Evidence) :
    review check_121b064c85d5_3 e = .met ↔ confirmed check_121b064c85d5_3 e :=
  met_iff check_121b064c85d5_3 e
example : tests check_121b064c85d5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第三十三条（节选）　历史地名保护应当坚持使用为主、注重传承的原则，
并列原则分项复核
-/
def check_607306b04582_33 : Rule :=
  ⟨"历史地名保护应当", "坚持", "使用为主", "注重传承", []⟩
theorem rule_607306b04582_33 (e : Evidence) :
    review check_607306b04582_33 e = .met ↔ confirmed check_607306b04582_33 e :=
  met_iff check_607306b04582_33 e
example : tests check_607306b04582_33 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第三条（节选）　大气污染防治以改善大气环境质量为目标，坚持预防为主、防治结合、源头控制、损害担责的原则，
多项原则分项复核
-/
def check_7be9f2a3a457_3 : Rule :=
  ⟨"大气污染防治以改善大气环境质量为目标，", "坚持", "预防为主", "防治结合", ["源头控制", "损害担责"]⟩
theorem rule_7be9f2a3a457_3 (e : Evidence) :
    review check_7be9f2a3a457_3 e = .met ↔ confirmed check_7be9f2a3a457_3 e :=
  met_iff check_7be9f2a3a457_3 e
example : tests check_7be9f2a3a457_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第三条（节选）　风景名胜区遵循科学规划、严格保护、合理利用、依法管理的原则，
多项原则分项复核
-/
def check_76c6519fcf02_3 : Rule :=
  ⟨"风景名胜区", "遵循", "科学规划", "严格保护", ["合理利用", "依法管理"]⟩
theorem rule_76c6519fcf02_3 (e : Evidence) :
    review check_76c6519fcf02_3 e = .met ↔ confirmed check_76c6519fcf02_3 e :=
  met_iff check_76c6519fcf02_3 e
example : tests check_76c6519fcf02_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第三条（节选）　安全生产工作坚持党的领导，坚持党政同责、一岗双责、齐抓共管、失职追责的原则。
多项原则分项复核
-/
def check_6ccc1caf355f_3 : Rule :=
  ⟨"安全生产工作坚持党的领导，", "坚持", "党政同责", "一岗双责", ["齐抓共管", "失职追责"]⟩
theorem rule_6ccc1caf355f_3 (e : Evidence) :
    review check_6ccc1caf355f_3 e = .met ↔ confirmed check_6ccc1caf355f_3 e :=
  met_iff check_6ccc1caf355f_3 e
example : tests check_6ccc1caf355f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文节选
第七条（节选）　本市按照资源互补、信息互通、市场共享、协调发展的原则，
多项原则分项复核
-/
def check_592ed8f3fb06_7 : Rule :=
  ⟨"本市", "按照", "资源互补", "信息互通", ["市场共享", "协调发展"]⟩
theorem rule_592ed8f3fb06_7 (e : Evidence) :
    review check_592ed8f3fb06_7 e = .met ↔ confirmed check_592ed8f3fb06_7 e :=
  met_iff check_592ed8f3fb06_7 e
example : tests check_592ed8f3fb06_7 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南京市森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358
原文节选
第二十条（节选）　森林火灾的扑救，按照属地管理、分级负责、专群结合的原则，
多项原则分项复核
-/
def check_70f6535ed6b5_20 : Rule :=
  ⟨"森林火灾的扑救，", "按照", "属地管理", "分级负责", ["专群结合"]⟩
theorem rule_70f6535ed6b5_20 (e : Evidence) :
    review check_70f6535ed6b5_20 e = .met ↔ confirmed check_70f6535ed6b5_20 e :=
  met_iff check_70f6535ed6b5_20 e
example : tests check_70f6535ed6b5_20 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第三条（节选）　水库的管理保护和开发利用遵循安全第一、保护优先、统筹兼顾、合理利用的原则。
多项原则分项复核
-/
def check_92795730f937_3 : Rule :=
  ⟨"水库的管理保护和开发利用", "遵循", "安全第一", "保护优先", ["统筹兼顾", "合理利用"]⟩
theorem rule_92795730f937_3 (e : Evidence) :
    review check_92795730f937_3 e = .met ↔ confirmed check_92795730f937_3 e :=
  met_iff check_92795730f937_3 e
example : tests check_92795730f937_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第三条（节选）　流动人口服务管理应当遵循以人为本、公平对待、依法管理、融合发展的原则，
多项原则分项复核
-/
def check_7554387f4172_3 : Rule :=
  ⟨"流动人口服务管理应当", "遵循", "以人为本", "公平对待", ["依法管理", "融合发展"]⟩
theorem rule_7554387f4172_3 (e : Evidence) :
    review check_7554387f4172_3 e = .met ↔ confirmed check_7554387f4172_3 e :=
  met_iff check_7554387f4172_3 e
example : tests check_7554387f4172_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第四条（节选）　社会信用体系建设遵循系统推进、共建共享、强化应用、维护安全的原则，
多项原则分项复核
-/
def check_515e0fb155dc_4 : Rule :=
  ⟨"社会信用体系建设", "遵循", "系统推进", "共建共享", ["强化应用", "维护安全"]⟩
theorem rule_515e0fb155dc_4 (e : Evidence) :
    review check_515e0fb155dc_4 e = .met ↔ confirmed check_515e0fb155dc_4 e :=
  met_iff check_515e0fb155dc_4 e
example : tests check_515e0fb155dc_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第三条（节选）　坚持以人民为中心的发展思想，按照系统治理、依法治理、综合治理、源头治理的原则，
多项原则分项复核
-/
def check_5567adcc145b_3 : Rule :=
  ⟨"坚持以人民为中心的发展思想，", "按照", "系统治理", "依法治理", ["综合治理", "源头治理"]⟩
theorem rule_5567adcc145b_3 (e : Evidence) :
    review check_5567adcc145b_3 e = .met ↔ confirmed check_5567adcc145b_3 e :=
  met_iff check_5567adcc145b_3 e
example : tests check_5567adcc145b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第六十二条（节选）　本市建立和完善有利于自主创新的科技创新评价制度，根据不同科技创新活动的特点，按照公开、公平、公正的原则，
多项原则分项复核
-/
def check_3287e27298cb_62 : Rule :=
  ⟨"本市建立和完善有利于自主创新的科技创新评价制度，根据不同科技创新活动的特点，", "按照", "公开", "公平", ["公正"]⟩
theorem rule_3287e27298cb_62 (e : Evidence) :
    review check_3287e27298cb_62 e = .met ↔ confirmed check_3287e27298cb_62 e :=
  met_iff check_3287e27298cb_62 e
example : tests check_3287e27298cb_62 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第三条（节选）　本市管线管理遵循综合规划、统筹建设、信息共享、保障安全的原则，
多项原则分项复核
-/
def check_6713cf1183f8_3 : Rule :=
  ⟨"本市管线管理", "遵循", "综合规划", "统筹建设", ["信息共享", "保障安全"]⟩
theorem rule_6713cf1183f8_3 (e : Evidence) :
    review check_6713cf1183f8_3 e = .met ↔ confirmed check_6713cf1183f8_3 e :=
  met_iff check_6713cf1183f8_3 e
example : tests check_6713cf1183f8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第十六条（节选）　既有架空线应当按照统筹规划、严格控制、节约用地原则，
多项原则分项复核
-/
def check_6713cf1183f8_16 : Rule :=
  ⟨"既有架空线应当", "按照", "统筹规划", "严格控制", ["节约用地"]⟩
theorem rule_6713cf1183f8_16 (e : Evidence) :
    review check_6713cf1183f8_16 e = .met ↔ confirmed check_6713cf1183f8_16 e :=
  met_iff check_6713cf1183f8_16 e
example : tests check_6713cf1183f8_16 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第三条（节选）　道路交通安全管理应当坚持以人为本、依法治理、安全第一、预防为主的原则，
多项原则分项复核
-/
def check_e3b6f3942ad4_3 : Rule :=
  ⟨"道路交通安全管理应当", "坚持", "以人为本", "依法治理", ["安全第一", "预防为主"]⟩
theorem rule_e3b6f3942ad4_3 (e : Evidence) :
    review check_e3b6f3942ad4_3 e = .met ↔ confirmed check_e3b6f3942ad4_3 e :=
  met_iff check_e3b6f3942ad4_3 e
example : tests check_e3b6f3942ad4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
