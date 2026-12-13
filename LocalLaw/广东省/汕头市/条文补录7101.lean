import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文节选
第一条（节选）　为了加强专利保护和管理，鼓励发明创造，推动发明创造的应用，提高自主创新能力，促进科学技术进步和经济社会发展，根据《中华人民共和国专利法》《中华人民共和国专利法实施细则》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6ee21cddb671_1 : Rule :=
  ⟨"加强专利保护和管理", "鼓励发明创造", ["推动发明创造的应用", "提高自主创新能力", "促进科学技术进步和经济社会发展"], (some "根据《中华人民共和国专利法》《中华人民共和国专利法实施细则》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6ee21cddb671_1 (e : Evidence) :
    review check_6ee21cddb671_1 e = .allSupported ↔ aligned check_6ee21cddb671_1 e :=
  allSupported_iff check_6ee21cddb671_1 e
example : tests check_6ee21cddb671_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕头市人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb
原文节选
第一条（节选）　为了规范立法听证活动，促进立法工作的民主化和科学化，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国立法法》的规定，结合汕头市的实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_273e78f1c4f8_1 : Rule :=
  ⟨"规范立法听证活动", "促进立法工作的民主化和科学化", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国立法法》的规定"), (some "结合汕头市的实际情况")⟩
theorem rule_273e78f1c4f8_1 (e : Evidence) :
    review check_273e78f1c4f8_1 e = .allSupported ↔ aligned check_273e78f1c4f8_1 e :=
  allSupported_iff check_273e78f1c4f8_1 e
example : tests check_273e78f1c4f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第一条（节选）　为保障和规范市人民代表大会常务委员会（以下简称常务委员会）依法行使职权，坚持和完善人民代表大会制度，保证人民当家作主，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律的规定，结合工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_bc010170df86_1 : Rule :=
  ⟨"保障和规范市人民代表大会常务委员会（以下简称常务委员会）依法行使职权", "坚持和完善人民代表大会制度", ["保证人民当家作主"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律的规定"), (some "结合工作实际")⟩
theorem rule_bc010170df86_1 (e : Evidence) :
    review check_bc010170df86_1 e = .allSupported ↔ aligned check_bc010170df86_1 e :=
  allSupported_iff check_bc010170df86_1 e
example : tests check_bc010170df86_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕头市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a
原文节选
第一条（节选）　为了防治噪声污染，保障公众健康，保护和改善生活环境，推进生态文明建设，促进经济和社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5c10fbd45c80_1 : Rule :=
  ⟨"防治噪声污染", "保障公众健康", ["保护和改善生活环境", "推进生态文明建设", "促进经济和社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5c10fbd45c80_1 (e : Evidence) :
    review check_5c10fbd45c80_1 e = .allSupported ↔ aligned check_5c10fbd45c80_1 e :=
  allSupported_iff check_5c10fbd45c80_1 e
example : tests check_5c10fbd45c80_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第一条（节选）　为加强城市供水用水管理，保障城市供水用水安全，维护用户和供水企业合法权益，促进节约用水，根据《中华人民共和国水法》、《城市供水条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1483ca679844_1 : Rule :=
  ⟨"加强城市供水用水管理", "保障城市供水用水安全", ["维护用户和供水企业合法权益", "促进节约用水"], (some "根据《中华人民共和国水法》、《城市供水条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1483ca679844_1 (e : Evidence) :
    review check_1483ca679844_1 e = .allSupported ↔ aligned check_1483ca679844_1 e :=
  allSupported_iff check_1483ca679844_1 e
example : tests check_1483ca679844_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文节选
第一条（节选）　为了加强城市市容环境卫生管理，创造整洁、有序、优美、宜居的城市环境，促进精神文明和生态文明建设，提高城市品质和人民生活质量，根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e05c9160648f_1 : Rule :=
  ⟨"加强城市市容环境卫生管理", "创造整洁、有序、优美、宜居的城市环境", ["促进精神文明和生态文明建设", "提高城市品质和人民生活质量"], (some "根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_e05c9160648f_1 (e : Evidence) :
    review check_e05c9160648f_1 e = .allSupported ↔ aligned check_e05c9160648f_1 e :=
  allSupported_iff check_e05c9160648f_1 e
example : tests check_e05c9160648f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕头市基础教育投入保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
原文节选
第一条（节选）　为了保障基础教育投入，促进基础教育事业的发展，根据《中华人民共和国教育法》、《中华人民共和国义务教育法》以及其他有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_807c81afc841_1 : Rule :=
  ⟨"保障基础教育投入", "促进基础教育事业的发展", [], (some "根据《中华人民共和国教育法》、《中华人民共和国义务教育法》以及其他有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_807c81afc841_1 (e : Evidence) :
    review check_807c81afc841_1 e = .allSupported ↔ aligned check_807c81afc841_1 e :=
  allSupported_iff check_807c81afc841_1 e
example : tests check_807c81afc841_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第一条（节选）　为加强城市市政设施管理，保障市政设施完好，充分发挥市政设施的功能，促进城市经济和社会发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cd6c3d1270a5_1 : Rule :=
  ⟨"加强城市市政设施管理", "保障市政设施完好", ["充分发挥市政设施的功能", "促进城市经济和社会发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_cd6c3d1270a5_1 (e : Evidence) :
    review check_cd6c3d1270a5_1 e = .allSupported ↔ aligned check_cd6c3d1270a5_1 e :=
  allSupported_iff check_cd6c3d1270a5_1 e
example : tests check_cd6c3d1270a5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕头市旅游资源保护和开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3
原文节选
第一条（节选）　为保护和合理开发利用旅游资源，促进旅游业的可持续发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_80080adb45c9_1 : Rule :=
  ⟨"保护和合理开发利用旅游资源", "促进旅游业的可持续发展", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_80080adb45c9_1 (e : Evidence) :
    review check_80080adb45c9_1 e = .allSupported ↔ aligned check_80080adb45c9_1 e :=
  allSupported_iff check_80080adb45c9_1 e
example : tests check_80080adb45c9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第一条（节选）　为加强殡葬管理，保护和节约土地、森林资源，保障殡葬改革的顺利进行，促进社会主义物质文明、精神文明建设和经济社会协调发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f739e30f605d_1 : Rule :=
  ⟨"加强殡葬管理", "保护和节约土地、森林资源", ["保障殡葬改革的顺利进行", "促进社会主义物质文明、精神文明建设和经济社会协调发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_f739e30f605d_1 (e : Evidence) :
    review check_f739e30f605d_1 e = .allSupported ↔ aligned check_f739e30f605d_1 e :=
  allSupported_iff check_f739e30f605d_1 e
example : tests check_f739e30f605d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
原文节选
第一条（节选）　为了加强河湖治理管护，推进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《广东省河道管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_41ed45dc8920_1 : Rule :=
  ⟨"加强河湖治理管护", "推进生态文明建设", [], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《广东省河道管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_41ed45dc8920_1 (e : Evidence) :
    review check_41ed45dc8920_1 e = .allSupported ↔ aligned check_41ed45dc8920_1 e :=
  allSupported_iff check_41ed45dc8920_1 e
example : tests check_41ed45dc8920_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第一条（节选）　为保障电力生产和建设的顺利进行，维护公共安全，促进经济社会发展，根据《中华人民共和国电力法》、《电力设施保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_efe8b96558f0_1 : Rule :=
  ⟨"保障电力生产和建设的顺利进行", "维护公共安全", ["促进经济社会发展"], (some "根据《中华人民共和国电力法》、《电力设施保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_efe8b96558f0_1 (e : Evidence) :
    review check_efe8b96558f0_1 e = .allSupported ↔ aligned check_efe8b96558f0_1 e :=
  allSupported_iff check_efe8b96558f0_1 e
example : tests check_efe8b96558f0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第一条（节选）　为规范本市立法活动，健全立法制度，提高立法质量，发挥立法的引领和推动作用，保障和发展社会主义民主，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国立法法》（以下称立法法），结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_93fd6904b1ab_1 : Rule :=
  ⟨"规范本市立法活动", "健全立法制度", ["提高立法质量", "发挥立法的引领和推动作用", "保障和发展社会主义民主"], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国立法法》（以下称立法法）"), (some "结合本市实际")⟩
theorem rule_93fd6904b1ab_1 (e : Evidence) :
    review check_93fd6904b1ab_1 e = .allSupported ↔ aligned check_93fd6904b1ab_1 e :=
  allSupported_iff check_93fd6904b1ab_1 e
example : tests check_93fd6904b1ab_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第一条（节选）　为了加强练江流域水污染防治，推进生态文明建设，促进区域经济社会可持续发展，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1a86ba00de2b_1 : Rule :=
  ⟨"加强练江流域水污染防治", "推进生态文明建设", ["促进区域经济社会可持续发展", "实现人与自然和谐共生"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1a86ba00de2b_1 (e : Evidence) :
    review check_1a86ba00de2b_1 e = .allSupported ↔ aligned check_1a86ba00de2b_1 e :=
  allSupported_iff check_1a86ba00de2b_1 e
example : tests check_1a86ba00de2b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第一条（节选）　为鼓励和规范青年志愿服务活动，保障青年志愿服务组织、青年志愿者和服务对象的合法权益，促进青年志愿服务事业发展，推动和谐社会建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5c67d4ab7ea2_1 : Rule :=
  ⟨"鼓励和规范青年志愿服务活动", "保障青年志愿服务组织、青年志愿者和服务对象的合法权益", ["促进青年志愿服务事业发展", "推动和谐社会建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5c67d4ab7ea2_1 (e : Evidence) :
    review check_5c67d4ab7ea2_1 e = .allSupported ↔ aligned check_5c67d4ab7ea2_1 e :=
  allSupported_iff check_5c67d4ab7ea2_1 e
example : tests check_5c67d4ab7ea2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
