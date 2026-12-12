import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《本溪市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8e59b4f08db
原文节选
第三条（节选）　市人大常委会讨论、决定重大事项，应当遵循坚持党的领导、坚持人民主体地位、坚持依法依规、坚持围绕中心服务大局、坚持从本市实际出发的原则。
原则适用核对
-/
def check_e38eebb4a9e8_3 : Rule := ⟨"市人大常委会讨论、决定重大事项，", none, .principle, "坚持党的领导、坚持人民主体地位、坚持依法依规、坚持围绕中心服务大局、坚持从本市实际出发的原则",
    "坚持党的领导、坚持人民主体地位、坚持依法依规、坚持围绕中心服务大局、坚持从本市实际出发的原则", [], none⟩
theorem rule_e38eebb4a9e8_3 (e : Evidence) :
    review check_e38eebb4a9e8_3 e = .unmet ↔ gap check_e38eebb4a9e8_3 e :=
  gap_iff check_e38eebb4a9e8_3 e
example : tests check_e38eebb4a9e8_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第三十六条（节选）　房屋修缮责任人应当根据年度修缮计划合理使用维修资金。
办理依据核对
-/
def check_20d1ccc376ad_36 : Rule := ⟨"房屋修缮责任人", none, .basedOn, "年度修缮计划",
    "年度修缮计划", [], some "合理使用维修资金"⟩
theorem rule_20d1ccc376ad_36 (e : Evidence) :
    review check_20d1ccc376ad_36 e = .unmet ↔ gap check_20d1ccc376ad_36 e :=
  gap_iff check_20d1ccc376ad_36 e
example : tests check_20d1ccc376ad_36 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第二条（节选）　在本市行政区域内制定和实施城市规划，在城市规划区内进行建设管理，必须遵守本条例。
遵守执行核对
-/
def check_2665932de1b0_2 : Rule := ⟨"在本市行政区域内制定和实施城市规划，在城市规划区内进行建设管理，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_2665932de1b0_2 (e : Evidence) :
    review check_2665932de1b0_2 e = .unmet ↔ gap check_2665932de1b0_2 e :=
  gap_iff check_2665932de1b0_2 e
example : tests check_2665932de1b0_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第二十五条（节选）　设在城市道路范围内的排水、供水、供气、供热、电力、通信、有线电视等管线设施的井（箱）盖或者其他附属设施，应当符合城市道路安全技术标准的要求。
符合要求核对
-/
def check_e302e78354fc_25 : Rule := ⟨"设在城市道路范围内的排水、供水、供气、供热、电力、通信、有线电视等管线设施的井（箱）盖或者其他附属设施，", none, .matchRule, "城市道路安全技术标准的要求",
    "城市道路安全技术标准的要求", [], none⟩
theorem rule_e302e78354fc_25 (e : Evidence) :
    review check_e302e78354fc_25 e = .unmet ↔ gap check_e302e78354fc_25 e :=
  gap_iff check_e302e78354fc_25 e
example : tests check_e302e78354fc_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《本溪市森林采伐更新管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a
原文节选
第二条（节选）　在本市行政区域内全民、集体所有的森林、林木和个人所有的林木采伐更新，必须遵守本条例。
遵守执行核对
-/
def check_fcf47e6b22a1_2 : Rule := ⟨"在本市行政区域内全民、集体所有的森林、林木和个人所有的林木采伐更新，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_fcf47e6b22a1_2 (e : Evidence) :
    review check_fcf47e6b22a1_2 e = .unmet ↔ gap check_fcf47e6b22a1_2 e :=
  gap_iff check_fcf47e6b22a1_2 e
example : tests check_fcf47e6b22a1_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第二条（节选）　本市行政区域内的国家机关、社会团体、企业事业单位及其他组织和个人，应当遵守本条例。
遵守执行核对
-/
def check_c08150552c65_2 : Rule := ⟨"本市行政区域内的国家机关、社会团体、企业事业单位及其他组织和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c08150552c65_2 (e : Evidence) :
    review check_c08150552c65_2 e = .unmet ↔ gap check_c08150552c65_2 e :=
  gap_iff check_c08150552c65_2 e
example : tests check_c08150552c65_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第三十条（节选）　棚户区、沉陷区改造新建住宅小区或组团的开发建设单位，应当按照本条例第七条规定建设物业管理用房。
依规办理核对
-/
def check_aebbb4524b01_30 : Rule := ⟨"棚户区、沉陷区改造新建住宅小区或组团的开发建设单位，", none, .applyRule, "本条例第七条规定",
    "本条例第七条规定", [], some "建设物业管理用房"⟩
theorem rule_aebbb4524b01_30 (e : Evidence) :
    review check_aebbb4524b01_30 e = .unmet ↔ gap check_aebbb4524b01_30 e :=
  gap_iff check_aebbb4524b01_30 e
example : tests check_aebbb4524b01_30 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第六条（节选）　各类行业规划和专项规划应当符合生态立市要求。
符合要求核对
-/
def check_bc8565d3c73d_6 : Rule := ⟨"各类行业规划和专项规划", none, .matchRule, "生态立市要求",
    "生态立市要求", [], none⟩
theorem rule_bc8565d3c73d_6 (e : Evidence) :
    review check_bc8565d3c73d_6 e = .unmet ↔ gap check_bc8565d3c73d_6 e :=
  gap_iff check_bc8565d3c73d_6 e
example : tests check_bc8565d3c73d_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
原文节选
第十九条（节选）　本溪湖工业遗产群所在厂矿区域内的生产建设应当符合相关环境保护要求。
符合要求核对
-/
def check_316188302870_19 : Rule := ⟨"本溪湖工业遗产群所在厂矿区域内的生产建设", none, .matchRule, "相关环境保护要求",
    "相关环境保护要求", [], none⟩
theorem rule_316188302870_19 (e : Evidence) :
    review check_316188302870_19 e = .unmet ↔ gap check_316188302870_19 e :=
  gap_iff check_316188302870_19 e
example : tests check_316188302870_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文节选
第三条（节选）　凡在环城森林公园内活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_98ce71ba8d75_3 : Rule := ⟨"凡在环城森林公园内活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_98ce71ba8d75_3 (e : Evidence) :
    review check_98ce71ba8d75_3 e = .unmet ↔ gap check_98ce71ba8d75_3 e :=
  gap_iff check_98ce71ba8d75_3 e
example : tests check_98ce71ba8d75_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
