import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《凤阳明中都城和明皇陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101
原文节选
第二条（节选）　本条例适用于明中都城和明皇陵遗址规划保护、考古发掘、旅游开发等活动。
直接适用与事项核对
-/
def check_71b5291fa827_2 : Rule :=
  ⟨none, "明中都城和明皇陵遗址规划保护、考古发掘、旅游开发等活动", .direct, "本条例", false⟩
theorem rule_71b5291fa827_2 (e : Evidence) :
    review check_71b5291fa827_2 e = expected check_71b5291fa827_2 ↔ applies check_71b5291fa827_2 e :=
  conclusion_iff check_71b5291fa827_2 e
example : tests check_71b5291fa827_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第四十条（节选）　国家、省未有规定的，参照本条例有关规定执行。
参照执行与事项核对
-/
def check_a25b383dc692_40 : Rule :=
  ⟨none, "国家、省未有规定的", .byReference, "本条例有关规定执行", true⟩
theorem rule_a25b383dc692_40 (e : Evidence) :
    review check_a25b383dc692_40 e = expected check_a25b383dc692_40 ↔ applies check_a25b383dc692_40 e :=
  conclusion_iff check_a25b383dc692_40 e
example : tests check_a25b383dc692_40 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文节选
第二条（节选）　本条例适用于本市市区饮用水水源的保护及监督管理活动。
直接适用与事项核对
-/
def check_ce9b5e1b2b82_2 : Rule :=
  ⟨none, "本市市区饮用水水源的保护及监督管理活动", .direct, "本条例", false⟩
theorem rule_ce9b5e1b2b82_2 (e : Evidence) :
    review check_ce9b5e1b2b82_2 e = expected check_ce9b5e1b2b82_2 ↔ applies check_ce9b5e1b2b82_2 e :=
  conclusion_iff check_ce9b5e1b2b82_2 e
example : tests check_ce9b5e1b2b82_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《滁州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4
原文节选
第二十四条（节选）　农贸市场、农产品批发市场产生的其他厨余垃圾，参照本条例执行。
参照执行与事项核对
-/
def check_c34574dd3030_24 : Rule :=
  ⟨none, "农贸市场、农产品批发市场产生的其他厨余垃圾", .byReference, "本条例执行", false⟩
theorem rule_c34574dd3030_24 (e : Evidence) :
    review check_c34574dd3030_24 e = expected check_c34574dd3030_24 ↔ applies check_c34574dd3030_24 e :=
  conclusion_iff check_c34574dd3030_24 e
example : tests check_c34574dd3030_24 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
