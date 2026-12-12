import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第三条（节选）　促进人才发展坚持党管人才、因地制宜、精准施策、鼓励创新、优化服务的原则。
多项原则分项复核
-/
def check_39923fbda589_3 : Rule :=
  ⟨"促进人才发展", "坚持", "党管人才", "因地制宜", ["精准施策", "鼓励创新", "优化服务"]⟩
theorem rule_39923fbda589_3 (e : Evidence) :
    review check_39923fbda589_3 e = .met ↔ confirmed check_39923fbda589_3 e :=
  met_iff check_39923fbda589_3 e
example : tests check_39923fbda589_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第三条（节选）　停车管理坚持政府主导、科学规划、社会共治、安全高效、便民惠民的原则。
多项原则分项复核
-/
def check_b966712276a8_3 : Rule :=
  ⟨"停车管理", "坚持", "政府主导", "科学规划", ["社会共治", "安全高效", "便民惠民"]⟩
theorem rule_b966712276a8_3 (e : Evidence) :
    review check_b966712276a8_3 e = .met ↔ confirmed check_b966712276a8_3 e :=
  met_iff check_b966712276a8_3 e
example : tests check_b966712276a8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第三条（节选）　全民健身坚持以人民为中心,因地制宜、方便群众、科学文明的原则，
多项原则分项复核
-/
def check_538ab0144956_3 : Rule :=
  ⟨"全民健身", "坚持", "以人民为中心,因地制宜", "方便群众", ["科学文明"]⟩
theorem rule_538ab0144956_3 (e : Evidence) :
    review check_538ab0144956_3 e = .met ↔ confirmed check_538ab0144956_3 e :=
  met_iff check_538ab0144956_3 e
example : tests check_538ab0144956_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
原文节选
第四条（节选）　引导和规范公共文明行为应当坚持以人为本、社会共治、奖惩结合、系统推进的原则，
多项原则分项复核
-/
def check_c660a187536d_4 : Rule :=
  ⟨"引导和规范公共文明行为应当", "坚持", "以人为本", "社会共治", ["奖惩结合", "系统推进"]⟩
theorem rule_c660a187536d_4 (e : Evidence) :
    review check_c660a187536d_4 e = .met ↔ confirmed check_c660a187536d_4 e :=
  met_iff check_c660a187536d_4 e
example : tests check_c660a187536d_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第六条（节选）　出租汽车管理实行统筹规划、协调发展、统一管理、公平竞争的原则。
多项原则分项复核
-/
def check_4f130a964b2d_6 : Rule :=
  ⟨"出租汽车管理", "实行", "统筹规划", "协调发展", ["统一管理", "公平竞争"]⟩
theorem rule_4f130a964b2d_6 (e : Evidence) :
    review check_4f130a964b2d_6 e = .met ↔ confirmed check_4f130a964b2d_6 e :=
  met_iff check_4f130a964b2d_6 e
example : tests check_4f130a964b2d_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第三条（节选）　制定和实施城乡规划，应当坚持以人为本，遵循城乡统筹、合理布局、因地制宜、适度超前的原则，
多项原则分项复核
-/
def check_c9f8eb2faa87_3 : Rule :=
  ⟨"制定和实施城乡规划，应当坚持以人为本，", "遵循", "城乡统筹", "合理布局", ["因地制宜", "适度超前"]⟩
theorem rule_c9f8eb2faa87_3 (e : Evidence) :
    review check_c9f8eb2faa87_3 e = .met ↔ confirmed check_c9f8eb2faa87_3 e :=
  met_iff check_c9f8eb2faa87_3 e
example : tests check_c9f8eb2faa87_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第三条（节选）　城市园林绿化应当坚持以人为本、生态优先、科学规划、共建共享、严格保护、节约资源的原则。
多项原则分项复核
-/
def check_0e413a032353_3 : Rule :=
  ⟨"城市园林绿化应当", "坚持", "以人为本", "生态优先", ["科学规划", "共建共享", "严格保护", "节约资源"]⟩
theorem rule_0e413a032353_3 (e : Evidence) :
    review check_0e413a032353_3 e = .met ↔ confirmed check_0e413a032353_3 e :=
  met_iff check_0e413a032353_3 e
example : tests check_0e413a032353_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第四条（节选）　本市城市排水实行统筹规划、配套建设、保障安全、综合利用的原则。
多项原则分项复核
-/
def check_8af34adee6d2_4 : Rule :=
  ⟨"本市城市排水", "实行", "统筹规划", "配套建设", ["保障安全", "综合利用"]⟩
theorem rule_8af34adee6d2_4 (e : Evidence) :
    review check_8af34adee6d2_4 e = .met ↔ confirmed check_8af34adee6d2_4 e :=
  met_iff check_8af34adee6d2_4 e
example : tests check_8af34adee6d2_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第十九条（节选）　大气污染防治按照属地管理、分级负责、全面覆盖、责任到人的原则，
多项原则分项复核
-/
def check_685506ab50f3_19 : Rule :=
  ⟨"大气污染防治", "按照", "属地管理", "分级负责", ["全面覆盖", "责任到人"]⟩
theorem rule_685506ab50f3_19 (e : Evidence) :
    review check_685506ab50f3_19 e = .met ↔ confirmed check_685506ab50f3_19 e :=
  met_iff check_685506ab50f3_19 e
example : tests check_685506ab50f3_19 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市市花管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8cdb7661211
原文节选
第四条（节选）　市花管理坚持科学规划、绿色生态、景观融合、保护发展的原则。
多项原则分项复核
-/
def check_c1e68a807069_4 : Rule :=
  ⟨"市花管理", "坚持", "科学规划", "绿色生态", ["景观融合", "保护发展"]⟩
