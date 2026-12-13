import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第七十四条（节选）　本市农村地区的生活等非农业供水及其相关管理活动参照本条例执行。
参照执行与事项核对
-/
def check_1483ca679844_74 : Rule :=
  ⟨none, "本市农村地区的生活等非农业供水及其相关管理活动", .byReference, "本条例执行", false⟩
theorem rule_1483ca679844_74 (e : Evidence) :
    review check_1483ca679844_74 e = expected check_1483ca679844_74 ↔ applies check_1483ca679844_74 e :=
  conclusion_iff check_1483ca679844_74 e
example : tests check_1483ca679844_74 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第五十条（节选）　高新区、保税区、风景名胜区和中心镇以外其他建制镇人民政府所在地的市政设施的管理，参照本条例执行。
参照执行与事项核对
-/
def check_cd6c3d1270a5_50 : Rule :=
  ⟨none, "高新区、保税区、风景名胜区和中心镇以外其他建制镇人民政府所在地的市政设施的管理", .byReference, "本条例执行", false⟩
theorem rule_cd6c3d1270a5_50 (e : Evidence) :
    review check_cd6c3d1270a5_50 e = expected check_cd6c3d1270a5_50 ↔ applies check_cd6c3d1270a5_50 e :=
  conclusion_iff check_cd6c3d1270a5_50 e
example : tests check_cd6c3d1270a5_50 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
原文节选
第二条（节选）　本条例适用于本市行政区域范围内实施河长制工作。
直接适用与事项核对
-/
def check_41ed45dc8920_2 : Rule :=
  ⟨some "本市行政区域范围内", "实施河长制工作", .direct, "本条例", false⟩
theorem rule_41ed45dc8920_2 (e : Evidence) :
    review check_41ed45dc8920_2 e = expected check_41ed45dc8920_2 ↔ applies check_41ed45dc8920_2 e :=
  conclusion_iff check_41ed45dc8920_2 e
example : tests check_41ed45dc8920_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第四十条（节选）　青年志愿服务组织、青年志愿者以外的其他志愿服务组织和志愿者及其服务活动，参照本条例执行。
参照执行与事项核对
-/
def check_5c67d4ab7ea2_40 : Rule :=
  ⟨none, "青年志愿服务组织、青年志愿者以外的其他志愿服务组织和志愿者及其服务活动", .byReference, "本条例执行", false⟩
theorem rule_5c67d4ab7ea2_40 (e : Evidence) :
    review check_5c67d4ab7ea2_40 e = expected check_5c67d4ab7ea2_40 ↔ applies check_5c67d4ab7ea2_40 e :=
  conclusion_iff check_5c67d4ab7ea2_40 e
example : tests check_5c67d4ab7ea2_40 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
