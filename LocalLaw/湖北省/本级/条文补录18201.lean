import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》等法律的规定，结合本省实际，制定本细则。
地方制定条款中的本地实际
-/
def check_1baae04b3e56_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》等法律的规定，", .circumstance, "结合本省实际", "制定本细则"⟩
theorem rule_1baae04b3e56_1 (e : Evidence) :
    review check_1baae04b3e56_1 e = .recorded ↔ e.scope check_1baae04b3e56_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1baae04b3e56_1 e = .yes ∧ e.record check_1baae04b3e56_1.action = .yes ∧
      e.follows check_1baae04b3e56_1.basis check_1baae04b3e56_1.action = .yes :=
  recorded_iff check_1baae04b3e56_1 e
example : tests check_1baae04b3e56_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖北省各级人民代表大会代表补选办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286395e5229c
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、《中华人民共和国地方各级人民代表大会和地方人民政府组织法》和《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_c3099b1ff433_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、《中华人民共和国地方各级人民代表大会和地方人民政府组织法》和《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_c3099b1ff433_1 (e : Evidence) :
    review check_c3099b1ff433_1 e = .recorded ↔ e.scope check_c3099b1ff433_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c3099b1ff433_1 e = .yes ∧ e.record check_c3099b1ff433_1.action = .yes ∧
      e.follows check_c3099b1ff433_1.basis check_c3099b1ff433_1.action = .yes :=
  recorded_iff check_c3099b1ff433_1 e
example : tests check_c3099b1ff433_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第一条（节选）　根据《中华人民共和国土地管理法》（以下简称《土地管理法》）、《中华人民共和国土地管理法实施条例》（以下简称《实施条例》）及相关法律、法规的规定，结合本省实际，制定本实施办法。
地方制定条款中的本地实际
-/
def check_4631bcea6ac5_1 : Rule :=
  ⟨"根据《中华人民共和国土地管理法》（以下简称《土地管理法》）、《中华人民共和国土地管理法实施条例》（以下简称《实施条例》）及相关法律、法规的规定，", .circumstance, "结合本省实际", "制定本实施办法"⟩
theorem rule_4631bcea6ac5_1 (e : Evidence) :
    review check_4631bcea6ac5_1 e = .recorded ↔ e.scope check_4631bcea6ac5_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4631bcea6ac5_1 e = .yes ∧ e.record check_4631bcea6ac5_1.action = .yes ∧
      e.follows check_4631bcea6ac5_1.basis check_4631bcea6ac5_1.action = .yes :=
  recorded_iff check_4631bcea6ac5_1 e
example : tests check_4631bcea6ac5_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb251bc6c0924
原文节选
第一条（节选）　根据《中华人民共和国城市居民委员会组织法》（以下称《居委会组织法》）的规定，结合我省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_8fce6ce59e44_1 : Rule :=
  ⟨"根据《中华人民共和国城市居民委员会组织法》（以下称《居委会组织法》）的规定，", .circumstance, "结合我省实际", "制定本办法"⟩
theorem rule_8fce6ce59e44_1 (e : Evidence) :
    review check_8fce6ce59e44_1 e = .recorded ↔ e.scope check_8fce6ce59e44_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8fce6ce59e44_1 e = .yes ∧ e.record check_8fce6ce59e44_1.action = .yes ∧
      e.follows check_8fce6ce59e44_1.basis check_8fce6ce59e44_1.action = .yes :=
  recorded_iff check_8fce6ce59e44_1 e
example : tests check_8fce6ce59e44_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da5c257e67
原文节选
第一条（节选）　根据《中华人民共和国生态环境法典》、《中华人民共和国水土保持法》等法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_278d154d3bcf_1 : Rule :=
  ⟨"根据《中华人民共和国生态环境法典》、《中华人民共和国水土保持法》等法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_278d154d3bcf_1 (e : Evidence) :
    review check_278d154d3bcf_1 e = .recorded ↔ e.scope check_278d154d3bcf_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_278d154d3bcf_1 e = .yes ∧ e.record check_278d154d3bcf_1.action = .yes ∧
      e.follows check_278d154d3bcf_1.basis check_278d154d3bcf_1.action = .yes :=
  recorded_iff check_278d154d3bcf_1 e
