import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第六十九条（节选）　市人民代表大会及其常务委员会作出有关法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_bf0f55f0c6b3_69 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_bf0f55f0c6b3_69 (e : Evidence) :
    review check_bf0f55f0c6b3_69 e = expected check_bf0f55f0c6b3_69 ↔ applies check_bf0f55f0c6b3_69 e :=
  conclusion_iff check_bf0f55f0c6b3_69 e
example : tests check_bf0f55f0c6b3_69 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文节选
第二条（节选）　在德阳市行政区域内的城市、县城建成区和市、县（市、区）人民政府确定并公布的其他区域实施城市管理，适用本条例。
直接适用与事项核对
-/
def check_44fc5c5e9d0f_2 : Rule :=
  ⟨none, "在德阳市行政区域内的城市、县城建成区和市、县（市、区）人民政府确定并公布的其他区域实施城市管理", .direct, "本条例", false⟩
theorem rule_44fc5c5e9d0f_2 (e : Evidence) :
    review check_44fc5c5e9d0f_2 e = expected check_44fc5c5e9d0f_2 ↔ applies check_44fc5c5e9d0f_2 e :=
  conclusion_iff check_44fc5c5e9d0f_2 e
example : tests check_44fc5c5e9d0f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《德阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5
原文节选
第二条（节选）　本条例适用于市和区（市、县）城市规划区内海绵城市规划建设、运行维护、保障监督等活动。
直接适用与事项核对
-/
def check_6807aac419f3_2 : Rule :=
  ⟨none, "市和区（市、县）城市规划区内海绵城市规划建设、运行维护、保障监督等活动", .direct, "本条例", false⟩
theorem rule_6807aac419f3_2 (e : Evidence) :
    review check_6807aac419f3_2 e = expected check_6807aac419f3_2 ↔ applies check_6807aac419f3_2 e :=
  conclusion_iff check_6807aac419f3_2 e
example : tests check_6807aac419f3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文节选
第二条（节选）　本条例适用于德阳市行政区域内的物业管理活动及其监督管理。
直接适用与事项核对
-/
def check_aaa98b92eee5_2 : Rule :=
  ⟨none, "德阳市行政区域内的物业管理活动及其监督管理", .direct, "本条例", false⟩
theorem rule_aaa98b92eee5_2 (e : Evidence) :
    review check_aaa98b92eee5_2 e = expected check_aaa98b92eee5_2 ↔ applies check_aaa98b92eee5_2 e :=
  conclusion_iff check_aaa98b92eee5_2 e
example : tests check_aaa98b92eee5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《德阳市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24a6af02564d
原文节选
第二十一条（节选）　符合社区治理条件的行政村可以参照本条例执行。
可选参照与事项核对
-/
def check_62f0ed91e0b8_21 : Rule :=
  ⟨none, "符合社区治理条件的行政村", .optional, "本条例执行", false⟩
theorem rule_62f0ed91e0b8_21 (e : Evidence) :
    review check_62f0ed91e0b8_21 e = expected check_62f0ed91e0b8_21 ↔ applies check_62f0ed91e0b8_21 e :=
  conclusion_iff check_62f0ed91e0b8_21 e
example : tests check_62f0ed91e0b8_21 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《德阳市绵竹年画保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a
原文节选
第二条（节选）　德阳市行政区域内绵竹年画的保护、传承、传播、利用等活动适用本条例。
直接适用与事项核对
-/
def check_2ce8be850ce8_2 : Rule :=
  ⟨none, "德阳市行政区域内绵竹年画的保护、传承、传播、利用等活动", .direct, "本条例", false⟩
theorem rule_2ce8be850ce8_2 (e : Evidence) :
    review check_2ce8be850ce8_2 e = expected check_2ce8be850ce8_2 ↔ applies check_2ce8be850ce8_2 e :=
  conclusion_iff check_2ce8be850ce8_2 e
example : tests check_2ce8be850ce8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
