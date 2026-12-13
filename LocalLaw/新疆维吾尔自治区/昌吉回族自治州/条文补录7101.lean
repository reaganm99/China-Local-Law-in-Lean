import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第一条（节选）　为了规范自治州人民代表大会及其常务委员会立法活动，完善立法程序，提高立法质量和效率，发挥立法的引领和推动作用，根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》，结合自治州实际，制定本条例。
并列立法目的与制定依据
-/
def check_5618bb46c001_1 : Rule :=
  ⟨"规范自治州人民代表大会及其常务委员会立法活动", "完善立法程序", ["提高立法质量和效率", "发挥立法的引领和推动作用"], (some "根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》"), (some "结合自治州实际")⟩
theorem rule_5618bb46c001_1 (e : Evidence) :
    review check_5618bb46c001_1 e = .allSupported ↔ aligned check_5618bb46c001_1 e :=
  allSupported_iff check_5618bb46c001_1 e
example : tests check_5618bb46c001_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第一条（节选）　为了规范自治州人民代表大会会议程序，提高议事效率，根据宪法、地方组织法等有关法律规定，结合自治州实际，制定本规则。
并列立法目的与制定依据
-/
def check_6c7a4130b23d_1 : Rule :=
  ⟨"规范自治州人民代表大会会议程序", "提高议事效率", [], (some "根据宪法、地方组织法等有关法律规定"), (some "结合自治州实际")⟩
theorem rule_6c7a4130b23d_1 (e : Evidence) :
    review check_6c7a4130b23d_1 e = .allSupported ↔ aligned check_6c7a4130b23d_1 e :=
  allSupported_iff check_6c7a4130b23d_1 e
example : tests check_6c7a4130b23d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
原文节选
第一条（节选）　为加强天山天池风景名胜区管理和服务，有效保护和合理利用风景名胜区资源，推动生态文明建设与文旅产业协同发展，促进天山天池风景名胜区高水平保护与高质量发展，根据有关法律、法规，结合天山天池风景名胜区实际，制定本条例。
并列立法目的与制定依据
-/
def check_0ca042374963_1 : Rule :=
  ⟨"加强天山天池风景名胜区管理和服务", "有效保护和合理利用风景名胜区资源", ["推动生态文明建设与文旅产业协同发展", "促进天山天池风景名胜区高水平保护与高质量发展"], (some "根据有关法律、法规"), (some "结合天山天池风景名胜区实际")⟩
theorem rule_0ca042374963_1 (e : Evidence) :
    review check_0ca042374963_1 e = .allSupported ↔ aligned check_0ca042374963_1 e :=
  allSupported_iff check_0ca042374963_1 e
example : tests check_0ca042374963_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
