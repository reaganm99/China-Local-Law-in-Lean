import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《南阳市中心城区工业用地控制线管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930957cc3c2078
原文节选
第二条（节选）　中心城区工业用地控制线的划定、调整及其管理等活动，适用本规定。
直接适用与事项核对
-/
def check_e2f170ec8502_2 : Rule :=
  ⟨none, "中心城区工业用地控制线的划定、调整及其管理等活动", .direct, "本规定", false⟩
theorem rule_e2f170ec8502_2 (e : Evidence) :
    review check_e2f170ec8502_2 e = expected check_e2f170ec8502_2 ↔ applies check_e2f170ec8502_2 e :=
  conclusion_iff check_e2f170ec8502_2 e
example : tests check_e2f170ec8502_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文节选
第二条（节选）　本市中心城区公共停车场的规划、建设、使用和管理以及道路停车泊位、非机动车停放的管理，适用本条例。
直接适用与事项核对
-/
def check_076b07001083_2 : Rule :=
  ⟨none, "本市中心城区公共停车场的规划、建设、使用和管理以及道路停车泊位、非机动车停放的管理", .direct, "本条例", false⟩
theorem rule_076b07001083_2 (e : Evidence) :
    review check_076b07001083_2 e = expected check_076b07001083_2 ↔ applies check_076b07001083_2 e :=
  conclusion_iff check_076b07001083_2 e
example : tests check_076b07001083_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第二条（节选）　本条例适用于本市城市建成区以及其他实行城市化管理区域的市容和环境卫生管理活动。
直接适用与事项核对
-/
def check_3e99cd823179_2 : Rule :=
  ⟨none, "本市城市建成区以及其他实行城市化管理区域的市容和环境卫生管理活动", .direct, "本条例", false⟩
theorem rule_3e99cd823179_2 (e : Evidence) :
    review check_3e99cd823179_2 e = expected check_3e99cd823179_2 ↔ applies check_3e99cd823179_2 e :=
  conclusion_iff check_3e99cd823179_2 e
example : tests check_3e99cd823179_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第二条（节选）　本条例适用于本市城市建成区以及其他实行城市化管理区域的城市管理综合执法及执法监督活动。
直接适用与事项核对
-/
def check_510eb21a9bfa_2 : Rule :=
  ⟨none, "本市城市建成区以及其他实行城市化管理区域的城市管理综合执法及执法监督活动", .direct, "本条例", false⟩
theorem rule_510eb21a9bfa_2 (e : Evidence) :
    review check_510eb21a9bfa_2 e = expected check_510eb21a9bfa_2 ↔ applies check_510eb21a9bfa_2 e :=
  conclusion_iff check_510eb21a9bfa_2 e
example : tests check_510eb21a9bfa_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文节选
第二条（节选）　本条例适用于本市城市规划区、县（市）人民政府所在地规划区的城市绿化规划、建设、保护与管理。
直接适用与事项核对
-/
def check_2aa627e0ad32_2 : Rule :=
  ⟨none, "本市城市规划区、县（市）人民政府所在地规划区的城市绿化规划、建设、保护与管理", .direct, "本条例", false⟩
theorem rule_2aa627e0ad32_2 (e : Evidence) :
    review check_2aa627e0ad32_2 e = expected check_2aa627e0ad32_2 ↔ applies check_2aa627e0ad32_2 e :=
  conclusion_iff check_2aa627e0ad32_2 e
example : tests check_2aa627e0ad32_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文节选
第三十九条（节选）　本市行政区域的其他建制镇规划区、官庄工区、鸭河工区、各类城镇新区、开发区、产业集聚区等区域的绿化管理，参照本条例执行。
参照执行与事项核对
-/
def check_2aa627e0ad32_39 : Rule :=
  ⟨none, "本市行政区域的其他建制镇规划区、官庄工区、鸭河工区、各类城镇新区、开发区、产业集聚区等区域的绿化管理", .byReference, "本条例执行", false⟩
theorem rule_2aa627e0ad32_39 (e : Evidence) :
    review check_2aa627e0ad32_39 e = expected check_2aa627e0ad32_39 ↔ applies check_2aa627e0ad32_39 e :=
  conclusion_iff check_2aa627e0ad32_39 e
example : tests check_2aa627e0ad32_39 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文节选
第二条（节选）　非公共场所安装且仅供单一家庭使用的电梯，不适用本条例。
排除适用与事项核对
-/
def check_21708708c562_2 : Rule :=
  ⟨none, "非公共场所安装且仅供单一家庭使用的电梯", .exclude, "本条例", false⟩
theorem rule_21708708c562_2 (e : Evidence) :
    review check_21708708c562_2 e = expected check_21708708c562_2 ↔ applies check_21708708c562_2 e :=
  conclusion_iff check_21708708c562_2 e
example : tests check_21708708c562_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文节选
第二条（节选）　南阳市行政区域内白河水系干流、主要支流、水库、湖泊等地表水体和地下水体的水污染控制和治理、水资源保护和利用、饮用水水源地水体保护、水生态保护和修复等活动，适用本条例。
直接适用与事项核对
-/
def check_041fa2996583_2 : Rule :=
  ⟨none, "南阳市行政区域内白河水系干流、主要支流、水库、湖泊等地表水体和地下水体的水污染控制和治理、水资源保护和利用、饮用水水源地水体保护、水生态保护和修复等活动", .direct, "本条例", false⟩
theorem rule_041fa2996583_2 (e : Evidence) :
    review check_041fa2996583_2 e = expected check_041fa2996583_2 ↔ applies check_041fa2996583_2 e :=
  conclusion_iff check_041fa2996583_2 e
example : tests check_041fa2996583_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
