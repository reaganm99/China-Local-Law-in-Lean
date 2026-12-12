import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《海南省东坡文化保护发展规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb519470a6cc8
原文节选
第三条（节选）　东坡文化保护发展工作应当遵循科学规划、严格保护、合理利用、传承发展、政府主导、社会参与的原则。
原则适用核对
-/
def check_bdd693a2f082_3 : Rule := ⟨"东坡文化保护发展工作", none, .principle, "科学规划、严格保护、合理利用、传承发展、政府主导、社会参与的原则",
    "科学规划、严格保护、合理利用、传承发展、政府主导、社会参与的原则", [], none⟩
theorem rule_bdd693a2f082_3 (e : Evidence) :
    review check_bdd693a2f082_3 e = .unmet ↔ gap check_bdd693a2f082_3 e :=
  gap_iff check_bdd693a2f082_3 e
example : tests check_bdd693a2f082_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
原文节选
第三条（节选）　凡在本省行政区域内从事农业机械的生产、销售、使用、维修、科研、教育、推广、管理活动的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_3f7d5215997a_3 : Rule := ⟨"凡在本省行政区域内从事农业机械的生产、销售、使用、维修、科研、教育、推广、管理活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_3f7d5215997a_3 (e : Evidence) :
    review check_3f7d5215997a_3 e = .unmet ↔ gap check_3f7d5215997a_3 e :=
  gap_iff check_3f7d5215997a_3 e
example : tests check_3f7d5215997a_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第六十一条（节选）　省人大常委会批准决定对地方性法规和自治条例、单行条例作出修改的，报请批准的机关应当依照批准决定进行修改后公布实施。
依规办理核对
-/
def check_f96c7ddec92d_61 : Rule := ⟨"省人大常委会批准决定对地方性法规和自治条例、单行条例作出修改的，报请批准的机关", none, .applyRule, "批准决定",
    "批准决定", [], some "进行修改后公布实施"⟩
theorem rule_f96c7ddec92d_61 (e : Evidence) :
    review check_f96c7ddec92d_61 e = .unmet ↔ gap check_f96c7ddec92d_61 e :=
  gap_iff check_f96c7ddec92d_61 e
example : tests check_f96c7ddec92d_61 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第三条（节选）　华侨权益保护应当遵循平等保护的原则。
原则适用核对
-/
def check_ce186ae79d0c_3 : Rule := ⟨"华侨权益保护", none, .principle, "平等保护的原则",
    "平等保护的原则", [], none⟩
theorem rule_ce186ae79d0c_3 (e : Evidence) :
    review check_ce186ae79d0c_3 e = .unmet ↔ gap check_ce186ae79d0c_3 e :=
  gap_iff check_ce186ae79d0c_3 e
example : tests check_ce186ae79d0c_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第十三条（节选）　设在城市道路上的各类管线的检查井、箱盖或者城市道路附属设施应当符合城市道路养护规范。
符合要求核对
-/
def check_814bb514de71_13 : Rule := ⟨"设在城市道路上的各类管线的检查井、箱盖或者城市道路附属设施", none, .matchRule, "城市道路养护规范",
    "城市道路养护规范", [], none⟩
theorem rule_814bb514de71_13 (e : Evidence) :
    review check_814bb514de71_13 e = .unmet ↔ gap check_814bb514de71_13 e :=
  gap_iff check_814bb514de71_13 e
example : tests check_814bb514de71_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第三十二条（节选）　县级以上人民政府农业、林业主管部门、乡（镇）人民政府以及发包方应当按照各自职责，负责承包合同、土地承包经营权证或者林权证的登记、建档、保管和提供查询等工作。
依规办理核对
-/
def check_12f4262db827_32 : Rule := ⟨"县级以上人民政府农业、林业主管部门、乡（镇）人民政府以及发包方", none, .applyRule, "各自职责",
    "各自职责", [], some "负责承包合同、土地承包经营权证或者林权证的登记、建档、保管和提供查询等工作"⟩
