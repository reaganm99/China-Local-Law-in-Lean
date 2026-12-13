import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文节选
第一条（节选）　为了保障中小学生集中就餐饮食健康，加强中小学校、校外配餐机构、校外托管机构食品安全与营养健康管理，根据《中华人民共和国食品安全法》《山东省食品安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_04e56690c44c_1 : Rule :=
  ⟨"保障中小学生集中就餐饮食健康", "加强中小学校、校外配餐机构、校外托管机构食品安全与营养健康管理", [], (some "根据《中华人民共和国食品安全法》《山东省食品安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_04e56690c44c_1 (e : Evidence) :
    review check_04e56690c44c_1 e = .allSupported ↔ aligned check_04e56690c44c_1 e :=
  allSupported_iff check_04e56690c44c_1 e
example : tests check_04e56690c44c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第一条（节选）　为了保护市场主体合法权益，营造行政效率高效、政务服务规范、法治体系完善的营商环境，根据《优化营商环境条例》《山东省优化营商环境条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fa8180bf238a_1 : Rule :=
  ⟨"保护市场主体合法权益", "营造行政效率高效、政务服务规范、法治体系完善的营商环境", [], (some "根据《优化营商环境条例》《山东省优化营商环境条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_fa8180bf238a_1 (e : Evidence) :
    review check_fa8180bf238a_1 e = .allSupported ↔ aligned check_fa8180bf238a_1 e :=
  allSupported_iff check_fa8180bf238a_1 e
example : tests check_fa8180bf238a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文节选
第一条（节选）　为了保护传承吕剧文化，推动吕剧文化传播与交流，促进本土优秀传统文化创造性转化、创新性发展，根据《中华人民共和国非物质文化遗产法》《山东省非物质文化遗产条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a942eebba908_1 : Rule :=
  ⟨"保护传承吕剧文化", "推动吕剧文化传播与交流", ["促进本土优秀传统文化创造性转化、创新性发展"], (some "根据《中华人民共和国非物质文化遗产法》《山东省非物质文化遗产条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a942eebba908_1 (e : Evidence) :
    review check_a942eebba908_1 e = .allSupported ↔ aligned check_a942eebba908_1 e :=
  allSupported_iff check_a942eebba908_1 e
example : tests check_a942eebba908_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《滨州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0755940d90
原文节选
第一条（节选）　为了加强停车场的规划和建设，规范停车场的使用和管理，改善市容和交通环境，方便群众出行，根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7656ce213235_1 : Rule :=
  ⟨"加强停车场的规划和建设", "规范停车场的使用和管理", ["改善市容和交通环境", "方便群众出行"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》等法律法规"), (some "结合本市实际")⟩
theorem rule_7656ce213235_1 (e : Evidence) :
    review check_7656ce213235_1 e = .allSupported ↔ aligned check_7656ce213235_1 e :=
  allSupported_iff check_7656ce213235_1 e
example : tests check_7656ce213235_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第一条（节选）　为了规范冬枣产业发展相关活动，健全完善冬枣产业链，促进冬枣产业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e613b7ffa3e3_1 : Rule :=
  ⟨"规范冬枣产业发展相关活动", "健全完善冬枣产业链", ["促进冬枣产业高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e613b7ffa3e3_1 (e : Evidence) :
    review check_e613b7ffa3e3_1 e = .allSupported ↔ aligned check_e613b7ffa3e3_1 e :=
  allSupported_iff check_e613b7ffa3e3_1 e
example : tests check_e613b7ffa3e3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第一条（节选）　为了健全本市立法制度，规范制定地方性法规活动，提高地方立法质量，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《山东省地方立法条例》的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_de3dc0281809_1 : Rule :=
  ⟨"健全本市立法制度", "规范制定地方性法规活动", ["提高地方立法质量"], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《山东省地方立法条例》的规定"), (some "结合本市实际")⟩
theorem rule_de3dc0281809_1 (e : Evidence) :
    review check_de3dc0281809_1 e = .allSupported ↔ aligned check_de3dc0281809_1 e :=
  allSupported_iff check_de3dc0281809_1 e
example : tests check_de3dc0281809_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第一条（节选）　为了科学合理制定城乡规划，加强城乡规划管理，保障城乡规划实施，根据《中华人民共和国城乡规划法》《山东省城乡规划条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0c9ba6bfcf7f_1 : Rule :=
  ⟨"科学合理制定城乡规划", "加强城乡规划管理", ["保障城乡规划实施"], (some "根据《中华人民共和国城乡规划法》《山东省城乡规划条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0c9ba6bfcf7f_1 (e : Evidence) :
    review check_0c9ba6bfcf7f_1 e = .allSupported ↔ aligned check_0c9ba6bfcf7f_1 e :=
  allSupported_iff check_0c9ba6bfcf7f_1 e
example : tests check_0c9ba6bfcf7f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第一条（节选）　为了加强城区道路管理，保障城区道路完好畅通，发挥城区道路功能，方便人民群众出行，促进经济和社会发展，根据《中华人民共和国道路交通安全法》、《城市道路管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ab4a4b09ee0a_1 : Rule :=
  ⟨"加强城区道路管理", "保障城区道路完好畅通", ["发挥城区道路功能", "方便人民群众出行", "促进经济和社会发展"], (some "根据《中华人民共和国道路交通安全法》、《城市道路管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_ab4a4b09ee0a_1 (e : Evidence) :
    review check_ab4a4b09ee0a_1 e = .allSupported ↔ aligned check_ab4a4b09ee0a_1 e :=
  allSupported_iff check_ab4a4b09ee0a_1 e
example : tests check_ab4a4b09ee0a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第一条（节选）　为了加强城镇容貌和环境卫生管理，创造清洁、优美、文明的城镇宜居环境，提高居民生活质量，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2db1b8a357d7_1 : Rule :=
  ⟨"加强城镇容貌和环境卫生管理", "创造清洁、优美、文明的城镇宜居环境", ["提高居民生活质量"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2db1b8a357d7_1 (e : Evidence) :
    review check_2db1b8a357d7_1 e = .allSupported ↔ aligned check_2db1b8a357d7_1 e :=
  allSupported_iff check_2db1b8a357d7_1 e
example : tests check_2db1b8a357d7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《滨州市工程建设项目并联审批管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d5ff94239d6
原文节选
第一条（节选）　为了规范工程建设项目并联审批管理，明确并联审批部门职责及审批各环节工作规范，提高审批效率，优化营商环境，根据《优化营商环境条例》等有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_69cd73b828e4_1 : Rule :=
  ⟨"规范工程建设项目并联审批管理", "明确并联审批部门职责及审批各环节工作规范", ["提高审批效率", "优化营商环境"], (some "根据《优化营商环境条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_69cd73b828e4_1 (e : Evidence) :
    review check_69cd73b828e4_1 e = .allSupported ↔ aligned check_69cd73b828e4_1 e :=
  allSupported_iff check_69cd73b828e4_1 e
example : tests check_69cd73b828e4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《滨州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245e85586b3c
原文节选
第一条（节选）　为了防治扬尘污染，保护和改善大气环境，保障公众健康和生态环境权益，根据《中华人民共和国生态环境法典》《山东省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1135f33da792_1 : Rule :=
  ⟨"防治扬尘污染", "保护和改善大气环境", ["保障公众健康和生态环境权益"], (some "根据《中华人民共和国生态环境法典》《山东省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1135f33da792_1 (e : Evidence) :
    review check_1135f33da792_1 e = .allSupported ↔ aligned check_1135f33da792_1 e :=
  allSupported_iff check_1135f33da792_1 e
example : tests check_1135f33da792_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《滨州市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e0754dd6d0280
原文节选
第一条（节选）　为了规范海洋牧场管理，保护海洋生态环境，修复海洋渔业资源，推动海洋经济高质量发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_32e6baa2528e_1 : Rule :=
  ⟨"规范海洋牧场管理", "保护海洋生态环境", ["修复海洋渔业资源", "推动海洋经济高质量发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_32e6baa2528e_1 (e : Evidence) :
    review check_32e6baa2528e_1 e = .allSupported ↔ aligned check_32e6baa2528e_1 e :=
  allSupported_iff check_32e6baa2528e_1 e
example : tests check_32e6baa2528e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《滨州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245d2fa56b34
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善人居环境，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》《山东省生活垃圾管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d22a4a909097_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善人居环境", ["促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》《山东省生活垃圾管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d22a4a909097_1 (e : Evidence) :
    review check_d22a4a909097_1 e = .allSupported ↔ aligned check_d22a4a909097_1 e :=
  allSupported_iff check_d22a4a909097_1 e
example : tests check_d22a4a909097_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文节选
第一条（节选）　为了加强电梯安全管理，明确主体责任和监管责任，预防电梯事故，保障人民群众乘用安全和出行便利，根据《中华人民共和国特种设备安全法》《山东省特种设备安全条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_292afea25931_1 : Rule :=
  ⟨"加强电梯安全管理", "明确主体责任和监管责任", ["预防电梯事故", "保障人民群众乘用安全和出行便利"], (some "根据《中华人民共和国特种设备安全法》《山东省特种设备安全条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_292afea25931_1 (e : Evidence) :
    review check_292afea25931_1 e = .allSupported ↔ aligned check_292afea25931_1 e :=
  allSupported_iff check_292afea25931_1 e
example : tests check_292afea25931_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《滨州市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b61877ee104e2
原文节选
第一条（节选）　为规范社会治理网格化服务管理，推进社会治理体系和治理能力现代化，提升服务群众的能力和水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bdce0a67b747_1 : Rule :=
  ⟨"规范社会治理网格化服务管理", "推进社会治理体系和治理能力现代化", ["提升服务群众的能力和水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_bdce0a67b747_1 (e : Evidence) :
    review check_bdce0a67b747_1 e = .allSupported ↔ aligned check_bdce0a67b747_1 e :=
  allSupported_iff check_bdce0a67b747_1 e
example : tests check_bdce0a67b747_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
