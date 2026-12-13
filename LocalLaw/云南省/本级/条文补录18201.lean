import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第一条（节选）　为了继承和弘扬中医药，保障和促进中医药事业发展，保护人民健康，根据《中华人民共和国中医药法》等有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_e0158d0e7f7b_1 : Rule :=
  ⟨"为了继承和弘扬中医药，保障和促进中医药事业发展，保护人民健康，根据《中华人民共和国中医药法》等有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_e0158d0e7f7b_1 (e : Evidence) :
    review check_e0158d0e7f7b_1 e = .recorded ↔ e.scope check_e0158d0e7f7b_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e0158d0e7f7b_1 e = .yes ∧ e.record check_e0158d0e7f7b_1.action = .yes ∧
      e.follows check_e0158d0e7f7b_1.basis check_e0158d0e7f7b_1.action = .yes :=
  recorded_iff check_e0158d0e7f7b_1 e
example : tests check_e0158d0e7f7b_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省人民代表大会常务委员会关于政府规章设定罚款限额的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd02c81bca
原文节选
第一条（节选）　根据《中华人民共和国立法法》《中华人民共和国行政处罚法》的有关规定，结合本省实际，制定本规定。
地方制定条款中的本地实际
-/
def check_4a905e253c3d_1 : Rule :=
  ⟨"根据《中华人民共和国立法法》《中华人民共和国行政处罚法》的有关规定，", .circumstance, "结合本省实际", "制定本规定"⟩
theorem rule_4a905e253c3d_1 (e : Evidence) :
    review check_4a905e253c3d_1 e = .recorded ↔ e.scope check_4a905e253c3d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4a905e253c3d_1 e = .yes ∧ e.record check_4a905e253c3d_1.action = .yes ∧
      e.follows check_4a905e253c3d_1.basis check_4a905e253c3d_1.action = .yes :=
  recorded_iff check_4a905e253c3d_1 e
example : tests check_4a905e253c3d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第一条（节选）　根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律，结合本省实际，制定本规则。
地方制定条款中的本地实际
-/
def check_b8a7c30951b7_1 : Rule :=
  ⟨"根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律，", .circumstance, "结合本省实际", "制定本规则"⟩
theorem rule_b8a7c30951b7_1 (e : Evidence) :
    review check_b8a7c30951b7_1 e = .recorded ↔ e.scope check_b8a7c30951b7_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b8a7c30951b7_1 e = .yes ∧ e.record check_b8a7c30951b7_1.action = .yes ∧
      e.follows check_b8a7c30951b7_1.basis check_b8a7c30951b7_1.action = .yes :=
  recorded_iff check_b8a7c30951b7_1 e
example : tests check_b8a7c30951b7_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》，结合本省实际，制定本实施细则。
地方制定条款中的本地实际
-/
def check_dbd3652ddcc7_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》，", .circumstance, "结合本省实际", "制定本实施细则"⟩
theorem rule_dbd3652ddcc7_1 (e : Evidence) :
    review check_dbd3652ddcc7_1 e = .recorded ↔ e.scope check_dbd3652ddcc7_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_dbd3652ddcc7_1 e = .yes ∧ e.record check_dbd3652ddcc7_1.action = .yes ∧
      e.follows check_dbd3652ddcc7_1.basis check_dbd3652ddcc7_1.action = .yes :=
  recorded_iff check_dbd3652ddcc7_1 e
example : tests check_dbd3652ddcc7_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fb45a030d0
原文节选
第一条（节选）　根据《中华人民共和国农业技术推广法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_793b1d32662b_1 : Rule :=
  ⟨"根据《中华人民共和国农业技术推广法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_793b1d32662b_1 (e : Evidence) :
    review check_793b1d32662b_1 e = .recorded ↔ e.scope check_793b1d32662b_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_793b1d32662b_1 e = .yes ∧ e.record check_793b1d32662b_1.action = .yes ∧
      e.follows check_793b1d32662b_1.basis check_793b1d32662b_1.action = .yes :=
  recorded_iff check_793b1d32662b_1 e
example : tests check_793b1d32662b_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b2d285094159
原文节选
第一条（节选）　根据《中华人民共和国城市居民委员会组织法》的规定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_ec663dc1983d_1 : Rule :=
  ⟨"根据《中华人民共和国城市居民委员会组织法》的规定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_ec663dc1983d_1 (e : Evidence) :
    review check_ec663dc1983d_1 e = .recorded ↔ e.scope check_ec663dc1983d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ec663dc1983d_1 e = .yes ∧ e.record check_ec663dc1983d_1.action = .yes ∧
      e.follows check_ec663dc1983d_1.basis check_ec663dc1983d_1.action = .yes :=
  recorded_iff check_ec663dc1983d_1 e
