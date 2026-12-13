import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第二条（节选）　本条例适用于眉山市行政区域内三苏遗址遗迹的保护、规划、建设、管理、利用以及其他活动。
直接适用与事项核对
-/
def check_75ab04cb9e41_2 : Rule :=
  ⟨none, "眉山市行政区域内三苏遗址遗迹的保护、规划、建设、管理、利用以及其他活动", .direct, "本条例", false⟩
theorem rule_75ab04cb9e41_2 (e : Evidence) :
    review check_75ab04cb9e41_2 e = expected check_75ab04cb9e41_2 ↔ applies check_75ab04cb9e41_2 e :=
  conclusion_iff check_75ab04cb9e41_2 e
example : tests check_75ab04cb9e41_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第二条（节选）　眉山市行政区域内的优化营商环境工作适用本条例。
直接适用与事项核对
-/
def check_3d593e3ad18e_2 : Rule :=
  ⟨none, "眉山市行政区域内的优化营商环境工作", .direct, "本条例", false⟩
theorem rule_3d593e3ad18e_2 (e : Evidence) :
    review check_3d593e3ad18e_2 e = expected check_3d593e3ad18e_2 ↔ applies check_3d593e3ad18e_2 e :=
  conclusion_iff check_3d593e3ad18e_2 e
example : tests check_3d593e3ad18e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第二条（节选）　本条例适用于眉山市行政区域内市、区县人民政府所在地建成区，以及市、区县人民政府划定并公布的实行城市化管理的其他区域。
直接适用与事项核对
-/
def check_97d3876da6a5_2 : Rule :=
  ⟨none, "眉山市行政区域内市、区县人民政府所在地建成区，以及市、区县人民政府划定并公布的实行城市化管理的其他区域", .direct, "本条例", false⟩
theorem rule_97d3876da6a5_2 (e : Evidence) :
    review check_97d3876da6a5_2 e = expected check_97d3876da6a5_2 ↔ applies check_97d3876da6a5_2 e :=
  conclusion_iff check_97d3876da6a5_2 e
example : tests check_97d3876da6a5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《眉山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea
原文节选
第二条（节选）　本条例适用于眉山市行政区域内文明行为促进及其相关工作。
直接适用与事项核对
-/
def check_35ace803d647_2 : Rule :=
  ⟨none, "眉山市行政区域内文明行为促进及其相关工作", .direct, "本条例", false⟩
theorem rule_35ace803d647_2 (e : Evidence) :
    review check_35ace803d647_2 e = expected check_35ace803d647_2 ↔ applies check_35ace803d647_2 e :=
  conclusion_iff check_35ace803d647_2 e
example : tests check_35ace803d647_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第二条（节选）　本条例适用于眉山市行政区域内集中式饮用水水源地保护及相关管理活动。
直接适用与事项核对
-/
def check_004236776583_2 : Rule :=
  ⟨none, "眉山市行政区域内集中式饮用水水源地保护及相关管理活动", .direct, "本条例", false⟩
theorem rule_004236776583_2 (e : Evidence) :
    review check_004236776583_2 e = expected check_004236776583_2 ↔ applies check_004236776583_2 e :=
  conclusion_iff check_004236776583_2 e
example : tests check_004236776583_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《眉山市黑龙滩水库保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
原文节选
第二条（节选）　黑龙滩水库生态环境保护相关工作适用本条例。
直接适用与事项核对
-/
def check_1b8df62c3d2f_2 : Rule :=
  ⟨none, "黑龙滩水库生态环境保护相关工作", .direct, "本条例", false⟩
theorem rule_1b8df62c3d2f_2 (e : Evidence) :
    review check_1b8df62c3d2f_2 e = expected check_1b8df62c3d2f_2 ↔ applies check_1b8df62c3d2f_2 e :=
  conclusion_iff check_1b8df62c3d2f_2 e
example : tests check_1b8df62c3d2f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
