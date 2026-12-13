import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文节选
第三十八条（节选）　濮阳经济技术开发区、河南濮阳工业园区和濮阳市城乡一体化示范区的公共资源交易监督管理工作参照本条例执行。
参照执行与事项核对
-/
def check_93f837e9c1b0_38 : Rule :=
  ⟨none, "濮阳经济技术开发区、河南濮阳工业园区和濮阳市城乡一体化示范区的公共资源交易监督管理工作", .byReference, "本条例执行", false⟩
theorem rule_93f837e9c1b0_38 (e : Evidence) :
    review check_93f837e9c1b0_38 e = expected check_93f837e9c1b0_38 ↔ applies check_93f837e9c1b0_38 e :=
  conclusion_iff check_93f837e9c1b0_38 e
example : tests check_93f837e9c1b0_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文节选
第二条（节选）　本条例适用于本市实行城市化管理区域以外的农村生活垃圾的清扫、分类、投放、收集、运输、处置及监督管理等活动。
直接适用与事项核对
-/
def check_409e03e541f8_2 : Rule :=
  ⟨none, "本市实行城市化管理区域以外的农村生活垃圾的清扫、分类、投放、收集、运输、处置及监督管理等活动", .direct, "本条例", false⟩
theorem rule_409e03e541f8_2 (e : Evidence) :
    review check_409e03e541f8_2 e = expected check_409e03e541f8_2 ↔ applies check_409e03e541f8_2 e :=
  conclusion_iff check_409e03e541f8_2 e
example : tests check_409e03e541f8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文节选
第三十条（节选）　濮阳经济技术开发区、河南濮阳工业园区、濮阳市城乡一体化示范区的农村生活垃圾治理工作参照本条例执行。
参照执行与事项核对
-/
def check_409e03e541f8_30 : Rule :=
  ⟨none, "濮阳经济技术开发区、河南濮阳工业园区、濮阳市城乡一体化示范区的农村生活垃圾治理工作", .byReference, "本条例执行", false⟩
theorem rule_409e03e541f8_30 (e : Evidence) :
    review check_409e03e541f8_30 e = expected check_409e03e541f8_30 ↔ applies check_409e03e541f8_30 e :=
  conclusion_iff check_409e03e541f8_30 e
example : tests check_409e03e541f8_30 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第五十条（节选）　濮阳经济技术开发区、河南濮阳工业园区和濮阳市城乡一体化示范区的大气污染防治及其监督管理工作，参照本条例执行。
参照执行与事项核对
-/
def check_2a5cc839d0b2_50 : Rule :=
  ⟨none, "濮阳经济技术开发区、河南濮阳工业园区和濮阳市城乡一体化示范区的大气污染防治及其监督管理工作", .byReference, "本条例执行", false⟩
theorem rule_2a5cc839d0b2_50 (e : Evidence) :
    review check_2a5cc839d0b2_50 e = expected check_2a5cc839d0b2_50 ↔ applies check_2a5cc839d0b2_50 e :=
  conclusion_iff check_2a5cc839d0b2_50 e
example : tests check_2a5cc839d0b2_50 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《濮阳市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e33369a4e41
原文节选
第十七条（节选）　濮阳经济技术开发区、河南濮阳工业园区和濮阳市城乡一体化示范区的散煤污染防治及其监督管理工作，参照本条例执行。
参照执行与事项核对
-/
def check_e4025a4eb01d_17 : Rule :=
  ⟨none, "濮阳经济技术开发区、河南濮阳工业园区和濮阳市城乡一体化示范区的散煤污染防治及其监督管理工作", .byReference, "本条例执行", false⟩
theorem rule_e4025a4eb01d_17 (e : Evidence) :
    review check_e4025a4eb01d_17 e = expected check_e4025a4eb01d_17 ↔ applies check_e4025a4eb01d_17 e :=
  conclusion_iff check_e4025a4eb01d_17 e
example : tests check_e4025a4eb01d_17 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第五十一条（节选）　依托马颊河建设的河、湖、湿地、公园、水库、塘坝等工程项目的生态环境保护工作适用本条例。
直接适用与事项核对
-/
def check_64efa20cae60_51 : Rule :=
  ⟨none, "依托马颊河建设的河、湖、湿地、公园、水库、塘坝等工程项目的生态环境保护工作", .direct, "本条例", false⟩
theorem rule_64efa20cae60_51 (e : Evidence) :
    review check_64efa20cae60_51 e = expected check_64efa20cae60_51 ↔ applies check_64efa20cae60_51 e :=
  conclusion_iff check_64efa20cae60_51 e
example : tests check_64efa20cae60_51 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
