import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《菏泽市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502
原文节选
第二条（节选）　诉求人通过热线对涉及本市行政区域内的经济发展、城乡建设、社会管理、公共服务、民生需求等方面的事项提出诉求，依法由有关机关、单位处理的活动以及热线管理相关工作，适用本条例。
直接适用与事项核对
-/
def check_53de64e33115_2 : Rule :=
  ⟨none, "诉求人通过热线对涉及本市行政区域内的经济发展、城乡建设、社会管理、公共服务、民生需求等方面的事项提出诉求，依法由有关机关、单位处理的活动以及热线管理相关工作", .direct, "本条例", false⟩
theorem rule_53de64e33115_2 (e : Evidence) :
    review check_53de64e33115_2 e = expected check_53de64e33115_2 ↔ applies check_53de64e33115_2 e :=
  conclusion_iff check_53de64e33115_2 e
example : tests check_53de64e33115_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第六十五条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_fa0e2ee84748_65 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_fa0e2ee84748_65 (e : Evidence) :
    review check_fa0e2ee84748_65 e = expected check_fa0e2ee84748_65 ↔ applies check_fa0e2ee84748_65 e :=
  conclusion_iff check_fa0e2ee84748_65 e
example : tests check_fa0e2ee84748_65 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文节选
第二条（节选）　本市国土空间总体规划中心城区范围内道路、桥梁、隧道等线性市政工程配套的地下管线的规划、建设、运行、管理等活动，适用本条例。
直接适用与事项核对
-/
def check_8097b877f607_2 : Rule :=
  ⟨none, "本市国土空间总体规划中心城区范围内道路、桥梁、隧道等线性市政工程配套的地下管线的规划、建设、运行、管理等活动", .direct, "本条例", false⟩
theorem rule_8097b877f607_2 (e : Evidence) :
    review check_8097b877f607_2 e = expected check_8097b877f607_2 ↔ applies check_8097b877f607_2 e :=
  conclusion_iff check_8097b877f607_2 e
example : tests check_8097b877f607_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文节选
第四十二条（节选）　本市行政区域内其他地下管线的管理，可以参照本条例执行。
可选参照与事项核对
-/
def check_8097b877f607_42 : Rule :=
  ⟨some "本市行政区域内", "其他地下管线的管理", .optional, "本条例执行", false⟩
theorem rule_8097b877f607_42 (e : Evidence) :
    review check_8097b877f607_42 e = expected check_8097b877f607_42 ↔ applies check_8097b877f607_42 e :=
  conclusion_iff check_8097b877f607_42 e
example : tests check_8097b877f607_42 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .unused, .pending] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第二条（节选）　本条例适用于本市城市、镇规划区和县（区）人民政府划定并公布实行城镇化管理的其他区域内的城镇容貌和环境卫生管理以及相关活动。
直接适用与事项核对
-/
def check_8a8b041c14cb_2 : Rule :=
  ⟨none, "本市城市、镇规划区和县（区）人民政府划定并公布实行城镇化管理的其他区域内的城镇容貌和环境卫生管理以及相关活动", .direct, "本条例", false⟩
theorem rule_8a8b041c14cb_2 (e : Evidence) :
    review check_8a8b041c14cb_2 e = expected check_8a8b041c14cb_2 ↔ applies check_8a8b041c14cb_2 e :=
  conclusion_iff check_8a8b041c14cb_2 e
example : tests check_8a8b041c14cb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
