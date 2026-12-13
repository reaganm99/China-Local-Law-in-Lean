import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会立法活动，提高立法质量和效率，发挥立法的引领和推动作用，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》的有关规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_14fac2b78656_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会立法活动", "提高立法质量和效率", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》的有关规定"), (some "结合本市实际")⟩
theorem rule_14fac2b78656_1 (e : Evidence) :
    review check_14fac2b78656_1 e = .allSupported ↔ aligned check_14fac2b78656_1 e :=
  allSupported_iff check_14fac2b78656_1 e
example : tests check_14fac2b78656_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文节选
第一条（节选）　为了加强本市停车场的规划、建设、使用及监督管理，优化停车场资源统筹利用，构建有序安全的停车环境，促进城市交通协调发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_be880f346a46_1 : Rule :=
  ⟨"加强本市停车场的规划、建设、使用及监督管理", "优化停车场资源统筹利用", ["构建有序安全的停车环境", "促进城市交通协调发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_be880f346a46_1 (e : Evidence) :
    review check_be880f346a46_1 e = .allSupported ↔ aligned check_be880f346a46_1 e :=
  allSupported_iff check_be880f346a46_1 e
example : tests check_be880f346a46_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《中卫市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd
原文节选
第一条（节选）　为了加强清水河流域协同保护，推进流域综合治理，促进黄河流域生态保护和高质量发展，根据《中华人民共和国黄河保护法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0c516cd0c8c6_1 : Rule :=
  ⟨"加强清水河流域协同保护", "推进流域综合治理", ["促进黄河流域生态保护和高质量发展"], (some "根据《中华人民共和国黄河保护法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0c516cd0c8c6_1 (e : Evidence) :
    review check_0c516cd0c8c6_1 e = .allSupported ↔ aligned check_0c516cd0c8c6_1 e :=
  allSupported_iff check_0c516cd0c8c6_1 e
example : tests check_0c516cd0c8c6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
