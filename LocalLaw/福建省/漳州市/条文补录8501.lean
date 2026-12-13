import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第三条（节选）　在漳州古城内居住生活、观光游览，从事生产经营、保护管理、建设利用等活动，适用本条例。
直接适用与事项核对
-/
def check_ee2e672cd247_3 : Rule :=
  ⟨none, "在漳州古城内居住生活、观光游览，从事生产经营、保护管理、建设利用等活动", .direct, "本条例", false⟩
theorem rule_ee2e672cd247_3 (e : Evidence) :
    review check_ee2e672cd247_3 e = expected check_ee2e672cd247_3 ↔ applies check_ee2e672cd247_3 e :=
  conclusion_iff check_ee2e672cd247_3 e
example : tests check_ee2e672cd247_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《漳州市市区内河管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22
原文节选
第二条（节选）　市区内河的管理、保护和利用，适用本规定。
直接适用与事项核对
-/
def check_f69eb893d04a_2 : Rule :=
  ⟨none, "市区内河的管理、保护和利用", .direct, "本规定", false⟩
theorem rule_f69eb893d04a_2 (e : Evidence) :
    review check_f69eb893d04a_2 e = expected check_f69eb893d04a_2 ↔ applies check_f69eb893d04a_2 e :=
  conclusion_iff check_f69eb893d04a_2 e
example : tests check_f69eb893d04a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《漳州市市区内河管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22
原文节选
第二十四条（节选）　本市其他区域城市内河的管理和保护，可以参照本规定执行。
可选参照与事项核对
-/
def check_f69eb893d04a_24 : Rule :=
  ⟨none, "本市其他区域城市内河的管理和保护", .optional, "本规定执行", false⟩
theorem rule_f69eb893d04a_24 (e : Evidence) :
    review check_f69eb893d04a_24 e = expected check_f69eb893d04a_24 ↔ applies check_f69eb893d04a_24 e :=
  conclusion_iff check_f69eb893d04a_24 e
example : tests check_f69eb893d04a_24 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文节选
第二条（节选）　本办法适用于本市城市规划区及城市规划区以外实行城市化管理区域的户外广告和招牌设置及其监督管理活动。
直接适用与事项核对
-/
def check_5385b59c8073_2 : Rule :=
  ⟨none, "本市城市规划区及城市规划区以外实行城市化管理区域的户外广告和招牌设置及其监督管理活动", .direct, "本办法", false⟩
theorem rule_5385b59c8073_2 (e : Evidence) :
    review check_5385b59c8073_2 e = expected check_5385b59c8073_2 ↔ applies check_5385b59c8073_2 e :=
  conclusion_iff check_5385b59c8073_2 e
example : tests check_5385b59c8073_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《漳州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fa291a2b9a
原文节选
第二十条（节选）　供水、电力、燃气、通信等公用企事业单位、中介服务机构等开展与政务服务相关联的活动，参照本条例执行。
参照执行与事项核对
-/
def check_04c9c217521d_20 : Rule :=
  ⟨none, "供水、电力、燃气、通信等公用企事业单位、中介服务机构等开展与政务服务相关联的活动", .byReference, "本条例执行", false⟩
theorem rule_04c9c217521d_20 (e : Evidence) :
    review check_04c9c217521d_20 e = expected check_04c9c217521d_20 ↔ applies check_04c9c217521d_20 e :=
  conclusion_iff check_04c9c217521d_20 e
example : tests check_04c9c217521d_20 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《漳州市海域养殖污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047d6682e40f1
原文节选
第二条（节选）　在本市管辖海域内从事海域养殖以及相关管理活动，适用本办法。
直接适用与事项核对
-/
def check_d9b4be4ef8e4_2 : Rule :=
  ⟨none, "在本市管辖海域内从事海域养殖以及相关管理活动", .direct, "本办法", false⟩
theorem rule_d9b4be4ef8e4_2 (e : Evidence) :
    review check_d9b4be4ef8e4_2 e = expected check_d9b4be4ef8e4_2 ↔ applies check_d9b4be4ef8e4_2 e :=
  conclusion_iff check_d9b4be4ef8e4_2 e
example : tests check_d9b4be4ef8e4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《漳州市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af
原文节选
第二条（节选）　本办法适用于本市行政区域范围内饮用水水源的保护及其相关管理活动。
直接适用与事项核对
-/
def check_2b80cc9487a2_2 : Rule :=
  ⟨some "本市行政区域范围内", "饮用水水源的保护及其相关管理活动", .direct, "本办法", false⟩
theorem rule_2b80cc9487a2_2 (e : Evidence) :
    review check_2b80cc9487a2_2 e = expected check_2b80cc9487a2_2 ↔ applies check_2b80cc9487a2_2 e :=
  conclusion_iff check_2b80cc9487a2_2 e
example : tests check_2b80cc9487a2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