theorem rule_12f4262db827_32 (e : Evidence) :
    review check_12f4262db827_32 e = .unmet ↔ gap check_12f4262db827_32 e :=
  gap_iff check_12f4262db827_32 e
example : tests check_12f4262db827_32 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第三条（节选）　政府采购应当遵循公开透明、公平公正、诚实信用、高效廉洁原则。
原则适用核对
-/
def check_fcd4a79e07d1_3 : Rule := ⟨"政府采购", none, .principle, "公开透明、公平公正、诚实信用、高效廉洁原则",
    "公开透明、公平公正、诚实信用、高效廉洁原则", [], none⟩
theorem rule_fcd4a79e07d1_3 (e : Evidence) :
    review check_fcd4a79e07d1_3 e = .unmet ↔ gap check_fcd4a79e07d1_3 e :=
  gap_iff check_fcd4a79e07d1_3 e
example : tests check_fcd4a79e07d1_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第二十条（节选）　实行保修的商品，在保修期内没有保修点或者保修点已经撤销的，商品的销售者应当按照消费者的要求负责修理、换货或者退货。
依规办理核对
-/
def check_f748abf5ed92_20 : Rule := ⟨"实行保修的商品，在保修期内没有保修点或者保修点已经撤销的，商品的销售者", none, .applyRule, "消费者的要求",
    "消费者的要求", [], some "负责修理、换货或者退货"⟩
theorem rule_f748abf5ed92_20 (e : Evidence) :
    review check_f748abf5ed92_20 e = .unmet ↔ gap check_f748abf5ed92_20 e :=
  gap_iff check_f748abf5ed92_20 e
example : tests check_f748abf5ed92_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《海南省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a7785095a
原文节选
第二条（节选）　凡在本省行政区域内举行的集会、游行、示威，必须遵守《集会游行示威法》和本办法。
遵守执行核对
-/
def check_b0ec215c7918_2 : Rule := ⟨"凡在本省行政区域内举行的集会、游行、示威，", some "本省行政区域内", .observe, "《集会游行示威法》和本办法",
    "《集会游行示威法》和本办法", [], none⟩
theorem rule_b0ec215c7918_2 (e : Evidence) :
    review check_b0ec215c7918_2 e = .unmet ↔ gap check_b0ec215c7918_2 e :=
  gap_iff check_b0ec215c7918_2 e
example : tests check_b0ec215c7918_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《海南省无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e0d5fcd3f9b
原文节选
第三条（节选）　在本省行政区域内从事动物饲养、屠宰、经营、隔离、运输和动物产品生产、经营、加工、运输、贮藏以及与无疫区建设、管理有关的活动，应当遵守本条例。
遵守执行核对
-/
def check_3a76c6a7c110_3 : Rule := ⟨"在本省行政区域内从事动物饲养、屠宰、经营、隔离、运输和动物产品生产、经营、加工、运输、贮藏以及与无疫区建设、管理有关的活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_3a76c6a7c110_3 (e : Evidence) :
    review check_3a76c6a7c110_3 e = .unmet ↔ gap check_3a76c6a7c110_3 e :=
  gap_iff check_3a76c6a7c110_3 e
example : tests check_3a76c6a7c110_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《海南省档案管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9c086f352b
原文节选
第二条（节选）　本省行政区域内的国家机关、社会团体、企业事业单位及其他组织和公民，均应当遵守本办法。
遵守执行核对
-/
def check_68bc4ca3ed03_2 : Rule := ⟨"本省行政区域内的国家机关、社会团体、企业事业单位及其他组织和公民，均", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_68bc4ca3ed03_2 (e : Evidence) :
    review check_68bc4ca3ed03_2 e = .unmet ↔ gap check_68bc4ca3ed03_2 e :=
  gap_iff check_68bc4ca3ed03_2 e