example : tests check_ec663dc1983d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第一条（节选）　根据《中华人民共和国水土保持法》（以下简称《水土保持法》）和《中华人民共和国水土保持法实施条例》（以下简称《实施条例》），结合我省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_0ce113956418_1 : Rule :=
  ⟨"根据《中华人民共和国水土保持法》（以下简称《水土保持法》）和《中华人民共和国水土保持法实施条例》（以下简称《实施条例》），", .circumstance, "结合我省实际", "制定本办法"⟩
theorem rule_0ce113956418_1 (e : Evidence) :
    review check_0ce113956418_1 e = .recorded ↔ e.scope check_0ce113956418_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0ce113956418_1 e = .yes ∧ e.record check_0ce113956418_1.action = .yes ∧
      e.follows check_0ce113956418_1.basis check_0ce113956418_1.action = .yes :=
  recorded_iff check_0ce113956418_1 e
example : tests check_0ce113956418_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fb5eaa36f2e53
原文节选
第一条（节选）　为了深入贯彻习近平生态文明思想，保护、发展和合理利用野生植物资源，保护生物多样性，维护生态平衡，守护“植物王国”生态名片，筑牢国家西南生态安全屏障，建设生态文明，根据《中华人民共和国生态环境法典》、《中华人民共和国野生植物保护条例》等有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_e51433ff7a1e_1 : Rule :=
  ⟨"为了深入贯彻习近平生态文明思想，保护、发展和合理利用野生植物资源，保护生物多样性，维护生态平衡，守护“植物王国”生态名片，筑牢国家西南生态安全屏障，建设生态文明，根据《中华人民共和国生态环境法典》、《中华人民共和国野生植物保护条例》等有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_e51433ff7a1e_1 (e : Evidence) :
    review check_e51433ff7a1e_1 e = .recorded ↔ e.scope check_e51433ff7a1e_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e51433ff7a1e_1 e = .yes ∧ e.record check_e51433ff7a1e_1.action = .yes ∧
      e.follows check_e51433ff7a1e_1.basis check_e51433ff7a1e_1.action = .yes :=
  recorded_iff check_e51433ff7a1e_1 e
example : tests check_e51433ff7a1e_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第一条（节选）　根据《中华人民共和国防洪法》（以下简称《防洪法》），结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_2ad8874db37a_1 : Rule :=
  ⟨"根据《中华人民共和国防洪法》（以下简称《防洪法》），", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_2ad8874db37a_1 (e : Evidence) :
    review check_2ad8874db37a_1 e = .recorded ↔ e.scope check_2ad8874db37a_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2ad8874db37a_1 e = .yes ∧ e.record check_2ad8874db37a_1.action = .yes ∧
      e.follows check_2ad8874db37a_1.basis check_2ad8874db37a_1.action = .yes :=
  recorded_iff check_2ad8874db37a_1 e
example : tests check_2ad8874db37a_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第一条（节选）　为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会可持续发展，根据《中华人民共和国防震减灾法》和有关法律、法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_d4cbab675a47_1 : Rule :=
  ⟨"为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会可持续发展，根据《中华人民共和国防震减灾法》和有关法律、法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_d4cbab675a47_1 (e : Evidence) :
    review check_d4cbab675a47_1 e = .recorded ↔ e.scope check_d4cbab675a47_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d4cbab675a47_1 e = .yes ∧ e.record check_d4cbab675a47_1.action = .yes ∧
      e.follows check_d4cbab675a47_1.basis check_d4cbab675a47_1.action = .yes :=
  recorded_iff check_d4cbab675a47_1 e
example : tests check_d4cbab675a47_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《云南省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9582061e2d62
原文节选
第一条（节选）　为了保护陆生野生动物，拯救珍贵、濒危陆生野生动物，维护生物多样性和生态平衡，守护“动物王国”生态名片，筑牢国家西南生态安全屏障，建设生态文明，加快推进人与自然和谐共生的现代化，根据《中华人民共和国生态环境法典》、《中华人民共和国野生动物保护法》、《中华人民共和国陆生野生动物保护实施条例》等有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_70c04c95a4c5_1 : Rule :=
  ⟨"为了保护陆生野生动物，拯救珍贵、濒危陆生野生动物，维护生物多样性和生态平衡，守护“动物王国”生态名片，筑牢国家西南生态安全屏障，建设生态文明，加快推进人与自然和谐共生的现代化，根据《中华人民共和国生态环境法典》、《中华人民共和国野生动物保护法》、《中华人民共和国陆生野生动物保护实施条例》等有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_70c04c95a4c5_1 (e : Evidence) :
    review check_70c04c95a4c5_1 e = .recorded ↔ e.scope check_70c04c95a4c5_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_70c04c95a4c5_1 e = .yes ∧ e.record check_70c04c95a4c5_1.action = .yes ∧
      e.follows check_70c04c95a4c5_1.basis check_70c04c95a4c5_1.action = .yes :=
  recorded_iff check_70c04c95a4c5_1 e
example : tests check_70c04c95a4c5_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
