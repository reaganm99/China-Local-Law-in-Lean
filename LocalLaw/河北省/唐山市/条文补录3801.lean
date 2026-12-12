import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《唐山市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
原文节选
第十三条（节选）　标准地名应当符合地名的用字读音审定规范和少数民族语地名、外国语地名汉字译写等规范。
符合要求核对
-/
def check_314aa3062457_13 : Rule := ⟨"标准地名", none, .matchRule, "地名的用字读音审定规范和少数民族语地名、外国语地名汉字译写等规范",
    "地名的用字读音审定规范和少数民族语地名、外国语地名汉字译写等规范", [], none⟩
theorem rule_314aa3062457_13 (e : Evidence) :
    review check_314aa3062457_13 e = .unmet ↔ gap check_314aa3062457_13 e :=
  gap_iff check_314aa3062457_13 e
example : tests check_314aa3062457_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第五条（节选）　市政工程设施的建设和管理应当遵循统一规划、配套建设、协调发展和建设、管理并重的原则。
原则适用核对
-/
def check_935e61382b9c_5 : Rule := ⟨"市政工程设施的建设和管理", none, .principle, "统一规划、配套建设、协调发展和建设、管理并重的原则",
    "统一规划、配套建设、协调发展和建设、管理并重的原则", [], none⟩
theorem rule_935e61382b9c_5 (e : Evidence) :
    review check_935e61382b9c_5 e = .unmet ↔ gap check_935e61382b9c_5 e :=
  gap_iff check_935e61382b9c_5 e
example : tests check_935e61382b9c_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
原文节选
第二条（节选）　本市行政区域内的国家机关、社会团体、企业、事业单位及其他组织和个人，凡涉及档案工作的，均应当遵守本办法。
遵守执行核对
-/
def check_1ee9238dac74_2 : Rule := ⟨"本市行政区域内的国家机关、社会团体、企业、事业单位及其他组织和个人，凡涉及档案工作的，均", some "本市行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_1ee9238dac74_2 (e : Evidence) :
    review check_1ee9238dac74_2 e = .unmet ↔ gap check_1ee9238dac74_2 e :=
  gap_iff check_1ee9238dac74_2 e
example : tests check_1ee9238dac74_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第十二条（节选）　大中型水电站、水库、港口、矿山、油田、石油化工等重大工程的建设单位，应当根据国务院有关规定，建设专用地震监测台网或者强震动监测设施。
办理依据核对
-/
def check_514c960d3cd1_12 : Rule := ⟨"大中型水电站、水库、港口、矿山、油田、石油化工等重大工程的建设单位，", none, .basedOn, "国务院有关规定",
    "国务院有关规定", [], some "建设专用地震监测台网或者强震动监测设施"⟩
theorem rule_514c960d3cd1_12 (e : Evidence) :
    review check_514c960d3cd1_12 e = .unmet ↔ gap check_514c960d3cd1_12 e :=
  gap_iff check_514c960d3cd1_12 e
example : tests check_514c960d3cd1_12 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《清东陵保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024eff1a130c
原文节选
第三条（节选）　进入清东陵陵区范围的任何单位和个人都有保护文物的义务，均应当遵守本办法。
遵守执行核对
-/
def check_6b15441ca0f6_3 : Rule := ⟨"进入清东陵陵区范围的任何单位和个人都有保护文物的义务，均", none, .observe, "本办法",
    "本办法", [], none⟩
theorem rule_6b15441ca0f6_3 (e : Evidence) :
    review check_6b15441ca0f6_3 e = .unmet ↔ gap check_6b15441ca0f6_3 e :=
  gap_iff check_6b15441ca0f6_3 e
example : tests check_6b15441ca0f6_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
