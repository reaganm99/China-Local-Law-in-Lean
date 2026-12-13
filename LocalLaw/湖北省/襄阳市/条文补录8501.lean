import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文节选
第二条（节选）　本条例适用于襄阳古城的规划、保护、利用、建设和管理等活动。
直接适用与事项核对
-/
def check_afa446c5bbe6_2 : Rule :=
  ⟨none, "襄阳古城的规划、保护、利用、建设和管理等活动", .direct, "本条例", false⟩
theorem rule_afa446c5bbe6_2 (e : Evidence) :
    review check_afa446c5bbe6_2 e = expected check_afa446c5bbe6_2 ↔ applies check_afa446c5bbe6_2 e :=
  conclusion_iff check_afa446c5bbe6_2 e
example : tests check_afa446c5bbe6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文节选
第二条（节选）　本条例适用于本市实行城市化管理区域内建筑垃圾的产生、贮存、运输、消纳、综合利用等处置活动及其监督管理。
直接适用与事项核对
-/
def check_98cb4917326c_2 : Rule :=
  ⟨none, "本市实行城市化管理区域内建筑垃圾的产生、贮存、运输、消纳、综合利用等处置活动及其监督管理", .direct, "本条例", false⟩
theorem rule_98cb4917326c_2 (e : Evidence) :
    review check_98cb4917326c_2 e = expected check_98cb4917326c_2 ↔ applies check_98cb4917326c_2 e :=
  conclusion_iff check_98cb4917326c_2 e
example : tests check_98cb4917326c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文节选
第四十条（节选）　本市城市化管理区域以外的乡镇、农村区域的建筑垃圾治理可以参照本条例执行。
可选参照与事项核对
-/
def check_98cb4917326c_40 : Rule :=
  ⟨none, "本市城市化管理区域以外的乡镇、农村区域的建筑垃圾治理", .optional, "本条例执行", false⟩
theorem rule_98cb4917326c_40 (e : Evidence) :
    review check_98cb4917326c_40 e = expected check_98cb4917326c_40 ↔ applies check_98cb4917326c_40 e :=
  conclusion_iff check_98cb4917326c_40 e
example : tests check_98cb4917326c_40 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《襄阳市鱼梁洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3a6efd4de5
原文节选
第二条（节选）　本条例适用于鱼梁洲的规划、建设、保护、利用和管理等活动。
直接适用与事项核对
-/
def check_af7edc5a3775_2 : Rule :=
  ⟨none, "鱼梁洲的规划、建设、保护、利用和管理等活动", .direct, "本条例", false⟩
theorem rule_af7edc5a3775_2 (e : Evidence) :
    review check_af7edc5a3775_2 e = expected check_af7edc5a3775_2 ↔ applies check_af7edc5a3775_2 e :=
  conclusion_iff check_af7edc5a3775_2 e
example : tests check_af7edc5a3775_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
