import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第五十九条（节选）　本省行政区域内西洋参的种植、加工、经营、检验、鉴定及其监督管理等活动参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_2e4d9cf7473b_59 : Rule :=
  ⟨some "本省行政区域内", "西洋参的种植、加工、经营、检验、鉴定及其监督管理等活动", .byReference, "本条例执行", false⟩
theorem rule_2e4d9cf7473b_59 (e : Evidence) :
    review check_2e4d9cf7473b_59 e = expected check_2e4d9cf7473b_59 ↔ applies check_2e4d9cf7473b_59 e :=
  conclusion_iff check_2e4d9cf7473b_59 e
example : tests check_2e4d9cf7473b_59 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第二条（节选）　省人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，省人民代表大会常务委员会批准地方性法规，以及其他相关立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_cd18224d19e5_2 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，省人民代表大会常务委员会批准地方性法规，以及其他相关立法活动", .direct, "本条例", false⟩
theorem rule_cd18224d19e5_2 (e : Evidence) :
    review check_cd18224d19e5_2 e = expected check_cd18224d19e5_2 ↔ applies check_cd18224d19e5_2 e :=
  conclusion_iff check_cd18224d19e5_2 e
example : tests check_cd18224d19e5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第五十四条（节选）　抢险救灾建筑、临时性建筑、农民自建两层以下住宅的勘察设计，不适用本条例。
独立分句的排除适用与事项核对
-/
def check_35b941641280_54 : Rule :=
  ⟨none, "抢险救灾建筑、临时性建筑、农民自建两层以下住宅的勘察设计", .exclude, "本条例", false⟩
theorem rule_35b941641280_54 (e : Evidence) :
    review check_35b941641280_54 e = expected check_35b941641280_54 ↔ applies check_35b941641280_54 e :=
  conclusion_iff check_35b941641280_54 e
example : tests check_35b941641280_54 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第二条（节选）　本省行政区域内森林火灾的预防和扑救，适用本条例。
独立分句的直接适用与事项核对
-/
def check_016e878c4211_2 : Rule :=
  ⟨some "本省行政区域内", "森林火灾的预防和扑救", .direct, "本条例", false⟩
theorem rule_016e878c4211_2 (e : Evidence) :
    review check_016e878c4211_2 e = expected check_016e878c4211_2 ↔ applies check_016e878c4211_2 e :=
  conclusion_iff check_016e878c4211_2 e
example : tests check_016e878c4211_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第二条（节选）　本省行政区域内水路运输，港口建设与经营，航道建设、养护与保护和水上交通安全的管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_b768892dad70_2 : Rule :=
  ⟨some "本省行政区域内", "水路运输，港口建设与经营，航道建设、养护与保护和水上交通安全的管理", .direct, "本条例", false⟩
theorem rule_b768892dad70_2 (e : Evidence) :
    review check_b768892dad70_2 e = expected check_b768892dad70_2 ↔ applies check_b768892dad70_2 e :=
  conclusion_iff check_b768892dad70_2 e
example : tests check_b768892dad70_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《吉林省流动人口计划生育工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2b0c911fa
原文节选
第二条（节选）　本规定适用于现居住地不是户籍所在地，异地从事务工、经商等活动或者以生育为目的异地居住，可能生育子女的育龄人员（以下称育龄流动人口）。
独立分句的直接适用与事项核对
-/
def check_8531d98ee642_2 : Rule :=
  ⟨none, "现居住地不是户籍所在地，异地从事务工、经商等活动或者以生育为目的异地居住，可能生育子女的育龄人员（以下称育龄流动人口）", .direct, "本规定", false⟩
theorem rule_8531d98ee642_2 (e : Evidence) :
    review check_8531d98ee642_2 e = expected check_8531d98ee642_2 ↔ applies check_8531d98ee642_2 e :=
  conclusion_iff check_8531d98ee642_2 e
example : tests check_8531d98ee642_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第二条（节选）　本条例适用于集中式供水、二次供水和涉及饮用水卫生安全的产品（以下简称涉水产品）的卫生监督管理。
独立分句的直接适用与事项核对
-/
def check_b95ea75c776f_2 : Rule :=
  ⟨none, "集中式供水、二次供水和涉及饮用水卫生安全的产品（以下简称涉水产品）的卫生监督管理", .direct, "本条例", false⟩
theorem rule_b95ea75c776f_2 (e : Evidence) :
    review check_b95ea75c776f_2 e = expected check_b95ea75c776f_2 ↔ applies check_b95ea75c776f_2 e :=
  conclusion_iff check_b95ea75c776f_2 e
example : tests check_b95ea75c776f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《吉林省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a20791f51e6
原文节选
第二条（节选）　本省行政区域内陆生野生动物保护、管理及相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_47e0ed5558c2_2 : Rule :=
  ⟨some "本省行政区域内", "陆生野生动物保护、管理及相关活动", .direct, "本条例", false⟩
theorem rule_47e0ed5558c2_2 (e : Evidence) :
    review check_47e0ed5558c2_2 e = expected check_47e0ed5558c2_2 ↔ applies check_47e0ed5558c2_2 e :=
  conclusion_iff check_47e0ed5558c2_2 e
example : tests check_47e0ed5558c2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第二条（节选）　本条例适用于本省县级以上人民代表大会及其常务委员会、乡（镇）人民代表大会对预算的审查监督。
独立分句的直接适用与事项核对
-/
def check_18f635aab24a_2 : Rule :=
  ⟨none, "本省县级以上人民代表大会及其常务委员会、乡（镇）人民代表大会对预算的审查监督", .direct, "本条例", false⟩
theorem rule_18f635aab24a_2 (e : Evidence) :
    review check_18f635aab24a_2 e = expected check_18f635aab24a_2 ↔ applies check_18f635aab24a_2 e :=
  conclusion_iff check_18f635aab24a_2 e
example : tests check_18f635aab24a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《长春经济技术开发区劳动管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f26a4b323c
原文节选
第二条（节选）　在长春经济技术开发区（以下简称开发区）内的一切企业和与之形成劳动关系的劳动者，均适用本规定。
独立分句的直接适用与事项核对
-/
def check_c55ebd8bb030_2 : Rule :=
  ⟨none, "在长春经济技术开发区（以下简称开发区）内的一切企业和与之形成劳动关系的劳动者", .direct, "本规定", false⟩
theorem rule_c55ebd8bb030_2 (e : Evidence) :
    review check_c55ebd8bb030_2 e = expected check_c55ebd8bb030_2 ↔ applies check_c55ebd8bb030_2 e :=
  conclusion_iff check_c55ebd8bb030_2 e
example : tests check_c55ebd8bb030_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
