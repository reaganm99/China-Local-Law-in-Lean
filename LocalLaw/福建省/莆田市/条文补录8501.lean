import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文节选
第二条（节选）　本条例适用于东圳库区的水污染防治、生态保护和监督管理等工作。
直接适用与事项核对
-/
def check_e06f906e2bcf_2 : Rule :=
  ⟨none, "东圳库区的水污染防治、生态保护和监督管理等工作", .direct, "本条例", false⟩
theorem rule_e06f906e2bcf_2 (e : Evidence) :
    review check_e06f906e2bcf_2 e = expected check_e06f906e2bcf_2 ↔ applies check_e06f906e2bcf_2 e :=
  conclusion_iff check_e06f906e2bcf_2 e
example : tests check_e06f906e2bcf_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《莆田市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558ace1567eb
原文节选
第二条（节选）　城市内河的规划、建设、保护、利用及相关的管理活动，适用本条例。
直接适用与事项核对
-/
def check_af721c0a1854_2 : Rule :=
  ⟨none, "城市内河的规划、建设、保护、利用及相关的管理活动", .direct, "本条例", false⟩
theorem rule_af721c0a1854_2 (e : Evidence) :
    review check_af721c0a1854_2 e = expected check_af721c0a1854_2 ↔ applies check_af721c0a1854_2 e :=
  conclusion_iff check_af721c0a1854_2 e
example : tests check_af721c0a1854_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《莆田市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558ace1567eb
原文节选
第二十一条（节选）　本市其他区域内河的管理，可以参照本条例执行。
可选参照与事项核对
-/
def check_af721c0a1854_21 : Rule :=
  ⟨none, "本市其他区域内河的管理", .optional, "本条例执行", false⟩
theorem rule_af721c0a1854_21 (e : Evidence) :
    review check_af721c0a1854_21 e = expected check_af721c0a1854_21 ↔ applies check_af721c0a1854_21 e :=
  conclusion_iff check_af721c0a1854_21 e
example : tests check_af721c0a1854_21 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《莆田市城市生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
原文节选
第二条（节选）　城市生态绿心的规划、建设、保护和管理等工作，适用本条例。
直接适用与事项核对
-/
def check_f705b891eeef_2 : Rule :=
  ⟨none, "城市生态绿心的规划、建设、保护和管理等工作", .direct, "本条例", false⟩
theorem rule_f705b891eeef_2 (e : Evidence) :
    review check_f705b891eeef_2 e = expected check_f705b891eeef_2 ↔ applies check_f705b891eeef_2 e :=
  conclusion_iff check_f705b891eeef_2 e
example : tests check_f705b891eeef_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第二条（节选）　本条例适用于木兰溪流域的生态环境保护和修复及生产生活、开发建设活动。
直接适用与事项核对
-/
def check_e0ba4add2a02_2 : Rule :=
  ⟨none, "木兰溪流域的生态环境保护和修复及生产生活、开发建设活动", .direct, "本条例", false⟩
theorem rule_e0ba4add2a02_2 (e : Evidence) :
    review check_e0ba4add2a02_2 e = expected check_e0ba4add2a02_2 ↔ applies check_e0ba4add2a02_2 e :=
  conclusion_iff check_e0ba4add2a02_2 e
example : tests check_e0ba4add2a02_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《莆田市莆仙戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21bfbb410f03
原文节选
第二十三条（节选）　本市行政区域内莆仙十音八乐等与莆仙戏相关的非物质文化遗产的保护传承，可以参照本条例的规定执行。
可选参照与事项核对
-/
def check_17ec0f94fb37_23 : Rule :=
  ⟨some "本市行政区域内", "莆仙十音八乐等与莆仙戏相关的非物质文化遗产的保护传承", .optional, "本条例的规定执行", false⟩
theorem rule_17ec0f94fb37_23 (e : Evidence) :
    review check_17ec0f94fb37_23 e = expected check_17ec0f94fb37_23 ↔ applies check_17ec0f94fb37_23 e :=
  conclusion_iff check_17ec0f94fb37_23 e
example : tests check_17ec0f94fb37_23 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .unused, .pending] := by rfl

end LocalLaw.Supplement
