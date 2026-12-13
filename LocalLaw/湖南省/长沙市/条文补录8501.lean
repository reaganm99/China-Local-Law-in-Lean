import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《浏阳河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4509ac96d3d
原文节选
第二条（节选）　浏阳河及其支流的水资源、矿产资源、河道、堤防、航道以及设施的管理适用本条例。
直接适用与事项核对
-/
def check_9723e4b8a9b8_2 : Rule :=
  ⟨none, "浏阳河及其支流的水资源、矿产资源、河道、堤防、航道以及设施的管理", .direct, "本条例", false⟩
theorem rule_9723e4b8a9b8_2 (e : Evidence) :
    review check_9723e4b8a9b8_2 e = expected check_9723e4b8a9b8_2 ↔ applies check_9723e4b8a9b8_2 e :=
  conclusion_iff check_9723e4b8a9b8_2 e
example : tests check_9723e4b8a9b8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第二十九条（节选）　听证程序可以参照本办法执行。
可选参照与事项核对
-/
def check_159bd244cdb1_29 : Rule :=
  ⟨none, "听证程序", .optional, "本办法执行", false⟩
theorem rule_159bd244cdb1_29 (e : Evidence) :
    review check_159bd244cdb1_29 e = expected check_159bd244cdb1_29 ↔ applies check_159bd244cdb1_29 e :=
  conclusion_iff check_159bd244cdb1_29 e
example : tests check_159bd244cdb1_29 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文节选
第二十七条（节选）　单位专用公路由专用单位参照本规定管理。
参照执行与事项核对
-/
def check_6a80de6dc6a8_27 : Rule :=
  ⟨none, "单位专用公路由专用单位", .byReference, "本规定管理", false⟩
theorem rule_6a80de6dc6a8_27 (e : Evidence) :
    review check_6a80de6dc6a8_27 e = expected check_6a80de6dc6a8_27 ↔ applies check_6a80de6dc6a8_27 e :=
  conclusion_iff check_6a80de6dc6a8_27 e
example : tests check_6a80de6dc6a8_27 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第六十六条（节选）　各县(市)城市公共客运管理可参照本条例执行。
可选参照与事项核对
-/
def check_186f49e2f736_66 : Rule :=
  ⟨none, "各县(市)城市公共客运管理", .optional, "本条例执行", false⟩
theorem rule_186f49e2f736_66 (e : Evidence) :
    review check_186f49e2f736_66 e = expected check_186f49e2f736_66 ↔ applies check_186f49e2f736_66 e :=
  conclusion_iff check_186f49e2f736_66 e
example : tests check_186f49e2f736_66 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
原文节选
第二条（节选）　本市城市规划区内地下管线工程档案的管理适用本条例。
直接适用与事项核对
-/
def check_d5d0d0730aab_2 : Rule :=
  ⟨some "本市城市规划区内", "地下管线工程档案的管理", .direct, "本条例", false⟩
theorem rule_d5d0d0730aab_2 (e : Evidence) :
    review check_d5d0d0730aab_2 e = expected check_d5d0d0730aab_2 ↔ applies check_d5d0d0730aab_2 e :=
  conclusion_iff check_d5d0d0730aab_2 e
example : tests check_d5d0d0730aab_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
原文节选
第二十六条（节选）　各县（市）城镇的地下管线工程档案管理，参照本条例执行。
参照执行与事项核对
-/
def check_d5d0d0730aab_26 : Rule :=
  ⟨none, "各县（市）城镇的地下管线工程档案管理", .byReference, "本条例执行", false⟩
theorem rule_d5d0d0730aab_26 (e : Evidence) :
    review check_d5d0d0730aab_26 e = expected check_d5d0d0730aab_26 ↔ applies check_d5d0d0730aab_26 e :=
  conclusion_iff check_d5d0d0730aab_26 e
example : tests check_d5d0d0730aab_26 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第二条（节选）　本市市区范围内地下管线的规划、建设、运行维护和信息及档案管理等活动，适用本条例。
直接适用与事项核对
-/
def check_526bc4b7236d_2 : Rule :=
  ⟨some "本市市区范围内", "地下管线的规划、建设、运行维护和信息及档案管理等活动", .direct, "本条例", false⟩
theorem rule_526bc4b7236d_2 (e : Evidence) :
    review check_526bc4b7236d_2 e = expected check_526bc4b7236d_2 ↔ applies check_526bc4b7236d_2 e :=
  conclusion_iff check_526bc4b7236d_2 e
