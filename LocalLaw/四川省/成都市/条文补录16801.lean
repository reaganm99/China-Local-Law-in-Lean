import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第二条（节选）　本条例适用于成都市人民代表大会常务委员会（以下简称市人大常委会）任免、决定任免、批准任免、决定代理、推选代理、决定接受辞职、决定撤销职务等事项。
独立分句的直接适用与事项核对
-/
def check_fd803b1c39d5_2 : Rule :=
  ⟨none, "成都市人民代表大会常务委员会（以下简称市人大常委会）任免、决定任免、批准任免、决定代理、推选代理、决定接受辞职、决定撤销职务等事项", .direct, "本条例", false⟩
theorem rule_fd803b1c39d5_2 (e : Evidence) :
    review check_fd803b1c39d5_2 e = expected check_fd803b1c39d5_2 ↔ applies check_fd803b1c39d5_2 e :=
  conclusion_iff check_fd803b1c39d5_2 e
example : tests check_fd803b1c39d5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文节选
第二条（节选）　本规定适用于本市行政区域内，分布在原始林以外，经依法认定和公布的古树名木的保护和管理活动。
独立分句的直接适用与事项核对
-/
def check_986f4c53a5f9_2 : Rule :=
  ⟨some "本市行政区域内", "，分布在原始林以外，经依法认定和公布的古树名木的保护和管理活动", .direct, "本规定", false⟩
theorem rule_986f4c53a5f9_2 (e : Evidence) :
    review check_986f4c53a5f9_2 e = expected check_986f4c53a5f9_2 ↔ applies check_986f4c53a5f9_2 e :=
  conclusion_iff check_986f4c53a5f9_2 e
example : tests check_986f4c53a5f9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第二条（节选）　本条例适用于本市行政区域内地下空间开发利用的规划、建设及其监督管理活动。
独立分句的直接适用与事项核对
-/
def check_0b453f2f8185_2 : Rule :=
  ⟨some "本市行政区域内", "地下空间开发利用的规划、建设及其监督管理活动", .direct, "本条例", false⟩
theorem rule_0b453f2f8185_2 (e : Evidence) :
    review check_0b453f2f8185_2 e = expected check_0b453f2f8185_2 ↔ applies check_0b453f2f8185_2 e :=
  conclusion_iff check_0b453f2f8185_2 e
example : tests check_0b453f2f8185_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第二条（节选）　本条例适用于市人民代表大会及其常务委员会制定、修改、废止、解释地方性法规，对市人民政府规章的备案审查，以及其他相关立法活动。
独立分句的直接适用与事项核对
-/
def check_13842227fe27_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改、废止、解释地方性法规，对市人民政府规章的备案审查，以及其他相关立法活动", .direct, "本条例", false⟩
theorem rule_13842227fe27_2 (e : Evidence) :
    review check_13842227fe27_2 e = expected check_13842227fe27_2 ↔ applies check_13842227fe27_2 e :=
  conclusion_iff check_13842227fe27_2 e
example : tests check_13842227fe27_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第二条（节选）　本条例适用于成都市行政区域内合法建造房屋的使用安全管理及其监督活动。
独立分句的直接适用与事项核对
-/
def check_fdf4e9e1e583_2 : Rule :=
  ⟨none, "成都市行政区域内合法建造房屋的使用安全管理及其监督活动", .direct, "本条例", false⟩
theorem rule_fdf4e9e1e583_2 (e : Evidence) :
    review check_fdf4e9e1e583_2 e = expected check_fdf4e9e1e583_2 ↔ applies check_fdf4e9e1e583_2 e :=
  conclusion_iff check_fdf4e9e1e583_2 e
example : tests check_fdf4e9e1e583_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
