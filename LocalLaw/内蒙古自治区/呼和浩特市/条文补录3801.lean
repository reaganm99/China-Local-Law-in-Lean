import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文节选
第十五条（节选）　蒙古语地名的汉字译名应当符合国务院有关部门制定的少数民族语地名汉字译写规范。
符合要求核对
-/
def check_9eac690d36ba_15 : Rule := ⟨"蒙古语地名的汉字译名", none, .matchRule, "国务院有关部门制定的少数民族语地名汉字译写规范",
    "国务院有关部门制定的少数民族语地名汉字译写规范", [], none⟩
theorem rule_9eac690d36ba_15 (e : Evidence) :
    review check_9eac690d36ba_15 e = .unmet ↔ gap check_9eac690d36ba_15 e :=
  gap_iff check_9eac690d36ba_15 e
example : tests check_9eac690d36ba_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第二条（节选）　在本市行政区域内制定和实施城乡规划，在规划区内进行建设活动，必须遵守本条例。
遵守执行核对
-/
def check_24cb41f81f3e_2 : Rule := ⟨"在本市行政区域内制定和实施城乡规划，在规划区内进行建设活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_24cb41f81f3e_2 (e : Evidence) :
    review check_24cb41f81f3e_2 e = .unmet ↔ gap check_24cb41f81f3e_2 e :=
  gap_iff check_24cb41f81f3e_2 e
example : tests check_24cb41f81f3e_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文节选
第二条（节选）　在本市城市规划区内从事城市公共汽车客运的规划、设计、建设、经营、管理以及相关行为，应当遵守本条例。
遵守执行核对
-/
def check_207b63113ee8_2 : Rule := ⟨"在本市城市规划区内从事城市公共汽车客运的规划、设计、建设、经营、管理以及相关行为，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_207b63113ee8_2 (e : Evidence) :
    review check_207b63113ee8_2 e = .unmet ↔ gap check_207b63113ee8_2 e :=
  gap_iff check_207b63113ee8_2 e
example : tests check_207b63113ee8_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文节选
第十四条（节选）　火车站、长途客运站、大型商业中心、大型文体娱乐场所、大型住宅区、旅游景点和城市主次干道等建设项目，应当按照规划标准同步建设城市公共汽车客运服务设施。
依规办理核对
-/
def check_207b63113ee8_14 : Rule := ⟨"火车站、长途客运站、大型商业中心、大型文体娱乐场所、大型住宅区、旅游景点和城市主次干道等建设项目，", none, .applyRule, "规划标准",
    "规划标准", [], some "同步建设城市公共汽车客运服务设施"⟩
theorem rule_207b63113ee8_14 (e : Evidence) :
    review check_207b63113ee8_14 e = .unmet ↔ gap check_207b63113ee8_14 e :=
  gap_iff check_207b63113ee8_14 e
example : tests check_207b63113ee8_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第二条（节选）　凡在本市城市规划区（含开发区）国有土地范围内从事房地产交易，实施房地产交易管理，均应当遵守本条例。
遵守执行核对
-/
def check_fc7e751185bc_2 : Rule := ⟨"凡在本市城市规划区（含开发区）国有土地范围内从事房地产交易，实施房地产交易管理，均", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_fc7e751185bc_2 (e : Evidence) :
    review check_fc7e751185bc_2 e = .unmet ↔ gap check_fc7e751185bc_2 e :=
  gap_iff check_fc7e751185bc_2 e
example : tests check_fc7e751185bc_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文节选
第四条（节选）　大青山前坡生态保护应当遵循政府主导、保护优先、科学规划、合理利用、可持续发展、公众参与的原则。
原则适用核对
-/
def check_ccca55c5d98f_4 : Rule := ⟨"大青山前坡生态保护", none, .principle, "政府主导、保护优先、科学规划、合理利用、可持续发展、公众参与的原则",
    "政府主导、保护优先、科学规划、合理利用、可持续发展、公众参与的原则", [], none⟩
theorem rule_ccca55c5d98f_4 (e : Evidence) :
    review check_ccca55c5d98f_4 e = .unmet ↔ gap check_ccca55c5d98f_4 e :=
  gap_iff check_ccca55c5d98f_4 e
example : tests check_ccca55c5d98f_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第二十条（节选）　企业、事业单位、社会组织或者主管部门应当依照国家规定，通知相关工会参与设计审查、竣工验收工作。
依规办理核对
-/
def check_267bdf562330_20 : Rule := ⟨"企业、事业单位、社会组织或者主管部门", none, .applyRule, "国家规定",
    "国家规定", [], some "通知相关工会参与设计审查、竣工验收工作"⟩
theorem rule_267bdf562330_20 (e : Evidence) :
    review check_267bdf562330_20 e = .unmet ↔ gap check_267bdf562330_20 e :=
  gap_iff check_267bdf562330_20 e
example : tests check_267bdf562330_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《呼和浩特市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a60c56d4a
原文节选
第二条（节选）　本市行政区域内的国家机关、社会团体、企业事业单位及其他组织和公民，都应当遵守本条例。
遵守执行核对
-/
def check_b0f34160bb11_2 : Rule := ⟨"本市行政区域内的国家机关、社会团体、企业事业单位及其他组织和公民，都", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_b0f34160bb11_2 (e : Evidence) :
    review check_b0f34160bb11_2 e = .unmet ↔ gap check_b0f34160bb11_2 e :=
  gap_iff check_b0f34160bb11_2 e
example : tests check_b0f34160bb11_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
原文节选
第二条（节选）　在本市行政区域内从事气象探测、预报、服务和气象灾害防御、气候资源开发利用、气象科学技术研究以及气象信息传播等活动，应当遵守本条例。
遵守执行核对
-/
def check_0b71e1d3bd4a_2 : Rule := ⟨"在本市行政区域内从事气象探测、预报、服务和气象灾害防御、气候资源开发利用、气象科学技术研究以及气象信息传播等活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_0b71e1d3bd4a_2 (e : Evidence) :
    review check_0b71e1d3bd4a_2 e = .unmet ↔ gap check_0b71e1d3bd4a_2 e :=
  gap_iff check_0b71e1d3bd4a_2 e
example : tests check_0b71e1d3bd4a_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《呼和浩特市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
原文节选
第二条（节选）　在市行政区域内从事水土保持或者从事可能造成水土流失的生产建设活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_15edd20c3e19_2 : Rule := ⟨"在市行政区域内从事水土保持或者从事可能造成水土流失的生产建设活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_15edd20c3e19_2 (e : Evidence) :
    review check_15edd20c3e19_2 e = .unmet ↔ gap check_15edd20c3e19_2 e :=
  gap_iff check_15edd20c3e19_2 e
example : tests check_15edd20c3e19_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
原文节选
第三条（节选）　耕地污染防治应当坚持预防为主、保护优先、分类管理、风险管控、污染担责、公众参与的原则。
原则适用核对
-/
def check_869544b9b7d2_3 : Rule := ⟨"耕地污染防治", none, .principle, "预防为主、保护优先、分类管理、风险管控、污染担责、公众参与的原则",
    "预防为主、保护优先、分类管理、风险管控、污染担责、公众参与的原则", [], none⟩
theorem rule_869544b9b7d2_3 (e : Evidence) :
    review check_869544b9b7d2_3 e = .unmet ↔ gap check_869544b9b7d2_3 e :=
  gap_iff check_869544b9b7d2_3 e
example : tests check_869544b9b7d2_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
