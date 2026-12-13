import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《惠州市供电设施管理和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2691a209b6
原文节选
第一条（节选）　为了加强和规范供电设施管理，提升供电服务质量，保障社会公共利益和用户合法权益，推动本市经济社会高质量发展，根据《中华人民共和国电力法》、《电力设施保护条例》、《电力供应与使用条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8f5ab9f310b9_1 : Rule :=
  ⟨"加强和规范供电设施管理", "提升供电服务质量", ["保障社会公共利益和用户合法权益", "推动本市经济社会高质量发展"], (some "根据《中华人民共和国电力法》、《电力设施保护条例》、《电力供应与使用条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_8f5ab9f310b9_1 (e : Evidence) :
    review check_8f5ab9f310b9_1 e = .allSupported ↔ aligned check_8f5ab9f310b9_1 e :=
  allSupported_iff check_8f5ab9f310b9_1 e
example : tests check_8f5ab9f310b9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第一条（节选）　为了规范本市立法活动，提高立法质量，发挥立法的引领和推动作用，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7ec086671e9d_1 : Rule :=
  ⟨"规范本市立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》"), (some "结合本市实际")⟩
theorem rule_7ec086671e9d_1 (e : Evidence) :
    review check_7ec086671e9d_1 e = .allSupported ↔ aligned check_7ec086671e9d_1 e :=
  allSupported_iff check_7ec086671e9d_1 e
example : tests check_7ec086671e9d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文节选
第一条（节选）　为了加强本市历史文化名城的保护与管理，传承和弘扬优秀历史文化，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_635bac02ae35_1 : Rule :=
  ⟨"加强本市历史文化名城的保护与管理", "传承和弘扬优秀历史文化", [], (some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_635bac02ae35_1 (e : Evidence) :
    review check_635bac02ae35_1 e = .allSupported ↔ aligned check_635bac02ae35_1 e :=
  allSupported_iff check_635bac02ae35_1 e
example : tests check_635bac02ae35_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文节选
第一条（节选）　为了加强市容和环境卫生管理，创造整洁、优美、文明、宜居的城市环境，保障人民群众身体健康，根据《城市市容和环境卫生管理条例》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7ad360d7d3af_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "创造整洁、优美、文明、宜居的城市环境", ["保障人民群众身体健康"], (some "根据《城市市容和环境卫生管理条例》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_7ad360d7d3af_1 (e : Evidence) :
    review check_7ad360d7d3af_1 e = .allSupported ↔ aligned check_7ad360d7d3af_1 e :=
  allSupported_iff check_7ad360d7d3af_1 e
example : tests check_7ad360d7d3af_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《惠州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b1de3f45fe6
原文节选
第一条（节选）　为了有效防治扬尘污染，保护和改善环境，保障公众健康，推进生态文明建设，根据《中华人民共和国生态环境法典》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_48f6f62d7d98_1 : Rule :=
  ⟨"有效防治扬尘污染", "保护和改善环境", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合本市实际")⟩
theorem rule_48f6f62d7d98_1 (e : Evidence) :
    review check_48f6f62d7d98_1 e = .allSupported ↔ aligned check_48f6f62d7d98_1 e :=
  allSupported_iff check_48f6f62d7d98_1 e
example : tests check_48f6f62d7d98_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文节选
第一条（节选）　为了加强罗浮山风景名胜区的管理，有效保护和合理利用风景名胜资源，根据《风景名胜区条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2f0eb137315d_1 : Rule :=
  ⟨"加强罗浮山风景名胜区的管理", "有效保护和合理利用风景名胜资源", [], (some "根据《风景名胜区条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2f0eb137315d_1 (e : Evidence) :
    review check_2f0eb137315d_1 e = .allSupported ↔ aligned check_2f0eb137315d_1 e :=
  allSupported_iff check_2f0eb137315d_1 e
example : tests check_2f0eb137315d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《惠州市西枝江水系水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b18305163e8
原文节选
第一条（节选）　为了防治水污染，保护西枝江水系水质，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0faa1de155e8_1 : Rule :=
  ⟨"防治水污染", "保护西枝江水系水质", ["推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合本市实际")⟩
theorem rule_0faa1de155e8_1 (e : Evidence) :
    review check_0faa1de155e8_1 e = .allSupported ↔ aligned check_0faa1de155e8_1 e :=
  allSupported_iff check_0faa1de155e8_1 e
example : tests check_0faa1de155e8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《惠州西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a
原文节选
第一条（节选）　为了加强惠州西湖风景名胜区的保护和管理，科学合理利用风景名胜资源，根据《风景名胜区条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ac2da1bd71ad_1 : Rule :=
  ⟨"加强惠州西湖风景名胜区的保护和管理", "科学合理利用风景名胜资源", [], (some "根据《风景名胜区条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_ac2da1bd71ad_1 (e : Evidence) :
    review check_ac2da1bd71ad_1 e = .allSupported ↔ aligned check_ac2da1bd71ad_1 e :=
  allSupported_iff check_ac2da1bd71ad_1 e
example : tests check_ac2da1bd71ad_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