example : tests check_68bc4ca3ed03_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第二十四条（节选）　向城镇污水集中处理设施排放水污染物，应当符合国家或者本省规定的水污染物排放标准。
符合要求核对
-/
def check_92329498e39f_24 : Rule := ⟨"向城镇污水集中处理设施排放水污染物，", none, .matchRule, "国家或者本省规定的水污染物排放标准",
    "国家或者本省规定的水污染物排放标准", [], none⟩
theorem rule_92329498e39f_24 (e : Evidence) :
    review check_92329498e39f_24 e = .unmet ↔ gap check_92329498e39f_24 e :=
  gap_iff check_92329498e39f_24 e
example : tests check_92329498e39f_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第四十六条（节选）　水污染防治设施应当符合经批准或者备案的环境影响评价文件的要求。
符合要求核对
-/
def check_92329498e39f_46 : Rule := ⟨"水污染防治设施", none, .matchRule, "经批准或者备案的环境影响评价文件的要求",
    "经批准或者备案的环境影响评价文件的要求", [], none⟩
theorem rule_92329498e39f_46 (e : Evidence) :
    review check_92329498e39f_46 e = .unmet ↔ gap check_92329498e39f_46 e :=
  gap_iff check_92329498e39f_46 e
example : tests check_92329498e39f_46 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第二条（节选）　在本省行政区域内从事测绘活动、使用测绘成果、提供地理信息服务，应当遵守本条例。
遵守执行核对
-/
def check_259d9aa9d1dc_2 : Rule := ⟨"在本省行政区域内从事测绘活动、使用测绘成果、提供地理信息服务，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_259d9aa9d1dc_2 (e : Evidence) :
    review check_259d9aa9d1dc_2 e = .unmet ↔ gap check_259d9aa9d1dc_2 e :=
  gap_iff check_259d9aa9d1dc_2 e
example : tests check_259d9aa9d1dc_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第二条（节选）　在本省行政区海域内从事航行、勘探、开发、生产、旅游、科学研究及其他活动，或者在沿海陆域内从事影响海洋环境活动的单位和个人，应当遵守本规定。
遵守执行核对
-/
def check_cf28889c0d39_2 : Rule := ⟨"在本省行政区海域内从事航行、勘探、开发、生产、旅游、科学研究及其他活动，或者在沿海陆域内从事影响海洋环境活动的单位和个人，", none, .observe, "本规定",
    "本规定", [], none⟩
theorem rule_cf28889c0d39_2 (e : Evidence) :
    review check_cf28889c0d39_2 e = .unmet ↔ gap check_cf28889c0d39_2 e :=
  gap_iff check_cf28889c0d39_2 e
example : tests check_cf28889c0d39_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《海南省生态保护补偿条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768950b6240a8f
原文节选
第二条（节选）　生态保护补偿应当遵循政府主导、企业和社会参与、市场化运作、可持续的原则。
原则适用核对
-/
def check_edc8d98f497f_2 : Rule := ⟨"生态保护补偿", none, .principle, "政府主导、企业和社会参与、市场化运作、可持续的原则",
    "政府主导、企业和社会参与、市场化运作、可持续的原则", [], none⟩
theorem rule_edc8d98f497f_2 (e : Evidence) :
    review check_edc8d98f497f_2 e = .unmet ↔ gap check_edc8d98f497f_2 e :=
  gap_iff check_edc8d98f497f_2 e
example : tests check_edc8d98f497f_2 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第二条（节选）　在本省管辖的陆域和海域内从事矿产资源勘查、开采和保护及监督管理活动，应当遵守本条例。
遵守执行核对
-/
def check_06c0be1e6aae_2 : Rule := ⟨"在本省管辖的陆域和海域内从事矿产资源勘查、开采和保护及监督管理活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_06c0be1e6aae_2 (e : Evidence) :
    review check_06c0be1e6aae_2 e = .unmet ↔ gap check_06c0be1e6aae_2 e :=
  gap_iff check_06c0be1e6aae_2 e
