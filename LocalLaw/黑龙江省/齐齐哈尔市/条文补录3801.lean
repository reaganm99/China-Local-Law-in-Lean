import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文节选
第三条（节选）　物业管理应当坚持党委领导、政府主导、居民自治、多方参与、专业服务、行业自律的原则。
原则适用核对
-/
def check_03e880ae9453_3 : Rule := ⟨"物业管理", none, .principle, "党委领导、政府主导、居民自治、多方参与、专业服务、行业自律的原则",
    "党委领导、政府主导、居民自治、多方参与、专业服务、行业自律的原则", [], none⟩
theorem rule_03e880ae9453_3 (e : Evidence) :
    review check_03e880ae9453_3 e = .unmet ↔ gap check_03e880ae9453_3 e :=
  gap_iff check_03e880ae9453_3 e
example : tests check_03e880ae9453_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文节选
第十七条（节选）　业主或者物业使用人封闭阳台以及安装空调外机、防盗网、太阳能热水器等设施，应当遵守法律、法规、管理规约、临时管理规约等相关规定。
遵守执行核对
-/
def check_03e880ae9453_17 : Rule := ⟨"业主或者物业使用人封闭阳台以及安装空调外机、防盗网、太阳能热水器等设施，", none, .observe, "法律、法规、管理规约、临时管理规约等相关规定",
    "法律、法规、管理规约、临时管理规约等相关规定", [], none⟩
theorem rule_03e880ae9453_17 (e : Evidence) :
    review check_03e880ae9453_17 e = .unmet ↔ gap check_03e880ae9453_17 e :=
  gap_iff check_03e880ae9453_17 e
example : tests check_03e880ae9453_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
原文节选
第三条（节选）　在本市行政区域内从事再生资源回收利用以及相关活动的单位和个人应当遵守本条例。
遵守执行核对
-/
def check_e06515dc428c_3 : Rule := ⟨"在本市行政区域内从事再生资源回收利用以及相关活动的单位和个人", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_e06515dc428c_3 (e : Evidence) :
    review check_e06515dc428c_3 e = .unmet ↔ gap check_e06515dc428c_3 e :=
  gap_iff check_e06515dc428c_3 e
example : tests check_e06515dc428c_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第二条（节选）　凡在本行政区域内从事农业技术推广活动，应当遵守本条例。
遵守执行核对
-/
def check_d819d76c342a_2 : Rule := ⟨"凡在本行政区域内从事农业技术推广活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_d819d76c342a_2 (e : Evidence) :
    review check_d819d76c342a_2 e = .unmet ↔ gap check_d819d76c342a_2 e :=
  gap_iff check_d819d76c342a_2 e
example : tests check_d819d76c342a_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第三条（节选）　本市历史街区、历史建筑的保护工作，应当遵循政府主导、公众参与、统筹规划、严格保护、合理利用、利用服从保护的原则。
原则适用核对
-/
def check_7677cf8e5ebb_3 : Rule := ⟨"本市历史街区、历史建筑的保护工作，", none, .principle, "政府主导、公众参与、统筹规划、严格保护、合理利用、利用服从保护的原则",
    "政府主导、公众参与、统筹规划、严格保护、合理利用、利用服从保护的原则", [], none⟩
theorem rule_7677cf8e5ebb_3 (e : Evidence) :
    review check_7677cf8e5ebb_3 e = .unmet ↔ gap check_7677cf8e5ebb_3 e :=
  gap_iff check_7677cf8e5ebb_3 e
example : tests check_7677cf8e5ebb_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第二条（节选）　在本市行政区域内制定、修改和实施城乡规划，在规划区内进行建设活动，应当遵守本条例。
遵守执行核对
-/
def check_50564963874a_2 : Rule := ⟨"在本市行政区域内制定、修改和实施城乡规划，在规划区内进行建设活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_50564963874a_2 (e : Evidence) :
    review check_50564963874a_2 e = .unmet ↔ gap check_50564963874a_2 e :=
  gap_iff check_50564963874a_2 e
example : tests check_50564963874a_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文节选
第二条（节选）　本市行政区域内城市供水用水及其相关管理活动，应当遵守本条例。
遵守执行核对
-/
def check_1245f874bc44_2 : Rule := ⟨"本市行政区域内城市供水用水及其相关管理活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_1245f874bc44_2 (e : Evidence) :
    review check_1245f874bc44_2 e = .unmet ↔ gap check_1245f874bc44_2 e :=
  gap_iff check_1245f874bc44_2 e
example : tests check_1245f874bc44_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《齐齐哈尔市城市供热管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c
原文节选
第二条（节选）　在本市城市规划区以及其他实行城市化管理的地区从事供热规划、建设、经营、管理的单位、个人和热用户，应当遵守本规定。
遵守执行核对
-/
def check_8f69590cdc44_2 : Rule := ⟨"在本市城市规划区以及其他实行城市化管理的地区从事供热规划、建设、经营、管理的单位、个人和热用户，", none, .observe, "本规定",
    "本规定", [], none⟩
theorem rule_8f69590cdc44_2 (e : Evidence) :
    review check_8f69590cdc44_2 e = .unmet ↔ gap check_8f69590cdc44_2 e :=
  gap_iff check_8f69590cdc44_2 e
example : tests check_8f69590cdc44_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《齐齐哈尔市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470
原文节选
第三条（节选）　城市绿化工作应当坚持政府主导、社会参与、统一规划、因地制宜、建管并重的原则。
原则适用核对
-/
def check_cfa8b89b2fd6_3 : Rule := ⟨"城市绿化工作", none, .principle, "政府主导、社会参与、统一规划、因地制宜、建管并重的原则",
    "政府主导、社会参与、统一规划、因地制宜、建管并重的原则", [], none⟩
theorem rule_cfa8b89b2fd6_3 (e : Evidence) :
    review check_cfa8b89b2fd6_3 e = .unmet ↔ gap check_cfa8b89b2fd6_3 e :=
  gap_iff check_cfa8b89b2fd6_3 e
example : tests check_cfa8b89b2fd6_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《齐齐哈尔市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a78a5b36480
原文节选
第四条（节选）　城镇排水与污水处理应当遵循尊重自然、统筹规划、配套建设、建管并重、保障安全、综合利用的原则。
原则适用核对
-/
def check_e7ff7a4e0033_4 : Rule := ⟨"城镇排水与污水处理", none, .principle, "尊重自然、统筹规划、配套建设、建管并重、保障安全、综合利用的原则",
    "尊重自然、统筹规划、配套建设、建管并重、保障安全、综合利用的原则", [], none⟩
theorem rule_e7ff7a4e0033_4 (e : Evidence) :
    review check_e7ff7a4e0033_4 e = .unmet ↔ gap check_e7ff7a4e0033_4 e :=
  gap_iff check_e7ff7a4e0033_4 e
example : tests check_e7ff7a4e0033_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《齐齐哈尔市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a78a5b36480
原文节选
第九条（节选）　实行雨水、污水合流的地区，应当按照城镇排水与污水处理规划进行分流改造。
依规办理核对
-/
def check_e7ff7a4e0033_9 : Rule := ⟨"实行雨水、污水合流的地区，", none, .applyRule, "城镇排水与污水处理规划",
    "城镇排水与污水处理规划", [], some "进行分流改造"⟩
theorem rule_e7ff7a4e0033_9 (e : Evidence) :
    review check_e7ff7a4e0033_9 e = .unmet ↔ gap check_e7ff7a4e0033_9 e :=
  gap_iff check_e7ff7a4e0033_9 e
example : tests check_e7ff7a4e0033_9 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
