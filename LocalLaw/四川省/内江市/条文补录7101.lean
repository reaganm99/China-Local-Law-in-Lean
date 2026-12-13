import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第一条（节选）　为了规范内江市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《四川省人民代表大会及其常务委员会立法条例》等法律、法规，结合内江市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0ce8f41ab7e1_1 : Rule :=
  ⟨"规范内江市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《四川省人民代表大会及其常务委员会立法条例》等法律、法规"), (some "结合内江市实际")⟩
theorem rule_0ce8f41ab7e1_1 (e : Evidence) :
    review check_0ce8f41ab7e1_1 e = .allSupported ↔ aligned check_0ce8f41ab7e1_1 e :=
  allSupported_iff check_0ce8f41ab7e1_1 e
example : tests check_0ce8f41ab7e1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第一条（节选）　为了持续优化营商环境，维护市场主体合法权益，服务成渝地区双城经济圈建设，促进内江经济社会高质量发展，根据《中华人民共和国民营经济促进法》、国务院《优化营商环境条例》、《四川省优化营商环境条例》等法律、法规，结合内江市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8dd29563165c_1 : Rule :=
  ⟨"持续优化营商环境", "维护市场主体合法权益", ["服务成渝地区双城经济圈建设", "促进内江经济社会高质量发展"], (some "根据《中华人民共和国民营经济促进法》、国务院《优化营商环境条例》、《四川省优化营商环境条例》等法律、法规"), (some "结合内江市实际")⟩
theorem rule_8dd29563165c_1 (e : Evidence) :
    review check_8dd29563165c_1 e = .allSupported ↔ aligned check_8dd29563165c_1 e :=
  allSupported_iff check_8dd29563165c_1 e
example : tests check_8dd29563165c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内江市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9
原文节选
第一条（节选）　为了规范城区农贸市场建设和管理，提升农贸市场服务水平，促进农贸市场健康发展，根据有关法律、法规，结合内江市实际，制定本条例。
并列立法目的与制定依据
-/
def check_28c996611771_1 : Rule :=
  ⟨"规范城区农贸市场建设和管理", "提升农贸市场服务水平", ["促进农贸市场健康发展"], (some "根据有关法律、法规"), (some "结合内江市实际")⟩
theorem rule_28c996611771_1 (e : Evidence) :
    review check_28c996611771_1 e = .allSupported ↔ aligned check_28c996611771_1 e :=
  allSupported_iff check_28c996611771_1 e
example : tests check_28c996611771_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造和维护整洁、优美、文明、和谐、宜居的城市环境，根据《城市市容和环境卫生管理条例》《四川省城乡环境综合治理条例》等有关法律、法规的规定，结合内江市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3a2a65458642_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造和维护整洁、优美、文明、和谐、宜居的城市环境", [], (some "根据《城市市容和环境卫生管理条例》《四川省城乡环境综合治理条例》等有关法律、法规的规定"), (some "结合内江市实际")⟩
theorem rule_3a2a65458642_1 (e : Evidence) :
    review check_3a2a65458642_1 e = .allSupported ↔ aligned check_3a2a65458642_1 e :=
  allSupported_iff check_3a2a65458642_1 e
example : tests check_3a2a65458642_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内江市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42
原文节选
第一条（节选）　为了规范海绵城市建设管理，保护和改善城市生态环境，促进人与自然和谐共生，根据有关法律法规，结合内江市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d9e259300634_1 : Rule :=
  ⟨"规范海绵城市建设管理", "保护和改善城市生态环境", ["促进人与自然和谐共生"], (some "根据有关法律法规"), (some "结合内江市实际")⟩
theorem rule_d9e259300634_1 (e : Evidence) :
    review check_d9e259300634_1 e = .allSupported ↔ aligned check_d9e259300634_1 e :=
  allSupported_iff check_d9e259300634_1 e
example : tests check_d9e259300634_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内江市甜城湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
原文节选
第一条（节选）　为了加强甜城湖的保护与管理，促进其可持续发展，根据《中华人民共和国生态环境法典》等有关法律、法规的规定，结合内江市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5df02355e17d_1 : Rule :=
  ⟨"加强甜城湖的保护与管理", "促进其可持续发展", [], (some "根据《中华人民共和国生态环境法典》等有关法律、法规的规定"), (some "结合内江市实际")⟩
theorem rule_5df02355e17d_1 (e : Evidence) :
    review check_5df02355e17d_1 e = .allSupported ↔ aligned check_5df02355e17d_1 e :=
  allSupported_iff check_5df02355e17d_1 e
example : tests check_5df02355e17d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内江市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
原文节选
第一条（节选）　为了加强生活垃圾管理，实行生活垃圾分类制度，改善人居环境，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》等有关法律、法规，结合内江市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d0bb90d4f38e_1 : Rule :=
  ⟨"加强生活垃圾管理", "实行生活垃圾分类制度", ["改善人居环境", "促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等有关法律、法规"), (some "结合内江市实际")⟩
theorem rule_d0bb90d4f38e_1 (e : Evidence) :
    review check_d0bb90d4f38e_1 e = .allSupported ↔ aligned check_d0bb90d4f38e_1 e :=
  allSupported_iff check_d0bb90d4f38e_1 e
example : tests check_d0bb90d4f38e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
