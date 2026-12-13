import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第二条（节选）　在本市实施行政管理工作的垂直管理部门及其工作人员，适用本条例。
直接适用与事项核对
-/
def check_ff2f8f34ec24_2 : Rule :=
  ⟨none, "在本市实施行政管理工作的垂直管理部门及其工作人员", .direct, "本条例", false⟩
theorem rule_ff2f8f34ec24_2 (e : Evidence) :
    review check_ff2f8f34ec24_2 e = expected check_ff2f8f34ec24_2 ↔ applies check_ff2f8f34ec24_2 e :=
  conclusion_iff check_ff2f8f34ec24_2 e
example : tests check_ff2f8f34ec24_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第二条（节选）　本条例适用于本市行政区域内促进民营经济发展工作。
直接适用与事项核对
-/
def check_a9054735f30c_2 : Rule :=
  ⟨some "本市行政区域内", "促进民营经济发展工作", .direct, "本条例", false⟩
theorem rule_a9054735f30c_2 (e : Evidence) :
    review check_a9054735f30c_2 e = expected check_a9054735f30c_2 ↔ applies check_a9054735f30c_2 e :=
  conclusion_iff check_a9054735f30c_2 e
example : tests check_a9054735f30c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文节选
第二条（节选）　本条例适用于本市行政区域犬只的免疫、登记、饲养、收容、经营及其相关管理活动。
直接适用与事项核对
-/
def check_0ed234e1bec3_2 : Rule :=
  ⟨none, "本市行政区域犬只的免疫、登记、饲养、收容、经营及其相关管理活动", .direct, "本条例", false⟩
theorem rule_0ed234e1bec3_2 (e : Evidence) :
    review check_0ed234e1bec3_2 e = expected check_0ed234e1bec3_2 ↔ applies check_0ed234e1bec3_2 e :=
  conclusion_iff check_0ed234e1bec3_2 e
example : tests check_0ed234e1bec3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《合肥市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28f39f927a2
原文节选
第二条（节选）　本条例适用于城市规划区内节约用水及其监督管理工作。
直接适用与事项核对
-/
def check_218386b4a27e_2 : Rule :=
  ⟨none, "城市规划区内节约用水及其监督管理工作", .direct, "本条例", false⟩
theorem rule_218386b4a27e_2 (e : Evidence) :
    review check_218386b4a27e_2 e = expected check_218386b4a27e_2 ↔ applies check_218386b4a27e_2 e :=
  conclusion_iff check_218386b4a27e_2 e
example : tests check_218386b4a27e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第二条（节选）　本条例适用于市区建成区和县（市）建制镇建成区。
直接适用与事项核对
-/
def check_de04d8fbddfd_2 : Rule :=
  ⟨none, "市区建成区和县（市）建制镇建成区", .direct, "本条例", false⟩
theorem rule_de04d8fbddfd_2 (e : Evidence) :
    review check_de04d8fbddfd_2 e = expected check_de04d8fbddfd_2 ↔ applies check_de04d8fbddfd_2 e :=
  conclusion_iff check_de04d8fbddfd_2 e
example : tests check_de04d8fbddfd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第二条（节选）　本条例适用于本市城市规划区内市政设施的规划、建设、管理、养护与维修。
直接适用与事项核对
-/
def check_bf2c6b460b4e_2 : Rule :=
  ⟨some "本市城市规划区内", "市政设施的规划、建设、管理、养护与维修", .direct, "本条例", false⟩
theorem rule_bf2c6b460b4e_2 (e : Evidence) :
    review check_bf2c6b460b4e_2 e = expected check_bf2c6b460b4e_2 ↔ applies check_bf2c6b460b4e_2 e :=
  conclusion_iff check_bf2c6b460b4e_2 e
example : tests check_bf2c6b460b4e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
