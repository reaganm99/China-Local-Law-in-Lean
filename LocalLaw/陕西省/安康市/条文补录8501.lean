import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第四十三条（节选）　市人民代表大会及其常务委员会作出的法规性决定，适用本条例有关规定。
直接适用与事项核对
-/
def check_3ecba978946f_43 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出的法规性决定", .direct, "本条例有关规定", true⟩
theorem rule_3ecba978946f_43 (e : Evidence) :
    review check_3ecba978946f_43 e = expected check_3ecba978946f_43 ↔ applies check_3ecba978946f_43 e :=
  conclusion_iff check_3ecba978946f_43 e
example : tests check_3ecba978946f_43 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第二条（节选）　本市中心城市和县城的规划区、实行城市化管理的开发区，其排水与污水处理设施的规划、建设、运行、维护及其相关监督管理活动，内涝防治，适用本条例。
直接适用与事项核对
-/
def check_9aef9bf942a0_2 : Rule :=
  ⟨none, "本市中心城市和县城的规划区、实行城市化管理的开发区，其排水与污水处理设施的规划、建设、运行、维护及其相关监督管理活动，内涝防治", .direct, "本条例", false⟩
theorem rule_9aef9bf942a0_2 (e : Evidence) :
    review check_9aef9bf942a0_2 e = expected check_9aef9bf942a0_2 ↔ applies check_9aef9bf942a0_2 e :=
  conclusion_iff check_9aef9bf942a0_2 e
example : tests check_9aef9bf942a0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第二条（节选）　本市城市建成区、县城建成区和市、县（市、区）人民政府规定实行城市化管理的其他区域内的机动车停车场的规划、建设、经营、管理以及停车秩序规范，适用本条例。
直接适用与事项核对
-/
def check_70263bde4585_2 : Rule :=
  ⟨none, "本市城市建成区、县城建成区和市、县（市、区）人民政府规定实行城市化管理的其他区域内的机动车停车场的规划、建设、经营、管理以及停车秩序规范", .direct, "本条例", false⟩
theorem rule_70263bde4585_2 (e : Evidence) :
    review check_70263bde4585_2 e = expected check_70263bde4585_2 ↔ applies check_70263bde4585_2 e :=
  conclusion_iff check_70263bde4585_2 e
example : tests check_70263bde4585_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《安康市汉调二黄艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e50ec274362b6
原文节选
第二十条（节选）　本市行政区域内的弦子腔、八岔戏、八步景等地方剧种的保护传承发展，参照本条例执行。
参照执行与事项核对
-/
def check_5b9ac36e4944_20 : Rule :=
  ⟨some "本市行政区域内", "的弦子腔、八岔戏、八步景等地方剧种的保护传承发展", .byReference, "本条例执行", false⟩
theorem rule_5b9ac36e4944_20 (e : Evidence) :
    review check_5b9ac36e4944_20 e = expected check_5b9ac36e4944_20 ↔ applies check_5b9ac36e4944_20 e :=
  conclusion_iff check_5b9ac36e4944_20 e
example : tests check_5b9ac36e4944_20 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第二条（节选）　汉阴凤堰梯田保护区域内的规划、建设、保护、管理与利用等活动，适用本条例。
直接适用与事项核对
-/
def check_f31e7a2909a0_2 : Rule :=
  ⟨none, "汉阴凤堰梯田保护区域内的规划、建设、保护、管理与利用等活动", .direct, "本条例", false⟩
theorem rule_f31e7a2909a0_2 (e : Evidence) :
    review check_f31e7a2909a0_2 e = expected check_f31e7a2909a0_2 ↔ applies check_f31e7a2909a0_2 e :=
  conclusion_iff check_f31e7a2909a0_2 e
example : tests check_f31e7a2909a0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
