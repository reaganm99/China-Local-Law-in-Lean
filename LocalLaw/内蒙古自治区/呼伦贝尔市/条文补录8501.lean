import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第二条（节选）　本条例适用于本市行政区域内建成区、开发区以外的苏木乡镇、嘎查村。
直接适用与事项核对
-/
def check_23f7c63f326b_2 : Rule :=
  ⟨some "本市行政区域内", "建成区、开发区以外的苏木乡镇、嘎查村", .direct, "本条例", false⟩
theorem rule_23f7c63f326b_2 (e : Evidence) :
    review check_23f7c63f326b_2 e = expected check_23f7c63f326b_2 ↔ applies check_23f7c63f326b_2 e :=
  conclusion_iff check_23f7c63f326b_2 e
example : tests check_23f7c63f326b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文节选
第三十六条（节选）　旗（市、区）人民政府所在地城镇开发边界以外以及其他建制镇的绿化建设管理，可以参照本条例执行。
可选参照与事项核对
-/
def check_716b915a4f5e_36 : Rule :=
  ⟨none, "旗（市、区）人民政府所在地城镇开发边界以外以及其他建制镇的绿化建设管理", .optional, "本条例执行", false⟩
theorem rule_716b915a4f5e_36 (e : Evidence) :
    review check_716b915a4f5e_36 e = expected check_716b915a4f5e_36 ↔ applies check_716b915a4f5e_36 e :=
  conclusion_iff check_716b915a4f5e_36 e
example : tests check_716b915a4f5e_36 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《呼伦贝尔市海拉尔国家森林公园樟子松保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45c8f2b55773
原文节选
第二条（节选）　海拉尔国家森林公园范围内樟子松及其生存环境的保护、管理和利用，适用本条例。
直接适用与事项核对
-/
def check_4df1c9f4b6f0_2 : Rule :=
  ⟨none, "海拉尔国家森林公园范围内樟子松及其生存环境的保护、管理和利用", .direct, "本条例", false⟩
theorem rule_4df1c9f4b6f0_2 (e : Evidence) :
    review check_4df1c9f4b6f0_2 e = expected check_4df1c9f4b6f0_2 ↔ applies check_4df1c9f4b6f0_2 e :=
  conclusion_iff check_4df1c9f4b6f0_2 e
example : tests check_4df1c9f4b6f0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第二条（节选）　非公共场所安装且仅供单一家庭使用的电梯不适用本条例。
排除适用与事项核对
-/
def check_cfd7fc1dd184_2 : Rule :=
  ⟨none, "非公共场所安装且仅供单一家庭使用的电梯", .exclude, "本条例", false⟩
theorem rule_cfd7fc1dd184_2 (e : Evidence) :
    review check_cfd7fc1dd184_2 e = expected check_cfd7fc1dd184_2 ↔ applies check_cfd7fc1dd184_2 e :=
  conclusion_iff check_cfd7fc1dd184_2 e
example : tests check_cfd7fc1dd184_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

end LocalLaw.Supplement