theorem rule_c1e68a807069_4 (e : Evidence) :
    review check_c1e68a807069_4 e = .met ↔ confirmed check_c1e68a807069_4 e :=
  met_iff check_c1e68a807069_4 e
example : tests check_c1e68a807069_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第四条（节选）　正定古城保护应当坚持以习近平新时代中国特色社会主义思想为指导，秉持正确的古城保护理念，切实保护好其历史文化价值，遵循保护优先、科学规划、严格管理、合理利用的原则，
多项原则分项复核
-/
def check_705e708effef_4 : Rule :=
  ⟨"正定古城保护应当坚持以习近平新时代中国特色社会主义思想为指导，秉持正确的古城保护理念，切实保护好其历史文化价值，", "遵循", "保护优先", "科学规划", ["严格管理", "合理利用"]⟩
theorem rule_705e708effef_4 (e : Evidence) :
    review check_705e708effef_4 e = .met ↔ confirmed check_705e708effef_4 e :=
  met_iff check_705e708effef_4 e
example : tests check_705e708effef_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第三条（节选）　河道管理应当服从防洪总体安排，遵循统筹规划、综合治理、保护优先、合理利用、绿色发展的原则。
多项原则分项复核
-/
def check_9f9076951686_3 : Rule :=
  ⟨"河道管理应当服从防洪总体安排，", "遵循", "统筹规划", "综合治理", ["保护优先", "合理利用", "绿色发展"]⟩
theorem rule_9f9076951686_3 (e : Evidence) :
    review check_9f9076951686_3 e = .met ↔ confirmed check_9f9076951686_3 e :=
  met_iff check_9f9076951686_3 e
example : tests check_9f9076951686_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第十八条（节选）　本市按照谁产生、谁付费的原则，
并列原则分项复核
-/
def check_675c1008128c_18 : Rule :=
  ⟨"本市", "按照", "谁产生", "谁付费", []⟩
theorem rule_675c1008128c_18 (e : Evidence) :
    review check_675c1008128c_18 e = .met ↔ confirmed check_675c1008128c_18 e :=
  met_iff check_675c1008128c_18 e
example : tests check_675c1008128c_18 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第三条（节选）　知识产权保护与促进工作应当坚持中国共产党的领导，遵循激励创造、有效运用、依法保护、科学管理、优化服务的原则。
多项原则分项复核
-/
def check_5e48f562cb68_3 : Rule :=
  ⟨"知识产权保护与促进工作应当坚持中国共产党的领导，", "遵循", "激励创造", "有效运用", ["依法保护", "科学管理", "优化服务"]⟩
theorem rule_5e48f562cb68_3 (e : Evidence) :
    review check_5e48f562cb68_3 e = .met ↔ confirmed check_5e48f562cb68_3 e :=
  met_iff check_5e48f562cb68_3 e
example : tests check_5e48f562cb68_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文节选
第三条（节选）　绿色建筑发展遵循统筹规划、政府推动、市场引导、绿色低碳、以人为本、因地制宜的原则。
多项原则分项复核
-/
def check_28825b784aff_3 : Rule :=
  ⟨"绿色建筑发展", "遵循", "统筹规划", "政府推动", ["市场引导", "绿色低碳", "以人为本", "因地制宜"]⟩
theorem rule_28825b784aff_3 (e : Evidence) :
    review check_28825b784aff_3 e = .met ↔ confirmed check_28825b784aff_3 e :=
  met_iff check_28825b784aff_3 e
example : tests check_28825b784aff_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文节选
第四条（节选）　西柏坡红色旅游区的保护与管理，坚持保护优先、科学规划、严格管理、永续利用的原则。
多项原则分项复核
-/
def check_529e4f948d9e_4 : Rule :=
  ⟨"西柏坡红色旅游区的保护与管理，", "坚持", "保护优先", "科学规划", ["严格管理", "永续利用"]⟩
theorem rule_529e4f948d9e_4 (e : Evidence) :
    review check_529e4f948d9e_4 e = .met ↔ confirmed check_529e4f948d9e_4 e :=
  met_iff check_529e4f948d9e_4 e
example : tests check_529e4f948d9e_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第四条（节选）　轨道交通工作应当坚持以人民为中心，遵循政府主导、统一规划、多元投资、安全高效、规范服务的原则。
多项原则分项复核
-/
def check_a4c2352d23d0_4 : Rule :=
  ⟨"轨道交通工作应当坚持以人民为中心，", "遵循", "政府主导", "统一规划", ["多元投资", "安全高效", "规范服务"]⟩
theorem rule_a4c2352d23d0_4 (e : Evidence) :
    review check_a4c2352d23d0_4 e = .met ↔ confirmed check_a4c2352d23d0_4 e :=
  met_iff check_a4c2352d23d0_4 e
example : tests check_a4c2352d23d0_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第十二条（节选）　编制轨道交通规划应当合理布局，本着快捷、畅通、便民的原则，
多项原则分项复核
-/
def check_a4c2352d23d0_12 : Rule :=
  ⟨"编制轨道交通规划应当合理布局，", "本着", "快捷", "畅通", ["便民"]⟩
theorem rule_a4c2352d23d0_12 (e : Evidence) :
    review check_a4c2352d23d0_12 e = .met ↔ confirmed check_a4c2352d23d0_12 e :=
  met_iff check_a4c2352d23d0_12 e
example : tests check_a4c2352d23d0_12 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
