import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第五十九条（节选）　省人民政府确定的自贸试验区协同改革先行区，参照适用本条例。
本地文件明列的参照事项
-/
def check_ad3144615eaa_59 : Rule :=
  ⟨none, "省人民政府确定的自贸试验区协同改革先行区", .byReference, "本条例", false⟩
theorem rule_ad3144615eaa_59 (e : Evidence) :
    review check_ad3144615eaa_59 e = expected check_ad3144615eaa_59 ↔ applies check_ad3144615eaa_59 e :=
  conclusion_iff check_ad3144615eaa_59 e
example : tests check_ad3144615eaa_59 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第六十三条（节选）　本条例关于科学技术研究开发机构、高等学校的规定适用于政府设立的医疗卫生机构。
本地文件明列的适用事项或地域
-/
def check_f741a7a60715_63 : Rule :=
  ⟨none, "政府设立的医疗卫生机构", .direct, "本条例关于科学技术研究开发机构、高等学校的规定", false⟩
theorem rule_f741a7a60715_63 (e : Evidence) :
    review check_f741a7a60715_63 e = expected check_f741a7a60715_63 ↔ applies check_f741a7a60715_63 e :=
  conclusion_iff check_f741a7a60715_63 e
example : tests check_f741a7a60715_63 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第三十九条（节选）　本条例第二十条第一款、第二十一条、第二十五条、第二十九条第三项、第四项、第三十二条第四款适用于快递企业及其从业人员。
本地文件明列的适用事项或地域
-/
def check_128215ca4c03_39 : Rule :=
  ⟨none, "快递企业及其从业人员", .direct, "本条例第二十条第一款、第二十一条、第二十五条、第二十九条第三项、第四项、第三十二条第四款", false⟩
theorem rule_128215ca4c03_39 (e : Evidence) :
    review check_128215ca4c03_39 e = expected check_128215ca4c03_39 ↔ applies check_128215ca4c03_39 e :=
  conclusion_iff check_128215ca4c03_39 e
example : tests check_128215ca4c03_39 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
