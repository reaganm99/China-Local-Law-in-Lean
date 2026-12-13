import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第七十二条（节选）　市人民代表大会及其常务委员会作出有关法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_6debdb6cee23_72 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_6debdb6cee23_72 (e : Evidence) :
    review check_6debdb6cee23_72 e = expected check_6debdb6cee23_72 ↔ applies check_6debdb6cee23_72 e :=
  conclusion_iff check_6debdb6cee23_72 e
example : tests check_6debdb6cee23_72 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
原文节选
第二条（节选）　李庄古镇的规划、保护、管理和利用等活动，适用本条例。
直接适用与事项核对
-/
def check_d25f127fa427_2 : Rule :=
  ⟨none, "李庄古镇的规划、保护、管理和利用等活动", .direct, "本条例", false⟩
theorem rule_d25f127fa427_2 (e : Evidence) :
    review check_d25f127fa427_2 e = expected check_d25f127fa427_2 ↔ applies check_d25f127fa427_2 e :=
  conclusion_iff check_d25f127fa427_2 e
example : tests check_d25f127fa427_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文节选
第二条（节选）　宜宾市行政区域内电动自行车的生产、销售、登记、通行、停放、充电、维修、回收以及相关监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_9c7c73fd3ca0_2 : Rule :=
  ⟨none, "宜宾市行政区域内电动自行车的生产、销售、登记、通行、停放、充电、维修、回收以及相关监督管理活动", .direct, "本条例", false⟩
theorem rule_9c7c73fd3ca0_2 (e : Evidence) :
    review check_9c7c73fd3ca0_2 e = expected check_9c7c73fd3ca0_2 ↔ applies check_9c7c73fd3ca0_2 e :=
  conclusion_iff check_9c7c73fd3ca0_2 e
example : tests check_9c7c73fd3ca0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文节选
第二条（节选）　翠屏山的规划、建设、保护和管理，适用本条例。
直接适用与事项核对
-/
def check_17c773133541_2 : Rule :=
  ⟨none, "翠屏山的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_17c773133541_2 (e : Evidence) :
    review check_17c773133541_2 e = expected check_17c773133541_2 ↔ applies check_17c773133541_2 e :=
  conclusion_iff check_17c773133541_2 e
example : tests check_17c773133541_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文节选
第二条（节选）　本条例适用于本市城市、镇、乡和村规划区内违法建设的防控和查处等治理活动。
直接适用与事项核对
-/
def check_dbf9364c4ded_2 : Rule :=
  ⟨none, "本市城市、镇、乡和村规划区内违法建设的防控和查处等治理活动", .direct, "本条例", false⟩
theorem rule_dbf9364c4ded_2 (e : Evidence) :
    review check_dbf9364c4ded_2 e = expected check_dbf9364c4ded_2 ↔ applies check_dbf9364c4ded_2 e :=
  conclusion_iff check_dbf9364c4ded_2 e
example : tests check_dbf9364c4ded_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
