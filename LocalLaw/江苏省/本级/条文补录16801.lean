import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第二条（节选）　本省行政区域内的不动产登记，适用本条例。
独立分句的直接适用与事项核对
-/
def check_4b6702646b86_2 : Rule :=
  ⟨some "本省行政区域内", "的不动产登记", .direct, "本条例", false⟩
theorem rule_4b6702646b86_2 (e : Evidence) :
    review check_4b6702646b86_2 e = expected check_4b6702646b86_2 ↔ applies check_4b6702646b86_2 e :=
  conclusion_iff check_4b6702646b86_2 e
example : tests check_4b6702646b86_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省云台山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be
原文节选
第二条（节选）　本条例适用于云台山风景名胜区（以下简称风景区）的规划、保护、建设、利用和管理等活动。
独立分句的直接适用与事项核对
-/
def check_e5b45b057b67_2 : Rule :=
  ⟨none, "云台山风景名胜区（以下简称风景区）的规划、保护、建设、利用和管理等活动", .direct, "本条例", false⟩
theorem rule_e5b45b057b67_2 (e : Evidence) :
    review check_e5b45b057b67_2 e = expected check_e5b45b057b67_2 ↔ applies check_e5b45b057b67_2 e :=
  conclusion_iff check_e5b45b057b67_2 e
example : tests check_e5b45b057b67_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文节选
第三十八条（节选）　有关法律、法规或者国务院未规定的事项，参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_1c670f310d5c_38 : Rule :=
  ⟨none, "有关法律、法规或者国务院未规定的事项", .byReference, "本条例执行", false⟩
theorem rule_1c670f310d5c_38 (e : Evidence) :
    review check_1c670f310d5c_38 e = expected check_1c670f310d5c_38 ↔ applies check_1c670f310d5c_38 e :=
  conclusion_iff check_1c670f310d5c_38 e
example : tests check_1c670f310d5c_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第四十八条（节选）　班线客运车辆内的治安管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_fc8eb89f6135_48 : Rule :=
  ⟨none, "班线客运车辆内的治安管理", .direct, "本条例", false⟩
theorem rule_fc8eb89f6135_48 (e : Evidence) :
    review check_fc8eb89f6135_48 e = expected check_fc8eb89f6135_48 ↔ applies check_fc8eb89f6135_48 e :=
  conclusion_iff check_fc8eb89f6135_48 e
example : tests check_fc8eb89f6135_48 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第二条（节选）　省人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，省人民代表大会常务委员会批准设区的市的地方性法规等立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_b6c8d2f959a6_2 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，省人民代表大会常务委员会批准设区的市的地方性法规等立法活动", .direct, "本条例", false⟩
theorem rule_b6c8d2f959a6_2 (e : Evidence) :
    review check_b6c8d2f959a6_2 e = expected check_b6c8d2f959a6_2 ↔ applies check_b6c8d2f959a6_2 e :=
  conclusion_iff check_b6c8d2f959a6_2 e
example : tests check_b6c8d2f959a6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第三条（节选）　本省各级人大常委会任免、决定任免、批准任免国家机关工作人员，接受国家机关工作人员辞职，撤销国家机关工作人员职务，以及对所任命的国家机关工作人员进行监督等，适用本条例。
独立分句的直接适用与事项核对
-/
def check_b945cfbd49e3_3 : Rule :=
  ⟨none, "本省各级人大常委会任免、决定任免、批准任免国家机关工作人员，接受国家机关工作人员辞职，撤销国家机关工作人员职务，以及对所任命的国家机关工作人员进行监督等", .direct, "本条例", false⟩
theorem rule_b945cfbd49e3_3 (e : Evidence) :
    review check_b945cfbd49e3_3 e = expected check_b945cfbd49e3_3 ↔ applies check_b945cfbd49e3_3 e :=
  conclusion_iff check_b945cfbd49e3_3 e
example : tests check_b945cfbd49e3_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文节选
第二条（节选）　本省行政区域内根据国防需要平时征集公民服现役的工作，适用本条例。
独立分句的直接适用与事项核对
-/
def check_53d5586fa099_2 : Rule :=
  ⟨some "本省行政区域内", "根据国防需要平时征集公民服现役的工作", .direct, "本条例", false⟩
