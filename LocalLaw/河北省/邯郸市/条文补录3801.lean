import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第二条（节选）　在本市行政区域内制定和实施城乡规划，在规划区内进行各项建设活动，必须遵守本条例。
遵守执行核对
-/
def check_9bed9089730c_2 : Rule := ⟨"在本市行政区域内制定和实施城乡规划，在规划区内进行各项建设活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_9bed9089730c_2 (e : Evidence) :
    review check_9bed9089730c_2 e = .unmet ↔ gap check_9bed9089730c_2 e :=
  gap_iff check_9bed9089730c_2 e
example : tests check_9bed9089730c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文节选
第二条（节选）　凡在本市县级以上人民政府所在地的城市内从事城市供水工作和使用城市供水的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_fa176c358cbc_2 : Rule := ⟨"凡在本市县级以上人民政府所在地的城市内从事城市供水工作和使用城市供水的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_fa176c358cbc_2 (e : Evidence) :
    review check_fa176c358cbc_2 e = .unmet ↔ gap check_fa176c358cbc_2 e :=
  gap_iff check_fa176c358cbc_2 e
example : tests check_fa176c358cbc_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第十七条（节选）　城市建筑物、构筑物以及城市景观、公共设施、环境卫生、园林绿化、夜景亮化、户外广告和门店招牌等户外设施，应当符合国家或者本市制定的城市容貌标准。
符合要求核对
-/
def check_2b7615f24642_17 : Rule := ⟨"城市建筑物、构筑物以及城市景观、公共设施、环境卫生、园林绿化、夜景亮化、户外广告和门店招牌等户外设施，", none, .matchRule, "国家或者本市制定的城市容貌标准",
    "国家或者本市制定的城市容貌标准", [], none⟩
theorem rule_2b7615f24642_17 (e : Evidence) :
    review check_2b7615f24642_17 e = .unmet ↔ gap check_2b7615f24642_17 e :=
  gap_iff check_2b7615f24642_17 e
example : tests check_2b7615f24642_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第二十四条（节选）　城市建筑物、构筑物或者其他设施，应当符合城市容貌标准、环境卫生标准。
符合要求核对
-/
def check_2b7615f24642_24 : Rule := ⟨"城市建筑物、构筑物或者其他设施，", none, .matchRule, "城市容貌标准、环境卫生标准",
    "城市容貌标准、环境卫生标准", [], none⟩
theorem rule_2b7615f24642_24 (e : Evidence) :
    review check_2b7615f24642_24 e = .unmet ↔ gap check_2b7615f24642_24 e :=
  gap_iff check_2b7615f24642_24 e
example : tests check_2b7615f24642_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第三十六条（节选）　学校安全事故处理应当遵循依法、公正、合理、及时的原则。
原则适用核对
-/
def check_a968ed3179a0_36 : Rule := ⟨"学校安全事故处理", none, .principle, "依法、公正、合理、及时的原则",
    "依法、公正、合理、及时的原则", [], none⟩
theorem rule_a968ed3179a0_36 (e : Evidence) :
    review check_a968ed3179a0_36 e = .unmet ↔ gap check_a968ed3179a0_36 e :=
  gap_iff check_a968ed3179a0_36 e
example : tests check_a968ed3179a0_36 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第十六条（节选）　尚未编制村庄规划的村庄，县（市、区）人民政府应当根据当地经济社会发展的具体情况和村民住宅技术规范，对村民住宅的建筑总面积、层数等作出具体规定。
办理依据核对
-/
def check_77217e2e99d3_16 : Rule := ⟨"尚未编制村庄规划的村庄，县（市、区）人民政府", none, .basedOn, "当地经济社会发展的具体情况和村民住宅技术规范",
    "当地经济社会发展的具体情况和村民住宅技术规范", [], some "对村民住宅的建筑总面积、层数等作出具体规定"⟩
theorem rule_77217e2e99d3_16 (e : Evidence) :
    review check_77217e2e99d3_16 e = .unmet ↔ gap check_77217e2e99d3_16 e :=
  gap_iff check_77217e2e99d3_16 e
example : tests check_77217e2e99d3_16 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文节选
第二条（节选）　凡在本市行政区域内从事与水土保持有关活动的一切单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_77b68d9072af_2 : Rule := ⟨"凡在本市行政区域内从事与水土保持有关活动的一切单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_77b68d9072af_2 (e : Evidence) :
    review check_77b68d9072af_2 e = .unmet ↔ gap check_77b68d9072af_2 e :=
  gap_iff check_77b68d9072af_2 e
example : tests check_77b68d9072af_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第十八条（节选）　在滏阳河河道堤防两侧营造护堤护岸林木，必须符合防洪要求。
符合要求核对
-/
def check_f146e5a771be_18 : Rule := ⟨"在滏阳河河道堤防两侧营造护堤护岸林木，", none, .matchRule, "防洪要求",
    "防洪要求", [], none⟩
theorem rule_f146e5a771be_18 (e : Evidence) :
    review check_f146e5a771be_18 e = .unmet ↔ gap check_f146e5a771be_18 e :=
  gap_iff check_f146e5a771be_18 e
example : tests check_f146e5a771be_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第三条（节选）　电梯安全管理应当遵循安全第一、预防为主、便民高效、综合治理的原则。
原则适用核对
-/
def check_27b225a0a9f6_3 : Rule := ⟨"电梯安全管理", none, .principle, "安全第一、预防为主、便民高效、综合治理的原则",
    "安全第一、预防为主、便民高效、综合治理的原则", [], none⟩
theorem rule_27b225a0a9f6_3 (e : Evidence) :
    review check_27b225a0a9f6_3 e = .unmet ↔ gap check_27b225a0a9f6_3 e :=
  gap_iff check_27b225a0a9f6_3 e
example : tests check_27b225a0a9f6_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《邯郸市跃峰渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff520c8257f
原文节选
第二条（节选）　在跃峰渠工程管理范围和安全保护范围内从事开发建设、经营服务、生产生活、参观游览等活动的组织和个人，应当遵守本条例。
遵守执行核对
-/
def check_caa4d2abf55d_2 : Rule := ⟨"在跃峰渠工程管理范围和安全保护范围内从事开发建设、经营服务、生产生活、参观游览等活动的组织和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_caa4d2abf55d_2 (e : Evidence) :
    review check_caa4d2abf55d_2 e = .unmet ↔ gap check_caa4d2abf55d_2 e :=
  gap_iff check_caa4d2abf55d_2 e
example : tests check_caa4d2abf55d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第二条（节选）　在本市行政区域内从事防洪以及与防洪有关活动的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_2870ed6439a8_2 : Rule := ⟨"在本市行政区域内从事防洪以及与防洪有关活动的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_2870ed6439a8_2 (e : Evidence) :
    review check_2870ed6439a8_2 e = .unmet ↔ gap check_2870ed6439a8_2 e :=
  gap_iff check_2870ed6439a8_2 e
example : tests check_2870ed6439a8_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement
