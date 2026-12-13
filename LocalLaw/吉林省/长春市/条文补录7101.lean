import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第一条（节选）　为了加强净月潭风景名胜区（以下简称净月潭风景区）的管理，有效保护和合理利用风景名胜资源，根据有关法律、法规的规定，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_af72032b615f_1 : Rule :=
  ⟨"加强净月潭风景名胜区（以下简称净月潭风景区）的管理", "有效保护和合理利用风景名胜资源", [], (some "根据有关法律、法规的规定"), (some "结合实际")⟩
theorem rule_af72032b615f_1 (e : Evidence) :
    review check_af72032b615f_1 e = .allSupported ↔ aligned check_af72032b615f_1 e :=
  allSupported_iff check_af72032b615f_1 e
example : tests check_af72032b615f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文节选
第一条（节选）　为了保障专利权人和有关公民、法人以及其他组织的合法权益，鼓励发明创造，推动专利实施，促进科学技术进步和经济社会发展，根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》等法律、法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d78400280e99_1 : Rule :=
  ⟨"保障专利权人和有关公民、法人以及其他组织的合法权益", "鼓励发明创造", ["推动专利实施", "促进科学技术进步和经济社会发展"], (some "根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》等法律、法规的有关规定"), (some "结合本市实际")⟩
theorem rule_d78400280e99_1 (e : Evidence) :
    review check_d78400280e99_1 e = .allSupported ↔ aligned check_d78400280e99_1 e :=
  allSupported_iff check_d78400280e99_1 e
