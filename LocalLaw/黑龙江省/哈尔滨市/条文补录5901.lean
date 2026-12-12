import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第四条（节选）　人工影响天气工作实行统一计划、科学管理、安全作业、注重效益的原则。
多项原则分项复核
-/
def check_b2d3751c88c0_4 : Rule :=
  ⟨"人工影响天气工作", "实行", "统一计划", "科学管理", ["安全作业", "注重效益"]⟩
theorem rule_b2d3751c88c0_4 (e : Evidence) :
    review check_b2d3751c88c0_4 e = .met ↔ confirmed check_b2d3751c88c0_4 e :=
  met_iff check_b2d3751c88c0_4 e
example : tests check_b2d3751c88c0_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市侵华日军第七三一部队旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3af83437cb
原文节选
第四条（节选）　旧址的保护，坚持保护为主、抢救第一、合理利用、加强管理的原则，
多项原则分项复核
-/
def check_5b477d01b66e_4 : Rule :=
  ⟨"旧址的保护，", "坚持", "保护为主", "抢救第一", ["合理利用", "加强管理"]⟩
theorem rule_5b477d01b66e_4 (e : Evidence) :
    review check_5b477d01b66e_4 e = .met ↔ confirmed check_5b477d01b66e_4 e :=
  met_iff check_5b477d01b66e_4 e
example : tests check_5b477d01b66e_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第五条（节选）　城乡规划的制定和实施，应当综合考虑人口、资源和环境因素，遵循城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则，
多项原则分项复核
-/
def check_74a9f6ad62ef_5 : Rule :=
  ⟨"城乡规划的制定和实施，应当综合考虑人口、资源和环境因素，", "遵循", "城乡统筹", "合理布局", ["节约土地", "集约发展和先规划后建设"]⟩
theorem rule_74a9f6ad62ef_5 (e : Evidence) :
    review check_74a9f6ad62ef_5 e = .met ↔ confirmed check_74a9f6ad62ef_5 e :=
  met_iff check_74a9f6ad62ef_5 e
example : tests check_74a9f6ad62ef_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第三条（节选）　城市供水坚持安全卫生、节约用水、统筹兼顾、优先保障城市生活用水的原则。
多项原则分项复核
-/
def check_5631913bfe46_3 : Rule :=
  ⟨"城市供水", "坚持", "安全卫生", "节约用水", ["统筹兼顾", "优先保障城市生活用水"]⟩
theorem rule_5631913bfe46_3 (e : Evidence) :
    review check_5631913bfe46_3 e = .met ↔ confirmed check_5631913bfe46_3 e :=
  met_iff check_5631913bfe46_3 e
example : tests check_5631913bfe46_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第三条（节选）　居民居住环境保护，坚持预防为主、防治结合、综合治理和谁主管谁负责、谁污染谁治理的原则。
多项原则分项复核
-/
def check_bc0254bd9d34_3 : Rule :=
  ⟨"居民居住环境保护，", "坚持", "预防为主", "防治结合", ["综合治理和谁主管谁负责", "谁污染谁治理"]⟩
theorem rule_bc0254bd9d34_3 (e : Evidence) :
    review check_bc0254bd9d34_3 e = .met ↔ confirmed check_bc0254bd9d34_3 e :=
  met_iff check_bc0254bd9d34_3 e
example : tests check_bc0254bd9d34_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市环卫作业人员安全保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5
原文节选
第四条（节选）　环卫作业人员安全保障工作，坚持统一领导、分工负责、安全第一、预防为主的原则。
多项原则分项复核
-/
def check_9f4c47e96ee3_4 : Rule :=
  ⟨"环卫作业人员安全保障工作，", "坚持", "统一领导", "分工负责", ["安全第一", "预防为主"]⟩
theorem rule_9f4c47e96ee3_4 (e : Evidence) :
    review check_9f4c47e96ee3_4 e = .met ↔ confirmed check_9f4c47e96ee3_4 e :=
  met_iff check_9f4c47e96ee3_4 e
example : tests check_9f4c47e96ee3_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第三条（节选）　城市轨道交通管理实行统筹规划、综合协调、持续发展、安全运营、规范服务的原则。
多项原则分项复核
-/
def check_8bb90a4ad258_3 : Rule :=
  ⟨"城市轨道交通管理", "实行", "统筹规划", "综合协调", ["持续发展", "安全运营", "规范服务"]⟩
theorem rule_8bb90a4ad258_3 (e : Evidence) :
    review check_8bb90a4ad258_3 e = .met ↔ confirmed check_8bb90a4ad258_3 e :=
  met_iff check_8bb90a4ad258_3 e
example : tests check_8bb90a4ad258_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市道路限制交通若干规定》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f6eeae251efa
原文节选
第四条（节选）　限制交通应当坚持以人为本、公交优先、公开透明、科学合理的原则。
多项原则分项复核
-/
def check_1f4e67c5cacd_4 : Rule :=
  ⟨"限制交通应当", "坚持", "以人为本", "公交优先", ["公开透明", "科学合理"]⟩
theorem rule_1f4e67c5cacd_4 (e : Evidence) :
    review check_1f4e67c5cacd_4 e = .met ↔ confirmed check_1f4e67c5cacd_4 e :=
  met_iff check_1f4e67c5cacd_4 e
