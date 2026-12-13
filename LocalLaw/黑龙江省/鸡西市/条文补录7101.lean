import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第一条（节选）　为了规范地方立法活动，提高地方性法规质量，发挥立法的引领、推动和保障作用，全面推进依法治市，根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《黑龙江省人民代表大会及其常务委员会立法条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e95efa563557_1 : Rule :=
  ⟨"规范地方立法活动", "提高地方性法规质量", ["发挥立法的引领、推动和保障作用", "全面推进依法治市"], (some "根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《黑龙江省人民代表大会及其常务委员会立法条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_e95efa563557_1 (e : Evidence) :
    review check_e95efa563557_1 e = .allSupported ↔ aligned check_e95efa563557_1 e :=
  allSupported_iff check_e95efa563557_1 e
example : tests check_e95efa563557_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鸡西市城市二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
原文节选
第一条（节选）　为规范和加强城市二次供水管理，保障城市用水质量和安全，根据《城市供水条例》、《黑龙江省生活饮用水卫生监督管理条例》等法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8bd34c755d81_1 : Rule :=
  ⟨"规范和加强城市二次供水管理", "保障城市用水质量和安全", [], (some "根据《城市供水条例》、《黑龙江省生活饮用水卫生监督管理条例》等法规"), (some "结合本市实际")⟩
theorem rule_8bd34c755d81_1 (e : Evidence) :
    review check_8bd34c755d81_1 e = .allSupported ↔ aligned check_8bd34c755d81_1 e :=
  allSupported_iff check_8bd34c755d81_1 e
example : tests check_8bd34c755d81_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美、文明、和谐的城市环境，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d944cdefc289_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、文明、和谐的城市环境", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_d944cdefc289_1 (e : Evidence) :
    review check_d944cdefc289_1 e = .allSupported ↔ aligned check_d944cdefc289_1 e :=
  allSupported_iff check_d944cdefc289_1 e
example : tests check_d944cdefc289_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鸡西市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8
原文节选
第一条（节选）　为了防治煤矸石污染环境，促进煤矸石综合利用，推动绿色低碳发展，建设生态文明，根据生态环境领域有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4ebd1e790f6a_1 : Rule :=
  ⟨"防治煤矸石污染环境", "促进煤矸石综合利用", ["推动绿色低碳发展", "建设生态文明"], (some "根据生态环境领域有关法律法规"), (some "结合本市实际")⟩
theorem rule_4ebd1e790f6a_1 (e : Evidence) :
    review check_4ebd1e790f6a_1 e = .allSupported ↔ aligned check_4ebd1e790f6a_1 e :=
  allSupported_iff check_4ebd1e790f6a_1 e
example : tests check_4ebd1e790f6a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鸡西市防御雷电灾害管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d225125c01bef
原文节选
第一条（节选）　为防御雷电灾害，保护人民群众生命财产安全，促进经济社会发展，根据《中华人民共和国气象法》《气象灾害防御条例》等法律、法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b8e60fc5a8aa_1 : Rule :=
  ⟨"防御雷电灾害", "保护人民群众生命财产安全", ["促进经济社会发展"], (some "根据《中华人民共和国气象法》《气象灾害防御条例》等法律、法规的有关规定"), (some "结合本市实际")⟩
theorem rule_b8e60fc5a8aa_1 (e : Evidence) :
    review check_b8e60fc5a8aa_1 e = .allSupported ↔ aligned check_b8e60fc5a8aa_1 e :=
  allSupported_iff check_b8e60fc5a8aa_1 e
example : tests check_b8e60fc5a8aa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
