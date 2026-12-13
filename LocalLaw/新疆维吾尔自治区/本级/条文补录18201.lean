import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第一条（节选）　为了推进中国（新疆）自由贸易试验区建设与发展，推动形成更高层次改革开放新格局，建设更高水平开放型经济新体制，根据有关法律、行政法规和国务院批准的《中国（新疆）自由贸易试验区总体方案》，结合自治区实际，制定本条例。
地方制定条款中的本地实际
-/
def check_c8ed213a6287_1 : Rule :=
  ⟨"为了推进中国（新疆）自由贸易试验区建设与发展，推动形成更高层次改革开放新格局，建设更高水平开放型经济新体制，根据有关法律、行政法规和国务院批准的《中国（新疆）自由贸易试验区总体方案》，", .circumstance, "结合自治区实际", "制定本条例"⟩
theorem rule_c8ed213a6287_1 (e : Evidence) :
    review check_c8ed213a6287_1 e = .recorded ↔ e.scope check_c8ed213a6287_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c8ed213a6287_1 e = .yes ∧ e.record check_c8ed213a6287_1.action = .yes ∧
      e.follows check_c8ed213a6287_1.basis check_c8ed213a6287_1.action = .yes :=
  recorded_iff check_c8ed213a6287_1 e
example : tests check_c8ed213a6287_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第一条（节选）　为了继承和弘扬中医药，铸牢中华民族共同体意识，发挥各具特色的民族医药作用，保护人民健康，根据《中华人民共和国中医药法》等有关法律、行政法规，结合自治区实际，制定本条例。
地方制定条款中的本地实际
-/
def check_731d4972a73f_1 : Rule :=
  ⟨"为了继承和弘扬中医药，铸牢中华民族共同体意识，发挥各具特色的民族医药作用，保护人民健康，根据《中华人民共和国中医药法》等有关法律、行政法规，", .circumstance, "结合自治区实际", "制定本条例"⟩
theorem rule_731d4972a73f_1 (e : Evidence) :
    review check_731d4972a73f_1 e = .recorded ↔ e.scope check_731d4972a73f_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_731d4972a73f_1 e = .yes ∧ e.record check_731d4972a73f_1.action = .yes ∧
      e.follows check_731d4972a73f_1.basis check_731d4972a73f_1.action = .yes :=
  recorded_iff check_731d4972a73f_1 e
example : tests check_731d4972a73f_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第一条（节选）　为了保守国家秘密，维护国家安全和利益，维护新疆社会稳定和长治久安，根据《中华人民共和国保守国家秘密法》、《中华人民共和国保守国家秘密法实施条例》等有关法律、行政法规，结合自治区实际，制定本条例。
地方制定条款中的本地实际
-/
def check_9e7a6b658a8c_1 : Rule :=
  ⟨"为了保守国家秘密，维护国家安全和利益，维护新疆社会稳定和长治久安，根据《中华人民共和国保守国家秘密法》、《中华人民共和国保守国家秘密法实施条例》等有关法律、行政法规，", .circumstance, "结合自治区实际", "制定本条例"⟩
theorem rule_9e7a6b658a8c_1 (e : Evidence) :
    review check_9e7a6b658a8c_1 e = .recorded ↔ e.scope check_9e7a6b658a8c_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9e7a6b658a8c_1 e = .yes ∧ e.record check_9e7a6b658a8c_1.action = .yes ∧
      e.follows check_9e7a6b658a8c_1.basis check_9e7a6b658a8c_1.action = .yes :=
  recorded_iff check_9e7a6b658a8c_1 e
example : tests check_9e7a6b658a8c_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称选举法）、《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》，结合自治区的实际情况，制定本细则。
地方制定条款中的本地实际
-/
def check_2661f2031802_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称选举法）、《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》，", .circumstance, "结合自治区的实际情况", "制定本细则"⟩
theorem rule_2661f2031802_1 (e : Evidence) :
    review check_2661f2031802_1 e = .recorded ↔ e.scope check_2661f2031802_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2661f2031802_1 e = .yes ∧ e.record check_2661f2031802_1.action = .yes ∧
      e.follows check_2661f2031802_1.basis check_2661f2031802_1.action = .yes :=
  recorded_iff check_2661f2031802_1 e
example : tests check_2661f2031802_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第一条（节选）　根据《中华人民共和国土地管理法》（以下简称《土地管理法》）、《中华人民共和国土地管理法实施条例》（以下简称《实施条例》）等法律法规，结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_07312b78c923_1 : Rule :=
  ⟨"根据《中华人民共和国土地管理法》（以下简称《土地管理法》）、《中华人民共和国土地管理法实施条例》（以下简称《实施条例》）等法律法规，", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_07312b78c923_1 (e : Evidence) :
    review check_07312b78c923_1 e = .recorded ↔ e.scope check_07312b78c923_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_07312b78c923_1 e = .yes ∧ e.record check_07312b78c923_1.action = .yes ∧
      e.follows check_07312b78c923_1.basis check_07312b78c923_1.action = .yes :=
  recorded_iff check_07312b78c923_1 e
example : tests check_07312b78c923_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第一条（节选）　根据《中华人民共和国城市居民委员会组织法》，结合自治区的实际，制定本办法。
地方制定条款中的本地实际
-/
def check_e7cb6bfaa6d1_1 : Rule :=
  ⟨"根据《中华人民共和国城市居民委员会组织法》，", .circumstance, "结合自治区的实际", "制定本办法"⟩
