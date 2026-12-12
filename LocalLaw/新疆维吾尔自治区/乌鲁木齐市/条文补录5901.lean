import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第四条（节选）　城市排水实行统一规划、配套建设的原则，
并列原则分项复核
-/
def check_50a753d7c8bd_4 : Rule :=
  ⟨"城市排水", "实行", "统一规划", "配套建设", []⟩
theorem rule_50a753d7c8bd_4 (e : Evidence) :
    review check_50a753d7c8bd_4 e = .met ↔ confirmed check_50a753d7c8bd_4 e :=
  met_iff check_50a753d7c8bd_4 e
example : tests check_50a753d7c8bd_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第四条（节选）　城市热力实行统一规划、配套建设、分级负责、安全运行、协调发展、稳定供应、全面保障、节能环保的原则。
多项原则分项复核
-/
def check_b5316fb27c78_4 : Rule :=
  ⟨"城市热力", "实行", "统一规划", "配套建设", ["分级负责", "安全运行", "协调发展", "稳定供应", "全面保障", "节能环保"]⟩
theorem rule_b5316fb27c78_4 (e : Evidence) :
    review check_b5316fb27c78_4 e = .met ↔ confirmed check_b5316fb27c78_4 e :=
  met_iff check_b5316fb27c78_4 e
example : tests check_b5316fb27c78_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文节选
第三条（节选）　本市客运出租汽车经营管理遵循统筹发展、合法经营、公平竞争、安全运营、优质服务、节能环保的原则，
多项原则分项复核
-/
def check_1593c14a785c_3 : Rule :=
  ⟨"本市客运出租汽车经营管理", "遵循", "统筹发展", "合法经营", ["公平竞争", "安全运营", "优质服务", "节能环保"]⟩
theorem rule_1593c14a785c_3 (e : Evidence) :
    review check_1593c14a785c_3 e = .met ↔ confirmed check_1593c14a785c_3 e :=
  met_iff check_1593c14a785c_3 e
example : tests check_1593c14a785c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc2576142
原文节选
第三条（节选）　居家养老服务应当以居住在家老年人的服务需求为导向，坚持自愿选择、就近便利、安全优质、价格合理的原则。
多项原则分项复核
-/
def check_8bd8b17d80c3_3 : Rule :=
  ⟨"居家养老服务应当以居住在家老年人的服务需求为导向，", "坚持", "自愿选择", "就近便利", ["安全优质", "价格合理"]⟩
theorem rule_8bd8b17d80c3_3 (e : Evidence) :
    review check_8bd8b17d80c3_3 e = .met ↔ confirmed check_8bd8b17d80c3_3 e :=
  met_iff check_8bd8b17d80c3_3 e
example : tests check_8bd8b17d80c3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第三条（节选）　机动车和非道路移动机械排气污染防治工作坚持预防为主、防治结合、社会共治、排污担责的原则。
多项原则分项复核
-/
def check_bb0aee8de5a2_3 : Rule :=
  ⟨"机动车和非道路移动机械排气污染防治工作", "坚持", "预防为主", "防治结合", ["社会共治", "排污担责"]⟩
theorem rule_bb0aee8de5a2_3 (e : Evidence) :
    review check_bb0aee8de5a2_3 e = .met ↔ confirmed check_bb0aee8de5a2_3 e :=
  met_iff check_bb0aee8de5a2_3 e
example : tests check_bb0aee8de5a2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第三条（节选）　节约用水管理应当遵循节水优先、空间均衡、系统治理、两手发力的治水方针，坚持统一管理、科学规划、统筹协调、提高效率的原则，
多项原则分项复核
-/
def check_6ecc7719b904_3 : Rule :=
  ⟨"节约用水管理应当遵循节水优先、空间均衡、系统治理、两手发力的治水方针，", "坚持", "统一管理", "科学规划", ["统筹协调", "提高效率"]⟩
theorem rule_6ecc7719b904_3 (e : Evidence) :
    review check_6ecc7719b904_3 e = .met ↔ confirmed check_6ecc7719b904_3 e :=
  met_iff check_6ecc7719b904_3 e
example : tests check_6ecc7719b904_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第三条（节选）　城市轨道交通管理应当遵循以人为本、安全便捷、科学规划、统筹协调、综合治理的原则。
多项原则分项复核
-/
def check_5c8ff840c3c6_3 : Rule :=
  ⟨"城市轨道交通管理应当", "遵循", "以人为本", "安全便捷", ["科学规划", "统筹协调", "综合治理"]⟩
theorem rule_5c8ff840c3c6_3 (e : Evidence) :
    review check_5c8ff840c3c6_3 e = .met ↔ confirmed check_5c8ff840c3c6_3 e :=
  met_iff check_5c8ff840c3c6_3 e
example : tests check_5c8ff840c3c6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文节选
第四条（节选）　防雷减灾工作实行安全第一、预防为主、防治结合的原则。
多项原则分项复核
-/
def check_4dbf274a3075_4 : Rule :=
  ⟨"防雷减灾工作", "实行", "安全第一", "预防为主", ["防治结合"]⟩
theorem rule_4dbf274a3075_4 (e : Evidence) :
    review check_4dbf274a3075_4 e = .met ↔ confirmed check_4dbf274a3075_4 e :=
  met_iff check_4dbf274a3075_4 e
example : tests check_4dbf274a3075_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017627435d0b5665
原文节选
第六条（节选）　经开区应当坚持市场化、法治化原则，
并列原则分项复核
-/
def check_ffcc97c95ed1_6 : Rule :=
  ⟨"经开区应当", "坚持", "市场化", "法治化", []⟩
theorem rule_ffcc97c95ed1_6 (e : Evidence) :
    review check_ffcc97c95ed1_6 e = .met ↔ confirmed check_ffcc97c95ed1_6 e :=
  met_iff check_ffcc97c95ed1_6 e
example : tests check_ffcc97c95ed1_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017627495d074a3d
原文节选
第六条（节选）　高新区应当坚持市场化、法治化原则，
并列原则分项复核
-/
def check_b3838dfe8653_6 : Rule :=
  ⟨"高新区应当", "坚持", "市场化", "法治化", []⟩
theorem rule_b3838dfe8653_6 (e : Evidence) :
    review check_b3838dfe8653_6 e = .met ↔ confirmed check_b3838dfe8653_6 e :=
  met_iff check_b3838dfe8653_6 e
example : tests check_b3838dfe8653_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
