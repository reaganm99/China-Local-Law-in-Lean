import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第八十六条（节选）　非住宅物业的管理参照本条例相关规定执行。
参照执行与事项核对
-/
def check_9df7081475d8_86 : Rule :=
  ⟨none, "非住宅物业的管理", .byReference, "本条例相关规定执行", true⟩
theorem rule_9df7081475d8_86 (e : Evidence) :
    review check_9df7081475d8_86 e = expected check_9df7081475d8_86 ↔ applies check_9df7081475d8_86 e :=
  conclusion_iff check_9df7081475d8_86 e
example : tests check_9df7081475d8_86 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文节选
第三十八条（节选）　在中心城区设立的临时农贸市场、中心城区以外区域的农贸市场，参照本条例执行。
参照执行与事项核对
-/
def check_713f456be461_38 : Rule :=
  ⟨none, "在中心城区设立的临时农贸市场、中心城区以外区域的农贸市场", .byReference, "本条例执行", false⟩
theorem rule_713f456be461_38 (e : Evidence) :
    review check_713f456be461_38 e = expected check_713f456be461_38 ↔ applies check_713f456be461_38 e :=
  conclusion_iff check_713f456be461_38 e
example : tests check_713f456be461_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第二条（节选）　市、县中心城区城市管线的规划与建设、安全与维护、信息与档案等管理活动，适用本条例。
直接适用与事项核对
-/
def check_2321b96cf4fd_2 : Rule :=
  ⟨none, "市、县中心城区城市管线的规划与建设、安全与维护、信息与档案等管理活动", .direct, "本条例", false⟩
theorem rule_2321b96cf4fd_2 (e : Evidence) :
    review check_2321b96cf4fd_2 e = expected check_2321b96cf4fd_2 ↔ applies check_2321b96cf4fd_2 e :=
  conclusion_iff check_2321b96cf4fd_2 e
example : tests check_2321b96cf4fd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第五十四条（节选）　本市、县中心城区以外区域的管线工程建设可以参照本条例实施。
可选参照与事项核对
-/
def check_2321b96cf4fd_54 : Rule :=
  ⟨none, "本市、县中心城区以外区域的管线工程建设", .optional, "本条例实施", false⟩
theorem rule_2321b96cf4fd_54 (e : Evidence) :
    review check_2321b96cf4fd_54 e = expected check_2321b96cf4fd_54 ↔ applies check_2321b96cf4fd_54 e :=
  conclusion_iff check_2321b96cf4fd_54 e
example : tests check_2321b96cf4fd_54 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第二条（节选）　本市城市规划区内绿地的保护，适用本条例。
直接适用与事项核对
-/
def check_bd5ad874cf01_2 : Rule :=
  ⟨some "本市城市规划区内", "绿地的保护", .direct, "本条例", false⟩
theorem rule_bd5ad874cf01_2 (e : Evidence) :
    review check_bd5ad874cf01_2 e = expected check_bd5ad874cf01_2 ↔ applies check_bd5ad874cf01_2 e :=
  conclusion_iff check_bd5ad874cf01_2 e
example : tests check_bd5ad874cf01_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文节选
第二条（节选）　洋河双沟酒产区地下水保护区划定、保护区内地下水的保护规划、水资源使用、水污染防治以及相关监测监管等活动，适用本条例。
直接适用与事项核对
-/
def check_ec398fad8ef5_2 : Rule :=
  ⟨none, "洋河双沟酒产区地下水保护区划定、保护区内地下水的保护规划、水资源使用、水污染防治以及相关监测监管等活动", .direct, "本条例", false⟩
theorem rule_ec398fad8ef5_2 (e : Evidence) :
    review check_ec398fad8ef5_2 e = expected check_ec398fad8ef5_2 ↔ applies check_ec398fad8ef5_2 e :=
  conclusion_iff check_ec398fad8ef5_2 e
example : tests check_ec398fad8ef5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宿迁市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
原文节选
第二条（节选）　市、县中心城区海绵城市的规划建设、运行维护与管理等活动适用本条例。
直接适用与事项核对
-/
def check_2e2b94654fd9_2 : Rule :=
  ⟨none, "市、县中心城区海绵城市的规划建设、运行维护与管理等活动", .direct, "本条例", false⟩
theorem rule_2e2b94654fd9_2 (e : Evidence) :
    review check_2e2b94654fd9_2 e = expected check_2e2b94654fd9_2 ↔ applies check_2e2b94654fd9_2 e :=
  conclusion_iff check_2e2b94654fd9_2 e
example : tests check_2e2b94654fd9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宿迁市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
原文节选
第三十六条（节选）　市、县中心城区范围外，城镇开发边界内的建设项目，参照本条例执行。
参照执行与事项核对
-/
def check_2e2b94654fd9_36 : Rule :=
  ⟨none, "市、县中心城区范围外，城镇开发边界内的建设项目", .byReference, "本条例执行", false⟩
theorem rule_2e2b94654fd9_36 (e : Evidence) :
    review check_2e2b94654fd9_36 e = expected check_2e2b94654fd9_36 ↔ applies check_2e2b94654fd9_36 e :=
  conclusion_iff check_2e2b94654fd9_36 e
example : tests check_2e2b94654fd9_36 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《宿迁市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287
原文节选
第二十四条（节选）　市、县中心城区以外区域的窨井盖安全管理参照本条例执行。
参照执行与事项核对
-/
def check_80136d626bf8_24 : Rule :=
  ⟨none, "市、县中心城区以外区域的窨井盖安全管理", .byReference, "本条例执行", false⟩
theorem rule_80136d626bf8_24 (e : Evidence) :
    review check_80136d626bf8_24 e = expected check_80136d626bf8_24 ↔ applies check_80136d626bf8_24 e :=
  conclusion_iff check_80136d626bf8_24 e
example : tests check_80136d626bf8_24 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
