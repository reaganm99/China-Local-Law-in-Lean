import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文节选
第三条（节选）　本条例适用于本市行政区域内再生资源的回收经营及其监督管理。
独立分句的直接适用与事项核对
-/
def check_365204189779_3 : Rule :=
  ⟨some "本市行政区域内", "再生资源的回收经营及其监督管理", .direct, "本条例", false⟩
theorem rule_365204189779_3 (e : Evidence) :
    review check_365204189779_3 e = expected check_365204189779_3 ↔ applies check_365204189779_3 e :=
  conclusion_iff check_365204189779_3 e
example : tests check_365204189779_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第二条（节选）　本市城乡规划的制定、修改、实施、监督检查以及相关城乡建设活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_052e8e0f0cf3_2 : Rule :=
  ⟨none, "本市城乡规划的制定、修改、实施、监督检查以及相关城乡建设活动", .direct, "本条例", false⟩
theorem rule_052e8e0f0cf3_2 (e : Evidence) :
    review check_052e8e0f0cf3_2 e = expected check_052e8e0f0cf3_2 ↔ applies check_052e8e0f0cf3_2 e :=
  conclusion_iff check_052e8e0f0cf3_2 e
example : tests check_052e8e0f0cf3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第二条（节选）　本条例适用于本市行政区域内合法建造并投入使用房屋的安全管理。
独立分句的直接适用与事项核对
-/
def check_de65460be91e_2 : Rule :=
  ⟨some "本市行政区域内", "合法建造并投入使用房屋的安全管理", .direct, "本条例", false⟩
theorem rule_de65460be91e_2 (e : Evidence) :
    review check_de65460be91e_2 e = expected check_de65460be91e_2 ↔ applies check_de65460be91e_2 e :=
  conclusion_iff check_de65460be91e_2 e
example : tests check_de65460be91e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《武汉市水上治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5
原文节选
第二条（节选）　本市行政区域内的江河、湖泊、港汊、水库等水域及其沿岸滩地、堤防、闸口、渡口、泵站、码头（以下统称水上）的治安管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_8cc97f50a3f3_2 : Rule :=
  ⟨some "本市行政区域内", "的江河、湖泊、港汊、水库等水域及其沿岸滩地、堤防、闸口、渡口、泵站、码头（以下统称水上）的治安管理", .direct, "本条例", false⟩
theorem rule_8cc97f50a3f3_2 (e : Evidence) :
    review check_8cc97f50a3f3_2 e = expected check_8cc97f50a3f3_2 ↔ applies check_8cc97f50a3f3_2 e :=
  conclusion_iff check_8cc97f50a3f3_2 e
example : tests check_8cc97f50a3f3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第二条（节选）　本市行政区域内的精神卫生事业促进和精神障碍的预防控制、诊断治疗、康复服务以及相关行政管理活动适用本条例。
独立分句的直接适用与事项核对
-/
def check_61745e5b11f8_2 : Rule :=
  ⟨some "本市行政区域内", "的精神卫生事业促进和精神障碍的预防控制、诊断治疗、康复服务以及相关行政管理活动", .direct, "本条例", false⟩
theorem rule_61745e5b11f8_2 (e : Evidence) :
    review check_61745e5b11f8_2 e = expected check_61745e5b11f8_2 ↔ applies check_61745e5b11f8_2 e :=
  conclusion_iff check_61745e5b11f8_2 e
example : tests check_61745e5b11f8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
