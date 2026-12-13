import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会立法活动，提高立法质量和效率，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》的有关规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_de56739a2c3a_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会立法活动", "提高立法质量和效率", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》的有关规定"), (some "结合本市实际")⟩
theorem rule_de56739a2c3a_1 (e : Evidence) :
    review check_de56739a2c3a_1 e = .allSupported ↔ aligned check_de56739a2c3a_1 e :=
  allSupported_iff check_de56739a2c3a_1 e
example : tests check_de56739a2c3a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文节选
第一条（节选）　为了加强停车场规划、建设、使用和管理，规范停车秩序，改善和优化停车环境，提升城市宜居质量，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_566527715ce2_1 : Rule :=
  ⟨"加强停车场规划、建设、使用和管理", "规范停车秩序", ["改善和优化停车环境", "提升城市宜居质量"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_566527715ce2_1 (e : Evidence) :
    review check_566527715ce2_1 e = .allSupported ↔ aligned check_566527715ce2_1 e :=
  allSupported_iff check_566527715ce2_1 e
example : tests check_566527715ce2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第一条（节选）　为了加强城乡容貌和环境卫生治理，营造干净整洁、生态宜居的城乡环境，促进城乡文明建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0ed34c737008_1 : Rule :=
  ⟨"加强城乡容貌和环境卫生治理", "营造干净整洁、生态宜居的城乡环境", ["促进城乡文明建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0ed34c737008_1 (e : Evidence) :
    review check_0ed34c737008_1 e = .allSupported ↔ aligned check_0ed34c737008_1 e :=
  allSupported_iff check_0ed34c737008_1 e
example : tests check_0ed34c737008_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第一条（节选）　为了加强和规范村庄规划管理，建设宜居宜业美丽村庄，促进乡村振兴，根据《中华人民共和国城乡规划法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d03d68c0bed9_1 : Rule :=
  ⟨"加强和规范村庄规划管理", "建设宜居宜业美丽村庄", ["促进乡村振兴"], (some "根据《中华人民共和国城乡规划法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d03d68c0bed9_1 (e : Evidence) :
    review check_d03d68c0bed9_1 e = .allSupported ↔ aligned check_d03d68c0bed9_1 e :=
  allSupported_iff check_d03d68c0bed9_1 e
example : tests check_d03d68c0bed9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吴忠市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
原文节选
第一条（节选）　为了加强海绵城市建设管理，修复城市水生态、涵养水资源，增强城市防洪排涝减灾和水资源收集利用能力，促进城市建设与生态系统和谐发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_437c84a13893_1 : Rule :=
  ⟨"加强海绵城市建设管理", "修复城市水生态、涵养水资源", ["增强城市防洪排涝减灾和水资源收集利用能力", "促进城市建设与生态系统和谐发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_437c84a13893_1 (e : Evidence) :
    review check_437c84a13893_1 e = .allSupported ↔ aligned check_437c84a13893_1 e :=
  allSupported_iff check_437c84a13893_1 e
example : tests check_437c84a13893_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吴忠市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187
原文节选
第一条（节选）　为了加强清水河流域协同保护，推进流域综合治理，促进黄河流域生态保护和高质量发展，根据《中华人民共和国黄河保护法》等有关法律、行政法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_53c37b4b4f46_1 : Rule :=
  ⟨"加强清水河流域协同保护", "推进流域综合治理", ["促进黄河流域生态保护和高质量发展"], (some "根据《中华人民共和国黄河保护法》等有关法律、行政法规"), (some "结合实际")⟩
theorem rule_53c37b4b4f46_1 (e : Evidence) :
    review check_53c37b4b4f46_1 e = .allSupported ↔ aligned check_53c37b4b4f46_1 e :=
  allSupported_iff check_53c37b4b4f46_1 e
example : tests check_53c37b4b4f46_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第一条（节选）　为了加强红色文化遗址保护，促进红色文化资源合理利用，传承红色基因，弘扬社会主义核心价值观，根据《中华人民共和国文物保护法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7dbe70dc532a_1 : Rule :=
  ⟨"加强红色文化遗址保护", "促进红色文化资源合理利用", ["传承红色基因", "弘扬社会主义核心价值观"], (some "根据《中华人民共和国文物保护法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7dbe70dc532a_1 (e : Evidence) :
    review check_7dbe70dc532a_1 e = .allSupported ↔ aligned check_7dbe70dc532a_1 e :=
  allSupported_iff check_7dbe70dc532a_1 e
example : tests check_7dbe70dc532a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
