import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第一条（节选）　为了加强中小学校、幼儿园规划、建设的管理，促进教育事业健康发展，根据《中华人民共和国教育法》《中华人民共和国义务教育法》《中华人民共和国城乡规划法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cd641ea89486_1 : Rule :=
  ⟨"加强中小学校、幼儿园规划、建设的管理", "促进教育事业健康发展", [], (some "根据《中华人民共和国教育法》《中华人民共和国义务教育法》《中华人民共和国城乡规划法》等法律法规"), (some "结合本市实际")⟩
theorem rule_cd641ea89486_1 (e : Evidence) :
    review check_cd641ea89486_1 e = .allSupported ↔ aligned check_cd641ea89486_1 e :=
  allSupported_iff check_cd641ea89486_1 e
example : tests check_cd641ea89486_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第一条（节选）　为了规范本市地方立法活动，提高地方立法质量和效率，发挥立法的引领和推动作用，根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《福建省人民代表大会及其常务委员会立法条例》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2653133ec44d_1 : Rule :=
  ⟨"规范本市地方立法活动", "提高地方立法质量和效率", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《福建省人民代表大会及其常务委员会立法条例》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_2653133ec44d_1 (e : Evidence) :
    review check_2653133ec44d_1 e = .allSupported ↔ aligned check_2653133ec44d_1 e :=
  allSupported_iff check_2653133ec44d_1 e
example : tests check_2653133ec44d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第一条（节选）　为了加强历史文化名城保护与管理，传承和弘扬优秀历史文化，促进历史文化保护传承与城乡建设融合发展，根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》、《历史文化名城名镇名村保护条例》和《福建省历史文化名城名镇名村和传统村落保护条例》、《福建省传统风貌建筑保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_13d559671429_1 : Rule :=
  ⟨"加强历史文化名城保护与管理", "传承和弘扬优秀历史文化", ["促进历史文化保护传承与城乡建设融合发展"], (some "根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》、《历史文化名城名镇名村保护条例》和《福建省历史文化名城名镇名村和传统村落保护条例》、《福建省传统风貌建筑保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_13d559671429_1 (e : Evidence) :
    review check_13d559671429_1 e = .allSupported ↔ aligned check_13d559671429_1 e :=
  allSupported_iff check_13d559671429_1 e
example : tests check_13d559671429_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文节选
第一条（节选）　为了促进城市园林绿化事业发展，改善城市生态环境，提高人居环境质量，建设美丽莆田，根据《城市绿化条例》、《福建省城市园林绿化管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_11ff289ebeb2_1 : Rule :=
  ⟨"促进城市园林绿化事业发展", "改善城市生态环境", ["提高人居环境质量", "建设美丽莆田"], (some "根据《城市绿化条例》、《福建省城市园林绿化管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_11ff289ebeb2_1 (e : Evidence) :
    review check_11ff289ebeb2_1 e = .allSupported ↔ aligned check_11ff289ebeb2_1 e :=
  allSupported_iff check_11ff289ebeb2_1 e
example : tests check_11ff289ebeb2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《莆田市城市生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
原文节选
第一条（节选）　为了加强城市生态绿心保护，发挥生态安全保障和生态系统服务功能，优化城市空间结构，推进生态文明建设，促进经济社会可持续发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f705b891eeef_1 : Rule :=
  ⟨"加强城市生态绿心保护", "发挥生态安全保障和生态系统服务功能", ["优化城市空间结构", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f705b891eeef_1 (e : Evidence) :
    review check_f705b891eeef_1 e = .allSupported ↔ aligned check_f705b891eeef_1 e :=
  allSupported_iff check_f705b891eeef_1 e
example : tests check_f705b891eeef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文节选
第一条（节选）　为了加强山体保护，改善生态环境，建设生态文明，促进人与自然和谐发展，根据有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d4e72af1d765_1 : Rule :=
  ⟨"加强山体保护", "改善生态环境", ["建设生态文明", "促进人与自然和谐发展"], (some "根据有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_d4e72af1d765_1 (e : Evidence) :
    review check_d4e72af1d765_1 e = .allSupported ↔ aligned check_d4e72af1d765_1 e :=
  allSupported_iff check_d4e72af1d765_1 e
example : tests check_d4e72af1d765_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第一条（节选）　为了加强木兰溪流域保护，推进生态文明建设，促进经济社会可持续发展，实现人与自然和谐共生，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e0ba4add2a02_1 : Rule :=
  ⟨"加强木兰溪流域保护", "推进生态文明建设", ["促进经济社会可持续发展", "实现人与自然和谐共生"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e0ba4add2a02_1 (e : Evidence) :
    review check_e0ba4add2a02_1 e = .allSupported ↔ aligned check_e0ba4add2a02_1 e :=
  allSupported_iff check_e0ba4add2a02_1 e
example : tests check_e0ba4add2a02_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文节选
第一条（节选）　为了加强湄洲岛的保护管理，合理利用湄洲岛的自然资源和文化资源，根据有关法律、法规，制定本条例。
并列立法目的与制定依据
-/
def check_684a47b083b5_1 : Rule :=
  ⟨"加强湄洲岛的保护管理", "合理利用湄洲岛的自然资源和文化资源", [], (some "根据有关法律、法规"), none⟩
theorem rule_684a47b083b5_1 (e : Evidence) :
    review check_684a47b083b5_1 e = .allSupported ↔ aligned check_684a47b083b5_1 e :=
  allSupported_iff check_684a47b083b5_1 e
example : tests check_684a47b083b5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《莆田市莆仙戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21bfbb410f03
原文节选
第一条（节选）　为了弘扬优秀传统文化，促进社会主义精神文明建设，加强莆仙戏的保护传承，根据《中华人民共和国非物质文化遗产法》《福建省非物质文化遗产条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_17ec0f94fb37_1 : Rule :=
  ⟨"弘扬优秀传统文化", "促进社会主义精神文明建设", ["加强莆仙戏的保护传承"], (some "根据《中华人民共和国非物质文化遗产法》《福建省非物质文化遗产条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_17ec0f94fb37_1 (e : Evidence) :
    review check_17ec0f94fb37_1 e = .allSupported ↔ aligned check_17ec0f94fb37_1 e :=
  allSupported_iff check_17ec0f94fb37_1 e
example : tests check_17ec0f94fb37_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
