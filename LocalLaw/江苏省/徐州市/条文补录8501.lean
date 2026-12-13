import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第八十条（节选）　非住宅物业的管理参照本条例执行。
参照执行与事项核对
-/
def check_80715d826da0_80 : Rule :=
  ⟨none, "非住宅物业的管理", .byReference, "本条例执行", false⟩
theorem rule_80715d826da0_80 (e : Evidence) :
    review check_80715d826da0_80 e = expected check_80715d826da0_80 ↔ applies check_80715d826da0_80 e :=
  conclusion_iff check_80715d826da0_80 e
example : tests check_80715d826da0_80 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第四十三条（节选）　县（市）和贾汪区城区的市容和环境卫生管理参照本条例执行。
参照执行与事项核对
-/
def check_17f102269b67_43 : Rule :=
  ⟨none, "县（市）和贾汪区城区的市容和环境卫生管理", .byReference, "本条例执行", false⟩
theorem rule_17f102269b67_43 (e : Evidence) :
    review check_17f102269b67_43 e = expected check_17f102269b67_43 ↔ applies check_17f102269b67_43 e :=
  conclusion_iff check_17f102269b67_43 e
example : tests check_17f102269b67_43 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《徐州市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a8ab70e7344
原文节选
第二十二条（节选）　县（市）城市建筑外立面的规划、建设和监督管理工作，可以参照本条例执行。
可选参照与事项核对
-/
def check_c7341430f932_22 : Rule :=
  ⟨none, "县（市）城市建筑外立面的规划、建设和监督管理工作", .optional, "本条例执行", false⟩
theorem rule_c7341430f932_22 (e : Evidence) :
    review check_c7341430f932_22 e = expected check_c7341430f932_22 ↔ applies check_c7341430f932_22 e :=
  conclusion_iff check_c7341430f932_22 e
example : tests check_c7341430f932_22 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第四十九条（节选）　县（市）城市绿化工作参照本条例执行。
参照执行与事项核对
-/
def check_8d4a2f4ec2d1_49 : Rule :=
  ⟨none, "县（市）城市绿化工作", .byReference, "本条例执行", false⟩
theorem rule_8d4a2f4ec2d1_49 (e : Evidence) :
    review check_8d4a2f4ec2d1_49 e = expected check_8d4a2f4ec2d1_49 ↔ applies check_8d4a2f4ec2d1_49 e :=
  conclusion_iff check_8d4a2f4ec2d1_49 e
example : tests check_8d4a2f4ec2d1_49 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《徐州市城市重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efa160e0ef1
原文节选
第二条（节选）　本市城市规划区内的重点绿地保护，适用本条例。
直接适用与事项核对
-/
def check_5cc5a206a9e2_2 : Rule :=
  ⟨some "本市城市规划区内", "的重点绿地保护", .direct, "本条例", false⟩
theorem rule_5cc5a206a9e2_2 (e : Evidence) :
    review check_5cc5a206a9e2_2 e = expected check_5cc5a206a9e2_2 ↔ applies check_5cc5a206a9e2_2 e :=
  conclusion_iff check_5cc5a206a9e2_2 e
example : tests check_5cc5a206a9e2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第四十九条（节选）　本市国家机关、事业单位、社会团体及其他单位在非生产经营活动中的安全作业管理，参照本条例执行。
参照执行与事项核对
-/
def check_5de143724a26_49 : Rule :=
  ⟨none, "本市国家机关、事业单位、社会团体及其他单位在非生产经营活动中的安全作业管理", .byReference, "本条例执行", false⟩
theorem rule_5de143724a26_49 (e : Evidence) :
    review check_5de143724a26_49 e = expected check_5de143724a26_49 ↔ applies check_5de143724a26_49 e :=
  conclusion_iff check_5de143724a26_49 e
example : tests check_5de143724a26_49 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第二条（节选）　外卖配送等点到点直接送达物品的活动，不适用本条例。
排除适用与事项核对
-/
def check_6d93102ff9e3_2 : Rule :=
  ⟨none, "外卖配送等点到点直接送达物品的活动", .exclude, "本条例", false⟩
theorem rule_6d93102ff9e3_2 (e : Evidence) :
    review check_6d93102ff9e3_2 e = expected check_6d93102ff9e3_2 ↔ applies check_6d93102ff9e3_2 e :=
  conclusion_iff check_6d93102ff9e3_2 e
example : tests check_6d93102ff9e3_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《徐州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0
原文节选
第二条（节选）　在本市行政区域河道管理范围内从事采砂及其管理活动的，适用本条例。
直接适用与事项核对
-/
def check_0080b88d8c11_2 : Rule :=
  ⟨none, "在本市行政区域河道管理范围内从事采砂及其管理活动的", .direct, "本条例", false⟩
theorem rule_0080b88d8c11_2 (e : Evidence) :
    review check_0080b88d8c11_2 e = expected check_0080b88d8c11_2 ↔ applies check_0080b88d8c11_2 e :=
  conclusion_iff check_0080b88d8c11_2 e
example : tests check_0080b88d8c11_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第五十三条（节选）　居民家庭自用电梯的管理，不适用本条例。
排除适用与事项核对
-/
def check_5df0436db855_53 : Rule :=
  ⟨none, "居民家庭自用电梯的管理", .exclude, "本条例", false⟩
theorem rule_5df0436db855_53 (e : Evidence) :
    review check_5df0436db855_53 e = expected check_5df0436db855_53 ↔ applies check_5df0436db855_53 e :=
  conclusion_iff check_5df0436db855_53 e
example : tests check_5df0436db855_53 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

end LocalLaw.Supplement
