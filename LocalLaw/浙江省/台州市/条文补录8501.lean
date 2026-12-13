import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《台州市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
原文节选
第三十四条（节选）　个体工商户、农民专业合作社、村经济合作社等其他市场主体的信用促进及相关工作参照本条例执行。
参照执行与事项核对
-/
def check_e1917e0f8ae2_34 : Rule :=
  ⟨none, "个体工商户、农民专业合作社、村经济合作社等其他市场主体的信用促进及相关工作", .byReference, "本条例执行", false⟩
theorem rule_e1917e0f8ae2_34 (e : Evidence) :
    review check_e1917e0f8ae2_34 e = expected check_e1917e0f8ae2_34 ↔ applies check_e1917e0f8ae2_34 e :=
  conclusion_iff check_e1917e0f8ae2_34 e
example : tests check_e1917e0f8ae2_34 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第三十八条（节选）　本市行政区域内历史文化村落的保护和利用，参照本条例执行。
参照执行与事项核对
-/
def check_eb7ff3bd2059_38 : Rule :=
  ⟨some "本市行政区域内", "历史文化村落的保护和利用", .byReference, "本条例执行", false⟩
theorem rule_eb7ff3bd2059_38 (e : Evidence) :
    review check_eb7ff3bd2059_38 e = expected check_eb7ff3bd2059_38 ↔ applies check_eb7ff3bd2059_38 e :=
  conclusion_iff check_eb7ff3bd2059_38 e
example : tests check_eb7ff3bd2059_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《台州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e2eb723bef
原文节选
第二十四条（节选）　职业院校与国家机关、事业单位、社会团体等开展职业教育合作，参照本条例有关规定执行。
参照执行与事项核对
-/
def check_1893699d781c_24 : Rule :=
  ⟨none, "职业院校与国家机关、事业单位、社会团体等开展职业教育合作", .byReference, "本条例有关规定执行", true⟩
theorem rule_1893699d781c_24 (e : Evidence) :
    review check_1893699d781c_24 e = expected check_1893699d781c_24 ↔ applies check_1893699d781c_24 e :=
  conclusion_iff check_1893699d781c_24 e
example : tests check_1893699d781c_24 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

end LocalLaw.Supplement
