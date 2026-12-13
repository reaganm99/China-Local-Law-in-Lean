import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第二条（节选）　本条例适用于本市市区、矿区和旗、县、郊区人民政府所在地的镇及其他建制镇。
直接适用与事项核对
-/
def check_16cacf10d39e_2 : Rule :=
  ⟨none, "本市市区、矿区和旗、县、郊区人民政府所在地的镇及其他建制镇", .direct, "本条例", false⟩
theorem rule_16cacf10d39e_2 (e : Evidence) :
    review check_16cacf10d39e_2 e = expected check_16cacf10d39e_2 ↔ applies check_16cacf10d39e_2 e :=
  conclusion_iff check_16cacf10d39e_2 e
example : tests check_16cacf10d39e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第四十四条（节选）　在城市规划区外国有土地上从事房地产开发经营活动的，参照本条例执行。
参照执行与事项核对
-/
def check_8b7e46a3ca14_44 : Rule :=
  ⟨none, "在城市规划区外国有土地上从事房地产开发经营活动的", .byReference, "本条例执行", false⟩
theorem rule_8b7e46a3ca14_44 (e : Evidence) :
    review check_8b7e46a3ca14_44 e = expected check_8b7e46a3ca14_44 ↔ applies check_8b7e46a3ca14_44 e :=
  conclusion_iff check_8b7e46a3ca14_44 e
example : tests check_8b7e46a3ca14_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第二条（节选）　本条例适用于本市中心城区规划范围内城市绿化的规划、建设、利用、保护和监督管理。
直接适用与事项核对
-/
def check_fb6ea4ccd338_2 : Rule :=
  ⟨none, "本市中心城区规划范围内城市绿化的规划、建设、利用、保护和监督管理", .direct, "本条例", false⟩
theorem rule_fb6ea4ccd338_2 (e : Evidence) :
    review check_fb6ea4ccd338_2 e = expected check_fb6ea4ccd338_2 ↔ applies check_fb6ea4ccd338_2 e :=
  conclusion_iff check_fb6ea4ccd338_2 e
example : tests check_fb6ea4ccd338_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第四十四条（节选）　石拐区、白云鄂博矿区、土默特右旗、达尔罕茂明安联合旗、固阳县城镇绿化工作参照本条例执行。
参照执行与事项核对
-/
def check_fb6ea4ccd338_44 : Rule :=
  ⟨none, "石拐区、白云鄂博矿区、土默特右旗、达尔罕茂明安联合旗、固阳县城镇绿化工作", .byReference, "本条例执行", false⟩
theorem rule_fb6ea4ccd338_44 (e : Evidence) :
    review check_fb6ea4ccd338_44 e = expected check_fb6ea4ccd338_44 ↔ applies check_fb6ea4ccd338_44 e :=
  conclusion_iff check_fb6ea4ccd338_44 e
example : tests check_fb6ea4ccd338_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