example : tests check_06c0be1e6aae_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第三条（节选）　本省行政区域内自然保护区的建设和管理，必须遵守本条例。
遵守执行核对
-/
def check_91fccf5c65b4_3 : Rule := ⟨"本省行政区域内自然保护区的建设和管理，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_91fccf5c65b4_3 (e : Evidence) :
    review check_91fccf5c65b4_3 e = .unmet ↔ gap check_91fccf5c65b4_3 e :=
  gap_iff check_91fccf5c65b4_3 e
example : tests check_91fccf5c65b4_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文节选
第三条（节选）　节能工作应当坚持节约优先、政府引导、市场调节、科技推动、政策激励和全社会共同参与的原则；
原则适用核对
-/
def check_2eb23fab9946_3 : Rule := ⟨"节能工作", none, .principle, "节约优先、政府引导、市场调节、科技推动、政策激励和全社会共同参与的原则",
    "节约优先、政府引导、市场调节、科技推动、政策激励和全社会共同参与的原则", [], none⟩
theorem rule_2eb23fab9946_3 (e : Evidence) :
    review check_2eb23fab9946_3 e = .unmet ↔ gap check_2eb23fab9946_3 e :=
  gap_iff check_2eb23fab9946_3 e
example : tests check_2eb23fab9946_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第二条（节选）　在本省制造、修理、销售、安装、改造及使用计量器具，进行计量检定、认证、监督及有关计量行为，必须遵守本条例。
遵守执行核对
-/
def check_80853f44d315_2 : Rule := ⟨"在本省制造、修理、销售、安装、改造及使用计量器具，进行计量检定、认证、监督及有关计量行为，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_80853f44d315_2 (e : Evidence) :
    review check_80853f44d315_2 e = .unmet ↔ gap check_80853f44d315_2 e :=
  gap_iff check_80853f44d315_2 e
example : tests check_80853f44d315_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《海南省防震减灾规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189950f105c1ce5
原文节选
第八条（节选）　水库大坝、油田、矿山、石油化工、核电站、特大桥梁、发射塔等重大建设工程的建设单位，应当按照法律、法规规定，建设专用地震监测台网或者强震动监测设施。
依规办理核对
-/
def check_eb04e487786f_8 : Rule := ⟨"水库大坝、油田、矿山、石油化工、核电站、特大桥梁、发射塔等重大建设工程的建设单位，", none, .applyRule, "法律、法规规定",
    "法律、法规规定", [], some "建设专用地震监测台网或者强震动监测设施"⟩
theorem rule_eb04e487786f_8 (e : Evidence) :
    review check_eb04e487786f_8 e = .unmet ↔ gap check_eb04e487786f_8 e :=
  gap_iff check_eb04e487786f_8 e
example : tests check_eb04e487786f_8 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第四条（节选）　订立、履行集体合同应当遵循合法、平等、诚实守信、兼顾双方合法权益的原则。
原则适用核对
-/
def check_c4ae13643224_4 : Rule := ⟨"订立、履行集体合同", none, .principle, "合法、平等、诚实守信、兼顾双方合法权益的原则",
    "合法、平等、诚实守信、兼顾双方合法权益的原则", [], none⟩
theorem rule_c4ae13643224_4 (e : Evidence) :
    review check_c4ae13643224_4 e = .unmet ↔ gap check_c4ae13643224_4 e :=
  gap_iff check_c4ae13643224_4 e
example : tests check_c4ae13643224_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第三条（节选）　饮用水水源保护应当遵循科学规划、预防为主、防治结合、综合治理、确保安全的原则。
原则适用核对
-/
def check_b5843ebd5bd0_3 : Rule := ⟨"饮用水水源保护", none, .principle, "科学规划、预防为主、防治结合、综合治理、确保安全的原则",
    "科学规划、预防为主、防治结合、综合治理、确保安全的原则", [], none⟩
theorem rule_b5843ebd5bd0_3 (e : Evidence) :
    review check_b5843ebd5bd0_3 e = .unmet ↔ gap check_b5843ebd5bd0_3 e :=
  gap_iff check_b5843ebd5bd0_3 e
example : tests check_b5843ebd5bd0_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