example : tests check_278d154d3bcf_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第一条（节选）　根据《中华人民共和国矿山安全法》（以下简称《矿山安全法》）的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_1b9e4bea41df_1 : Rule :=
  ⟨"根据《中华人民共和国矿山安全法》（以下简称《矿山安全法》）的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_1b9e4bea41df_1 (e : Evidence) :
    review check_1b9e4bea41df_1 e = .recorded ↔ e.scope check_1b9e4bea41df_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1b9e4bea41df_1 e = .yes ∧ e.record check_1b9e4bea41df_1.action = .yes ∧
      e.follows check_1b9e4bea41df_1.basis check_1b9e4bea41df_1.action = .yes :=
  recorded_iff check_1b9e4bea41df_1 e
example : tests check_1b9e4bea41df_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第一条（节选）　根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_c95c89e21102_1 : Rule :=
  ⟨"根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_c95c89e21102_1 (e : Evidence) :
    review check_c95c89e21102_1 e = .recorded ↔ e.scope check_c95c89e21102_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c95c89e21102_1 e = .yes ∧ e.record check_c95c89e21102_1.action = .yes ∧
      e.follows check_c95c89e21102_1.basis check_c95c89e21102_1.action = .yes :=
  recorded_iff check_c95c89e21102_1 e
example : tests check_c95c89e21102_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第一条（节选）　根据《中华人民共和国野生动物保护法》（以下简称《野生动物保护法》），结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_5354f9d80627_1 : Rule :=
  ⟨"根据《中华人民共和国野生动物保护法》（以下简称《野生动物保护法》），", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_5354f9d80627_1 (e : Evidence) :
    review check_5354f9d80627_1 e = .recorded ↔ e.scope check_5354f9d80627_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5354f9d80627_1 e = .yes ∧ e.record check_5354f9d80627_1.action = .yes ∧
      e.follows check_5354f9d80627_1.basis check_5354f9d80627_1.action = .yes :=
  recorded_iff check_5354f9d80627_1 e
example : tests check_5354f9d80627_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖北省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d340da45b6
原文节选
第一条（节选）　根据《中华人民共和国水法》、《中华人民共和国抗旱条例》等有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_1adf542f1ca6_1 : Rule :=
  ⟨"根据《中华人民共和国水法》、《中华人民共和国抗旱条例》等有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_1adf542f1ca6_1 (e : Evidence) :
    review check_1adf542f1ca6_1 e = .recorded ↔ e.scope check_1adf542f1ca6_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1adf542f1ca6_1 e = .yes ∧ e.record check_1adf542f1ca6_1.action = .yes ∧
      e.follows check_1adf542f1ca6_1.basis check_1adf542f1ca6_1.action = .yes :=
  recorded_iff check_1adf542f1ca6_1 e
example : tests check_1adf542f1ca6_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第一条（节选）　为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会可持续发展，根据《中华人民共和国防震减灾法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_2a344d7569b3_1 : Rule :=
  ⟨"为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会可持续发展，根据《中华人民共和国防震减灾法》等有关法律、行政法规的规定，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_2a344d7569b3_1 (e : Evidence) :
    review check_2a344d7569b3_1 e = .recorded ↔ e.scope check_2a344d7569b3_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2a344d7569b3_1 e = .yes ∧ e.record check_2a344d7569b3_1.action = .yes ∧
      e.follows check_2a344d7569b3_1.basis check_2a344d7569b3_1.action = .yes :=
  recorded_iff check_2a344d7569b3_1 e
example : tests check_2a344d7569b3_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
