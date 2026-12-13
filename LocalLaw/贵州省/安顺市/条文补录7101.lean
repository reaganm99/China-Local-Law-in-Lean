import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文节选
第一条（节选）　为了保护亚鲁王非物质文化遗产，弘扬亚鲁王优秀的传统文化，促进亚鲁王非物质文化遗产传承利用，根据《中华人民共和国非物质文化遗产法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4ffdf117a502_1 : Rule :=
  ⟨"保护亚鲁王非物质文化遗产", "弘扬亚鲁王优秀的传统文化", ["促进亚鲁王非物质文化遗产传承利用"], (some "根据《中华人民共和国非物质文化遗产法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_4ffdf117a502_1 (e : Evidence) :
    review check_4ffdf117a502_1 e = .allSupported ↔ aligned check_4ffdf117a502_1 e :=
  allSupported_iff check_4ffdf117a502_1 e
example : tests check_4ffdf117a502_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文节选
第一条（节选）　为了加强农村公路的建设、管理，促进农村公路事业高质量融合发展，推动乡村振兴，根据《中华人民共和国公路法》《公路安全保护条例》《贵州省公路条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_561d2a8daa56_1 : Rule :=
  ⟨"加强农村公路的建设、管理", "促进农村公路事业高质量融合发展", ["推动乡村振兴"], (some "根据《中华人民共和国公路法》《公路安全保护条例》《贵州省公路条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_561d2a8daa56_1 (e : Evidence) :
    review check_561d2a8daa56_1 e = .allSupported ↔ aligned check_561d2a8daa56_1 e :=
  allSupported_iff check_561d2a8daa56_1 e
example : tests check_561d2a8daa56_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第一条（节选）　为了规范地方立法活动，发挥立法的引领和推动作用，提高立法质量，维护法制统一，全面推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《贵州省地方立法条例》和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f014f29b09b3_1 : Rule :=
  ⟨"规范地方立法活动", "发挥立法的引领和推动作用", ["提高立法质量", "维护法制统一", "全面推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《贵州省地方立法条例》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_f014f29b09b3_1 (e : Evidence) :
    review check_f014f29b09b3_1 e = .allSupported ↔ aligned check_f014f29b09b3_1 e :=
  allSupported_iff check_f014f29b09b3_1 e
example : tests check_f014f29b09b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安顺市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcccc0043919
原文节选
第一条（节选）　为了规范旅游市场秩序，保障旅游者、旅游经营者及相关从业人员的合法权益，加快建设一流旅游城市，促进旅游业高质量发展，根据《中华人民共和国旅游法》和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8aa33b648334_1 : Rule :=
  ⟨"规范旅游市场秩序", "保障旅游者、旅游经营者及相关从业人员的合法权益", ["加快建设一流旅游城市", "促进旅游业高质量发展"], (some "根据《中华人民共和国旅游法》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_8aa33b648334_1 (e : Evidence) :
    review check_8aa33b648334_1 e = .allSupported ↔ aligned check_8aa33b648334_1 e :=
  allSupported_iff check_8aa33b648334_1 e
example : tests check_8aa33b648334_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文节选
第一条（节选）　为了加强村寨规划、建设和管理，改善农村人居环境，促进乡村振兴，建设生态宜居美丽村寨，根据《中华人民共和国土地管理法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e20c5a812fd7_1 : Rule :=
  ⟨"加强村寨规划、建设和管理", "改善农村人居环境", ["促进乡村振兴", "建设生态宜居美丽村寨"], (some "根据《中华人民共和国土地管理法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_e20c5a812fd7_1 (e : Evidence) :
    review check_e20c5a812fd7_1 e = .allSupported ↔ aligned check_e20c5a812fd7_1 e :=
  allSupported_iff check_e20c5a812fd7_1 e
example : tests check_e20c5a812fd7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安顺市黄果树旅游景区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87c46f3769a5
原文节选
第一条（节选）　为了促进黄果树旅游景区建设，保护和合理利用旅游资源，推动旅游业高质量发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e8b59fe22a8a_1 : Rule :=
  ⟨"促进黄果树旅游景区建设", "保护和合理利用旅游资源", ["推动旅游业高质量发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_e8b59fe22a8a_1 (e : Evidence) :
    review check_e8b59fe22a8a_1 e = .allSupported ↔ aligned check_e8b59fe22a8a_1 e :=
  allSupported_iff check_e8b59fe22a8a_1 e
example : tests check_e8b59fe22a8a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
