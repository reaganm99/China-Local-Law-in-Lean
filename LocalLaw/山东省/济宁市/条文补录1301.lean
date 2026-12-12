import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文节选
第十二条（节选）　重点管理区内，禁止饲养大型犬只、烈性犬只等列入禁养名录的犬只。
直接禁止行为
-/
def check_1d38b14489e8_12 : Rule := ⟨.direct, "重点管理区内，", "", "饲养大型犬只、烈性犬只等列入禁养名录的犬只"⟩
theorem rule_1d38b14489e8_12 (e : Evidence) :
    review check_1d38b14489e8_12 e = .conflict ↔ conflictFacts check_1d38b14489e8_12 e :=
  conflict_iff check_1d38b14489e8_12 e
example : tests check_1d38b14489e8_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文节选
第三十条（节选）　禁止丢弃犬只尸体；
直接禁止行为
-/
def check_1d38b14489e8_30 : Rule := ⟨.direct, "", "", "丢弃犬只尸体"⟩
theorem rule_1d38b14489e8_30 (e : Evidence) :
    review check_1d38b14489e8_30 e = .conflict ↔ conflictFacts check_1d38b14489e8_30 e :=
  conflict_iff check_1d38b14489e8_30 e
example : tests check_1d38b14489e8_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文节选
第三十六条（节选）　禁止在住宅楼、办公楼内从事犬只销售、诊疗、展览、美容、寄养、训练等经营活动。
直接禁止行为
-/
def check_1d38b14489e8_36 : Rule := ⟨.direct, "", "", "在住宅楼、办公楼内从事犬只销售、诊疗、展览、美容、寄养、训练等经营活动"⟩
theorem rule_1d38b14489e8_36 (e : Evidence) :
    review check_1d38b14489e8_36 e = .conflict ↔ conflictFacts check_1d38b14489e8_36 e :=
  conflict_iff check_1d38b14489e8_36 e
example : tests check_1d38b14489e8_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第二十一条（节选）　任何单位和个人不得在非指定地点倾倒、抛洒或者堆放生活垃圾；
直接禁止行为
-/
def check_83908b107ac3_21 : Rule := ⟨.direct, "任何单位和个人", "", "在非指定地点倾倒、抛洒或者堆放生活垃圾"⟩
theorem rule_83908b107ac3_21 (e : Evidence) :
    review check_83908b107ac3_21 e = .conflict ↔ conflictFacts check_83908b107ac3_21 e :=
  conflict_iff check_83908b107ac3_21 e
example : tests check_83908b107ac3_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第二十八条（节选）　禁止向村庄内的道路、河道、坑塘、沟渠以及其他公共区域排放或者倾倒生活污水。
直接禁止行为
-/
def check_83908b107ac3_28 : Rule := ⟨.direct, "", "", "向村庄内的道路、河道、坑塘、沟渠以及其他公共区域排放或者倾倒生活污水"⟩
theorem rule_83908b107ac3_28 (e : Evidence) :
    review check_83908b107ac3_28 e = .conflict ↔ conflictFacts check_83908b107ac3_28 e :=
  conflict_iff check_83908b107ac3_28 e
example : tests check_83908b107ac3_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36
原文节选
第十三条（节选）　禁止新建、改建、扩建严重污染大气环境的项目。
直接禁止行为
-/
def check_66b0fbec1776_13 : Rule := ⟨.direct, "", "", "新建、改建、扩建严重污染大气环境的项目"⟩
theorem rule_66b0fbec1776_13 (e : Evidence) :
    review check_66b0fbec1776_13 e = .conflict ↔ conflictFacts check_66b0fbec1776_13 e :=
  conflict_iff check_66b0fbec1776_13 e