example : tests check_526bc4b7236d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第二条（节选）　本办法适用于本市市区、县（市）人民政府所在地的城镇。
直接适用与事项核对
-/
def check_010ccf4d1ae8_2 : Rule :=
  ⟨none, "本市市区、县（市）人民政府所在地的城镇", .direct, "本办法", false⟩
theorem rule_010ccf4d1ae8_2 (e : Evidence) :
    review check_010ccf4d1ae8_2 e = expected check_010ccf4d1ae8_2 ↔ applies check_010ccf4d1ae8_2 e :=
  conclusion_iff check_010ccf4d1ae8_2 e
example : tests check_010ccf4d1ae8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文节选
第三十二条（节选）　各县（市）城市桥梁、隧道的安全管理参照本条例执行。
参照执行与事项核对
-/
def check_96d06283357f_32 : Rule :=
  ⟨none, "各县（市）城市桥梁、隧道的安全管理", .byReference, "本条例执行", false⟩
theorem rule_96d06283357f_32 (e : Evidence) :
    review check_96d06283357f_32 e = expected check_96d06283357f_32 ↔ applies check_96d06283357f_32 e :=
  conclusion_iff check_96d06283357f_32 e
example : tests check_96d06283357f_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第二条（节选）　大围山区域生态和人文资源的保护及其相关利用管理活动适用本条例。
直接适用与事项核对
-/
def check_23dc8af0ed94_2 : Rule :=
  ⟨none, "大围山区域生态和人文资源的保护及其相关利用管理活动", .direct, "本条例", false⟩
theorem rule_23dc8af0ed94_2 (e : Evidence) :
    review check_23dc8af0ed94_2 e = expected check_23dc8af0ed94_2 ↔ applies check_23dc8af0ed94_2 e :=
  conclusion_iff check_23dc8af0ed94_2 e
example : tests check_23dc8af0ed94_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第二条（节选）　沩山风景名胜区的规划、保护、利用和管理，适用本条例。
直接适用与事项核对
-/
def check_169b04385274_2 : Rule :=
  ⟨none, "沩山风景名胜区的规划、保护、利用和管理", .direct, "本条例", false⟩
theorem rule_169b04385274_2 (e : Evidence) :
    review check_169b04385274_2 e = expected check_169b04385274_2 ↔ applies check_169b04385274_2 e :=
  conclusion_iff check_169b04385274_2 e
example : tests check_169b04385274_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第二条（节选）　本条例适用于长沙市行政区域内湘江流域地表和地下水体的污染防治。
直接适用与事项核对
-/
def check_4f541893adba_2 : Rule :=
  ⟨none, "长沙市行政区域内湘江流域地表和地下水体的污染防治", .direct, "本条例", false⟩
theorem rule_4f541893adba_2 (e : Evidence) :
    review check_4f541893adba_2 e = expected check_4f541893adba_2 ↔ applies check_4f541893adba_2 e :=
  conclusion_iff check_4f541893adba_2 e
example : tests check_4f541893adba_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文节选
第二条（节选）　灰汤地热资源勘查、开采、利用中的保护工作适用本条例。
直接适用与事项核对
-/
def check_6e79316bbad8_2 : Rule :=
  ⟨none, "灰汤地热资源勘查、开采、利用中的保护工作", .direct, "本条例", false⟩
theorem rule_6e79316bbad8_2 (e : Evidence) :
    review check_6e79316bbad8_2 e = expected check_6e79316bbad8_2 ↔ applies check_6e79316bbad8_2 e :=
  conclusion_iff check_6e79316bbad8_2 e
example : tests check_6e79316bbad8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第二条（节选）　炭河里遗址的保护适用本条例。
直接适用与事项核对
-/
def check_fe561022b93d_2 : Rule :=
  ⟨none, "炭河里遗址的保护", .direct, "本条例", false⟩
theorem rule_fe561022b93d_2 (e : Evidence) :
    review check_fe561022b93d_2 e = expected check_fe561022b93d_2 ↔ applies check_fe561022b93d_2 e :=
  conclusion_iff check_fe561022b93d_2 e
example : tests check_fe561022b93d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文节选
第二条（节选）　长沙铜官窑遗址的保护活动适用本条例。
直接适用与事项核对
-/
def check_ccf8c61819f7_2 : Rule :=
  ⟨none, "长沙铜官窑遗址的保护活动", .direct, "本条例", false⟩
theorem rule_ccf8c61819f7_2 (e : Evidence) :
    review check_ccf8c61819f7_2 e = expected check_ccf8c61819f7_2 ↔ applies check_ccf8c61819f7_2 e :=
  conclusion_iff check_ccf8c61819f7_2 e
example : tests check_ccf8c61819f7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
