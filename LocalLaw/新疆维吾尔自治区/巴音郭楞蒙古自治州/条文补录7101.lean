import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第一条（节选）　为了规范自治州人民代表大会及其常务委员会立法活动，完善立法程序，提高立法质量和效率，发挥立法的引领和推动作用，保障和发展社会主义民主，全面推进依法治州，建设法治巴州，根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等有关法律、法规的规定，结合自治州实际，制定本条例。
并列立法目的与制定依据
-/
def check_995ca5643240_1 : Rule :=
  ⟨"规范自治州人民代表大会及其常务委员会立法活动", "完善立法程序", ["提高立法质量和效率", "发挥立法的引领和推动作用", "保障和发展社会主义民主", "全面推进依法治州", "建设法治巴州"], (some "根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等有关法律、法规的规定"), (some "结合自治州实际")⟩
theorem rule_995ca5643240_1 (e : Evidence) :
    review check_995ca5643240_1 e = .allSupported ↔ aligned check_995ca5643240_1 e :=
  allSupported_iff check_995ca5643240_1 e
example : tests check_995ca5643240_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第一条（节选）　为了规范自治州人民代表大会会议程序，提高议事质量和效率，根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律规定，结合自治州人民代表大会工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_ff1f610a09ca_1 : Rule :=
  ⟨"规范自治州人民代表大会会议程序", "提高议事质量和效率", [], (some "根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律规定"), (some "结合自治州人民代表大会工作实际")⟩
theorem rule_ff1f610a09ca_1 (e : Evidence) :
    review check_ff1f610a09ca_1 e = .allSupported ↔ aligned check_ff1f610a09ca_1 e :=
  allSupported_iff check_ff1f610a09ca_1 e
example : tests check_ff1f610a09ca_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017699a319d72d11
原文节选
第一条（节选）　为了保护和改善博斯腾湖水质，防治水污染，保护博斯腾湖水生态，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律、法规，结合巴音郭楞蒙古自治州（以下简称自治州）实际，制定本条例。
并列立法目的与制定依据
-/
def check_a6f8fc744702_1 : Rule :=
  ⟨"保护和改善博斯腾湖水质", "防治水污染", ["保护博斯腾湖水生态", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律、法规"), (some "结合巴音郭楞蒙古自治州（以下简称自治州）实际")⟩
theorem rule_a6f8fc744702_1 (e : Evidence) :
    review check_a6f8fc744702_1 e = .allSupported ↔ aligned check_a6f8fc744702_1 e :=
  allSupported_iff check_a6f8fc744702_1 e
example : tests check_a6f8fc744702_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f221a975f0246
原文节选
第一条（节选）　为了加强塔里木胡杨国家级自然保护区（以下简称保护区）的建设和管理，保护自然生态环境和合理利用自然资源，实现可持续发展，依据《中华人民共和国自然保护区条例》和有关法律、法规，结合自治州实际，制定本条例。
并列立法目的与制定依据
-/
def check_587681fe5ce2_1 : Rule :=
  ⟨"加强塔里木胡杨国家级自然保护区（以下简称保护区）的建设和管理", "保护自然生态环境和合理利用自然资源", ["实现可持续发展"], (some "依据《中华人民共和国自然保护区条例》和有关法律、法规"), (some "结合自治州实际")⟩
theorem rule_587681fe5ce2_1 (e : Evidence) :
    review check_587681fe5ce2_1 e = .allSupported ↔ aligned check_587681fe5ce2_1 e :=
  allSupported_iff check_587681fe5ce2_1 e
example : tests check_587681fe5ce2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
