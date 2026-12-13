import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第一条（节选）　为了充分发挥市场在资源配置中的决定性作用，更好发挥政府作用，着力创造更加公平、更有活力的市场环境，推动经济高质量发展，根据《优化营商环境条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_04431e27f7f3_1 : Rule :=
  ⟨"充分发挥市场在资源配置中的决定性作用", "更好发挥政府作用", ["着力创造更加公平、更有活力的市场环境", "推动经济高质量发展"], (some "根据《优化营商环境条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_04431e27f7f3_1 (e : Evidence) :
    review check_04431e27f7f3_1 e = .allSupported ↔ aligned check_04431e27f7f3_1 e :=
  allSupported_iff check_04431e27f7f3_1 e
example : tests check_04431e27f7f3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阳江市公园绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37
原文节选
第一条（节选）　为了加强本市公园绿地规划、建设和保护，提升公园绿地管理水平，改善人居环境，推进生态文明建设，根据《城市绿化条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_556298360920_1 : Rule :=
  ⟨"加强本市公园绿地规划、建设和保护", "提升公园绿地管理水平", ["改善人居环境", "推进生态文明建设"], (some "根据《城市绿化条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_556298360920_1 (e : Evidence) :
    review check_556298360920_1 e = .allSupported ↔ aligned check_556298360920_1 e :=
  allSupported_iff check_556298360920_1 e
example : tests check_556298360920_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阳江市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f2bd3a1f0e1d
原文节选
第一条（节选）　为了规范农村生活垃圾管理，控制污染，保护和改善农村生态环境，建设美丽乡村，根据《中华人民共和国环境保护法》《中华人民共和国固体废物污染环境防治法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_aa080c3b1eb4_1 : Rule :=
  ⟨"规范农村生活垃圾管理", "控制污染", ["保护和改善农村生态环境", "建设美丽乡村"], (some "根据《中华人民共和国环境保护法》《中华人民共和国固体废物污染环境防治法》等法律法规"), (some "结合本市实际")⟩
theorem rule_aa080c3b1eb4_1 (e : Evidence) :
    review check_aa080c3b1eb4_1 e = .allSupported ↔ aligned check_aa080c3b1eb4_1 e :=
  allSupported_iff check_aa080c3b1eb4_1 e
example : tests check_aa080c3b1eb4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_39c4f781ddd1_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等法律法规"), (some "结合本市实际")⟩
theorem rule_39c4f781ddd1_1 (e : Evidence) :
    review check_39c4f781ddd1_1 e = .allSupported ↔ aligned check_39c4f781ddd1_1 e :=
  allSupported_iff check_39c4f781ddd1_1 e
example : tests check_39c4f781ddd1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阳江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab5466a561e3
原文节选
第一条（节选）　为了加强城市生活垃圾分类管理，防治污染，保护和改善人居环境，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》、《城市市容和环境卫生管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_adb7afb56c52_1 : Rule :=
  ⟨"加强城市生活垃圾分类管理", "防治污染", ["保护和改善人居环境", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》、《城市市容和环境卫生管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_adb7afb56c52_1 (e : Evidence) :
    review check_adb7afb56c52_1 e = .allSupported ↔ aligned check_adb7afb56c52_1 e :=
  allSupported_iff check_adb7afb56c52_1 e
example : tests check_adb7afb56c52_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阳江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8
原文节选
第一条（节选）　为了有效防治扬尘污染，保护和改善大气环境，保障公众健康，推进生态文明建设，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d72094e7abe1_1 : Rule :=
  ⟨"有效防治扬尘污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等法律法规"), (some "结合本市实际")⟩
theorem rule_d72094e7abe1_1 (e : Evidence) :
    review check_d72094e7abe1_1 e = .allSupported ↔ aligned check_d72094e7abe1_1 e :=
  allSupported_iff check_d72094e7abe1_1 e
example : tests check_d72094e7abe1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阳江市春砂仁保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b5f7ea56951
原文节选
第一条（节选）　为了加强春砂仁保护，推动春砂仁产业高质量发展，传承和弘扬春砂仁文化，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d2e7cee29fa4_1 : Rule :=
  ⟨"加强春砂仁保护", "推动春砂仁产业高质量发展", ["传承和弘扬春砂仁文化"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_d2e7cee29fa4_1 (e : Evidence) :
    review check_d2e7cee29fa4_1 e = .allSupported ↔ aligned check_d2e7cee29fa4_1 e :=
  allSupported_iff check_d2e7cee29fa4_1 e
example : tests check_d2e7cee29fa4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阳江市水产养殖尾水污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194ded876aa037b
原文节选
第一条（节选）　为了防治水产养殖尾水污染，保护和改善环境，保障水产品质量安全，维护公众健康，促进水产养殖业可持续发展，根据《中华人民共和国环境保护法》、《中华人民共和国水污染防治法》、《中华人民共和国海洋环境保护法》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_9c88f3b46281_1 : Rule :=
  ⟨"防治水产养殖尾水污染", "保护和改善环境", ["保障水产品质量安全", "维护公众健康", "促进水产养殖业可持续发展"], (some "根据《中华人民共和国环境保护法》、《中华人民共和国水污染防治法》、《中华人民共和国海洋环境保护法》等法律法规"), (some "结合本市实际")⟩
theorem rule_9c88f3b46281_1 (e : Evidence) :
    review check_9c88f3b46281_1 e = .allSupported ↔ aligned check_9c88f3b46281_1 e :=
  allSupported_iff check_9c88f3b46281_1 e
example : tests check_9c88f3b46281_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阳江市漠阳江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9212f8b6946
原文节选
第一条（节选）　为了保护和改善漠阳江流域水质，防治水污染，保护水生态，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_324fa73f4996_1 : Rule :=
  ⟨"保护和改善漠阳江流域水质", "防治水污染", ["保护水生态", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律法规"), (some "结合本市实际")⟩
theorem rule_324fa73f4996_1 (e : Evidence) :
    review check_324fa73f4996_1 e = .allSupported ↔ aligned check_324fa73f4996_1 e :=
  allSupported_iff check_324fa73f4996_1 e
example : tests check_324fa73f4996_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阳江市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
原文节选
第一条（节选）　为了防治畜禽养殖污染，加强畜禽养殖废弃物的综合利用与无害化处理，保护和改善生态环境，保障公众身体健康，促进畜禽养殖业可持续健康发展，根据《中华人民共和国环境保护法》、《中华人民共和国畜牧法》、《畜禽规模养殖污染防治条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7819ce498627_1 : Rule :=
  ⟨"防治畜禽养殖污染", "加强畜禽养殖废弃物的综合利用与无害化处理", ["保护和改善生态环境", "保障公众身体健康", "促进畜禽养殖业可持续健康发展"], (some "根据《中华人民共和国环境保护法》、《中华人民共和国畜牧法》、《畜禽规模养殖污染防治条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_7819ce498627_1 (e : Evidence) :
    review check_7819ce498627_1 e = .allSupported ↔ aligned check_7819ce498627_1 e :=
  allSupported_iff check_7819ce498627_1 e
example : tests check_7819ce498627_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阳江市石望铸钱遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb72908aa1763
原文节选
第一条（节选）　为了加强对石望铸钱遗址的保护，传承和弘扬中华优秀历史文化，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e518e128b07e_1 : Rule :=
  ⟨"加强对石望铸钱遗址的保护", "传承和弘扬中华优秀历史文化", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_e518e128b07e_1 (e : Evidence) :
    review check_e518e128b07e_1 e = .allSupported ↔ aligned check_e518e128b07e_1 e :=
  allSupported_iff check_e518e128b07e_1 e
example : tests check_e518e128b07e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
