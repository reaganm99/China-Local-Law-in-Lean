import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第二条（节选）　本市城市建成区内从事供热规划、建设、经营、管理和用热活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_2e87e7ba3a0c_2 : Rule := ⟨"本市城市建成区内从事供热规划、建设、经营、管理和用热活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_2e87e7ba3a0c_2 (e : Evidence) :
    review check_2e87e7ba3a0c_2 e = .unmet ↔ gap check_2e87e7ba3a0c_2 e :=
  gap_iff check_2e87e7ba3a0c_2 e
example : tests check_2e87e7ba3a0c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第二十四条（节选）　历史遗留的尚未办理初始登记的房屋，登记机关应当按照本级人民政府的决定予以登记。
依规办理核对
-/
def check_eb81c31c59b4_24 : Rule := ⟨"历史遗留的尚未办理初始登记的房屋，登记机关", none, .applyRule, "本级人民政府的决定",
    "本级人民政府的决定", [], some "予以登记"⟩
theorem rule_eb81c31c59b4_24 (e : Evidence) :
    review check_eb81c31c59b4_24 e = .unmet ↔ gap check_eb81c31c59b4_24 e :=
  gap_iff check_eb81c31c59b4_24 e
example : tests check_eb81c31c59b4_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第三十一条（节选）　旅行社应当按照核定的经营范围开展经营活动。
依规办理核对
-/
def check_ef06595ad1cd_31 : Rule := ⟨"旅行社", none, .applyRule, "核定的经营范围",
    "核定的经营范围", [], some "开展经营活动"⟩
theorem rule_ef06595ad1cd_31 (e : Evidence) :
    review check_ef06595ad1cd_31 e = .unmet ↔ gap check_ef06595ad1cd_31 e :=
  gap_iff check_ef06595ad1cd_31 e
example : tests check_ef06595ad1cd_31 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第四十二条（节选）　各类旅游景区、景点应当按照国家标准合理设置游客中心、停车场、公共厕所、环卫和通讯设施；
依规办理核对
-/
def check_ef06595ad1cd_42 : Rule := ⟨"各类旅游景区、景点", none, .applyRule, "国家标准",
    "国家标准", [], some "合理设置游客中心、停车场、公共厕所、环卫和通讯设施"⟩
theorem rule_ef06595ad1cd_42 (e : Evidence) :
    review check_ef06595ad1cd_42 e = .unmet ↔ gap check_ef06595ad1cd_42 e :=
  gap_iff check_ef06595ad1cd_42 e
example : tests check_ef06595ad1cd_42 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283081d5740b
原文节选
第三条（节选）　在无疫区内从事动物饲养、屠宰、经营、运输、隔离和动物产品的生产、经营、运输、贮藏活动，无疫区和缓冲区建设、管理活动，必须遵守本条例。
遵守执行核对
-/
def check_a3aea6a8be44_3 : Rule := ⟨"在无疫区内从事动物饲养、屠宰、经营、运输、隔离和动物产品的生产、经营、运输、贮藏活动，无疫区和缓冲区建设、管理活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_a3aea6a8be44_3 (e : Evidence) :
    review check_a3aea6a8be44_3 e = .unmet ↔ gap check_a3aea6a8be44_3 e :=
  gap_iff check_a3aea6a8be44_3 e
example : tests check_a3aea6a8be44_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第二条（节选）　凡在本市行政区域内从事气象灾害防御活动的，均应当遵守本条例。
遵守执行核对
-/
def check_bc61d3ffe012_2 : Rule := ⟨"凡在本市行政区域内从事气象灾害防御活动的，均", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_bc61d3ffe012_2 (e : Evidence) :
    review check_bc61d3ffe012_2 e = .unmet ↔ gap check_bc61d3ffe012_2 e :=
  gap_iff check_bc61d3ffe012_2 e
example : tests check_bc61d3ffe012_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第十二条（节选）　桥梁和栈桥、跨河管道和线路的净空高度及穿河管线、缆线的埋深必须符合防洪和航运要求。
符合要求核对
-/
def check_1730cf77969b_12 : Rule := ⟨"桥梁和栈桥、跨河管道和线路的净空高度及穿河管线、缆线的埋深", none, .matchRule, "防洪和航运要求",
    "防洪和航运要求", [], none⟩
theorem rule_1730cf77969b_12 (e : Evidence) :
    review check_1730cf77969b_12 e = .unmet ↔ gap check_1730cf77969b_12 e :=
  gap_iff check_1730cf77969b_12 e
example : tests check_1730cf77969b_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826028d6879
原文节选
第三条（节选）　凡在本市行政区域内从事生产、经营清真食品的单位和个人必须遵守本条例。
遵守执行核对
-/
def check_fb00f18dead6_3 : Rule := ⟨"凡在本市行政区域内从事生产、经营清真食品的单位和个人", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_fb00f18dead6_3 (e : Evidence) :
    review check_fb00f18dead6_3 e = .unmet ↔ gap check_fb00f18dead6_3 e :=
  gap_iff check_fb00f18dead6_3 e
example : tests check_fb00f18dead6_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《吉林市烟草专卖管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d65f10800a7a
原文节选
第八条（节选）　申请和发放烟草专卖零售许可证应当符合烟草制品零售点合理布局的要求。
符合要求核对
-/
def check_6625d9a90b9b_8 : Rule := ⟨"申请和发放烟草专卖零售许可证", none, .matchRule, "烟草制品零售点合理布局的要求",
    "烟草制品零售点合理布局的要求", [], none⟩
theorem rule_6625d9a90b9b_8 (e : Evidence) :
    review check_6625d9a90b9b_8 e = .unmet ↔ gap check_6625d9a90b9b_8 e :=
  gap_iff check_6625d9a90b9b_8 e
example : tests check_6625d9a90b9b_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
