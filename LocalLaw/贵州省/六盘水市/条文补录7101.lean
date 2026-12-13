import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《六盘水市乌蒙大草原景区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c29f6f6c3f96
原文节选
第一条（节选）　为了加强盘州市坡上草原风景名胜区乌蒙大草原景区管理，有效保护和合理利用风景名胜资源，促进风景名胜区可持续发展，根据《风景名胜区条例》《贵州省风景名胜区条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_68ce973a0821_1 : Rule :=
  ⟨"加强盘州市坡上草原风景名胜区乌蒙大草原景区管理", "有效保护和合理利用风景名胜资源", ["促进风景名胜区可持续发展"], (some "根据《风景名胜区条例》《贵州省风景名胜区条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_68ce973a0821_1 (e : Evidence) :
    review check_68ce973a0821_1 e = .allSupported ↔ aligned check_68ce973a0821_1 e :=
  allSupported_iff check_68ce973a0821_1 e
example : tests check_68ce973a0821_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《六盘水市六枝河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06611698d149d
原文节选
第一条（节选）　为了加强六枝河保护，防治水污染，改善水环境，根据《中华人民共和国生态环境法典》《中华人民共和国水法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e150380bf383_1 : Rule :=
  ⟨"加强六枝河保护", "防治水污染", ["改善水环境"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国水法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_e150380bf383_1 (e : Evidence) :
    review check_e150380bf383_1 e = .allSupported ↔ aligned check_e150380bf383_1 e :=
  allSupported_iff check_e150380bf383_1 e
example : tests check_e150380bf383_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第一条（节选）　为了规范地方立法活动，适应经济社会发展和进一步全面深化改革的要求，发挥立法的引领和推动作用，全面推进依法治市，维护法制统一，提高立法质量，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《贵州省地方立法条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d653614b330a_1 : Rule :=
  ⟨"规范地方立法活动", "适应经济社会发展和进一步全面深化改革的要求", ["发挥立法的引领和推动作用", "全面推进依法治市", "维护法制统一", "提高立法质量"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《贵州省地方立法条例》"), (some "结合本市实际")⟩
theorem rule_d653614b330a_1 (e : Evidence) :
    review check_d653614b330a_1 e = .allSupported ↔ aligned check_d653614b330a_1 e :=
  allSupported_iff check_d653614b330a_1 e
example : tests check_d653614b330a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第一条（节选）　为了加强生活垃圾分类管理，提高生活垃圾减量化、资源化、无害化水平，促进生态文明建设和经济社会高质量发展，根据《中华人民共和国生态环境法典》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_df16c6745c49_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "提高生活垃圾减量化、资源化、无害化水平", ["促进生态文明建设和经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_df16c6745c49_1 (e : Evidence) :
    review check_df16c6745c49_1 e = .allSupported ↔ aligned check_df16c6745c49_1 e :=
  allSupported_iff check_df16c6745c49_1 e
example : tests check_df16c6745c49_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《六盘水市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06613adbe6d67
原文节选
第一条（节选）　为了防治机动车和非道路移动机械排气污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1967c8443af3_1 : Rule :=
  ⟨"防治机动车和非道路移动机械排气污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_1967c8443af3_1 (e : Evidence) :
    review check_1967c8443af3_1 e = .allSupported ↔ aligned check_1967c8443af3_1 e :=
  allSupported_iff check_1967c8443af3_1 e
example : tests check_1967c8443af3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第一条（节选）　为了加强村寨规划管理，建设美丽宜居乡村，促进乡村振兴，统筹城乡改革和发展，根据《中华人民共和国城乡规划法》《贵州省城乡规划条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_772b33a82ed0_1 : Rule :=
  ⟨"加强村寨规划管理", "建设美丽宜居乡村", ["促进乡村振兴", "统筹城乡改革和发展"], (some "根据《中华人民共和国城乡规划法》《贵州省城乡规划条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_772b33a82ed0_1 (e : Evidence) :
    review check_772b33a82ed0_1 e = .allSupported ↔ aligned check_772b33a82ed0_1 e :=
  allSupported_iff check_772b33a82ed0_1 e
example : tests check_772b33a82ed0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第一条（节选）　为了加强水城河的水体、设施和景观保护，改善城市生态环境，提升城市功能，促进城市可持续发展，根据《中华人民共和国生态环境法典》《中华人民共和国水法》《中华人民共和国河道管理条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_39885dfe01e3_1 : Rule :=
  ⟨"加强水城河的水体、设施和景观保护", "改善城市生态环境", ["提升城市功能", "促进城市可持续发展"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国水法》《中华人民共和国河道管理条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_39885dfe01e3_1 (e : Evidence) :
    review check_39885dfe01e3_1 e = .allSupported ↔ aligned check_39885dfe01e3_1 e :=
  allSupported_iff check_39885dfe01e3_1 e
example : tests check_39885dfe01e3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《六盘水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f003c2701dbf
原文节选
第一条（节选）　为了规范海绵城市建设管理，保护和改善城市生态环境，修复城市水生态、涵养水资源，增强城市防洪排涝能力，促进人与自然和谐发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e478f5c14a75_1 : Rule :=
  ⟨"规范海绵城市建设管理", "保护和改善城市生态环境", ["修复城市水生态、涵养水资源", "增强城市防洪排涝能力", "促进人与自然和谐发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_e478f5c14a75_1 (e : Evidence) :
    review check_e478f5c14a75_1 e = .allSupported ↔ aligned check_e478f5c14a75_1 e :=
  allSupported_iff check_e478f5c14a75_1 e
example : tests check_e478f5c14a75_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文节选
第一条（节选）　为了加强集中式饮用水水源的保护和管理，防治饮用水水源污染，保障饮用水安全，根据《中华人民共和国生态环境法典》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_057b76f6d51c_1 : Rule :=
  ⟨"加强集中式饮用水水源的保护和管理", "防治饮用水水源污染", ["保障饮用水安全"], (some "根据《中华人民共和国生态环境法典》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_057b76f6d51c_1 (e : Evidence) :
    review check_057b76f6d51c_1 e = .allSupported ↔ aligned check_057b76f6d51c_1 e :=
  allSupported_iff check_057b76f6d51c_1 e
example : tests check_057b76f6d51c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《六盘水市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0661538062426
原文节选
第一条（节选）　为了加强对六盘水市韭菜坪景区的保护和资源的合理利用，促进区域协同发展，根据《中华人民共和国生态环境法典》《风景名胜区条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d6174c76a2a0_1 : Rule :=
  ⟨"加强对六盘水市韭菜坪景区的保护和资源的合理利用", "促进区域协同发展", [], (some "根据《中华人民共和国生态环境法典》《风景名胜区条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_d6174c76a2a0_1 (e : Evidence) :
    review check_d6174c76a2a0_1 e = .allSupported ↔ aligned check_d6174c76a2a0_1 e :=
  allSupported_iff check_d6174c76a2a0_1 e
example : tests check_d6174c76a2a0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
