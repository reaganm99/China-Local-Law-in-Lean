import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第六十一条（节选）　本市行政区域内非住宅物业管理参照本条例执行。
参照执行与事项核对
-/
def check_a7d2d527fada_61 : Rule :=
  ⟨some "本市行政区域内", "非住宅物业管理", .byReference, "本条例执行", false⟩
theorem rule_a7d2d527fada_61 (e : Evidence) :
    review check_a7d2d527fada_61 e = expected check_a7d2d527fada_61 ↔ applies check_a7d2d527fada_61 e :=
  conclusion_iff check_a7d2d527fada_61 e
example : tests check_a7d2d527fada_61 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《宜春市四方井水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019556d0c3c7394f
原文节选
第二条（节选）　本条例适用于四方井水库饮用水水源保护及相关管理活动。
直接适用与事项核对
-/
def check_8c1344660cc4_2 : Rule :=
  ⟨none, "四方井水库饮用水水源保护及相关管理活动", .direct, "本条例", false⟩
theorem rule_8c1344660cc4_2 (e : Evidence) :
    review check_8c1344660cc4_2 e = expected check_8c1344660cc4_2 ↔ applies check_8c1344660cc4_2 e :=
  conclusion_iff check_8c1344660cc4_2 e
example : tests check_8c1344660cc4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宜春市居民住宅区消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3a36fe054f11
原文节选
第一条（节选）　本市行政区域城镇和集镇规划区内的居民住宅区消防安全管理，适用本规定。
直接适用与事项核对
-/
def check_480bd6c2e2fc_1 : Rule :=
  ⟨none, "本市行政区域城镇和集镇规划区内的居民住宅区消防安全管理", .direct, "本规定", false⟩
theorem rule_480bd6c2e2fc_1 (e : Evidence) :
    review check_480bd6c2e2fc_1 e = expected check_480bd6c2e2fc_1 ↔ applies check_480bd6c2e2fc_1 e :=
  conclusion_iff check_480bd6c2e2fc_1 e
example : tests check_480bd6c2e2fc_1 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文节选
第二条（节选）　在明月山温泉风景名胜区温汤镇行政区域内开发、利用、管理和保护地热水资源，适用本条例。
直接适用与事项核对
-/
def check_5d64c4002b64_2 : Rule :=
  ⟨none, "在明月山温泉风景名胜区温汤镇行政区域内开发、利用、管理和保护地热水资源", .direct, "本条例", false⟩
theorem rule_5d64c4002b64_2 (e : Evidence) :
    review check_5d64c4002b64_2 e = expected check_5d64c4002b64_2 ↔ applies check_5d64c4002b64_2 e :=
  conclusion_iff check_5d64c4002b64_2 e
example : tests check_5d64c4002b64_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文节选
第三十四条（节选）　宜春市行政区域内的其他地热水资源的保护可以参照本条例执行。
可选参照与事项核对
-/
def check_5d64c4002b64_34 : Rule :=
  ⟨none, "宜春市行政区域内的其他地热水资源的保护", .optional, "本条例执行", false⟩
theorem rule_5d64c4002b64_34 (e : Evidence) :
    review check_5d64c4002b64_34 e = expected check_5d64c4002b64_34 ↔ applies check_5d64c4002b64_34 e :=
  conclusion_iff check_5d64c4002b64_34 e
example : tests check_5d64c4002b64_34 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第二条（节选）　宜春明月山景区的规划与管理、保护与利用、协同与合作等活动，适用本条例。
直接适用与事项核对
-/
def check_18a097ee3813_2 : Rule :=
  ⟨none, "宜春明月山景区的规划与管理、保护与利用、协同与合作等活动", .direct, "本条例", false⟩
theorem rule_18a097ee3813_2 (e : Evidence) :
    review check_18a097ee3813_2 e = expected check_18a097ee3813_2 ↔ applies check_18a097ee3813_2 e :=
  conclusion_iff check_18a097ee3813_2 e
example : tests check_18a097ee3813_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