example : tests check_1f4e67c5cacd_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第三条（节选）　促进学生身心健康是全社会的共同责任，应当贯彻国家教育方针，践行社会主义核心价值观，遵循党委领导、政府主导、家校协同、社会参与的工作原则。
多项原则分项复核
-/
def check_a8eb9c3d8121_3 : Rule :=
  ⟨"促进学生身心健康是全社会的共同责任，应当贯彻国家教育方针，践行社会主义核心价值观，", "遵循", "党委领导", "政府主导", ["家校协同", "社会参与的工作"]⟩
theorem rule_a8eb9c3d8121_3 (e : Evidence) :
    review check_a8eb9c3d8121_3 e = .met ↔ confirmed check_a8eb9c3d8121_3 e :=
  met_iff check_a8eb9c3d8121_3 e
example : tests check_a8eb9c3d8121_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第三条（节选）　房屋使用安全管理坚持安全第一、预防为主、防治结合、属地管理的原则。
多项原则分项复核
-/
def check_5c720787244a_3 : Rule :=
  ⟨"房屋使用安全管理", "坚持", "安全第一", "预防为主", ["防治结合", "属地管理"]⟩
theorem rule_5c720787244a_3 (e : Evidence) :
    review check_5c720787244a_3 e = .met ↔ confirmed check_5c720787244a_3 e :=
  met_iff check_5c720787244a_3 e
example : tests check_5c720787244a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第三条（节选）　松花江沿江旅游发展坚持规划引领、生态优先、以人为本、开放共享、安全保障的原则，
多项原则分项复核
-/
def check_f97717d27600_3 : Rule :=
  ⟨"松花江沿江旅游发展", "坚持", "规划引领", "生态优先", ["以人为本", "开放共享", "安全保障"]⟩
theorem rule_f97717d27600_3 (e : Evidence) :
    review check_f97717d27600_3 e = .met ↔ confirmed check_f97717d27600_3 e :=
  met_iff check_f97717d27600_3 e
example : tests check_f97717d27600_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第四条（节选）　本市河道管理实行科学规划、综合整治、严格保护、合理利用的原则。
多项原则分项复核
-/
def check_1011717703fe_4 : Rule :=
  ⟨"本市河道管理", "实行", "科学规划", "综合整治", ["严格保护", "合理利用"]⟩
theorem rule_1011717703fe_4 (e : Evidence) :
    review check_1011717703fe_4 e = .met ↔ confirmed check_1011717703fe_4 e :=
  met_iff check_1011717703fe_4 e
example : tests check_1011717703fe_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第三条（节选）　爱国卫生工作以人民健康为中心，坚持政府主导、跨部门协作、全社会动员、预防为主、群防群控的原则。
多项原则分项复核
-/
def check_1f3345a79058_3 : Rule :=
  ⟨"爱国卫生工作以人民健康为中心，", "坚持", "政府主导", "跨部门协作", ["全社会动员", "预防为主", "群防群控"]⟩
theorem rule_1f3345a79058_3 (e : Evidence) :
    review check_1f3345a79058_3 e = .met ↔ confirmed check_1f3345a79058_3 e :=
  met_iff check_1f3345a79058_3 e
example : tests check_1f3345a79058_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文节选
第三条（节选）　水源保护坚持安全第一、预防为主、防治结合、综合治理的原则。
多项原则分项复核
-/
def check_11efe21df3fe_3 : Rule :=
  ⟨"水源保护", "坚持", "安全第一", "预防为主", ["防治结合", "综合治理"]⟩
theorem rule_11efe21df3fe_3 (e : Evidence) :
    review check_11efe21df3fe_3 e = .met ↔ confirmed check_11efe21df3fe_3 e :=
  met_iff check_11efe21df3fe_3 e
example : tests check_11efe21df3fe_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第三条（节选）　立法听证应当从实际出发，遵循民主、公开、公正、客观、效率的原则。
多项原则分项复核
-/
def check_38db80434386_3 : Rule :=
  ⟨"立法听证应当从实际出发，", "遵循", "民主", "公开", ["公正", "客观", "效率"]⟩
theorem rule_38db80434386_3 (e : Evidence) :
    review check_38db80434386_3 e = .met ↔ confirmed check_38db80434386_3 e :=
  met_iff check_38db80434386_3 e
example : tests check_38db80434386_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市金上京遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531
原文节选
第三条（节选）　遗址保护应当坚持保护为主、抢救第一、合理利用、加强管理的原则，
多项原则分项复核
-/
def check_0413cc6581f6_3 : Rule :=
  ⟨"遗址保护应当", "坚持", "保护为主", "抢救第一", ["合理利用", "加强管理"]⟩
theorem rule_0413cc6581f6_3 (e : Evidence) :
    review check_0413cc6581f6_3 e = .met ↔ confirmed check_0413cc6581f6_3 e :=
  met_iff check_0413cc6581f6_3 e
example : tests check_0413cc6581f6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c
原文节选
第三条（节选）　雷电灾害防御应当坚持以人为本、安全第一、预防为主、防治结合的原则。
多项原则分项复核
-/
def check_3f0691cf53a6_3 : Rule :=
  ⟨"雷电灾害防御应当", "坚持", "以人为本", "安全第一", ["预防为主", "防治结合"]⟩
theorem rule_3f0691cf53a6_3 (e : Evidence) :
    review check_3f0691cf53a6_3 e = .met ↔ confirmed check_3f0691cf53a6_3 e :=
  met_iff check_3f0691cf53a6_3 e
example : tests check_3f0691cf53a6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
