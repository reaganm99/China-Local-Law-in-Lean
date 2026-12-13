import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《杭州市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769384298e1705
原文节选
第二条（节选）　本市公安机关警务辅助人员的职责、招聘、管理、监督和保障适用本规定。
独立分句的直接适用与事项核对
-/
def check_b9024af08017_2 : Rule :=
  ⟨none, "本市公安机关警务辅助人员的职责、招聘、管理、监督和保障", .direct, "本规定", false⟩
theorem rule_b9024af08017_2 (e : Evidence) :
    review check_b9024af08017_2 e = expected check_b9024af08017_2 ↔ applies check_b9024af08017_2 e :=
  conclusion_iff check_b9024af08017_2 e
example : tests check_b9024af08017_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第二条（节选）　本市行政区域内生态文明之都建设相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_f0b4232fc984_2 : Rule :=
  ⟨some "本市行政区域内", "生态文明之都建设相关活动", .direct, "本条例", false⟩
theorem rule_f0b4232fc984_2 (e : Evidence) :
    review check_f0b4232fc984_2 e = expected check_f0b4232fc984_2 ↔ applies check_f0b4232fc984_2 e :=
  conclusion_iff check_f0b4232fc984_2 e
example : tests check_f0b4232fc984_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《杭州市禁止销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd566c3e5d
原文节选
第二条（节选）　本市行政区域内的烟花爆竹管理适用本规定。
独立分句的直接适用与事项核对
-/
def check_77609b694217_2 : Rule :=
  ⟨some "本市行政区域内", "的烟花爆竹管理", .direct, "本规定", false⟩
theorem rule_77609b694217_2 (e : Evidence) :
    review check_77609b694217_2 e = expected check_77609b694217_2 ↔ applies check_77609b694217_2 e :=
  conclusion_iff check_77609b694217_2 e
example : tests check_77609b694217_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《杭州西湖文化景观保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703
原文节选
第二条（节选）　本条例适用于列入《世界遗产名录》的杭州西湖文化景观（以下简称西湖文化景观）的保护和管理。
独立分句的直接适用与事项核对
-/
def check_e0a9b96423fb_2 : Rule :=
  ⟨none, "列入《世界遗产名录》的杭州西湖文化景观（以下简称西湖文化景观）的保护和管理", .direct, "本条例", false⟩
theorem rule_e0a9b96423fb_2 (e : Evidence) :
    review check_e0a9b96423fb_2 e = expected check_e0a9b96423fb_2 ↔ applies check_e0a9b96423fb_2 e :=
  conclusion_iff check_e0a9b96423fb_2 e
example : tests check_e0a9b96423fb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第二条（节选）　杭州西溪国家湿地公园（以下简称湿地公园）及其外围保护地带、周边景观控制区的保护、建设、利用和管理等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_4a4ad3f009f2_2 : Rule :=
  ⟨none, "杭州西溪国家湿地公园（以下简称湿地公园）及其外围保护地带、周边景观控制区的保护、建设、利用和管理等活动", .direct, "本条例", false⟩
theorem rule_4a4ad3f009f2_2 (e : Evidence) :
    review check_4a4ad3f009f2_2 e = expected check_4a4ad3f009f2_2 ↔ applies check_4a4ad3f009f2_2 e :=
  conclusion_iff check_4a4ad3f009f2_2 e
example : tests check_4a4ad3f009f2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
