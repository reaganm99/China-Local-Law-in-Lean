import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第四十五条（节选）　本条例关于县（区）人民政府职责的规定，适用于湄洲岛国家旅游度假区管理委员会。
本地文件明列的适用事项或地域
-/
def check_eed03bb2e2ef_45 : Rule :=
  ⟨none, "湄洲岛国家旅游度假区管理委员会", .direct, "本条例关于县（区）人民政府职责的规定", false⟩
theorem rule_eed03bb2e2ef_45 (e : Evidence) :
    review check_eed03bb2e2ef_45 e = expected check_eed03bb2e2ef_45 ↔ applies check_eed03bb2e2ef_45 e :=
  conclusion_iff check_eed03bb2e2ef_45 e
example : tests check_eed03bb2e2ef_45 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文节选
第三十五条（节选）　本条例关于县（区）人民政府职责的规定，适用于湄洲岛国家旅游度假区管理委员会。
本地文件明列的适用事项或地域
-/
def check_11ff289ebeb2_35 : Rule :=
  ⟨none, "湄洲岛国家旅游度假区管理委员会", .direct, "本条例关于县（区）人民政府职责的规定", false⟩
theorem rule_11ff289ebeb2_35 (e : Evidence) :
    review check_11ff289ebeb2_35 e = expected check_11ff289ebeb2_35 ↔ applies check_11ff289ebeb2_35 e :=
  conclusion_iff check_11ff289ebeb2_35 e
example : tests check_11ff289ebeb2_35 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第五十一条（节选）　本条例关于县（区）人民政府职责的规定，适用于湄洲岛国家旅游度假区管理委员会。
本地文件明列的适用事项或地域
-/
def check_cbbd90c03a4a_51 : Rule :=
  ⟨none, "湄洲岛国家旅游度假区管理委员会", .direct, "本条例关于县（区）人民政府职责的规定", false⟩
theorem rule_cbbd90c03a4a_51 (e : Evidence) :
    review check_cbbd90c03a4a_51 e = expected check_cbbd90c03a4a_51 ↔ applies check_cbbd90c03a4a_51 e :=
  conclusion_iff check_cbbd90c03a4a_51 e
example : tests check_cbbd90c03a4a_51 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《莆田市莆仙戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21bfbb410f03
原文节选
第二十二条（节选）　本条例关于县（区）人民政府的规定，适用于湄洲岛国家旅游度假区管理委员会、湄洲湾北岸经济开发区管理委员会。
本地文件明列的适用事项或地域
-/
def check_17ec0f94fb37_22 : Rule :=
  ⟨none, "湄洲岛国家旅游度假区管理委员会、湄洲湾北岸经济开发区管理委员会", .direct, "本条例关于县（区）人民政府的规定", false⟩
theorem rule_17ec0f94fb37_22 (e : Evidence) :
    review check_17ec0f94fb37_22 e = expected check_17ec0f94fb37_22 ↔ applies check_17ec0f94fb37_22 e :=
  conclusion_iff check_17ec0f94fb37_22 e
example : tests check_17ec0f94fb37_22 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
