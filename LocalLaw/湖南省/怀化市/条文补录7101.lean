import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第一条（节选）　为了规范地方立法活动，提高地方立法质量，维护社会主义法制的统一，发挥立法的引领和推动作用，全面推进法治怀化建设，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国立法法》的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_11f709295a9f_1 : Rule :=
  ⟨"规范地方立法活动", "提高地方立法质量", ["维护社会主义法制的统一", "发挥立法的引领和推动作用", "全面推进法治怀化建设"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国立法法》的规定"), (some "结合本市实际")⟩
theorem rule_11f709295a9f_1 (e : Evidence) :
    review check_11f709295a9f_1 e = .allSupported ↔ aligned check_11f709295a9f_1 e :=
  allSupported_iff check_11f709295a9f_1 e
example : tests check_11f709295a9f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《怀化市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfdc4c2d0566
原文节选
第一条（节选）　为了加强传统村落保护，传承优秀文化遗产，合理利用传统村落资源，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d9d0476b263e_1 : Rule :=
  ⟨"加强传统村落保护", "传承优秀文化遗产", ["合理利用传统村落资源"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_d9d0476b263e_1 (e : Evidence) :
    review check_d9d0476b263e_1 e = .allSupported ↔ aligned check_d9d0476b263e_1 e :=
  allSupported_iff check_d9d0476b263e_1 e
example : tests check_d9d0476b263e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文节选
第一条（节选）　为了加强城市公园的规划、建设和管理，促进城市公园健康发展，改善城市生态和人居环境，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_946653ca0774_1 : Rule :=
  ⟨"加强城市公园的规划、建设和管理", "促进城市公园健康发展", ["改善城市生态和人居环境"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_946653ca0774_1 (e : Evidence) :
    review check_946653ca0774_1 e = .allSupported ↔ aligned check_946653ca0774_1 e :=
  allSupported_iff check_946653ca0774_1 e
example : tests check_946653ca0774_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美、宜居、文明的城市环境，根据《中华人民共和国生态环境法典》、国务院《城市市容和环境卫生管理条例》、《湖南省城市综合管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4aadcdb051c4_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、宜居、文明的城市环境", [], (some "根据《中华人民共和国生态环境法典》、国务院《城市市容和环境卫生管理条例》、《湖南省城市综合管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4aadcdb051c4_1 (e : Evidence) :
    review check_4aadcdb051c4_1 e = .allSupported ↔ aligned check_4aadcdb051c4_1 e :=
  allSupported_iff check_4aadcdb051c4_1 e
example : tests check_4aadcdb051c4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《怀化市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b20aa41d4ef6
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承和弘扬中华传统美德，提升公民文明素养和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_14cdf8b422bc_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "传承和弘扬中华传统美德", ["提升公民文明素养和社会文明程度"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_14cdf8b422bc_1 (e : Evidence) :
    review check_14cdf8b422bc_1 e = .allSupported ↔ aligned check_14cdf8b422bc_1 e :=
  allSupported_iff check_14cdf8b422bc_1 e
example : tests check_14cdf8b422bc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文节选
第一条（节选）　为了加强机动车停车治理，规范停车秩序，改善停车环境与道路通行状况，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_30470bf9a6cb_1 : Rule :=
  ⟨"加强机动车停车治理", "规范停车秩序", ["改善停车环境与道路通行状况"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_30470bf9a6cb_1 (e : Evidence) :
    review check_30470bf9a6cb_1 e = .allSupported ↔ aligned check_30470bf9a6cb_1 e :=
  allSupported_iff check_30470bf9a6cb_1 e
example : tests check_30470bf9a6cb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《怀化市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a7724d3f25bb
原文节选
第一条（节选）　为了加强村庄规划和村民建房的管理，改善人居环境，建设生态美丽村庄，促进农村经济社会发展和乡村振兴，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b4ed4de3f226_1 : Rule :=
  ⟨"加强村庄规划和村民建房的管理", "改善人居环境", ["建设生态美丽村庄", "促进农村经济社会发展和乡村振兴"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_b4ed4de3f226_1 (e : Evidence) :
    review check_b4ed4de3f226_1 e = .allSupported ↔ aligned check_b4ed4de3f226_1 e :=
  allSupported_iff check_b4ed4de3f226_1 e
example : tests check_b4ed4de3f226_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