theorem rule_53d5586fa099_2 (e : Evidence) :
    review check_53d5586fa099_2 e = expected check_53d5586fa099_2 ↔ applies check_53d5586fa099_2 e :=
  conclusion_iff check_53d5586fa099_2 e
example : tests check_53d5586fa099_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第二条（节选）　本省行政区域内机动车和非道路移动机械排气污染的预防和控制，使用、检验和维护，及其监督管理等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_8efdf5b0b9d4_2 : Rule :=
  ⟨some "本省行政区域内", "机动车和非道路移动机械排气污染的预防和控制，使用、检验和维护，及其监督管理等活动", .direct, "本条例", false⟩
theorem rule_8efdf5b0b9d4_2 (e : Evidence) :
    review check_8efdf5b0b9d4_2 e = expected check_8efdf5b0b9d4_2 ↔ applies check_8efdf5b0b9d4_2 e :=
  conclusion_iff check_8efdf5b0b9d4_2 e
example : tests check_8efdf5b0b9d4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第二条（节选）　本条例适用于本省行政区域内核电厂核事故的预防和应急工作。
独立分句的直接适用与事项核对
-/
def check_933d4736365f_2 : Rule :=
  ⟨some "本省行政区域内", "核电厂核事故的预防和应急工作", .direct, "本条例", false⟩
theorem rule_933d4736365f_2 (e : Evidence) :
    review check_933d4736365f_2 e = expected check_933d4736365f_2 ↔ applies check_933d4736365f_2 e :=
  conclusion_iff check_933d4736365f_2 e
example : tests check_933d4736365f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第二条（节选）　在本省行政区域内面向社会接受委托从事检验检测活动，对检验检测机构及其活动实施监督管理，以及促进检验检测服务业发展，适用本条例。
独立分句的直接适用与事项核对
-/
def check_b8e7e3acf88d_2 : Rule :=
  ⟨some "在本省行政区域内", "面向社会接受委托从事检验检测活动，对检验检测机构及其活动实施监督管理，以及促进检验检测服务业发展", .direct, "本条例", false⟩
theorem rule_b8e7e3acf88d_2 (e : Evidence) :
    review check_b8e7e3acf88d_2 e = expected check_b8e7e3acf88d_2 ↔ applies check_b8e7e3acf88d_2 e :=
  conclusion_iff check_b8e7e3acf88d_2 e
example : tests check_b8e7e3acf88d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第三条（节选）　在本省管辖海域范围内持续使用特定海域三个月以上的排他性用海活动，以及进行海域使用的监督管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_4a1e892b9c1c_3 : Rule :=
  ⟨none, "在本省管辖海域范围内持续使用特定海域三个月以上的排他性用海活动，以及进行海域使用的监督管理", .direct, "本条例", false⟩
theorem rule_4a1e892b9c1c_3 (e : Evidence) :
    review check_4a1e892b9c1c_3 e = expected check_4a1e892b9c1c_3 ↔ applies check_4a1e892b9c1c_3 e :=
  conclusion_iff check_4a1e892b9c1c_3 e
example : tests check_4a1e892b9c1c_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第二条（节选）　本省行政区域内生物多样性保护及其管理等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_022ee3b00685_2 : Rule :=
  ⟨some "本省行政区域内", "生物多样性保护及其管理等活动", .direct, "本条例", false⟩
theorem rule_022ee3b00685_2 (e : Evidence) :
    review check_022ee3b00685_2 e = expected check_022ee3b00685_2 ↔ applies check_022ee3b00685_2 e :=
  conclusion_iff check_022ee3b00685_2 e
example : tests check_022ee3b00685_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第二条（节选）　本条例适用于本省行政区域内食品小作坊和食品摊贩的食品生产经营及其监督管理活动。
独立分句的直接适用与事项核对
-/
def check_2a254412145f_2 : Rule :=
  ⟨some "本省行政区域内", "食品小作坊和食品摊贩的食品生产经营及其监督管理活动", .direct, "本条例", false⟩
theorem rule_2a254412145f_2 (e : Evidence) :
    review check_2a254412145f_2 e = expected check_2a254412145f_2 ↔ applies check_2a254412145f_2 e :=
  conclusion_iff check_2a254412145f_2 e
example : tests check_2a254412145f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
