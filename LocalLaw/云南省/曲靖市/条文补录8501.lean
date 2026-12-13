import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《曲靖市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856243182e7bae
原文节选
第二条（节选）　在曲靖市城市建成区以外，乡村垃圾、污水、废弃物等的收集处理和村容村貌的日常维护，适用本条例。
直接适用与事项核对
-/
def check_7eb5eaa6fd6e_2 : Rule :=
  ⟨none, "在曲靖市城市建成区以外，乡村垃圾、污水、废弃物等的收集处理和村容村貌的日常维护", .direct, "本条例", false⟩
theorem rule_7eb5eaa6fd6e_2 (e : Evidence) :
    review check_7eb5eaa6fd6e_2 e = expected check_7eb5eaa6fd6e_2 ↔ applies check_7eb5eaa6fd6e_2 e :=
  conclusion_iff check_7eb5eaa6fd6e_2 e
example : tests check_7eb5eaa6fd6e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《曲靖市会泽历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
原文节选
第二条（节选）　本条例适用于名城保护的规划、管理、建设和利用等活动。
直接适用与事项核对
-/
def check_0fee583408cd_2 : Rule :=
  ⟨none, "名城保护的规划、管理、建设和利用等活动", .direct, "本条例", false⟩
theorem rule_0fee583408cd_2 (e : Evidence) :
    review check_0fee583408cd_2 e = expected check_0fee583408cd_2 ↔ applies check_0fee583408cd_2 e :=
  conclusion_iff check_0fee583408cd_2 e
example : tests check_0fee583408cd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第二条（节选）　因抢险、抢修、救灾等应急需要而进行的施工现场活动不适用本条例。
排除适用与事项核对
-/
def check_cb872867fa85_2 : Rule :=
  ⟨none, "因抢险、抢修、救灾等应急需要而进行的施工现场活动", .exclude, "本条例", false⟩
theorem rule_cb872867fa85_2 (e : Evidence) :
    review check_cb872867fa85_2 e = expected check_cb872867fa85_2 ↔ applies check_cb872867fa85_2 e :=
  conclusion_iff check_cb872867fa85_2 e
example : tests check_cb872867fa85_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

end LocalLaw.Supplement
