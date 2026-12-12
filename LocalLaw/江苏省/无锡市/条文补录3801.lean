import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第四条（节选）　工资集体协商应当遵循合法、平等、公开、互利、诚信的原则。
原则适用核对
-/
def check_6678eb062d16_4 : Rule := ⟨"工资集体协商", none, .principle, "合法、平等、公开、互利、诚信的原则",
    "合法、平等、公开、互利、诚信的原则", [], none⟩
theorem rule_6678eb062d16_4 (e : Evidence) :
    review check_6678eb062d16_4 e = .unmet ↔ gap check_6678eb062d16_4 e :=
  gap_iff check_6678eb062d16_4 e
example : tests check_6678eb062d16_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第二条（节选）　本市行政区域内养犬、经营犬只和对养犬活动进行管理的单位、个人，应当遵守本条例。
遵守执行核对
-/
def check_5109e43796b2_2 : Rule := ⟨"本市行政区域内养犬、经营犬只和对养犬活动进行管理的单位、个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_5109e43796b2_2 (e : Evidence) :
    review check_5109e43796b2_2 e = .unmet ↔ gap check_5109e43796b2_2 e :=
  gap_iff check_5109e43796b2_2 e
example : tests check_5109e43796b2_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第三条（节选）　本市行政区域内的出租汽车经营和管理活动，应当遵守本条例。
遵守执行核对
-/
def check_75b813b18933_3 : Rule := ⟨"本市行政区域内的出租汽车经营和管理活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_75b813b18933_3 (e : Evidence) :
    review check_75b813b18933_3 e = .unmet ↔ gap check_75b813b18933_3 e :=
  gap_iff check_75b813b18933_3 e
example : tests check_75b813b18933_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第三条（节选）　制定地方性法规应当遵循《中华人民共和国立法法》和《江苏省制定和批准地方性法规条例》确定的指导思想和立法原则。
原则适用核对
-/
def check_277a9dd402aa_3 : Rule := ⟨"制定地方性法规", none, .principle, "《中华人民共和国立法法》和《江苏省制定和批准地方性法规条例》确定的指导思想和立法原则",
    "《中华人民共和国立法法》和《江苏省制定和批准地方性法规条例》确定的指导思想和立法原则", [], none⟩
theorem rule_277a9dd402aa_3 (e : Evidence) :
    review check_277a9dd402aa_3 e = .unmet ↔ gap check_277a9dd402aa_3 e :=
  gap_iff check_277a9dd402aa_3 e
example : tests check_277a9dd402aa_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第三条（节选）　发展规划以及专项规划、区域规划的立项、编制、实施和监督管理，应当遵循国家和省确定的指导思想和编制原则。
原则适用核对
-/
def check_f20523b276f8_3 : Rule := ⟨"发展规划以及专项规划、区域规划的立项、编制、实施和监督管理，", none, .principle, "国家和省确定的指导思想和编制原则",
    "国家和省确定的指导思想和编制原则", [], none⟩
theorem rule_f20523b276f8_3 (e : Evidence) :
    review check_f20523b276f8_3 e = .unmet ↔ gap check_f20523b276f8_3 e :=
  gap_iff check_f20523b276f8_3 e
example : tests check_f20523b276f8_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《无锡市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c41cb00502
原文节选
第二条（节选）　凡在本市行政区域内的公共道路、露天公共场所举行集会、游行、示威，必须遵守《中华人民共和国集会游行示威法》和本办法。
遵守执行核对
-/
def check_f5dd9a29fb18_2 : Rule := ⟨"凡在本市行政区域内的公共道路、露天公共场所举行集会、游行、示威，", some "本市行政区域内", .observe, "《中华人民共和国集会游行示威法》和本办法",
    "《中华人民共和国集会游行示威法》和本办法", [], none⟩
theorem rule_f5dd9a29fb18_2 (e : Evidence) :
    review check_f5dd9a29fb18_2 e = .unmet ↔ gap check_f5dd9a29fb18_2 e :=
  gap_iff check_f5dd9a29fb18_2 e
example : tests check_f5dd9a29fb18_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement
