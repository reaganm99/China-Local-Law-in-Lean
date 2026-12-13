import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第三条（节选）　本市行政区域的信息化规划、建设、管理，以及信息资源开发利用、信息产业发展、信息技术应用、信息安全保障等活动，适用本条例。
直接适用与事项核对
-/
def check_a29dac7b1305_3 : Rule :=
  ⟨none, "本市行政区域的信息化规划、建设、管理，以及信息资源开发利用、信息产业发展、信息技术应用、信息安全保障等活动", .direct, "本条例", false⟩
theorem rule_a29dac7b1305_3 (e : Evidence) :
    review check_a29dac7b1305_3 e = expected check_a29dac7b1305_3 ↔ applies check_a29dac7b1305_3 e :=
  conclusion_iff check_a29dac7b1305_3 e
example : tests check_a29dac7b1305_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文节选
第三条（节选）　凡在本市行政区域内从事公共汽车客运经营、服务和管理活动适用本条例。
直接适用与事项核对
-/
def check_84ff438e164a_3 : Rule :=
  ⟨some "凡在本市行政区域内", "从事公共汽车客运经营、服务和管理活动", .direct, "本条例", false⟩
theorem rule_84ff438e164a_3 (e : Evidence) :
    review check_84ff438e164a_3 e = expected check_84ff438e164a_3 ↔ applies check_84ff438e164a_3 e :=
  conclusion_iff check_84ff438e164a_3 e
example : tests check_84ff438e164a_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第二条（节选）　本市规划区内地下管线的规划、建设、运行维护和档案信息等管理活动，适用本条例。
直接适用与事项核对
-/
def check_c7fd25d443ef_2 : Rule :=
  ⟨none, "本市规划区内地下管线的规划、建设、运行维护和档案信息等管理活动", .direct, "本条例", false⟩
theorem rule_c7fd25d443ef_2 (e : Evidence) :
    review check_c7fd25d443ef_2 e = expected check_c7fd25d443ef_2 ↔ applies check_c7fd25d443ef_2 e :=
  conclusion_iff check_c7fd25d443ef_2 e
example : tests check_c7fd25d443ef_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《淄博市地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3b6f112e8
原文节选
第二条（节选）　本市行政区域地方史志的组织编纂、管理和开发利用工作，适用本条例。
直接适用与事项核对
-/
def check_8b1025dee55c_2 : Rule :=
  ⟨none, "本市行政区域地方史志的组织编纂、管理和开发利用工作", .direct, "本条例", false⟩
theorem rule_8b1025dee55c_2 (e : Evidence) :
    review check_8b1025dee55c_2 e = expected check_8b1025dee55c_2 ↔ applies check_8b1025dee55c_2 e :=
  conclusion_iff check_8b1025dee55c_2 e
example : tests check_8b1025dee55c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第二条（节选）　本条例适用于本市城市规划区城区内城市绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_367c357a3d58_2 : Rule :=
  ⟨none, "本市城市规划区城区内城市绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_367c357a3d58_2 (e : Evidence) :
    review check_367c357a3d58_2 e = expected check_367c357a3d58_2 ↔ applies check_367c357a3d58_2 e :=
  conclusion_iff check_367c357a3d58_2 e
example : tests check_367c357a3d58_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第三十八条（节选）　县人民政府驻地城区的绿化管理，参照本条例执行。
参照执行与事项核对
-/
def check_367c357a3d58_38 : Rule :=
  ⟨none, "县人民政府驻地城区的绿化管理", .byReference, "本条例执行", false⟩
theorem rule_367c357a3d58_38 (e : Evidence) :
    review check_367c357a3d58_38 e = expected check_367c357a3d58_38 ↔ applies check_367c357a3d58_38 e :=
  conclusion_iff check_367c357a3d58_38 e
example : tests check_367c357a3d58_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文节选
第二条（节选）　本市城市规划区、镇规划区内户外广告、牌匾的设置管理，以及城市、镇建成区主干路、次干路两侧和重点区域的建筑物（包括构筑物）外立面保持整洁管理，适用本条例。
直接适用与事项核对
-/
def check_1c37f3c31ecf_2 : Rule :=
  ⟨none, "本市城市规划区、镇规划区内户外广告、牌匾的设置管理，以及城市、镇建成区主干路、次干路两侧和重点区域的建筑物（包括构筑物）外立面保持整洁管理", .direct, "本条例", false⟩
theorem rule_1c37f3c31ecf_2 (e : Evidence) :
    review check_1c37f3c31ecf_2 e = expected check_1c37f3c31ecf_2 ↔ applies check_1c37f3c31ecf_2 e :=
  conclusion_iff check_1c37f3c31ecf_2 e
example : tests check_1c37f3c31ecf_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第二条（节选）　在本市城镇开发边界内的国有建设用地上从事房地产开发经营，实施房地产开发经营监督管理，适用本条例。
直接适用与事项核对
-/
def check_a18af50f8859_2 : Rule :=
  ⟨none, "在本市城镇开发边界内的国有建设用地上从事房地产开发经营，实施房地产开发经营监督管理", .direct, "本条例", false⟩
theorem rule_a18af50f8859_2 (e : Evidence) :
    review check_a18af50f8859_2 e = expected check_a18af50f8859_2 ↔ applies check_a18af50f8859_2 e :=
  conclusion_iff check_a18af50f8859_2 e
example : tests check_a18af50f8859_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第二条（节选）　本市行政区域内燃气规划与工程建设、燃气经营与服务、燃气使用、燃气燃烧器具管理、燃气设施保护、燃气安全管理以及相关的管理活动，适用本条例。
直接适用与事项核对
-/
def check_01e3bef050d1_2 : Rule :=
  ⟨some "本市行政区域内", "燃气规划与工程建设、燃气经营与服务、燃气使用、燃气燃烧器具管理、燃气设施保护、燃气安全管理以及相关的管理活动", .direct, "本条例", false⟩
theorem rule_01e3bef050d1_2 (e : Evidence) :
    review check_01e3bef050d1_2 e = expected check_01e3bef050d1_2 ↔ applies check_01e3bef050d1_2 e :=
  conclusion_iff check_01e3bef050d1_2 e
example : tests check_01e3bef050d1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《淄博市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bf7ef2354c1
原文节选
第二条（节选）　授予外国人、华侨和其他市外人士淄博市荣誉市民称号，适用本办法。
直接适用与事项核对
-/
def check_e51f296a882d_2 : Rule :=
  ⟨none, "授予外国人、华侨和其他市外人士淄博市荣誉市民称号", .direct, "本办法", false⟩
theorem rule_e51f296a882d_2 (e : Evidence) :
    review check_e51f296a882d_2 e = expected check_e51f296a882d_2 ↔ applies check_e51f296a882d_2 e :=
  conclusion_iff check_e51f296a882d_2 e
example : tests check_e51f296a882d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