example : tests check_d78400280e99_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第一条（节选）　为了实施人才强市战略，充分发挥人才效能，激发人才创新创业活力，优化人才发展环境，促进人才事业发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fd0676113048_1 : Rule :=
  ⟨"实施人才强市战略", "充分发挥人才效能", ["激发人才创新创业活力", "优化人才发展环境", "促进人才事业发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_fd0676113048_1 (e : Evidence) :
    review check_fd0676113048_1 e = .allSupported ↔ aligned check_fd0676113048_1 e :=
  allSupported_iff check_fd0676113048_1 e
example : tests check_fd0676113048_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
原文节选
第一条（节选）　为了健全市人民代表大会专门委员会工作制度，保障和规范其依法行使职权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律、法规，结合本市实际，制定本规则。
并列立法目的与制定依据
-/
def check_0aaffe2a5415_1 : Rule :=
  ⟨"健全市人民代表大会专门委员会工作制度", "保障和规范其依法行使职权", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0aaffe2a5415_1 (e : Evidence) :
    review check_0aaffe2a5415_1 e = .allSupported ↔ aligned check_0aaffe2a5415_1 e :=
  allSupported_iff check_0aaffe2a5415_1 e
example : tests check_0aaffe2a5415_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140188243ee0bb74e1
原文节选
第一条（节选）　为了健全市人民代表大会常务委员会主任会议工作制度，保障和规范其依法行使职权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律、法规，结合本市实际，制定本规则。
并列立法目的与制定依据
-/
def check_9cd8f479527a_1 : Rule :=
  ⟨"健全市人民代表大会常务委员会主任会议工作制度", "保障和规范其依法行使职权", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9cd8f479527a_1 (e : Evidence) :
    review check_9cd8f479527a_1 e = .allSupported ↔ aligned check_9cd8f479527a_1 e :=
  allSupported_iff check_9cd8f479527a_1 e
example : tests check_9cd8f479527a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第一条（节选）　为了健全市人民代表大会常务委员会的议事程序，保障和规范其行使职权，根据宪法以及《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律、法规，结合本市实际，制定本规则。
并列立法目的与制定依据
-/
def check_9873515ea450_1 : Rule :=
  ⟨"健全市人民代表大会常务委员会的议事程序", "保障和规范其行使职权", [], (some "根据宪法以及《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9873515ea450_1 (e : Evidence) :
    review check_9873515ea450_1 e = .allSupported ↔ aligned check_9873515ea450_1 e :=
  allSupported_iff check_9873515ea450_1 e
example : tests check_9873515ea450_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b
原文节选
第一条（节选）　为了加强对企业负担的监督管理，改善企业的生产经营环境，维护企业的合法权益，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b9d7096a1780_1 : Rule :=
  ⟨"加强对企业负担的监督管理", "改善企业的生产经营环境", ["维护企业的合法权益"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_b9d7096a1780_1 (e : Evidence) :
    review check_b9d7096a1780_1 e = .allSupported ↔ aligned check_b9d7096a1780_1 e :=
  allSupported_iff check_b9d7096a1780_1 e
example : tests check_b9d7096a1780_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市伊通河城区段管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f
原文节选
第一条（节选）　为加强伊通河长春市城区段的管理，保障城市防洪安全，改善城市生态环境，发挥河道的综合效能，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e9fe6c53d35b_1 : Rule :=
  ⟨"加强伊通河长春市城区段的管理", "保障城市防洪安全", ["改善城市生态环境", "发挥河道的综合效能"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_e9fe6c53d35b_1 (e : Evidence) :
    review check_e9fe6c53d35b_1 e = .allSupported ↔ aligned check_e9fe6c53d35b_1 e :=
  allSupported_iff check_e9fe6c53d35b_1 e
example : tests check_e9fe6c53d35b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第一条（节选）　为了优化营商环境，培育壮大经营主体，维护经营主体合法权益，激发经营主体活力，推动经济社会高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_45549668c7df_1 : Rule :=
  ⟨"优化营商环境", "培育壮大经营主体", ["维护经营主体合法权益", "激发经营主体活力", "推动经济社会高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_45549668c7df_1 (e : Evidence) :
    review check_45549668c7df_1 e = .allSupported ↔ aligned check_45549668c7df_1 e :=
  allSupported_iff check_45549668c7df_1 e
example : tests check_45549668c7df_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文节选
第一条（节选）　为了加强住房公积金管理，维护住房公积金所有者的合法权益，促进城镇住房建设，提高城镇居民的居住水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d5befb561a8b_1 : Rule :=
  ⟨"加强住房公积金管理", "维护住房公积金所有者的合法权益", ["促进城镇住房建设", "提高城镇居民的居住水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d5befb561a8b_1 (e : Evidence) :
    review check_d5befb561a8b_1 e = .allSupported ↔ aligned check_d5befb561a8b_1 e :=
  allSupported_iff check_d5befb561a8b_1 e
example : tests check_d5befb561a8b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第一条（节选）　为了加强供水管理，保障供水安全，维护用户和供水企业的合法权益，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7b8391d0e3f8_1 : Rule :=
  ⟨"加强供水管理", "保障供水安全", ["维护用户和供水企业的合法权益"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_7b8391d0e3f8_1 (e : Evidence) :
    review check_7b8391d0e3f8_1 e = .allSupported ↔ aligned check_7b8391d0e3f8_1 e :=
  allSupported_iff check_7b8391d0e3f8_1 e
example : tests check_7b8391d0e3f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第一条（节选）　为促进全民健身活动的开展，增强人民体质，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a12901c45cbf_1 : Rule :=
  ⟨"促进全民健身活动的开展", "增强人民体质", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_a12901c45cbf_1 (e : Evidence) :
    review check_a12901c45cbf_1 e = .allSupported ↔ aligned check_a12901c45cbf_1 e :=
  allSupported_iff check_a12901c45cbf_1 e
example : tests check_a12901c45cbf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第一条（节选）　为了促进公园事业的发展，推进生态文明建设，提高人民群众的生活质量，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5dd8178d2b35_1 : Rule :=
  ⟨"促进公园事业的发展", "推进生态文明建设", ["提高人民群众的生活质量"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_5dd8178d2b35_1 (e : Evidence) :
    review check_5dd8178d2b35_1 e = .allSupported ↔ aligned check_5dd8178d2b35_1 e :=
  allSupported_iff check_5dd8178d2b35_1 e
example : tests check_5dd8178d2b35_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第一条（节选）　为了规范养老服务，完善养老服务体系，促进养老服务健康发展，更好保障老年人生活，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1f7058b70cb9_1 : Rule :=
  ⟨"规范养老服务", "完善养老服务体系", ["促进养老服务健康发展", "更好保障老年人生活"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1f7058b70cb9_1 (e : Evidence) :
    review check_1f7058b70cb9_1 e = .allSupported ↔ aligned check_1f7058b70cb9_1 e :=
  allSupported_iff check_1f7058b70cb9_1 e
example : tests check_1f7058b70cb9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第一条（节选）　为了加强农业技术推广工作，促进农业科研成果和实用技术尽快应用于农业生产，保障农业的发展，实现农业现代化，根据《中华人民共和国农业技术推广法》等有关法律、法规的规定，结合我市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f2cfa542b52f_1 : Rule :=
  ⟨"加强农业技术推广工作", "促进农业科研成果和实用技术尽快应用于农业生产", ["保障农业的发展", "实现农业现代化"], (some "根据《中华人民共和国农业技术推广法》等有关法律、法规的规定"), (some "结合我市实际")⟩
theorem rule_f2cfa542b52f_1 (e : Evidence) :
    review check_f2cfa542b52f_1 e = .allSupported ↔ aligned check_f2cfa542b52f_1 e :=
  allSupported_iff check_f2cfa542b52f_1 e
example : tests check_f2cfa542b52f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第一条（节选）　为加强农业机械管理，发挥农业机械作用，提高农业机械化水平，根据《中华人民共和国农业法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9a302beea501_1 : Rule :=
  ⟨"加强农业机械管理", "发挥农业机械作用", ["提高农业机械化水平"], (some "根据《中华人民共和国农业法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_9a302beea501_1 (e : Evidence) :
    review check_9a302beea501_1 e = .allSupported ↔ aligned check_9a302beea501_1 e :=
  allSupported_iff check_9a302beea501_1 e
example : tests check_9a302beea501_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
原文节选
第一条（节选）　为了加强农村供水管理，规范农村供水用水活动，维护供水用水双方的合法权益，保障农村供水安全，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6c3174938729_1 : Rule :=
  ⟨"加强农村供水管理", "规范农村供水用水活动", ["维护供水用水双方的合法权益", "保障农村供水安全"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6c3174938729_1 (e : Evidence) :
    review check_6c3174938729_1 e = .allSupported ↔ aligned check_6c3174938729_1 e :=
  allSupported_iff check_6c3174938729_1 e
example : tests check_6c3174938729_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第一条（节选）　为了保护和改善农村环境，建设美丽宜居乡村，促进经济、社会、生态协调发展，根据法律、法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b66879de6dcf_1 : Rule :=
  ⟨"保护和改善农村环境", "建设美丽宜居乡村", ["促进经济、社会、生态协调发展"], (some "根据法律、法规的有关规定"), (some "结合本市实际")⟩
theorem rule_b66879de6dcf_1 (e : Evidence) :
    review check_b66879de6dcf_1 e = .allSupported ↔ aligned check_b66879de6dcf_1 e :=
  allSupported_iff check_b66879de6dcf_1 e
example : tests check_b66879de6dcf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第一条（节选）　为了规范地方立法活动，完善地方立法程序，保证地方性法规质量，保障和发展社会主义民主，推进依法治市，根据宪法、地方组织法和立法法等有关法律规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_3808b0159140_1 : Rule :=
  ⟨"规范地方立法活动", "完善地方立法程序", ["保证地方性法规质量", "保障和发展社会主义民主", "推进依法治市"], (some "根据宪法、地方组织法和立法法等有关法律规定"), (some "结合本市实际")⟩
theorem rule_3808b0159140_1 (e : Evidence) :
    review check_3808b0159140_1 e = .allSupported ↔ aligned check_3808b0159140_1 e :=
  allSupported_iff check_3808b0159140_1 e
example : tests check_3808b0159140_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第一条（节选）　为了加强历史文化名城的保护和管理，传承和弘扬优秀历史文化，促进城乡建设与社会文化协调发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f7ea3c4dc2b8_1 : Rule :=
  ⟨"加强历史文化名城的保护和管理", "传承和弘扬优秀历史文化", ["促进城乡建设与社会文化协调发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f7ea3c4dc2b8_1 (e : Evidence) :
    review check_f7ea3c4dc2b8_1 e = .allSupported ↔ aligned check_f7ea3c4dc2b8_1 e :=
  allSupported_iff check_f7ea3c4dc2b8_1 e
example : tests check_f7ea3c4dc2b8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第一条（节选）　为了规范本市国有土地上房屋征收与补偿活动，维护公共利益，保障被征收房屋所有权人的合法权益，根据《国有土地上房屋征收与补偿条例》及有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_71d2fef7b361_1 : Rule :=
  ⟨"规范本市国有土地上房屋征收与补偿活动", "维护公共利益", ["保障被征收房屋所有权人的合法权益"], (some "根据《国有土地上房屋征收与补偿条例》及有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_71d2fef7b361_1 (e : Evidence) :
    review check_71d2fef7b361_1 e = .allSupported ↔ aligned check_71d2fef7b361_1 e :=
  allSupported_iff check_71d2fef7b361_1 e
example : tests check_71d2fef7b361_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文节选
第一条（节选）　为了加强地名管理，适应经济社会发展、对外交往、人民生活和文化传承的需要，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9a81fb0719e0_1 : Rule :=
  ⟨"加强地名管理", "适应经济社会发展、对外交往、人民生活和文化传承的需要", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9a81fb0719e0_1 (e : Evidence) :
    review check_9a81fb0719e0_1 e = .allSupported ↔ aligned check_9a81fb0719e0_1 e :=
  allSupported_iff check_9a81fb0719e0_1 e
example : tests check_9a81fb0719e0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第一条（节选）　为了提升城乡社区治理能力和水平，推进基层治理体系和治理能力现代化，形成共建共治共享的基层社会治理格局，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_913c11d90d70_1 : Rule :=
  ⟨"提升城乡社区治理能力和水平", "推进基层治理体系和治理能力现代化", ["形成共建共治共享的基层社会治理格局"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_913c11d90d70_1 (e : Evidence) :
    review check_913c11d90d70_1 e = .allSupported ↔ aligned check_913c11d90d70_1 e :=
  allSupported_iff check_913c11d90d70_1 e
example : tests check_913c11d90d70_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第一条（节选）　为了加强城乡规划管理，协调城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5152916e18a2_1 : Rule :=
  ⟨"加强城乡规划管理", "协调城乡空间布局", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5152916e18a2_1 (e : Evidence) :
    review check_5152916e18a2_1 e = .allSupported ↔ aligned check_5152916e18a2_1 e :=
  allSupported_iff check_5152916e18a2_1 e
example : tests check_5152916e18a2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第一条（节选）　为加强城市供热管理，规范供热市场秩序，保障热用户、供热经营企业和热源生产企业的合法权益，促进城市供热事业的健康发展，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_50454684dd2d_1 : Rule :=
  ⟨"加强城市供热管理", "规范供热市场秩序", ["保障热用户、供热经营企业和热源生产企业的合法权益", "促进城市供热事业的健康发展"], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_50454684dd2d_1 (e : Evidence) :
    review check_50454684dd2d_1 e = .allSupported ↔ aligned check_50454684dd2d_1 e :=
  allSupported_iff check_50454684dd2d_1 e
example : tests check_50454684dd2d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第一条（节选）　为了加强城市公共汽电车客运管理，规范城市公共汽电车客运市场秩序，保障运营安全，提高服务质量，促进城市公共汽电车客运事业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_73c706626289_1 : Rule :=
  ⟨"加强城市公共汽电车客运管理", "规范城市公共汽电车客运市场秩序", ["保障运营安全", "提高服务质量", "促进城市公共汽电车客运事业高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_73c706626289_1 (e : Evidence) :
    review check_73c706626289_1 e = .allSupported ↔ aligned check_73c706626289_1 e :=
  allSupported_iff check_73c706626289_1 e
example : tests check_73c706626289_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文节选
第一条（节选）　为加强本市客运出租汽车（以下简称出租汽车）管理，提高服务质量，保障乘客、用户和经营企业、个体业户及其从业人员的合法权益，促进城市公共交通事业发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8fad988accee_1 : Rule :=
  ⟨"加强本市客运出租汽车（以下简称出租汽车）管理", "提高服务质量", ["保障乘客、用户和经营企业、个体业户及其从业人员的合法权益", "促进城市公共交通事业发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_8fad988accee_1 (e : Evidence) :
    review check_8fad988accee_1 e = .allSupported ↔ aligned check_8fad988accee_1 e :=
  allSupported_iff check_8fad988accee_1 e
example : tests check_8fad988accee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文节选
第一条（节选）　为了加强城市建设档案管理，发挥城市建设档案在城市规划、建设、管理中的作用，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_36271675561a_1 : Rule :=
  ⟨"加强城市建设档案管理", "发挥城市建设档案在城市规划、建设、管理中的作用", [], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_36271675561a_1 (e : Evidence) :
    review check_36271675561a_1 e = .allSupported ↔ aligned check_36271675561a_1 e :=
  allSupported_iff check_36271675561a_1 e
example : tests check_36271675561a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第一条（节选）　为加强城市节约用水管理，合理开发、利用和保护水资源，促进国民经济和社会发展，保障城市人民生活，根据《中华人民共和国水法》和《城市节约用水管理规定》等法律、法规的规定，结合我市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fcab172d4a99_1 : Rule :=
  ⟨"加强城市节约用水管理", "合理开发、利用和保护水资源", ["促进国民经济和社会发展", "保障城市人民生活"], (some "根据《中华人民共和国水法》和《城市节约用水管理规定》等法律、法规的规定"), (some "结合我市实际")⟩
theorem rule_fcab172d4a99_1 (e : Evidence) :
    review check_fcab172d4a99_1 e = .allSupported ↔ aligned check_fcab172d4a99_1 e :=
  allSupported_iff check_fcab172d4a99_1 e
example : tests check_fcab172d4a99_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第一条（节选）　为了保障妇女的合法权益，促进男女平等和妇女全面发展，充分发挥妇女在全面建设社会主义现代化国家中的作用，弘扬社会主义核心价值观，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9f45e7c83c59_1 : Rule :=
  ⟨"保障妇女的合法权益", "促进男女平等和妇女全面发展", ["充分发挥妇女在全面建设社会主义现代化国家中的作用", "弘扬社会主义核心价值观"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9f45e7c83c59_1 (e : Evidence) :
    review check_9f45e7c83c59_1 e = .allSupported ↔ aligned check_9f45e7c83c59_1 e :=
  allSupported_iff check_9f45e7c83c59_1 e
example : tests check_9f45e7c83c59_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_df78ac8642fc_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_df78ac8642fc_1 (e : Evidence) :
    review check_df78ac8642fc_1 e = .allSupported ↔ aligned check_df78ac8642fc_1 e :=
  allSupported_iff check_df78ac8642fc_1 e
example : tests check_df78ac8642fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第一条（节选）　为加强本市客运出租汽车管理，提高服务质量，规范客运出租汽车市场秩序，保障乘客、客运出租汽车经营者及从业人员的合法权益，促进城市公共交通事业发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b03e8c085231_1 : Rule :=
  ⟨"加强本市客运出租汽车管理", "提高服务质量", ["规范客运出租汽车市场秩序", "保障乘客、客运出租汽车经营者及从业人员的合法权益", "促进城市公共交通事业发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b03e8c085231_1 (e : Evidence) :
    review check_b03e8c085231_1 e = .allSupported ↔ aligned check_b03e8c085231_1 e :=
  allSupported_iff check_b03e8c085231_1 e
example : tests check_b03e8c085231_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第一条（节选）　为保障少数民族的合法权益，维护和发展各民族的平等团结互助和谐的社会主义民族关系，促进各民族的共同繁荣，根据宪法和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0f14257b68c7_1 : Rule :=
  ⟨"保障少数民族的合法权益", "维护和发展各民族的平等团结互助和谐的社会主义民族关系", ["促进各民族的共同繁荣"], (some "根据宪法和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_0f14257b68c7_1 (e : Evidence) :
    review check_0f14257b68c7_1 e = .allSupported ↔ aligned check_0f14257b68c7_1 e :=
  allSupported_iff check_0f14257b68c7_1 e
example : tests check_0f14257b68c7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第一条（节选）　为了加强市容和环境卫生管理，创造整洁、优美的城市环境，促进城市文明建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_19bd959a2791_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "创造整洁、优美的城市环境", ["促进城市文明建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_19bd959a2791_1 (e : Evidence) :
    review check_19bd959a2791_1 e = .allSupported ↔ aligned check_19bd959a2791_1 e :=
  allSupported_iff check_19bd959a2791_1 e
example : tests check_19bd959a2791_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第一条（节选）　为了加强市政设施的保护和管理，充分发挥市政设施功能，促进经济和社会的发展，根据法律、法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_232aed0c9b24_1 : Rule :=
  ⟨"加强市政设施的保护和管理", "充分发挥市政设施功能", ["促进经济和社会的发展"], (some "根据法律、法规的有关规定"), (some "结合本市实际")⟩
theorem rule_232aed0c9b24_1 (e : Evidence) :
    review check_232aed0c9b24_1 e = .allSupported ↔ aligned check_232aed0c9b24_1 e :=
  allSupported_iff check_232aed0c9b24_1 e
example : tests check_232aed0c9b24_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e756455b87b26
原文节选
第一条（节选）　为加强散装水泥管理，节约资源，保护和改善环境，提高经济和社会效益，促进经济与社会高质量可持续发展，根据有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5123af847c24_1 : Rule :=
  ⟨"加强散装水泥管理", "节约资源", ["保护和改善环境", "提高经济和社会效益", "促进经济与社会高质量可持续发展"], (some "根据有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_5123af847c24_1 (e : Evidence) :
    review check_5123af847c24_1 e = .allSupported ↔ aligned check_5123af847c24_1 e :=
  allSupported_iff check_5123af847c24_1 e
example : tests check_5123af847c24_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文节选
第一条（节选）　为了加强机动车停车场规划、建设，规范机动车停车场使用、管理，改善城市交通环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a13915b9f595_1 : Rule :=
  ⟨"加强机动车停车场规划、建设", "规范机动车停车场使用、管理", ["改善城市交通环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a13915b9f595_1 (e : Evidence) :
    review check_a13915b9f595_1 e = .allSupported ↔ aligned check_a13915b9f595_1 e :=
  allSupported_iff check_a13915b9f595_1 e
example : tests check_a13915b9f595_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第一条（节选）　为合理开发利用和保护水资源，充分发挥水资源的综合效益，适应国民经济可持续发展和人民生活的需要，根据《中华人民共和国水法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_16ca5008cc00_1 : Rule :=
  ⟨"合理开发利用和保护水资源", "充分发挥水资源的综合效益", ["适应国民经济可持续发展和人民生活的需要"], (some "根据《中华人民共和国水法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_16ca5008cc00_1 (e : Evidence) :
    review check_16ca5008cc00_1 e = .allSupported ↔ aligned check_16ca5008cc00_1 e :=
  allSupported_iff check_16ca5008cc00_1 e
example : tests check_16ca5008cc00_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文节选
第一条（节选）　为了规范海绵城市建设管理，修复城市水生态、涵养水资源，增强城市防洪排涝减灾能力，保护和改善城市生态环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8538a111b5d9_1 : Rule :=
  ⟨"规范海绵城市建设管理", "修复城市水生态、涵养水资源", ["增强城市防洪排涝减灾能力", "保护和改善城市生态环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8538a111b5d9_1 (e : Evidence) :
    review check_8538a111b5d9_1 e = .allSupported ↔ aligned check_8538a111b5d9_1 e :=
  allSupported_iff check_8538a111b5d9_1 e
example : tests check_8538a111b5d9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，防止和减少燃气安全事故，保障公民生命、财产安全和公共安全，维护燃气经营企业和燃气用户的合法权益，促进燃气事业的健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_efdbfeede6b7_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应", ["防止和减少燃气安全事故", "保障公民生命、财产安全和公共安全", "维护燃气经营企业和燃气用户的合法权益", "促进燃气事业的健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_efdbfeede6b7_1 (e : Evidence) :
    review check_efdbfeede6b7_1 e = .allSupported ↔ aligned check_efdbfeede6b7_1 e :=
  allSupported_iff check_efdbfeede6b7_1 e
example : tests check_efdbfeede6b7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第一条（节选）　为了加强生活垃圾分类管理，保护生态环境，保障公众健康，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_37a5d2476fb6_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "保护生态环境", ["保障公众健康"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_37a5d2476fb6_1 (e : Evidence) :
    review check_37a5d2476fb6_1 e = .allSupported ↔ aligned check_37a5d2476fb6_1 e :=
  allSupported_iff check_37a5d2476fb6_1 e
example : tests check_37a5d2476fb6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少电梯事故，保障人身和财产安全，根据法律法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e17ad2032e30_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少电梯事故", ["保障人身和财产安全"], (some "根据法律法规的有关规定"), (some "结合本市实际")⟩
theorem rule_e17ad2032e30_1 (e : Evidence) :
    review check_e17ad2032e30_1 e = .allSupported ↔ aligned check_e17ad2032e30_1 e :=
  allSupported_iff check_e17ad2032e30_1 e
example : tests check_e17ad2032e30_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第一条（节选）　为了加强知识产权保护，促进知识产权高质量发展，激发全社会创新活力，加快发展新质生产力，推动知识产权强市建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1aab154be14b_1 : Rule :=
  ⟨"加强知识产权保护", "促进知识产权高质量发展", ["激发全社会创新活力", "加快发展新质生产力", "推动知识产权强市建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1aab154be14b_1 (e : Evidence) :
    review check_1aab154be14b_1 e = .allSupported ↔ aligned check_1aab154be14b_1 e :=
  allSupported_iff check_1aab154be14b_1 e
example : tests check_1aab154be14b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第一条（节选）　为了进一步促进精神卫生事业发展，提高公民心理健康水平，规范精神卫生服务，维护精神障碍患者的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8107e6000256_1 : Rule :=
  ⟨"进一步促进精神卫生事业发展", "提高公民心理健康水平", ["规范精神卫生服务", "维护精神障碍患者的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8107e6000256_1 (e : Evidence) :
    review check_8107e6000256_1 e = .allSupported ↔ aligned check_8107e6000256_1 e :=
  allSupported_iff check_8107e6000256_1 e
example : tests check_8107e6000256_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第一条（节选）　为了保障老年人的合法权益，发展老龄事业，弘扬中华民族敬老、养老、助老的美德，根据《中华人民共和国老年人权益保障法》《吉林省老年人权益保障条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9463d9cc8fa7_1 : Rule :=
  ⟨"保障老年人的合法权益", "发展老龄事业", ["弘扬中华民族敬老、养老、助老的美德"], (some "根据《中华人民共和国老年人权益保障法》《吉林省老年人权益保障条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9463d9cc8fa7_1 (e : Evidence) :
    review check_9463d9cc8fa7_1 e = .allSupported ↔ aligned check_9463d9cc8fa7_1 e :=
  allSupported_iff check_9463d9cc8fa7_1 e
example : tests check_9463d9cc8fa7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第一条（节选）　为了推动节约水资源，提高用水效率，保护和改善生态环境，建设节水型社会，促进经济社会可持续发展，根据《中华人民共和国水法》、《吉林省节约用水条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3cc866b87cd9_1 : Rule :=
  ⟨"推动节约水资源", "提高用水效率", ["保护和改善生态环境", "建设节水型社会", "促进经济社会可持续发展"], (some "根据《中华人民共和国水法》、《吉林省节约用水条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3cc866b87cd9_1 (e : Evidence) :
    review check_3cc866b87cd9_1 e = .allSupported ↔ aligned check_3cc866b87cd9_1 e :=
  allSupported_iff check_3cc866b87cd9_1 e
example : tests check_3cc866b87cd9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630
原文节选
第一条（节选）　为节约能源，提高能源利用效率和经济效益，保护环境和资源，促进经济社会可持续发展，根据《中华人民共和国节约能源法》和《吉林省节约能源条例》等法律法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a3affde58831_1 : Rule :=
  ⟨"节约能源", "提高能源利用效率和经济效益", ["保护环境和资源", "促进经济社会可持续发展"], (some "根据《中华人民共和国节约能源法》和《吉林省节约能源条例》等法律法规的有关规定"), (some "结合本市实际")⟩
theorem rule_a3affde58831_1 (e : Evidence) :
    review check_a3affde58831_1 e = .allSupported ↔ aligned check_a3affde58831_1 e :=
  allSupported_iff check_a3affde58831_1 e
example : tests check_a3affde58831_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第一条（节选）　为了加强街道办事处建设，规范和保障街道办事处依法履行职责，推进基层治理体系和治理能力现代化，提升社会治理效能，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f05c7bb461dc_1 : Rule :=
  ⟨"加强街道办事处建设", "规范和保障街道办事处依法履行职责", ["推进基层治理体系和治理能力现代化", "提升社会治理效能"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f05c7bb461dc_1 (e : Evidence) :
    review check_f05c7bb461dc_1 e = .allSupported ↔ aligned check_f05c7bb461dc_1 e :=
  allSupported_iff check_f05c7bb461dc_1 e
example : tests check_f05c7bb461dc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a3850ec542d
原文节选
第一条（节选）　为了实施《吉林省辽河流域水环境保护条例》，加强辽河流域协同保护，结合本市实际，制定本条例。
并列立法目的及地方背景
-/
def check_a5f58f2ad871_1 : Rule :=
  ⟨"实施《吉林省辽河流域水环境保护条例》", "加强辽河流域协同保护", [], none, (some "结合本市实际")⟩
theorem rule_a5f58f2ad871_1 (e : Evidence) :
    review check_a5f58f2ad871_1 e = .allSupported ↔ aligned check_a5f58f2ad871_1 e :=
  allSupported_iff check_a5f58f2ad871_1 e
example : tests check_a5f58f2ad871_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文节选
第一条（节选）　为了保障邮政普遍服务，加强对邮政市场的监督管理，保护用户合法权益，促进邮政业健康发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ecc38452e79c_1 : Rule :=
  ⟨"保障邮政普遍服务", "加强对邮政市场的监督管理", ["保护用户合法权益", "促进邮政业健康发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_ecc38452e79c_1 (e : Evidence) :
    review check_ecc38452e79c_1 e = .allSupported ↔ aligned check_ecc38452e79c_1 e :=
  allSupported_iff check_ecc38452e79c_1 e
example : tests check_ecc38452e79c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第一条（节选）　为了加强本市饮用水水源保护，保障饮用水安全，维护公众生命健康，促进经济社会可持续发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5c11ad1a5271_1 : Rule :=
  ⟨"加强本市饮用水水源保护", "保障饮用水安全", ["维护公众生命健康", "促进经济社会可持续发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5c11ad1a5271_1 (e : Evidence) :
    review check_5c11ad1a5271_1 e = .allSupported ↔ aligned check_5c11ad1a5271_1 e :=
  allSupported_iff check_5c11ad1a5271_1 e
example : tests check_5c11ad1a5271_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第一条（节选）　为保障和促进长春汽车经济技术开发区（以下简称汽开区）的建设，加快汽车产业的发展，规范汽开区的管理，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9a4f77c01dfc_1 : Rule :=
  ⟨"保障和促进长春汽车经济技术开发区（以下简称汽开区）的建设", "加快汽车产业的发展", ["规范汽开区的管理"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9a4f77c01dfc_1 (e : Evidence) :
    review check_9a4f77c01dfc_1 e = .allSupported ↔ aligned check_9a4f77c01dfc_1 e :=
  allSupported_iff check_9a4f77c01dfc_1 e
example : tests check_9a4f77c01dfc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第一条（节选）　为了加强长春莲花山生态旅游度假区的管理，保护生态环境,促进莲花山生态旅游度假区各项事业全面协调可持续发展，根据法律、法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1be11c7ab170_1 : Rule :=
  ⟨"加强长春莲花山生态旅游度假区的管理", "保护生态环境,促进莲花山生态旅游度假区各项事业全面协调可持续发展", [], (some "根据法律、法规的有关规定"), (some "结合本市实际")⟩
theorem rule_1be11c7ab170_1 (e : Evidence) :
    review check_1be11c7ab170_1 e = .allSupported ↔ aligned check_1be11c7ab170_1 e :=
  allSupported_iff check_1be11c7ab170_1 e
example : tests check_1be11c7ab170_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
