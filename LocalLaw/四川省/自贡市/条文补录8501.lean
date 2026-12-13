import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第六十四条（节选）　市人民代表大会及其常务委员会作出有关法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_ae10cae5e257_64 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_ae10cae5e257_64 (e : Evidence) :
    review check_ae10cae5e257_64 e = expected check_ae10cae5e257_64 ↔ applies check_ae10cae5e257_64 e :=
  conclusion_iff check_ae10cae5e257_64 e
example : tests check_ae10cae5e257_64 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第二条（节选）　自贡市行政区域内优化营商环境工作适用本条例。
直接适用与事项核对
-/
def check_998a481e4706_2 : Rule :=
  ⟨none, "自贡市行政区域内优化营商环境工作", .direct, "本条例", false⟩
theorem rule_998a481e4706_2 (e : Evidence) :
    review check_998a481e4706_2 e = expected check_998a481e4706_2 ↔ applies check_998a481e4706_2 e :=
  conclusion_iff check_998a481e4706_2 e
example : tests check_998a481e4706_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第二条（节选）　因抢险、抢修、救灾等应急需要、居民住宅室内装饰装修活动和农民自建低层住宅的建筑活动，不适用本条例。
排除适用与事项核对
-/
def check_873902405857_2 : Rule :=
  ⟨none, "因抢险、抢修、救灾等应急需要、居民住宅室内装饰装修活动和农民自建低层住宅的建筑活动", .exclude, "本条例", false⟩
theorem rule_873902405857_2 (e : Evidence) :
    review check_873902405857_2 e = expected check_873902405857_2 ↔ applies check_873902405857_2 e :=
  conclusion_iff check_873902405857_2 e
example : tests check_873902405857_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《自贡市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603
原文节选
第二条（节选）　本条例适用于自贡市行政区域内畜禽养殖专业户、散养户的养殖污染防治及监督管理活动。
直接适用与事项核对
-/
def check_a80637c54d00_2 : Rule :=
  ⟨none, "自贡市行政区域内畜禽养殖专业户、散养户的养殖污染防治及监督管理活动", .direct, "本条例", false⟩
theorem rule_a80637c54d00_2 (e : Evidence) :
    review check_a80637c54d00_2 e = expected check_a80637c54d00_2 ↔ applies check_a80637c54d00_2 e :=
  conclusion_iff check_a80637c54d00_2 e
example : tests check_a80637c54d00_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文节选
第二条（节选）　自贡市行政区域内的集中式饮用水水源地的保护、治理、管理以及相关活动，适用本条例。
直接适用与事项核对
-/
def check_82603b88909e_2 : Rule :=
  ⟨none, "自贡市行政区域内的集中式饮用水水源地的保护、治理、管理以及相关活动", .direct, "本条例", false⟩
theorem rule_82603b88909e_2 (e : Evidence) :
    review check_82603b88909e_2 e = expected check_82603b88909e_2 ↔ applies check_82603b88909e_2 e :=
  conclusion_iff check_82603b88909e_2 e
example : tests check_82603b88909e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
