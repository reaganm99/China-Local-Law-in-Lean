import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第二条（节选）　本市行政区域内停车设施的规划与建设、经营与管理及停车行为规范等活动适用本条例。
独立分句的直接适用与事项核对
-/
def check_b966712276a8_2 : Rule :=
  ⟨some "本市行政区域内", "停车设施的规划与建设、经营与管理及停车行为规范等活动", .direct, "本条例", false⟩
theorem rule_b966712276a8_2 (e : Evidence) :
    review check_b966712276a8_2 e = expected check_b966712276a8_2 ↔ applies check_b966712276a8_2 e :=
  conclusion_iff check_b966712276a8_2 e
example : tests check_b966712276a8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文节选
第二条（节选）　本市行政区域内犬只的免疫、登记、饲养、经营、服务以及相关管理活动适用本条例。
独立分句的直接适用与事项核对
-/
def check_f99258281e6d_2 : Rule :=
  ⟨some "本市行政区域内", "犬只的免疫、登记、饲养、经营、服务以及相关管理活动", .direct, "本条例", false⟩
theorem rule_f99258281e6d_2 (e : Evidence) :
    review check_f99258281e6d_2 e = expected check_f99258281e6d_2 ↔ applies check_f99258281e6d_2 e :=
  conclusion_iff check_f99258281e6d_2 e
example : tests check_f99258281e6d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第二条（节选）　本市制定、修改、废止和解释地方性法规等立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_9c707c404940_2 : Rule :=
  ⟨none, "本市制定、修改、废止和解释地方性法规等立法活动", .direct, "本条例", false⟩
theorem rule_9c707c404940_2 (e : Evidence) :
    review check_9c707c404940_2 e = expected check_9c707c404940_2 ↔ applies check_9c707c404940_2 e :=
  conclusion_iff check_9c707c404940_2 e
example : tests check_9c707c404940_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《石家庄市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506c4087351b
原文节选
第二条（节选）　本市各级人民代表大会常务委员会（以下简称人大常委会）对规范性文件的备案审查，适用本条例。
独立分句的直接适用与事项核对
-/
def check_70986d3f0121_2 : Rule :=
  ⟨none, "本市各级人民代表大会常务委员会（以下简称人大常委会）对规范性文件的备案审查", .direct, "本条例", false⟩
theorem rule_70986d3f0121_2 (e : Evidence) :
    review check_70986d3f0121_2 e = expected check_70986d3f0121_2 ↔ applies check_70986d3f0121_2 e :=
  conclusion_iff check_70986d3f0121_2 e
example : tests check_70986d3f0121_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
