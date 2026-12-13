import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第二条（节选）　本条例适用于经国务院批准设立的中国（陕西）自由贸易试验区及其扩展区域（以下简称自贸试验区）。
本地文件明列的适用事项或地域
-/
def check_614625c854e5_2 : Rule :=
  ⟨none, "经国务院批准设立的中国（陕西）自由贸易试验区及其扩展区域（以下简称自贸试验区）", .direct, "本条例", false⟩
theorem rule_614625c854e5_2 (e : Evidence) :
    review check_614625c854e5_2 e = expected check_614625c854e5_2 ↔ applies check_614625c854e5_2 e :=
  conclusion_iff check_614625c854e5_2 e
example : tests check_614625c854e5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第七十三条（节选）　省人民政府确定的自贸试验区协同创新区，参照适用本条例。
本地文件明列的参照事项
-/
def check_614625c854e5_73 : Rule :=
  ⟨none, "省人民政府确定的自贸试验区协同创新区", .byReference, "本条例", false⟩
theorem rule_614625c854e5_73 (e : Evidence) :
    review check_614625c854e5_73 e = expected check_614625c854e5_73 ↔ applies check_614625c854e5_73 e :=
  conclusion_iff check_614625c854e5_73 e
example : tests check_614625c854e5_73 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文节选
第二十五条（节选）　本办法适用镇、乡、民族乡的人民政府管辖区域内设立的居民委员会。
本地文件明列的适用事项或地域
-/
def check_2d59d7ef1b29_25 : Rule :=
  ⟨none, "镇、乡、民族乡的人民政府管辖区域内设立的居民委员会", .direct, "本办法", false⟩
theorem rule_2d59d7ef1b29_25 (e : Evidence) :
    review check_2d59d7ef1b29_25 e = expected check_2d59d7ef1b29_25 ↔ applies check_2d59d7ef1b29_25 e :=
  conclusion_iff check_2d59d7ef1b29_25 e
example : tests check_2d59d7ef1b29_25 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第二条（节选）　本条例适用本省行政区域内就业促进及相关管理服务活动。
本地文件明列的适用事项或地域
-/
def check_561be661a124_2 : Rule :=
  ⟨some "本省行政区域内", "就业促进及相关管理服务活动", .direct, "本条例", false⟩
theorem rule_561be661a124_2 (e : Evidence) :
    review check_561be661a124_2 e = expected check_561be661a124_2 ↔ applies check_561be661a124_2 e :=
  conclusion_iff check_561be661a124_2 e
example : tests check_561be661a124_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文节选
第二条（节选）　本条例适用本省行政区域内野生植物的保护、利用和管理。
本地文件明列的适用事项或地域
-/
def check_dfa9e110d150_2 : Rule :=
  ⟨some "本省行政区域内", "野生植物的保护、利用和管理", .direct, "本条例", false⟩
theorem rule_dfa9e110d150_2 (e : Evidence) :
    review check_dfa9e110d150_2 e = expected check_dfa9e110d150_2 ↔ applies check_dfa9e110d150_2 e :=
  conclusion_iff check_dfa9e110d150_2 e
example : tests check_dfa9e110d150_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