example : tests check_66b0fbec1776_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第二十一条（节选）　不得在中小学校园周边200米内开设互联网服务营业场所、电子游戏营业场所、经营性歌舞娱乐场所、成人用品经营场所等。
直接禁止行为
-/
def check_cc49fe915bac_21 : Rule := ⟨.direct, "", "", "在中小学校园周边200米内开设互联网服务营业场所、电子游戏营业场所、经营性歌舞娱乐场所、成人用品经营场所等"⟩
theorem rule_cc49fe915bac_21 (e : Evidence) :
    review check_cc49fe915bac_21 e = .conflict ↔ conflictFacts check_cc49fe915bac_21 e :=
  conflict_iff check_cc49fe915bac_21 e
example : tests check_cc49fe915bac_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第十四条（节选）　地下埋藏和水下遗存的文物，任何单位或者个人都不得私自发掘。
直接禁止行为
-/
def check_7ab21dc29727_14 : Rule := ⟨.direct, "地下埋藏和水下遗存的文物，任何单位或者个人都", "", "私自发掘"⟩
theorem rule_7ab21dc29727_14 (e : Evidence) :
    review check_7ab21dc29727_14 e = .conflict ↔ conflictFacts check_7ab21dc29727_14 e :=
  conflict_iff check_7ab21dc29727_14 e
example : tests check_7ab21dc29727_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第五十条（节选）　在雨水、污水分流地区，不得将污水排入雨水管网。
直接禁止行为
-/
def check_037a28b8c8f0_50 : Rule := ⟨.direct, "在雨水、污水分流地区，", "", "将污水排入雨水管网"⟩
theorem rule_037a28b8c8f0_50 (e : Evidence) :
    review check_037a28b8c8f0_50 e = .conflict ↔ conflictFacts check_037a28b8c8f0_50 e :=
  conflict_iff check_037a28b8c8f0_50 e
example : tests check_037a28b8c8f0_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第十九条（节选）　生态控制区内不得从事与生态保护建设无关的开发活动。
直接禁止行为
-/
def check_e4bb4907277a_19 : Rule := ⟨.direct, "生态控制区内", "", "从事与生态保护建设无关的开发活动"⟩
theorem rule_e4bb4907277a_19 (e : Evidence) :
    review check_e4bb4907277a_19 e = .conflict ↔ conflictFacts check_e4bb4907277a_19 e :=
  conflict_iff check_e4bb4907277a_19 e
example : tests check_e4bb4907277a_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4
原文节选
第二十五条（节选）　生产、储存、经营场所不得违规使用可燃夹芯材料彩钢板作为建筑材料。
直接禁止行为
-/
def check_63a70e1be7d2_25 : Rule := ⟨.direct, "生产、储存、经营场所", "", "违规使用可燃夹芯材料彩钢板作为建筑材料"⟩
theorem rule_63a70e1be7d2_25 (e : Evidence) :
    review check_63a70e1be7d2_25 e = .conflict ↔ conflictFacts check_63a70e1be7d2_25 e :=
  conflict_iff check_63a70e1be7d2_25 e
example : tests check_63a70e1be7d2_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第七条（节选）　红线图范围内的城镇公共道路、公共绿地、河道等公共区域不得划入物业服务区域。
直接禁止行为
-/
def check_c8b7975faa86_7 : Rule := ⟨.direct, "红线图范围内的城镇公共道路、公共绿地、河道等公共区域", "", "划入物业服务区域"⟩
theorem rule_c8b7975faa86_7 (e : Evidence) :
    review check_c8b7975faa86_7 e = .conflict ↔ conflictFacts check_c8b7975faa86_7 e :=
  conflict_iff check_c8b7975faa86_7 e
example : tests check_c8b7975faa86_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《济宁市鱼台大米保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c2087d21ce
原文节选
第九条（节选）　禁止擅自使用鱼台大米地理标志产品名称、地理标志专用标志。
擅自行为限制
-/
def check_5592ea641fa4_9 : Rule := ⟨.unilateral, "", "擅自", "使用鱼台大米地理标志产品名称、地理标志专用标志"⟩
theorem rule_5592ea641fa4_9 (e : Evidence) :
    review check_5592ea641fa4_9 e = .conflict ↔ conflictFacts check_5592ea641fa4_9 e :=
  conflict_iff check_5592ea641fa4_9 e
example : tests check_5592ea641fa4_9 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