theorem rule_e7cb6bfaa6d1_1 (e : Evidence) :
    review check_e7cb6bfaa6d1_1 e = .recorded ↔ e.scope check_e7cb6bfaa6d1_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e7cb6bfaa6d1_1 e = .yes ∧ e.record check_e7cb6bfaa6d1_1.action = .yes ∧
      e.follows check_e7cb6bfaa6d1_1.basis check_e7cb6bfaa6d1_1.action = .yes :=
  recorded_iff check_e7cb6bfaa6d1_1 e
example : tests check_e7cb6bfaa6d1_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第一条（节选）　根据《中华人民共和国文物保护法》及有关法律、法规的规定，结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_65f87b0c8753_1 : Rule :=
  ⟨"根据《中华人民共和国文物保护法》及有关法律、法规的规定，", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_65f87b0c8753_1 (e : Evidence) :
    review check_65f87b0c8753_1 e = .recorded ↔ e.scope check_65f87b0c8753_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_65f87b0c8753_1 e = .yes ∧ e.record check_65f87b0c8753_1.action = .yes ∧
      e.follows check_65f87b0c8753_1.basis check_65f87b0c8753_1.action = .yes :=
  recorded_iff check_65f87b0c8753_1 e
example : tests check_65f87b0c8753_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第一条（节选）　根据《中华人民共和国水法》，结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_c4b4ccb13a8e_1 : Rule :=
  ⟨"根据《中华人民共和国水法》，", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_c4b4ccb13a8e_1 (e : Evidence) :
    review check_c4b4ccb13a8e_1 e = .recorded ↔ e.scope check_c4b4ccb13a8e_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c4b4ccb13a8e_1 e = .yes ∧ e.record check_c4b4ccb13a8e_1.action = .yes ∧
      e.follows check_c4b4ccb13a8e_1.basis check_c4b4ccb13a8e_1.action = .yes :=
  recorded_iff check_c4b4ccb13a8e_1 e
example : tests check_c4b4ccb13a8e_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e
原文节选
第一条（节选）　根据《中华人民共和国渔业法（以下简称渔业法）》及有关法律法规的规定,结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_671a464ead47_1 : Rule :=
  ⟨"根据《中华人民共和国渔业法（以下简称渔业法）》及有关法律法规的规定,", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_671a464ead47_1 (e : Evidence) :
    review check_671a464ead47_1 e = .recorded ↔ e.scope check_671a464ead47_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_671a464ead47_1 e = .yes ∧ e.record check_671a464ead47_1.action = .yes ∧
      e.follows check_671a464ead47_1.basis check_671a464ead47_1.action = .yes :=
  recorded_iff check_671a464ead47_1 e
example : tests check_671a464ead47_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第一条（节选）　根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》，结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_bed1f4886268_1 : Rule :=
  ⟨"根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》，", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_bed1f4886268_1 (e : Evidence) :
    review check_bed1f4886268_1 e = .recorded ↔ e.scope check_bed1f4886268_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bed1f4886268_1 e = .yes ∧ e.record check_bed1f4886268_1.action = .yes ∧
      e.follows check_bed1f4886268_1.basis check_bed1f4886268_1.action = .yes :=
  recorded_iff check_bed1f4886268_1 e
example : tests check_bed1f4886268_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区执行《中华人民共和国收养法》的补充规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6ce997516185
原文节选
第一条（节选）　根据《中华人民共和国收养法》第三十二条规定，结合自治区实际，制定本规定。
地方制定条款中的本地实际
-/
def check_2fe2bf4773a2_1 : Rule :=
  ⟨"根据《中华人民共和国收养法》第三十二条规定，", .circumstance, "结合自治区实际", "制定本规定"⟩
theorem rule_2fe2bf4773a2_1 (e : Evidence) :
    review check_2fe2bf4773a2_1 e = .recorded ↔ e.scope check_2fe2bf4773a2_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2fe2bf4773a2_1 e = .yes ∧ e.record check_2fe2bf4773a2_1.action = .yes ∧
      e.follows check_2fe2bf4773a2_1.basis check_2fe2bf4773a2_1.action = .yes :=
  recorded_iff check_2fe2bf4773a2_1 e
example : tests check_2fe2bf4773a2_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区执行中华人民共和国婚姻法的补充规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6bb20f612c55
原文节选
第一条（节选）　根据中华人民共和国婚姻法第三十六条的规定，特制定本规定。
地方制定条款所引依据
-/
def check_886bbaeca13d_1 : Rule :=
  ⟨"本法规的制定背景与适用版本", .standard, "根据中华人民共和国婚姻法第三十六条的规定", "特制定本规定"⟩
theorem rule_886bbaeca13d_1 (e : Evidence) :
    review check_886bbaeca13d_1 e = .recorded ↔ e.scope check_886bbaeca13d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_886bbaeca13d_1 e = .yes ∧ e.record check_886bbaeca13d_1.action = .yes ∧
      e.follows check_886bbaeca13d_1.basis check_886bbaeca13d_1.action = .yes :=
  recorded_iff check_886bbaeca13d_1 e
example : tests check_886bbaeca13d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
