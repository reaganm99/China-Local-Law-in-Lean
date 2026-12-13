import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《山西省一枚印章管审批条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5
原文节选
第一条（节选）　为了提高行政审批效率，优化营商环境，建设服务型政府，根据《中华人民共和国行政许可法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_674456536423_1 : Rule :=
  ⟨"提高行政审批效率", "优化营商环境", ["建设服务型政府"], (some "根据《中华人民共和国行政许可法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_674456536423_1 (e : Evidence) :
    review check_674456536423_1 e = .allSupported ↔ aligned check_674456536423_1 e :=
  allSupported_iff check_674456536423_1 e
example : tests check_674456536423_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省万家寨引黄工程保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7
原文节选
第一条（节选）　为加强万家寨引黄工程的保护，促进经济和社会发展，保障生产、生活用水，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8e94426cd2ad_1 : Rule :=
  ⟨"加强万家寨引黄工程的保护", "促进经济和社会发展", ["保障生产、生活用水"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_8e94426cd2ad_1 (e : Evidence) :
    review check_8e94426cd2ad_1 e = .allSupported ↔ aligned check_8e94426cd2ad_1 e :=
  allSupported_iff check_8e94426cd2ad_1 e
example : tests check_8e94426cd2ad_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文节选
第一条（节选）　为了保护专利权人的合法权益，鼓励发明创造，推动专利的实施和运用，提升创新能力，促进经济社会发展，根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_917fbf72c0e2_1 : Rule :=
  ⟨"保护专利权人的合法权益", "鼓励发明创造", ["推动专利的实施和运用", "提升创新能力", "促进经济社会发展"], (some "根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_917fbf72c0e2_1 (e : Evidence) :
    review check_917fbf72c0e2_1 e = .allSupported ↔ aligned check_917fbf72c0e2_1 e :=
  allSupported_iff check_917fbf72c0e2_1 e
example : tests check_917fbf72c0e2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf068de39c1
原文节选
第一条（节选）　为了全面实施乡村振兴战略，促进农业全面升级、农村全面进步、农民全面发展，加快农业农村现代化，根据《中华人民共和国乡村振兴促进法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_49e682f66b74_1 : Rule :=
  ⟨"全面实施乡村振兴战略", "促进农业全面升级、农村全面进步、农民全面发展", ["加快农业农村现代化"], (some "根据《中华人民共和国乡村振兴促进法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_49e682f66b74_1 (e : Evidence) :
    review check_49e682f66b74_1 e = .allSupported ↔ aligned check_49e682f66b74_1 e :=
  allSupported_iff check_49e682f66b74_1 e
example : tests check_49e682f66b74_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第一条（节选）　为了加强列入《世界遗产名录》的五台山文化景观保护，促进优秀传统文化传承，推进生态文明建设，根据《中华人民共和国文物保护法》《风景名胜区条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_92055c2e7f47_1 : Rule :=
  ⟨"加强列入《世界遗产名录》的五台山文化景观保护", "促进优秀传统文化传承", ["推进生态文明建设"], (some "根据《中华人民共和国文物保护法》《风景名胜区条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_92055c2e7f47_1 (e : Evidence) :
    review check_92055c2e7f47_1 e = .allSupported ↔ aligned check_92055c2e7f47_1 e :=
  allSupported_iff check_92055c2e7f47_1 e
example : tests check_92055c2e7f47_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997e797d3d4f8d
原文节选
第一条（节选）　为了培育和发展人力资源市场，规范人力资源市场活动，推动人力资源合理流动和优化配置，促进就业创业，根据《中华人民共和国就业促进法》、《人力资源市场暂行条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_39fb2ca919f5_1 : Rule :=
  ⟨"培育和发展人力资源市场", "规范人力资源市场活动", ["推动人力资源合理流动和优化配置", "促进就业创业"], (some "根据《中华人民共和国就业促进法》、《人力资源市场暂行条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_39fb2ca919f5_1 (e : Evidence) :
    review check_39fb2ca919f5_1 e = .allSupported ↔ aligned check_39fb2ca919f5_1 e :=
  allSupported_iff check_39fb2ca919f5_1 e
example : tests check_39fb2ca919f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5
原文节选
第一条（节选）　为了规范和加强人工影响天气工作，促进经济社会发展，根据《中华人民共和国气象法》、《人工影响天气管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_996a88de39fe_1 : Rule :=
  ⟨"规范和加强人工影响天气工作", "促进经济社会发展", [], (some "根据《中华人民共和国气象法》、《人工影响天气管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_996a88de39fe_1 (e : Evidence) :
    review check_996a88de39fe_1 e = .allSupported ↔ aligned check_996a88de39fe_1 e :=
  allSupported_iff check_996a88de39fe_1 e
example : tests check_996a88de39fe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第一条（节选）　为促进人才市场的健康发展，实现人才资源的合理配置，维护人才、用人单位和人才中介服务机构的合法权益，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e0cc60f4ad96_1 : Rule :=
  ⟨"促进人才市场的健康发展", "实现人才资源的合理配置", ["维护人才、用人单位和人才中介服务机构的合法权益"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_e0cc60f4ad96_1 (e : Evidence) :
    review check_e0cc60f4ad96_1 e = .allSupported ↔ aligned check_e0cc60f4ad96_1 e :=
  allSupported_iff check_e0cc60f4ad96_1 e
example : tests check_e0cc60f4ad96_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第一条（节选）　为了做好省人民代表大会代表（以下简称代表）建议、批评和意见的提出和处理工作，保障代表依法行使提出建议、批评和意见的权利，充分发挥代表作用，根据有关法律，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_3cdd77cc9c63_1 : Rule :=
  ⟨"做好省人民代表大会代表（以下简称代表）建议、批评和意见的提出和处理工作", "保障代表依法行使提出建议、批评和意见的权利", ["充分发挥代表作用"], (some "根据有关法律"), (some "结合本省实际")⟩
theorem rule_3cdd77cc9c63_1 (e : Evidence) :
    review check_3cdd77cc9c63_1 e = .allSupported ↔ aligned check_3cdd77cc9c63_1 e :=
  allSupported_iff check_3cdd77cc9c63_1 e
example : tests check_3cdd77cc9c63_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省人民代表大会及其常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b2c0494f
原文节选
第一条（节选）　为保障省人民代表大会及其常务委员会依法行使讨论、决定重大事项的职权，促进重大决策的民主化、科学化，根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_d67a9f2765f5_1 : Rule :=
  ⟨"保障省人民代表大会及其常务委员会依法行使讨论、决定重大事项的职权", "促进重大决策的民主化、科学化", [], (some "根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律"), (some "结合本省实际")⟩
theorem rule_d67a9f2765f5_1 (e : Evidence) :
    review check_d67a9f2765f5_1 e = .allSupported ↔ aligned check_d67a9f2765f5_1 e :=
  allSupported_iff check_d67a9f2765f5_1 e
example : tests check_d67a9f2765f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec56893d6295b
原文节选
第一条（节选）　为了加强省人民代表大会常务委员会（以下简称常委会）组织制度建设，保障常委会组成人员更好地履行职责，依据宪法、法律和法规的有关规定，制定本守则。
并列立法目的与制定依据
-/
def check_a752b9a72230_1 : Rule :=
  ⟨"加强省人民代表大会常务委员会（以下简称常委会）组织制度建设", "保障常委会组成人员更好地履行职责", [], (some "依据宪法、法律和法规的有关规定"), none⟩
theorem rule_a752b9a72230_1 (e : Evidence) :
    review check_a752b9a72230_1 e = .allSupported ↔ aligned check_a752b9a72230_1 e :=
  allSupported_iff check_a752b9a72230_1 e
example : tests check_a752b9a72230_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第一条（节选）　为了健全省人民代表大会常务委员会（以下简称常务委员会）的议事程序，保障和规范其行使职权，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律，结合工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_b7c33371cae0_1 : Rule :=
  ⟨"健全省人民代表大会常务委员会（以下简称常务委员会）的议事程序", "保障和规范其行使职权", [], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律"), (some "结合工作实际")⟩
theorem rule_b7c33371cae0_1 (e : Evidence) :
    review check_b7c33371cae0_1 e = .allSupported ↔ aligned check_b7c33371cae0_1 e :=
  allSupported_iff check_b7c33371cae0_1 e
example : tests check_b7c33371cae0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6f2f8bb011f
原文节选
第一条（节选）　为了推进企业投资项目承诺制的实施，提高行政审批效率，优化营商环境，激发市场主体活力，根据有关法律、行政法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_b55ef44ffe1b_1 : Rule :=
  ⟨"推进企业投资项目承诺制的实施", "提高行政审批效率", ["优化营商环境", "激发市场主体活力"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b55ef44ffe1b_1 (e : Evidence) :
    review check_b55ef44ffe1b_1 e = .allSupported ↔ aligned check_b55ef44ffe1b_1 e :=
  allSupported_iff check_b55ef44ffe1b_1 e
example : tests check_b55ef44ffe1b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2
原文节选
第一条（节选）　为保护企业合法权益，改善企业生产经营环境，促进经济和社会的协调发展，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_375bd5577111_1 : Rule :=
  ⟨"保护企业合法权益", "改善企业生产经营环境", ["促进经济和社会的协调发展"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_375bd5577111_1 (e : Evidence) :
    review check_375bd5577111_1 e = .allSupported ↔ aligned check_375bd5577111_1 e :=
  allSupported_iff check_375bd5577111_1 e
example : tests check_375bd5577111_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第一条（节选）　为保障企业职工行使民主管理的权利，促进企业健康发展，根据宪法和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_eae9ad3893a9_1 : Rule :=
  ⟨"保障企业职工行使民主管理的权利", "促进企业健康发展", [], (some "根据宪法和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_eae9ad3893a9_1 (e : Evidence) :
    review check_eae9ad3893a9_1 e = .allSupported ↔ aligned check_eae9ad3893a9_1 e :=
  allSupported_iff check_eae9ad3893a9_1 e
example : tests check_eae9ad3893a9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第一条（节选）　为维护企业劳动关系双方合法权益，促进劳动关系和谐稳定，根据《中华人民共和国劳动法》和《中华人民共和国工会法》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ba35a0ef2261_1 : Rule :=
  ⟨"维护企业劳动关系双方合法权益", "促进劳动关系和谐稳定", [], (some "根据《中华人民共和国劳动法》和《中华人民共和国工会法》"), (some "结合本省实际")⟩
theorem rule_ba35a0ef2261_1 (e : Evidence) :
    review check_ba35a0ef2261_1 e = .allSupported ↔ aligned check_ba35a0ef2261_1 e :=
  allSupported_iff check_ba35a0ef2261_1 e
example : tests check_ba35a0ef2261_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第一条（节选）　为了保护市场主体合法权益，激发市场主体活力，营造稳定、公平、透明、可预期的营商环境，推动高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1d01b2bea735_1 : Rule :=
  ⟨"保护市场主体合法权益", "激发市场主体活力", ["营造稳定、公平、透明、可预期的营商环境", "推动高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1d01b2bea735_1 (e : Evidence) :
    review check_1d01b2bea735_1 e = .allSupported ↔ aligned check_1d01b2bea735_1 e :=
  allSupported_iff check_1d01b2bea735_1 e
example : tests check_1d01b2bea735_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第一条（节选）　为了加强传统村落保护与发展，传承优秀传统文化，建设美丽乡村，促进乡村振兴，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_21c924dc56f4_1 : Rule :=
  ⟨"加强传统村落保护与发展", "传承优秀传统文化", ["建设美丽乡村", "促进乡村振兴"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_21c924dc56f4_1 (e : Evidence) :
    review check_21c924dc56f4_1 e = .allSupported ↔ aligned check_21c924dc56f4_1 e :=
  allSupported_iff check_21c924dc56f4_1 e
example : tests check_21c924dc56f4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第一条（节选）　为了发展体育运动，增强人民体质，促进体育事业发展，根据《中华人民共和国体育法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_87760d182a8a_1 : Rule :=
  ⟨"发展体育运动", "增强人民体质", ["促进体育事业发展"], (some "根据《中华人民共和国体育法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_87760d182a8a_1 (e : Evidence) :
    review check_87760d182a8a_1 e = .allSupported ↔ aligned check_87760d182a8a_1 e :=
  allSupported_iff check_87760d182a8a_1 e
example : tests check_87760d182a8a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02
原文节选
第一条（节选）　为了促进体育设施建设，加强体育设施管理和维护，充分发挥体育设施的作用，满足公众开展体育活动的需求，根据《中华人民共和国体育法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_abbdf6758f1d_1 : Rule :=
  ⟨"促进体育设施建设", "加强体育设施管理和维护", ["充分发挥体育设施的作用", "满足公众开展体育活动的需求"], (some "根据《中华人民共和国体育法》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_abbdf6758f1d_1 (e : Evidence) :
    review check_abbdf6758f1d_1 e = .allSupported ↔ aligned check_abbdf6758f1d_1 e :=
  allSupported_iff check_abbdf6758f1d_1 e
example : tests check_abbdf6758f1d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第一条（节选）　为了规范供热用热管理，提高供热服务质量，维护各方合法权益，保障和改善民生，推动供热事业高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e238e6cd1021_1 : Rule :=
  ⟨"规范供热用热管理", "提高供热服务质量", ["维护各方合法权益", "保障和改善民生", "推动供热事业高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e238e6cd1021_1 (e : Evidence) :
    review check_e238e6cd1021_1 e = .allSupported ↔ aligned check_e238e6cd1021_1 e :=
  allSupported_iff check_e238e6cd1021_1 e
example : tests check_e238e6cd1021_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第一条（节选）　为了促进科技成果转化为现实生产力，规范科技成果转化活动，推动经济高质量发展和社会进步，根据《中华人民共和国促进科技成果转化法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fdba6997c789_1 : Rule :=
  ⟨"促进科技成果转化为现实生产力", "规范科技成果转化活动", ["推动经济高质量发展和社会进步"], (some "根据《中华人民共和国促进科技成果转化法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_fdba6997c789_1 (e : Evidence) :
    review check_fdba6997c789_1 e = .allSupported ↔ aligned check_fdba6997c789_1 e :=
  allSupported_iff check_fdba6997c789_1 e
example : tests check_fdba6997c789_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第一条（节选）　为了促进雁门关农牧交错带农牧业发展,优化区域农牧业结构,推进产业转型升级，保护生态环境，根据有关法律、行政法规，结合区域实际，制定本条例。
并列立法目的与制定依据
-/
def check_a060a236c9e1_1 : Rule :=
  ⟨"促进雁门关农牧交错带农牧业发展,优化区域农牧业结构,推进产业转型升级", "保护生态环境", [], (some "根据有关法律、行政法规"), (some "结合区域实际")⟩
theorem rule_a060a236c9e1_1 (e : Evidence) :
    review check_a060a236c9e1_1 e = .allSupported ↔ aligned check_a060a236c9e1_1 e :=
  allSupported_iff check_a060a236c9e1_1 e
example : tests check_a060a236c9e1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d4d517067d
原文节选
第一条（节选）　为了保障公民基本阅读权益，提高公民的思想道德素质和科学文化素质，弘扬社会主义核心价值观，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_62cb0aeb1fbb_1 : Rule :=
  ⟨"保障公民基本阅读权益", "提高公民的思想道德素质和科学文化素质", ["弘扬社会主义核心价值观"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_62cb0aeb1fbb_1 (e : Evidence) :
    review check_62cb0aeb1fbb_1 e = .allSupported ↔ aligned check_62cb0aeb1fbb_1 e :=
  allSupported_iff check_62cb0aeb1fbb_1 e
example : tests check_62cb0aeb1fbb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第一条（节选）　为了发挥公共图书馆功能，促进公共图书馆事业高质量发展，根据《中华人民共和国公共图书馆法》、《中华人民共和国公共文化服务保障法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_64d1420e8d2b_1 : Rule :=
  ⟨"发挥公共图书馆功能", "促进公共图书馆事业高质量发展", [], (some "根据《中华人民共和国公共图书馆法》、《中华人民共和国公共文化服务保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_64d1420e8d2b_1 (e : Evidence) :
    review check_64d1420e8d2b_1 e = .allSupported ↔ aligned check_64d1420e8d2b_1 e :=
  allSupported_iff check_64d1420e8d2b_1 e
example : tests check_64d1420e8d2b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a62da219f4b0c
原文节选
第一条（节选）　为了加强公共文化服务体系建设，丰富人民群众精神文化生活，增强文化自信，推进文化强省建设，根据《中华人民共和国公共文化服务保障法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e37694a748cb_1 : Rule :=
  ⟨"加强公共文化服务体系建设", "丰富人民群众精神文化生活", ["增强文化自信", "推进文化强省建设"], (some "根据《中华人民共和国公共文化服务保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e37694a748cb_1 (e : Evidence) :
    review check_e37694a748cb_1 e = .allSupported ↔ aligned check_e37694a748cb_1 e :=
  allSupported_iff check_e37694a748cb_1 e
example : tests check_e37694a748cb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第一条（节选）　为了加强公路建设、养护和管理，保障公路完好、安全和畅通，促进经济社会发展，根据《中华人民共和国公路法》、《公路安全保护条例》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_42190a381f1e_1 : Rule :=
  ⟨"加强公路建设、养护和管理", "保障公路完好、安全和畅通", ["促进经济社会发展"], (some "根据《中华人民共和国公路法》、《公路安全保护条例》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_42190a381f1e_1 (e : Evidence) :
    review check_42190a381f1e_1 e = .allSupported ↔ aligned check_42190a381f1e_1 e :=
  allSupported_iff check_42190a381f1e_1 e
example : tests check_42190a381f1e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文节选
第一条（节选）　为了鼓励、扶持农民和农业生产经营组织使用先进适用的农业机械，促进农业机械化，建设现代农业，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b56e1dea9421_1 : Rule :=
  ⟨"鼓励、扶持农民和农业生产经营组织使用先进适用的农业机械", "促进农业机械化", ["建设现代农业"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_b56e1dea9421_1 (e : Evidence) :
    review check_b56e1dea9421_1 e = .allSupported ↔ aligned check_b56e1dea9421_1 e :=
  allSupported_iff check_b56e1dea9421_1 e
example : tests check_b56e1dea9421_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第一条（节选）　为了保障农产品质量安全，维护公众健康，促进农业和农村经济高质量发展，根据《中华人民共和国农产品质量安全法》《中华人民共和国食品安全法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9d0126ff3feb_1 : Rule :=
  ⟨"保障农产品质量安全", "维护公众健康", ["促进农业和农村经济高质量发展"], (some "根据《中华人民共和国农产品质量安全法》《中华人民共和国食品安全法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9d0126ff3feb_1 (e : Evidence) :
    review check_9d0126ff3feb_1 e = .allSupported ↔ aligned check_9d0126ff3feb_1 e :=
  allSupported_iff check_9d0126ff3feb_1 e
example : tests check_9d0126ff3feb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第一条（节选）　为了加强对农民工的公共服务，改善农民工的就业环境，保护农民工的合法权益，维护社会公平正义，促进社会和谐，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_18d161dd8ce5_1 : Rule :=
  ⟨"加强对农民工的公共服务", "改善农民工的就业环境", ["保护农民工的合法权益", "维护社会公平正义", "促进社会和谐"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_18d161dd8ce5_1 (e : Evidence) :
    review check_18d161dd8ce5_1 e = .allSupported ↔ aligned check_18d161dd8ce5_1 e :=
  allSupported_iff check_18d161dd8ce5_1 e
example : tests check_18d161dd8ce5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
原文节选
第一条（节选）　为了实施创新驱动发展战略，推动经济社会高质量发展，结合本省实际，制定本条例。
并列立法目的及地方背景
-/
def check_2a89dd8dc4c4_1 : Rule :=
  ⟨"实施创新驱动发展战略", "推动经济社会高质量发展", [], none, (some "结合本省实际")⟩
theorem rule_2a89dd8dc4c4_1 (e : Evidence) :
    review check_2a89dd8dc4c4_1 e = .allSupported ↔ aligned check_2a89dd8dc4c4_1 e :=
  allSupported_iff check_2a89dd8dc4c4_1 e
example : tests check_2a89dd8dc4c4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《山西省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f848fd6e02686
原文节选
第一条（节选）　为了推进新型工业化，积极培育和发展新质生产力，促进制造业高质量发展，构建以制造业为支撑的现代化产业体系，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f217ee8a4972_1 : Rule :=
  ⟨"推进新型工业化", "积极培育和发展新质生产力", ["促进制造业高质量发展", "构建以制造业为支撑的现代化产业体系"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f217ee8a4972_1 (e : Evidence) :
    review check_f217ee8a4972_1 e = .allSupported ↔ aligned check_f217ee8a4972_1 e :=
  allSupported_iff check_f217ee8a4972_1 e
example : tests check_f217ee8a4972_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第一条（节选）　为规范劳动合同管理，明确劳动合同双方当事人的权利和义务，保护劳动者的合法权益，构建和发展和谐稳定的劳动关系，根据劳动合同法等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7eb5d47f2ead_1 : Rule :=
  ⟨"规范劳动合同管理", "明确劳动合同双方当事人的权利和义务", ["保护劳动者的合法权益", "构建和发展和谐稳定的劳动关系"], (some "根据劳动合同法等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7eb5d47f2ead_1 (e : Evidence) :
    review check_7eb5d47f2ead_1 e = .allSupported ↔ aligned check_7eb5d47f2ead_1 e :=
  allSupported_iff check_7eb5d47f2ead_1 e
example : tests check_7eb5d47f2ead_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第一条（节选）　为了加强历史文化名城、名镇、名村、街区和历史建筑的保护与管理，传承优秀历史文化遗产，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_19d203796cb7_1 : Rule :=
  ⟨"加强历史文化名城、名镇、名村、街区和历史建筑的保护与管理", "传承优秀历史文化遗产", [], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_19d203796cb7_1 (e : Evidence) :
    review check_19d203796cb7_1 e = .allSupported ↔ aligned check_19d203796cb7_1 e :=
  allSupported_iff check_19d203796cb7_1 e
example : tests check_19d203796cb7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edff742dc2
原文节选
第一条（节选）　为了规范本省各级人民代表大会常务委员会对本级人民政府、人民法院和人民检察院的专题询问工作，增强监督实效，加强权力运行制约，促进依法行政、公正司法，根据《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_a3aa5fcbd6a6_1 : Rule :=
  ⟨"规范本省各级人民代表大会常务委员会对本级人民政府、人民法院和人民检察院的专题询问工作", "增强监督实效", ["加强权力运行制约", "促进依法行政、公正司法"], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律的规定"), (some "结合本省实际")⟩
theorem rule_a3aa5fcbd6a6_1 (e : Evidence) :
    review check_a3aa5fcbd6a6_1 e = .allSupported ↔ aligned check_a3aa5fcbd6a6_1 e :=
  allSupported_iff check_a3aa5fcbd6a6_1 e
example : tests check_a3aa5fcbd6a6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会监督司法工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281058bd50b8
原文节选
第一条（节选）　为了规范和加强各级人民代表大会常务委员会（以下简称常务委员会）监督司法工作，促进严格执法,维护司法公正，根据《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律、法规的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_2645c4bd67ee_1 : Rule :=
  ⟨"规范和加强各级人民代表大会常务委员会（以下简称常务委员会）监督司法工作", "促进严格执法,维护司法公正", [], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_2645c4bd67ee_1 (e : Evidence) :
    review check_2645c4bd67ee_1 e = .allSupported ↔ aligned check_2645c4bd67ee_1 e :=
  allSupported_iff check_2645c4bd67ee_1 e
example : tests check_2645c4bd67ee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第一条（节选）　为了规范备案审查工作，加强对规范性文件的监督，保障宪法、法律实施，维护国家法制统一，根据《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》以及《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_53cb005f1437_1 : Rule :=
  ⟨"规范备案审查工作", "加强对规范性文件的监督", ["保障宪法、法律实施", "维护国家法制统一"], (some "根据《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》以及《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》"), (some "结合本省实际")⟩
theorem rule_53cb005f1437_1 (e : Evidence) :
    review check_53cb005f1437_1 e = .allSupported ↔ aligned check_53cb005f1437_1 e :=
  allSupported_iff check_53cb005f1437_1 e
example : tests check_53cb005f1437_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be007983e31c4
原文节选
第一条（节选）　为了加强哲学社会科学普及工作，提高公民的哲学社会科学素养，培育和践行社会主义核心价值观，促进人与社会的全面发展，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2ea40d7bdc68_1 : Rule :=
  ⟨"加强哲学社会科学普及工作", "提高公民的哲学社会科学素养", ["培育和践行社会主义核心价值观", "促进人与社会的全面发展"], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_2ea40d7bdc68_1 (e : Evidence) :
    review check_2ea40d7bdc68_1 e = .allSupported ↔ aligned check_2ea40d7bdc68_1 e :=
  allSupported_iff check_2ea40d7bdc68_1 e
example : tests check_2ea40d7bdc68_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第一条（节选）　为了规范国有土地上房屋征收与补偿活动，维护公共利益，保障被征收房屋所有权人的合法权益，根据《中华人民共和国物权法》、《国有土地上房屋征收与补偿条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_26b4a3b2de48_1 : Rule :=
  ⟨"规范国有土地上房屋征收与补偿活动", "维护公共利益", ["保障被征收房屋所有权人的合法权益"], (some "根据《中华人民共和国物权法》、《国有土地上房屋征收与补偿条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_26b4a3b2de48_1 (e : Evidence) :
    review check_26b4a3b2de48_1 e = .allSupported ↔ aligned check_26b4a3b2de48_1 e :=
  allSupported_iff check_26b4a3b2de48_1 e
example : tests check_26b4a3b2de48_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第一条（节选）　为了规范和促进土地整治工作,增加有效耕地面积，提高耕地质量，实现耕地占补平衡和总量动态平衡，保障土地资源的可持续利用，根据《中华人民共和国土地管理法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_eda67111f45a_1 : Rule :=
  ⟨"规范和促进土地整治工作,增加有效耕地面积", "提高耕地质量", ["实现耕地占补平衡和总量动态平衡", "保障土地资源的可持续利用"], (some "根据《中华人民共和国土地管理法》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_eda67111f45a_1 (e : Evidence) :
    review check_eda67111f45a_1 e = .allSupported ↔ aligned check_eda67111f45a_1 e :=
  allSupported_iff check_eda67111f45a_1 e
example : tests check_eda67111f45a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第一条（节选）　为了保护和改善生态环境，防治土壤污染，保障公众健康，推动土壤资源永续利用，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国土壤污染防治法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a3f3f8843a0e_1 : Rule :=
  ⟨"保护和改善生态环境", "防治土壤污染", ["保障公众健康", "推动土壤资源永续利用", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国土壤污染防治法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a3f3f8843a0e_1 (e : Evidence) :
    review check_a3f3f8843a0e_1 e = .allSupported ↔ aligned check_a3f3f8843a0e_1 e :=
  allSupported_iff check_a3f3f8843a0e_1 e
example : tests check_a3f3f8843a0e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128020d2d439c
原文节选
第一条（节选）　为了规范地方志的编纂、管理和开发利用，发挥地方志传承文明、促进经济社会发展的作用，根据国务院《地方志工作条例》及有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9b2b97be4d2e_1 : Rule :=
  ⟨"规范地方志的编纂、管理和开发利用", "发挥地方志传承文明、促进经济社会发展的作用", [], (some "根据国务院《地方志工作条例》及有关法律、法规"), (some "结合本省实际")⟩
theorem rule_9b2b97be4d2e_1 (e : Evidence) :
    review check_9b2b97be4d2e_1 e = .allSupported ↔ aligned check_9b2b97be4d2e_1 e :=
  allSupported_iff check_9b2b97be4d2e_1 e
example : tests check_9b2b97be4d2e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdcaf685840ff
原文节选
第一条（节选）　为了预防和控制地方病的发生与流行，消除其危害，保障人民身体健康，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cc6f32264b6f_1 : Rule :=
  ⟨"预防和控制地方病的发生与流行", "消除其危害", ["保障人民身体健康"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_cc6f32264b6f_1 (e : Evidence) :
    review check_cc6f32264b6f_1 e = .allSupported ↔ aligned check_cc6f32264b6f_1 e :=
  allSupported_iff check_cc6f32264b6f_1 e
example : tests check_cc6f32264b6f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第一条（节选）　为了规范地方立法活动，健全地方立法制度，提高立法质量，发挥立法的引领和推动作用，根据立法法和其他有关法律的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5801dd930fe3_1 : Rule :=
  ⟨"规范地方立法活动", "健全地方立法制度", ["提高立法质量", "发挥立法的引领和推动作用"], (some "根据立法法和其他有关法律的规定"), (some "结合本省实际")⟩
theorem rule_5801dd930fe3_1 (e : Evidence) :
    review check_5801dd930fe3_1 e = .allSupported ↔ aligned check_5801dd930fe3_1 e :=
  allSupported_iff check_5801dd930fe3_1 e
example : tests check_5801dd930fe3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第一条（节选）　为了加强城乡垃圾管理，改善人居环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_87fdbc05e6f0_1 : Rule :=
  ⟨"加强城乡垃圾管理", "改善人居环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_87fdbc05e6f0_1 (e : Evidence) :
    review check_87fdbc05e6f0_1 e = .allSupported ↔ aligned check_87fdbc05e6f0_1 e :=
  allSupported_iff check_87fdbc05e6f0_1 e
example : tests check_87fdbc05e6f0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省城乡居民补充养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb8638d4ff6
原文节选
第一条（节选）　为了提高城乡居民养老保障水平，巩固脱贫攻坚成果，切实改善民生，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_215eb8c8f34a_1 : Rule :=
  ⟨"提高城乡居民养老保障水平", "巩固脱贫攻坚成果", ["切实改善民生"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_215eb8c8f34a_1 (e : Evidence) :
    review check_215eb8c8f34a_1 e = .allSupported ↔ aligned check_215eb8c8f34a_1 e :=
  allSupported_iff check_215eb8c8f34a_1 e
example : tests check_215eb8c8f34a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第一条（节选）　为了创造和保持整洁、优美、文明的城乡人居环境，提升公共环境品质，提高公众生活质量，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6a364033d690_1 : Rule :=
  ⟨"创造和保持整洁、优美、文明的城乡人居环境", "提升公共环境品质", ["提高公众生活质量"], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_6a364033d690_1 (e : Evidence) :
    review check_6a364033d690_1 e = .allSupported ↔ aligned check_6a364033d690_1 e :=
  allSupported_iff check_6a364033d690_1 e
example : tests check_6a364033d690_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文节选
第一条（节选）　为加强城市供水和节约用水管理，保护和合理开发利用城市供水水源，发展城市供水事业，保障城市生活、生产和其他各项用水，保护供水用水单位和个人的合法权益，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_30a492a1f802_1 : Rule :=
  ⟨"加强城市供水和节约用水管理", "保护和合理开发利用城市供水水源", ["发展城市供水事业", "保障城市生活、生产和其他各项用水", "保护供水用水单位和个人的合法权益"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_30a492a1f802_1 (e : Evidence) :
    review check_30a492a1f802_1 e = .allSupported ↔ aligned check_30a492a1f802_1 e :=
  allSupported_iff check_30a492a1f802_1 e
example : tests check_30a492a1f802_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第一条（节选）　为了规范和推进城市更新活动，推动城市高质量发展，建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4f5332f62436_1 : Rule :=
  ⟨"规范和推进城市更新活动", "推动城市高质量发展", ["建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4f5332f62436_1 (e : Evidence) :
    review check_4f5332f62436_1 e = .allSupported ↔ aligned check_4f5332f62436_1 e :=
  allSupported_iff check_4f5332f62436_1 e
example : tests check_4f5332f62436_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第一条（节选）　为明确外商投资企业工会的权利和义务，维护职工合法权益，促进外商投资企业的发展，根据《中华人民共和国工会法》、《中华人民共和国劳动法》和有关外商投资企业的法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0fb94d727ff2_1 : Rule :=
  ⟨"明确外商投资企业工会的权利和义务", "维护职工合法权益", ["促进外商投资企业的发展"], (some "根据《中华人民共和国工会法》、《中华人民共和国劳动法》和有关外商投资企业的法律、法规"), (some "结合本省实际")⟩
theorem rule_0fb94d727ff2_1 (e : Evidence) :
    review check_0fb94d727ff2_1 e = .allSupported ↔ aligned check_0fb94d727ff2_1 e :=
  allSupported_iff check_0fb94d727ff2_1 e
example : tests check_0fb94d727ff2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd
原文节选
第一条（节选）　为了发挥数据生产要素的作用，培育壮大新兴产业，推动经济社会各领域的数字化、网络化、智能化发展，促进高质量转型发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_353f3def5c6e_1 : Rule :=
  ⟨"发挥数据生产要素的作用", "培育壮大新兴产业", ["推动经济社会各领域的数字化、网络化、智能化发展", "促进高质量转型发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_353f3def5c6e_1 (e : Evidence) :
    review check_353f3def5c6e_1 e = .allSupported ↔ aligned check_353f3def5c6e_1 e :=
  allSupported_iff check_353f3def5c6e_1 e
example : tests check_353f3def5c6e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第一条（节选）　为了保护和改善环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_224eedd27f0b_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_224eedd27f0b_1 (e : Evidence) :
    review check_224eedd27f0b_1 e = .allSupported ↔ aligned check_224eedd27f0b_1 e :=
  allSupported_iff check_224eedd27f0b_1 e
example : tests check_224eedd27f0b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第一条（节选）　为了规范和加强学校安全工作，维护学校教育教学秩序，保障学生、教职工和学校的合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e27fb7a7b4a1_1 : Rule :=
  ⟨"规范和加强学校安全工作", "维护学校教育教学秩序", ["保障学生、教职工和学校的合法权益"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e27fb7a7b4a1_1 (e : Evidence) :
    review check_e27fb7a7b4a1_1 e = .allSupported ↔ aligned check_e27fb7a7b4a1_1 e :=
  allSupported_iff check_e27fb7a7b4a1_1 e
example : tests check_e27fb7a7b4a1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第一条（节选）　为了贯彻实施《中华人民共和国安全生产法》，加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会持续健康发展，结合本省实际，制定本条例。
并列立法目的及地方背景
-/
def check_d5ea0dcba52e_1 : Rule :=
  ⟨"贯彻实施《中华人民共和国安全生产法》", "加强安全生产工作", ["防止和减少生产安全事故", "保障人民群众生命和财产安全", "促进经济社会持续健康发展"], none, (some "结合本省实际")⟩
theorem rule_d5ea0dcba52e_1 (e : Evidence) :
    review check_d5ea0dcba52e_1 e = .allSupported ↔ aligned check_d5ea0dcba52e_1 e :=
  allSupported_iff check_d5ea0dcba52e_1 e
example : tests check_d5ea0dcba52e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《山西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3db002981768_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理", "提高宗教工作法治化水平"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3db002981768_1 (e : Evidence) :
    review check_3db002981768_1 e = .allSupported ↔ aligned check_3db002981768_1 e :=
  allSupported_iff check_3db002981768_1 e
example : tests check_3db002981768_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第一条（节选）　为了保障教师的合法权益，提高教师的社会地位，加强教师队伍建设，提高教师素质，促进我省教育事业的发展，根据《中华人民共和国教师法》，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_5f6d882f3b18_1 : Rule :=
  ⟨"保障教师的合法权益", "提高教师的社会地位", ["加强教师队伍建设", "提高教师素质", "促进我省教育事业的发展"], (some "根据《中华人民共和国教师法》"), (some "结合本省实际")⟩
theorem rule_5f6d882f3b18_1 (e : Evidence) :
    review check_5f6d882f3b18_1 e = .allSupported ↔ aligned check_5f6d882f3b18_1 e :=
  allSupported_iff check_5f6d882f3b18_1 e
example : tests check_5f6d882f3b18_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第一条（节选）　为了保护、增殖、开发和合理利用渔业资源，发展人工养殖，保障渔业生产经营者的合法权益，促进渔业生产，根据《中华人民共和国渔业法》及有关法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_5926530a6f55_1 : Rule :=
  ⟨"保护、增殖、开发和合理利用渔业资源", "发展人工养殖", ["保障渔业生产经营者的合法权益", "促进渔业生产"], (some "根据《中华人民共和国渔业法》及有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5926530a6f55_1 (e : Evidence) :
    review check_5926530a6f55_1 e = .allSupported ↔ aligned check_5926530a6f55_1 e :=
  allSupported_iff check_5926530a6f55_1 e
example : tests check_5926530a6f55_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf
原文节选
第一条（节选）　为了推动职业教育高质量发展，提高劳动者素质和技术技能水平，促进就业创业，建设教育强省、人力资源强省和技能型社会，根据《中华人民共和国职业教育法》，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_aece02b685da_1 : Rule :=
  ⟨"推动职业教育高质量发展", "提高劳动者素质和技术技能水平", ["促进就业创业", "建设教育强省、人力资源强省和技能型社会"], (some "根据《中华人民共和国职业教育法》"), (some "结合本省实际")⟩
theorem rule_aece02b685da_1 (e : Evidence) :
    review check_aece02b685da_1 e = .allSupported ↔ aligned check_aece02b685da_1 e :=
  allSupported_iff check_aece02b685da_1 e
example : tests check_aece02b685da_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ae841245304
原文节选
第一条（节选）　为了发展高等教育事业，服务人才强省战略，促进转型发展，根据《中华人民共和国高等教育法》，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_ebe976809862_1 : Rule :=
  ⟨"发展高等教育事业", "服务人才强省战略", ["促进转型发展"], (some "根据《中华人民共和国高等教育法》"), (some "结合本省实际")⟩
theorem rule_ebe976809862_1 (e : Evidence) :
    review check_ebe976809862_1 e = .allSupported ↔ aligned check_ebe976809862_1 e :=
  allSupported_iff check_ebe976809862_1 e
example : tests check_ebe976809862_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文节选
第一条（节选）　为了促进家庭教育发展，保障未成年人健康成长，提高家庭成员素养，维护家庭和睦、社会稳定，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0ca0daf1bf8e_1 : Rule :=
  ⟨"促进家庭教育发展", "保障未成年人健康成长", ["提高家庭成员素养", "维护家庭和睦、社会稳定"], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_0ca0daf1bf8e_1 (e : Evidence) :
    review check_0ca0daf1bf8e_1 e = .allSupported ↔ aligned check_0ca0daf1bf8e_1 e :=
  allSupported_iff check_0ca0daf1bf8e_1 e
example : tests check_0ca0daf1bf8e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省小杂粮保护促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8dfaf0c1347
原文节选
第一条（节选）　为了保护小杂粮种质资源，推动小杂粮全产业链开发，促进小杂粮产业高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8ff6659734f8_1 : Rule :=
  ⟨"保护小杂粮种质资源", "推动小杂粮全产业链开发", ["促进小杂粮产业高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8ff6659734f8_1 (e : Evidence) :
    review check_8ff6659734f8_1 e = .allSupported ↔ aligned check_8ff6659734f8_1 e :=
  allSupported_iff check_8ff6659734f8_1 e
example : tests check_8ff6659734f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e291b12181
原文节选
第一条（节选）　为了促进就业，保障和改善民生，促进社会和谐稳定，根据《中华人民共和国就业促进法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6a0607183667_1 : Rule :=
  ⟨"促进就业", "保障和改善民生", ["促进社会和谐稳定"], (some "根据《中华人民共和国就业促进法》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_6a0607183667_1 (e : Evidence) :
    review check_6a0607183667_1 e = .allSupported ↔ aligned check_6a0607183667_1 e :=
  allSupported_iff check_6a0607183667_1 e
example : tests check_6a0607183667_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第一条（节选）　为了规范工程建设项目招标投标活动，保护国家利益、社会公共利益和招标投标活动当事人的合法权益，提高经济效益，保证项目质量，根据《中华人民共和国招标投标法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_18b91f7b3923_1 : Rule :=
  ⟨"规范工程建设项目招标投标活动", "保护国家利益、社会公共利益和招标投标活动当事人的合法权益", ["提高经济效益", "保证项目质量"], (some "根据《中华人民共和国招标投标法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_18b91f7b3923_1 (e : Evidence) :
    review check_18b91f7b3923_1 e = .allSupported ↔ aligned check_18b91f7b3923_1 e :=
  allSupported_iff check_18b91f7b3923_1 e
example : tests check_18b91f7b3923_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a5f776d331b28
原文节选
第一条（节选）　为了推进平安山西建设，完善社会治理体系，维护社会长治久安，推动高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2398f0b83a2f_1 : Rule :=
  ⟨"推进平安山西建设", "完善社会治理体系", ["维护社会长治久安", "推动高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2398f0b83a2f_1 (e : Evidence) :
    review check_2398f0b83a2f_1 e = .allSupported ↔ aligned check_2398f0b83a2f_1 e :=
  allSupported_iff check_2398f0b83a2f_1 e
example : tests check_2398f0b83a2f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第一条（节选）　为了加强世界文化遗产平遥古城的保护，继承和弘扬优秀历史文化，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5b7b12dccc7e_1 : Rule :=
  ⟨"加强世界文化遗产平遥古城的保护", "继承和弘扬优秀历史文化", [], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5b7b12dccc7e_1 (e : Evidence) :
    review check_5b7b12dccc7e_1 e = .allSupported ↔ aligned check_5b7b12dccc7e_1 e :=
  allSupported_iff check_5b7b12dccc7e_1 e
example : tests check_5b7b12dccc7e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文节选
第一条（节选）　为了加强建筑市场管理，规范建筑市场秩序，保障建筑市场主体的合法权益，营造公平公正的建筑市场环境，促进建筑业高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b7b396a2af4b_1 : Rule :=
  ⟨"加强建筑市场管理", "规范建筑市场秩序", ["保障建筑市场主体的合法权益", "营造公平公正的建筑市场环境", "促进建筑业高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b7b396a2af4b_1 (e : Evidence) :
    review check_b7b396a2af4b_1 e = .allSupported ↔ aligned check_b7b396a2af4b_1 e :=
  allSupported_iff check_b7b396a2af4b_1 e
example : tests check_b7b396a2af4b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第一条（节选）　为规范建设工程勘察、设计活动，保证建设工程勘察、设计质量，提高建设工程投资效益，保护人民生命和财产安全，维护当事人合法权益，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b38087747f40_1 : Rule :=
  ⟨"规范建设工程勘察、设计活动", "保证建设工程勘察、设计质量", ["提高建设工程投资效益", "保护人民生命和财产安全", "维护当事人合法权益"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_b38087747f40_1 (e : Evidence) :
    review check_b38087747f40_1 e = .allSupported ↔ aligned check_b38087747f40_1 e :=
  allSupported_iff check_b38087747f40_1 e
example : tests check_b38087747f40_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第一条（节选）　为了规范开发区管理和服务，促进开发区改革创新发展，发挥开发区功能优势和开放引领作用，推动全省经济转型发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ce976d69f611_1 : Rule :=
  ⟨"规范开发区管理和服务", "促进开发区改革创新发展", ["发挥开发区功能优势和开放引领作用", "推动全省经济转型发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ce976d69f611_1 (e : Evidence) :
    review check_ce976d69f611_1 e = .allSupported ↔ aligned check_ce976d69f611_1 e :=
  allSupported_iff check_ce976d69f611_1 e
example : tests check_ce976d69f611_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a
原文节选
第一条（节选）　为了保障志愿者、志愿服务组织和志愿服务对象的合法权益，鼓励和规范志愿服务，促进志愿服务事业健康发展，培育和践行社会主义核心价值观，根据有关法律、《志愿服务条例》等行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ff656b7e3f30_1 : Rule :=
  ⟨"保障志愿者、志愿服务组织和志愿服务对象的合法权益", "鼓励和规范志愿服务", ["促进志愿服务事业健康发展", "培育和践行社会主义核心价值观"], (some "根据有关法律、《志愿服务条例》等行政法规"), (some "结合本省实际")⟩
theorem rule_ff656b7e3f30_1 (e : Evidence) :
    review check_ff656b7e3f30_1 e = .allSupported ↔ aligned check_ff656b7e3f30_1 e :=
  allSupported_iff check_ff656b7e3f30_1 e
example : tests check_ff656b7e3f30_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761
原文节选
第一条（节选）　为了规范慈善活动，保护慈善活动参与者的合法权益，弘扬慈善文化，促进我省慈善事业健康发展，根据《中华人民共和国慈善法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_62dfd32adbe0_1 : Rule :=
  ⟨"规范慈善活动", "保护慈善活动参与者的合法权益", ["弘扬慈善文化", "促进我省慈善事业健康发展"], (some "根据《中华人民共和国慈善法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_62dfd32adbe0_1 (e : Evidence) :
    review check_62dfd32adbe0_1 e = .allSupported ↔ aligned check_62dfd32adbe0_1 e :=
  allSupported_iff check_62dfd32adbe0_1 e
example : tests check_62dfd32adbe0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第一条（节选）　为发展和繁荣技术市场，促进技术成果商品化、产业化，保障技术贸易当事人的合法权益，根据有关法律、法规，结合本省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_6dd7ebcc7278_1 : Rule :=
  ⟨"发展和繁荣技术市场", "促进技术成果商品化、产业化", ["保障技术贸易当事人的合法权益"], (some "根据有关法律、法规"), (some "结合本省实际情况")⟩
theorem rule_6dd7ebcc7278_1 (e : Evidence) :
    review check_6dd7ebcc7278_1 e = .allSupported ↔ aligned check_6dd7ebcc7278_1 e :=
  allSupported_iff check_6dd7ebcc7278_1 e
example : tests check_6dd7ebcc7278_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省政务数据管理与应用办法》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177d7ffd3a45f54
原文节选
第一条（节选）　为了促进政务数据共享开放、开发应用，提高数据要素配置效率，推进数字政府建设，提升政府宏观决策、社会治理和公共服务水平，根据有关法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_85f02f3fc469_1 : Rule :=
  ⟨"促进政务数据共享开放、开发应用", "提高数据要素配置效率", ["推进数字政府建设", "提升政府宏观决策、社会治理和公共服务水平"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_85f02f3fc469_1 (e : Evidence) :
    review check_85f02f3fc469_1 e = .allSupported ↔ aligned check_85f02f3fc469_1 e :=
  allSupported_iff check_85f02f3fc469_1 e
example : tests check_85f02f3fc469_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3
原文节选
第一条（节选）　为了加强教育督导工作，促进教育公平，推动教育事业高质量发展，根据《中华人民共和国教育法》和《教育督导条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_27bb3d4d71c2_1 : Rule :=
  ⟨"加强教育督导工作", "促进教育公平", ["推动教育事业高质量发展"], (some "根据《中华人民共和国教育法》和《教育督导条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_27bb3d4d71c2_1 (e : Evidence) :
    review check_27bb3d4d71c2_1 e = .allSupported ↔ aligned check_27bb3d4d71c2_1 e :=
  allSupported_iff check_27bb3d4d71c2_1 e
example : tests check_27bb3d4d71c2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省整沟治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186154d87de7e59
原文节选
第一条（节选）　为了促进整沟治理，保护和修复生态环境，推进乡村振兴，推动高质量发展，根据《中华人民共和国黄河保护法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7fc4d16f0a1f_1 : Rule :=
  ⟨"促进整沟治理", "保护和修复生态环境", ["推进乡村振兴", "推动高质量发展"], (some "根据《中华人民共和国黄河保护法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7fc4d16f0a1f_1 (e : Evidence) :
    review check_7fc4d16f0a1f_1 e = .allSupported ↔ aligned check_7fc4d16f0a1f_1 e :=
  allSupported_iff check_7fc4d16f0a1f_1 e
example : tests check_7fc4d16f0a1f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文节选
第一条（节选）　为了促进旅游业高质量发展，满足人民群众多样化、多层次旅游需求，建设旅游强省，根据《中华人民共和国旅游法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_42fac611b41c_1 : Rule :=
  ⟨"促进旅游业高质量发展", "满足人民群众多样化、多层次旅游需求", ["建设旅游强省"], (some "根据《中华人民共和国旅游法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_42fac611b41c_1 (e : Evidence) :
    review check_42fac611b41c_1 e = .allSupported ↔ aligned check_42fac611b41c_1 e :=
  allSupported_iff check_42fac611b41c_1 e
example : tests check_42fac611b41c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第一条（节选）　为促进旅游业发展，合理开发、利用和保护旅游资源，规范旅游市场秩序，维护旅游者和旅游经营者的合法权益，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d1eefdaebe9d_1 : Rule :=
  ⟨"促进旅游业发展", "合理开发、利用和保护旅游资源", ["规范旅游市场秩序", "维护旅游者和旅游经营者的合法权益"], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_d1eefdaebe9d_1 (e : Evidence) :
    review check_d1eefdaebe9d_1 e = .allSupported ↔ aligned check_d1eefdaebe9d_1 e :=
  allSupported_iff check_d1eefdaebe9d_1 e
example : tests check_d1eefdaebe9d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第一条（节选）　为了有效利用和保护无线电频谱资源，规范无线电业务活动，维护无线电波秩序，保障国家安全和公民生命财产安全，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_86d81edf253f_1 : Rule :=
  ⟨"有效利用和保护无线电频谱资源", "规范无线电业务活动", ["维护无线电波秩序", "保障国家安全和公民生命财产安全"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_86d81edf253f_1 (e : Evidence) :
    review check_86d81edf253f_1 e = .allSupported ↔ aligned check_86d81edf253f_1 e :=
  allSupported_iff check_86d81edf253f_1 e
example : tests check_86d81edf253f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第一条（节选）　为了规范机关运行保障工作，节约机关运行成本,促进机关高效有序运行，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4f43aa8b1966_1 : Rule :=
  ⟨"规范机关运行保障工作", "节约机关运行成本,促进机关高效有序运行", [], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4f43aa8b1966_1 (e : Evidence) :
    review check_4f43aa8b1966_1 e = .allSupported ↔ aligned check_4f43aa8b1966_1 e :=
  allSupported_iff check_4f43aa8b1966_1 e
example : tests check_4f43aa8b1966_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第一条（节选）　为保障村民行使选举权利，规范村民委员会选举工作，根据宪法和村民委员会组织法，制定本办法。
并列立法目的与制定依据
-/
def check_f0dd1ae32a6b_1 : Rule :=
  ⟨"保障村民行使选举权利", "规范村民委员会选举工作", [], (some "根据宪法和村民委员会组织法"), none⟩
theorem rule_f0dd1ae32a6b_1 (e : Evidence) :
    review check_f0dd1ae32a6b_1 e = .allSupported ↔ aligned check_f0dd1ae32a6b_1 e :=
  allSupported_iff check_f0dd1ae32a6b_1 e
example : tests check_f0dd1ae32a6b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第一条（节选）　为了培育、保护和合理利用森林风景资源，规范森林公园建设和管理，促进生态文明建设，满足人民群众提高生活质量的需求，根据《中华人民共和国森林法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_11f5a6be7026_1 : Rule :=
  ⟨"培育、保护和合理利用森林风景资源", "规范森林公园建设和管理", ["促进生态文明建设", "满足人民群众提高生活质量的需求"], (some "根据《中华人民共和国森林法》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_11f5a6be7026_1 (e : Evidence) :
    review check_11f5a6be7026_1 e = .allSupported ↔ aligned check_11f5a6be7026_1 e :=
  allSupported_iff check_11f5a6be7026_1 e
example : tests check_11f5a6be7026_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文节选
第一条（节选）　为了优化民营经济发展环境，保护民营企业和个体工商户合法权益，激发民营经济活力和创造力，促进民营经济高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f5bc3fadea96_1 : Rule :=
  ⟨"优化民营经济发展环境", "保护民营企业和个体工商户合法权益", ["激发民营经济活力和创造力", "促进民营经济高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f5bc3fadea96_1 (e : Evidence) :
    review check_f5bc3fadea96_1 e = .allSupported ↔ aligned check_f5bc3fadea96_1 e :=
  allSupported_iff check_f5bc3fadea96_1 e
example : tests check_f5bc3fadea96_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d414401145
原文节选
第一条（节选）　为了合理开发利用和保护气候资源，促进经济社会可持续发展，根据《中华人民共和国气象法》等法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8722c52b9c5c_1 : Rule :=
  ⟨"合理开发利用和保护气候资源", "促进经济社会可持续发展", [], (some "根据《中华人民共和国气象法》等法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_8722c52b9c5c_1 (e : Evidence) :
    review check_8722c52b9c5c_1 e = .allSupported ↔ aligned check_8722c52b9c5c_1 e :=
  allSupported_iff check_8722c52b9c5c_1 e
example : tests check_8722c52b9c5c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第一条（节选）　为加强水工程的管理和保护，充分发挥水工程的综合效益，根据《中华人民共和国水法》及国家其他有关法律、法规，结合本省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_3de1d05ccfc0_1 : Rule :=
  ⟨"加强水工程的管理和保护", "充分发挥水工程的综合效益", [], (some "根据《中华人民共和国水法》及国家其他有关法律、法规"), (some "结合本省实际情况")⟩
theorem rule_3de1d05ccfc0_1 (e : Evidence) :
    review check_3de1d05ccfc0_1 e = .allSupported ↔ aligned check_3de1d05ccfc0_1 e :=
  allSupported_iff check_3de1d05ccfc0_1 e
example : tests check_3de1d05ccfc0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第一条（节选）　为了保护和改善环境，防治水污染，保护水生态，保障饮用水安全，维护公众健康，推进生态文明建设，根据《中华人民共和国水污染防治法》等相关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_13905b1b4cad_1 : Rule :=
  ⟨"保护和改善环境", "防治水污染", ["保护水生态", "保障饮用水安全", "维护公众健康", "推进生态文明建设"], (some "根据《中华人民共和国水污染防治法》等相关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_13905b1b4cad_1 (e : Evidence) :
    review check_13905b1b4cad_1 e = .allSupported ↔ aligned check_13905b1b4cad_1 e :=
  allSupported_iff check_13905b1b4cad_1 e
example : tests check_13905b1b4cad_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第一条（节选）　为了合理开发、利用、节约和保护水资源，加强水资源管理，发挥水资源的综合效益，推动高质量发展，根据《中华人民共和国水法》及有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1afa8a0a96d5_1 : Rule :=
  ⟨"合理开发、利用、节约和保护水资源", "加强水资源管理", ["发挥水资源的综合效益", "推动高质量发展"], (some "根据《中华人民共和国水法》及有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1afa8a0a96d5_1 (e : Evidence) :
    review check_1afa8a0a96d5_1 e = .allSupported ↔ aligned check_1afa8a0a96d5_1 e :=
  allSupported_iff check_1afa8a0a96d5_1 e
example : tests check_1afa8a0a96d5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第一条（节选）　为了保护永久性生态公益林，改善生态环境，促进经济社会可持续发展，根据《中华人民共和国森林法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_52ff6c746df4_1 : Rule :=
  ⟨"保护永久性生态公益林", "改善生态环境", ["促进经济社会可持续发展"], (some "根据《中华人民共和国森林法》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_52ff6c746df4_1 (e : Evidence) :
    review check_52ff6c746df4_1 e = .allSupported ↔ aligned check_52ff6c746df4_1 e :=
  allSupported_iff check_52ff6c746df4_1 e
example : tests check_52ff6c746df4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省汾河中上游流域水资源管理和水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e
原文节选
第一条（节选）　为加强汾河中上游流域水资源管理和水环境保护，保证饮用水安全，提高汾河中上游流域内水工程和万家寨引黄工程的经济效益、环境效益和社会效益，根据《中华人民共和国水法》、《中华人民共和国水污染防治法》及有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e47aae4d68ce_1 : Rule :=
  ⟨"加强汾河中上游流域水资源管理和水环境保护", "保证饮用水安全", ["提高汾河中上游流域内水工程和万家寨引黄工程的经济效益、环境效益和社会效益"], (some "根据《中华人民共和国水法》、《中华人民共和国水污染防治法》及有关法律、法规"), (some "结合本省实际")⟩
theorem rule_e47aae4d68ce_1 (e : Evidence) :
    review check_e47aae4d68ce_1 e = .allSupported ↔ aligned check_e47aae4d68ce_1 e :=
  allSupported_iff check_e47aae4d68ce_1 e
example : tests check_e47aae4d68ce_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第一条（节选）　为了防治汾河流域水污染，改善水质，保护环境，保障人体健康和人民生活、生产用水，促进经济和环境的协调发展，根据《中华人民共和国水污染防治法》和其他有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_65a5093646bd_1 : Rule :=
  ⟨"防治汾河流域水污染", "改善水质", ["保护环境", "保障人体健康和人民生活、生产用水", "促进经济和环境的协调发展"], (some "根据《中华人民共和国水污染防治法》和其他有关法律、法规"), (some "结合本省实际")⟩
theorem rule_65a5093646bd_1 (e : Evidence) :
    review check_65a5093646bd_1 e = .allSupported ↔ aligned check_65a5093646bd_1 e :=
  allSupported_iff check_65a5093646bd_1 e
example : tests check_65a5093646bd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第一条（节选）　为了加强汾河流域生态修复与保护，规范流域内开发、利用、建设等活动，实现汾河流域生态良好的目标，促进经济社会可持续发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_900383ee45fc_1 : Rule :=
  ⟨"加强汾河流域生态修复与保护", "规范流域内开发、利用、建设等活动", ["实现汾河流域生态良好的目标", "促进经济社会可持续发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_900383ee45fc_1 (e : Evidence) :
    review check_900383ee45fc_1 e = .allSupported ↔ aligned check_900383ee45fc_1 e :=
  allSupported_iff check_900383ee45fc_1 e
example : tests check_900383ee45fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文节选
第一条（节选）　为了加强泉域水资源保护，合理利用泉域水资源，根据《中华人民共和国水法》《地下水管理条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_24e5e4512db4_1 : Rule :=
  ⟨"加强泉域水资源保护", "合理利用泉域水资源", [], (some "根据《中华人民共和国水法》《地下水管理条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_24e5e4512db4_1 (e : Evidence) :
    review check_24e5e4512db4_1 e = .allSupported ↔ aligned check_24e5e4512db4_1 e :=
  allSupported_iff check_24e5e4512db4_1 e
example : tests check_24e5e4512db4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文节选
第一条（节选）　为了规范和促进法律援助工作，保障公民和有关当事人的合法权益，维护社会公平正义，根据《中华人民共和国法律援助法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5b0efa5aada2_1 : Rule :=
  ⟨"规范和促进法律援助工作", "保障公民和有关当事人的合法权益", ["维护社会公平正义"], (some "根据《中华人民共和国法律援助法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5b0efa5aada2_1 (e : Evidence) :
    review check_5b0efa5aada2_1 e = .allSupported ↔ aligned check_5b0efa5aada2_1 e :=
  allSupported_iff check_5b0efa5aada2_1 e
example : tests check_5b0efa5aada2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第一条（节选）　为了保护消费者合法权益，维护社会经济秩序，促进社会主义市场经济健康发展，根据《中华人民共和国消费者权益保护法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1e40c6ff9d63_1 : Rule :=
  ⟨"保护消费者合法权益", "维护社会经济秩序", ["促进社会主义市场经济健康发展"], (some "根据《中华人民共和国消费者权益保护法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1e40c6ff9d63_1 (e : Evidence) :
    review check_1e40c6ff9d63_1 e = .allSupported ↔ aligned check_1e40c6ff9d63_1 e :=
  allSupported_iff check_1e40c6ff9d63_1 e
example : tests check_1e40c6ff9d63_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_926a84e4ae54_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_926a84e4ae54_1 (e : Evidence) :
    review check_926a84e4ae54_1 e = .allSupported ↔ aligned check_926a84e4ae54_1 e :=
  allSupported_iff check_926a84e4ae54_1 e
example : tests check_926a84e4ae54_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，防止燃气安全事故，保障公民生命、财产安全和公共安全，维护燃气用户和燃气经营企业的合法权益，促进燃气事业健康发展，根据《中华人民共和国安全生产法》《城镇燃气管理条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4af4c06e380b_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应", ["防止燃气安全事故", "保障公民生命、财产安全和公共安全", "维护燃气用户和燃气经营企业的合法权益", "促进燃气事业健康发展"], (some "根据《中华人民共和国安全生产法》《城镇燃气管理条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4af4c06e380b_1 (e : Evidence) :
    review check_4af4c06e380b_1 e = .allSupported ↔ aligned check_4af4c06e380b_1 e :=
  allSupported_iff check_4af4c06e380b_1 e
example : tests check_4af4c06e380b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第一条（节选）　为了提升物业服务水平，规范物业管理活动，维护业主、物业服务人等相关主体的合法权益，营造良好的生活和工作环境，根据《中华人民共和国民法典》、《物业管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_17b1f4937134_1 : Rule :=
  ⟨"提升物业服务水平", "规范物业管理活动", ["维护业主、物业服务人等相关主体的合法权益", "营造良好的生活和工作环境"], (some "根据《中华人民共和国民法典》、《物业管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_17b1f4937134_1 (e : Evidence) :
    review check_17b1f4937134_1 e = .allSupported ↔ aligned check_17b1f4937134_1 e :=
  allSupported_iff check_17b1f4937134_1 e
example : tests check_17b1f4937134_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第一条（节选）　为了保护和改善生态环境，防治污染和其他公害，保障公众健康，维护生态安全，加强生态文明建设，全面推进人与自然和谐共生的美丽山西建设，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_56943767deaf_1 : Rule :=
  ⟨"保护和改善生态环境", "防治污染和其他公害", ["保障公众健康", "维护生态安全", "加强生态文明建设", "全面推进人与自然和谐共生的美丽山西建设"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_56943767deaf_1 (e : Evidence) :
    review check_56943767deaf_1 e = .allSupported ↔ aligned check_56943767deaf_1 e :=
  allSupported_iff check_56943767deaf_1 e
example : tests check_56943767deaf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文节选
第一条（节选）　为了加强电力设施保护，保障电力安全有序运行，维护社会公共利益和公共安全，根据《中华人民共和国电力法》、《电力设施保护条例》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4992678c1e0e_1 : Rule :=
  ⟨"加强电力设施保护", "保障电力安全有序运行", ["维护社会公共利益和公共安全"], (some "根据《中华人民共和国电力法》、《电力设施保护条例》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_4992678c1e0e_1 (e : Evidence) :
    review check_4992678c1e0e_1 e = .allSupported ↔ aligned check_4992678c1e0e_1 e :=
  allSupported_iff check_4992678c1e0e_1 e
example : tests check_4992678c1e0e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第一条（节选）　为了加强电动自行车管理，维护道路交通秩序，预防和减少安全事故，保护人身、财产安全，根据《中华人民共和国道路交通安全法》、《中华人民共和国产品质量法》、《中华人民共和国消防法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_dadaa28b07cc_1 : Rule :=
  ⟨"加强电动自行车管理", "维护道路交通秩序", ["预防和减少安全事故", "保护人身、财产安全"], (some "根据《中华人民共和国道路交通安全法》、《中华人民共和国产品质量法》、《中华人民共和国消防法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_dadaa28b07cc_1 (e : Evidence) :
    review check_dadaa28b07cc_1 e = .allSupported ↔ aligned check_dadaa28b07cc_1 e :=
  allSupported_iff check_dadaa28b07cc_1 e
example : tests check_dadaa28b07cc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文节选
第一条（节选）　为了加强畜禽屠宰管理，提高畜禽产品质量安全水平，保障人民身体健康，根据《中华人民共和国畜牧法》《生猪屠宰管理条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0bf1c96b9d2f_1 : Rule :=
  ⟨"加强畜禽屠宰管理", "提高畜禽产品质量安全水平", ["保障人民身体健康"], (some "根据《中华人民共和国畜牧法》《生猪屠宰管理条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0bf1c96b9d2f_1 (e : Evidence) :
    review check_0bf1c96b9d2f_1 e = .allSupported ↔ aligned check_0bf1c96b9d2f_1 e :=
  allSupported_iff check_0bf1c96b9d2f_1 e
example : tests check_0bf1c96b9d2f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省知识产权保护工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827
原文节选
第一条（节选）　为了加强知识产权保护，激发创新创业创造活力，推动高质量转型发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_89a4654f3225_1 : Rule :=
  ⟨"加强知识产权保护", "激发创新创业创造活力", ["推动高质量转型发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_89a4654f3225_1 (e : Evidence) :
    review check_89a4654f3225_1 e = .allSupported ↔ aligned check_89a4654f3225_1 e :=
  allSupported_iff check_89a4654f3225_1 e
example : tests check_89a4654f3225_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第一条（节选）　为加强矿产资源管理，合理勘查、开发利用和保护矿产资源，保障探矿权人、采矿权人的合法权益，促进矿业发展，保护地质、生态环境，根据《中华人民共和国矿产资源法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d758c040305c_1 : Rule :=
  ⟨"加强矿产资源管理", "合理勘查、开发利用和保护矿产资源", ["保障探矿权人、采矿权人的合法权益", "促进矿业发展", "保护地质、生态环境"], (some "根据《中华人民共和国矿产资源法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_d758c040305c_1 (e : Evidence) :
    review check_d758c040305c_1 e = .allSupported ↔ aligned check_d758c040305c_1 e :=
  allSupported_iff check_d758c040305c_1 e
example : tests check_d758c040305c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第一条（节选）　为了加强社会信用管理，推进社会信用体系建设，提高社会诚信意识和信用水平，弘扬中华民族诚信优良传统，保护自然人、法人和非法人组织（以下简称信用主体）合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6a9c7b1d79ed_1 : Rule :=
  ⟨"加强社会信用管理", "推进社会信用体系建设", ["提高社会诚信意识和信用水平", "弘扬中华民族诚信优良传统", "保护自然人、法人和非法人组织（以下简称信用主体）合法权益"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6a9c7b1d79ed_1 (e : Evidence) :
    review check_6a9c7b1d79ed_1 e = .allSupported ↔ aligned check_6a9c7b1d79ed_1 e :=
  allSupported_iff check_6a9c7b1d79ed_1 e
example : tests check_6a9c7b1d79ed_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文节选
第一条（节选）　为了促进社区居家养老服务高质量发展，满足老年人的社区居家养老服务需求，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c63211af4537_1 : Rule :=
  ⟨"促进社区居家养老服务高质量发展", "满足老年人的社区居家养老服务需求", [], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_c63211af4537_1 (e : Evidence) :
    review check_c63211af4537_1 e = .allSupported ↔ aligned check_c63211af4537_1 e :=
  allSupported_iff check_c63211af4537_1 e
example : tests check_c63211af4537_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省禁牧轮牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860fca3f835863
原文节选
第一条（节选）　为了保护、培育和修复林草植被，维护生态安全，促进经济社会可持续发展，根据《中华人民共和国草原法》《中华人民共和国森林法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7b8bf3112d48_1 : Rule :=
  ⟨"保护、培育和修复林草植被", "维护生态安全", ["促进经济社会可持续发展"], (some "根据《中华人民共和国草原法》《中华人民共和国森林法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7b8bf3112d48_1 (e : Evidence) :
    review check_7b8bf3112d48_1 e = .allSupported ↔ aligned check_7b8bf3112d48_1 e :=
  allSupported_iff check_7b8bf3112d48_1 e
example : tests check_7b8bf3112d48_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文节选
第一条（节选）　为明确私营企业工会的权利和义务，维护职工合法权益，促进私营企业健康发展，根据《中华人民共和国工会法》、《中华人民共和国劳动法》等有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8ebf19f43179_1 : Rule :=
  ⟨"明确私营企业工会的权利和义务", "维护职工合法权益", ["促进私营企业健康发展"], (some "根据《中华人民共和国工会法》、《中华人民共和国劳动法》等有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_8ebf19f43179_1 (e : Evidence) :
    review check_8ebf19f43179_1 e = .allSupported ↔ aligned check_8ebf19f43179_1 e :=
  allSupported_iff check_8ebf19f43179_1 e
example : tests check_8ebf19f43179_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5
原文节选
第一条（节选）　为保障各级科学技术协会依法开展活动，发挥其在社会主义现代化建设中的作用，实施科教兴晋战略，促进科学技术进步，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_07071f8c04c6_1 : Rule :=
  ⟨"保障各级科学技术协会依法开展活动", "发挥其在社会主义现代化建设中的作用", ["实施科教兴晋战略", "促进科学技术进步"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_07071f8c04c6_1 (e : Evidence) :
    review check_07071f8c04c6_1 e = .allSupported ↔ aligned check_07071f8c04c6_1 e :=
  allSupported_iff check_07071f8c04c6_1 e
example : tests check_07071f8c04c6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f26e352468c
原文节选
第一条（节选）　为了全面促进科学技术进步，发挥科学技术第一生产力、创新第一动力、人才第一资源的作用，培育和发展新质生产力，促进经济社会发展，根据《中华人民共和国科学技术进步法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ffcac9ec235b_1 : Rule :=
  ⟨"全面促进科学技术进步", "发挥科学技术第一生产力、创新第一动力、人才第一资源的作用", ["培育和发展新质生产力", "促进经济社会发展"], (some "根据《中华人民共和国科学技术进步法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ffcac9ec235b_1 (e : Evidence) :
    review check_ffcac9ec235b_1 e = .allSupported ↔ aligned check_ffcac9ec235b_1 e :=
  allSupported_iff check_ffcac9ec235b_1 e
example : tests check_ffcac9ec235b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第一条（节选）　为了实施创新驱动发展战略，提高科技创新能力，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e0be0ffad8fe_1 : Rule :=
  ⟨"实施创新驱动发展战略", "提高科技创新能力", [], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_e0be0ffad8fe_1 (e : Evidence) :
    review check_e0be0ffad8fe_1 e = .allSupported ↔ aligned check_e0be0ffad8fe_1 e :=
  allSupported_iff check_e0be0ffad8fe_1 e
example : tests check_e0be0ffad8fe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
原文节选
第一条（节选）　为了保障粮食有效供给，确保粮食安全，提高防范和抵御粮食安全风险能力，维护经济社会稳定和国家安全，根据《中华人民共和国粮食安全保障法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1921ee1cca1e_1 : Rule :=
  ⟨"保障粮食有效供给", "确保粮食安全", ["提高防范和抵御粮食安全风险能力", "维护经济社会稳定和国家安全"], (some "根据《中华人民共和国粮食安全保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1921ee1cca1e_1 (e : Evidence) :
    review check_1921ee1cca1e_1 e = .allSupported ↔ aligned check_1921ee1cca1e_1 e :=
  allSupported_iff check_1921ee1cca1e_1 e
example : tests check_1921ee1cca1e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第一条（节选）　为了保护人的生命和健康，维护人的尊严，弘扬人道、博爱、奉献精神，保障和规范红十字会依法履行职责，促进红十字事业发展，根据《中华人民共和国红十字会法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ff18f64d3188_1 : Rule :=
  ⟨"保护人的生命和健康", "维护人的尊严", ["弘扬人道、博爱、奉献精神", "保障和规范红十字会依法履行职责", "促进红十字事业发展"], (some "根据《中华人民共和国红十字会法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ff18f64d3188_1 (e : Evidence) :
    review check_ff18f64d3188_1 e = .allSupported ↔ aligned check_ff18f64d3188_1 e :=
  allSupported_iff check_ff18f64d3188_1 e
example : tests check_ff18f64d3188_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d
原文节选
第一条（节选）　为了规范统计活动，提高统计工作质量，保障统计资料的真实性、准确性、完整性和及时性，发挥统计在服务经济社会发展中的重要作用，根据《中华人民共和国统计法》和《中华人民共和国统计法实施条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_53e5fc70fc1e_1 : Rule :=
  ⟨"规范统计活动", "提高统计工作质量", ["保障统计资料的真实性、准确性、完整性和及时性", "发挥统计在服务经济社会发展中的重要作用"], (some "根据《中华人民共和国统计法》和《中华人民共和国统计法实施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_53e5fc70fc1e_1 (e : Evidence) :
    review check_53e5fc70fc1e_1 e = .allSupported ↔ aligned check_53e5fc70fc1e_1 e :=
  allSupported_iff check_53e5fc70fc1e_1 e
example : tests check_53e5fc70fc1e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第一条（节选）　为了促进绿色建筑发展，规范绿色建筑活动，推进建筑领域节能减排，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_604cbc00275b_1 : Rule :=
  ⟨"促进绿色建筑发展", "规范绿色建筑活动", ["推进建筑领域节能减排"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_604cbc00275b_1 (e : Evidence) :
    review check_604cbc00275b_1 e = .allSupported ↔ aligned check_604cbc00275b_1 e :=
  allSupported_iff check_604cbc00275b_1 e
example : tests check_604cbc00275b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文节选
第一条（节选）　为了促进节约用水，保障水安全，推进生态文明建设，推动高质量发展，根据《中华人民共和国水法》、《节约用水条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5aade6f0fe33_1 : Rule :=
  ⟨"促进节约用水", "保障水安全", ["推进生态文明建设", "推动高质量发展"], (some "根据《中华人民共和国水法》、《节约用水条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5aade6f0fe33_1 (e : Evidence) :
    review check_5aade6f0fe33_1 e = .allSupported ↔ aligned check_5aade6f0fe33_1 e :=
  allSupported_iff check_5aade6f0fe33_1 e
example : tests check_5aade6f0fe33_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文节选
第一条（节选）　为了节约能源，提高能源利用效率，保护和改善环境，促进生态文明建设和经济社会高质量发展，根据《中华人民共和国节约能源法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_97994a3462b1_1 : Rule :=
  ⟨"节约能源", "提高能源利用效率", ["保护和改善环境", "促进生态文明建设和经济社会高质量发展"], (some "根据《中华人民共和国节约能源法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_97994a3462b1_1 (e : Evidence) :
    review check_97994a3462b1_1 e = .allSupported ↔ aligned check_97994a3462b1_1 e :=
  allSupported_iff check_97994a3462b1_1 e
example : tests check_97994a3462b1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第一条（节选）　为保护和奖励见义勇为人员，弘扬社会正气，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bc1593e02c5e_1 : Rule :=
  ⟨"保护和奖励见义勇为人员", "弘扬社会正气", [], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_bc1593e02c5e_1 (e : Evidence) :
    review check_bc1593e02c5e_1 e = .allSupported ↔ aligned check_bc1593e02c5e_1 e :=
  allSupported_iff check_bc1593e02c5e_1 e
example : tests check_bc1593e02c5e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de
原文节选
第一条（节选）　为保护计算机信息系统安全，维护国家安全、社会公共利益和公民的合法权益，根据《中华人民共和国计算机信息系统安全保护条例》及有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8412fa87a1a9_1 : Rule :=
  ⟨"保护计算机信息系统安全", "维护国家安全、社会公共利益和公民的合法权益", [], (some "根据《中华人民共和国计算机信息系统安全保护条例》及有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8412fa87a1a9_1 (e : Evidence) :
    review check_8412fa87a1a9_1 e = .allSupported ↔ aligned check_8412fa87a1a9_1 e :=
  allSupported_iff check_8412fa87a1a9_1 e
example : tests check_8412fa87a1a9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第一条（节选）　为加强计量监督管理，保障国家计量单位制的统一和量值的准确可靠，保护用户、消费者的合法权益，维护社会经济秩序，根据《中华人民共和国计量法》及有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e2127be64680_1 : Rule :=
  ⟨"加强计量监督管理", "保障国家计量单位制的统一和量值的准确可靠", ["保护用户、消费者的合法权益", "维护社会经济秩序"], (some "根据《中华人民共和国计量法》及有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_e2127be64680_1 (e : Evidence) :
    review check_e2127be64680_1 e = .allSupported ↔ aligned check_e2127be64680_1 e :=
  allSupported_iff check_e2127be64680_1 e
example : tests check_e2127be64680_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第一条（节选）　为了规范通信设施建设与保护，保障通信安全和畅通，提升通信服务水平，促进经济社会发展，根据《中华人民共和国电信条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c877cf91a0ca_1 : Rule :=
  ⟨"规范通信设施建设与保护", "保障通信安全和畅通", ["提升通信服务水平", "促进经济社会发展"], (some "根据《中华人民共和国电信条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c877cf91a0ca_1 (e : Evidence) :
    review check_c877cf91a0ca_1 e = .allSupported ↔ aligned check_c877cf91a0ca_1 e :=
  allSupported_iff check_c877cf91a0ca_1 e
example : tests check_c877cf91a0ca_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文节选
第一条（节选）　为了维护道路运输市场秩序，保护道路运输各方当事人的合法权益，保障道路运输安全和人民生命财产安全，根据《中华人民共和国安全生产法》、《中华人民共和国道路运输条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_299b4f41a4cb_1 : Rule :=
  ⟨"维护道路运输市场秩序", "保护道路运输各方当事人的合法权益", ["保障道路运输安全和人民生命财产安全"], (some "根据《中华人民共和国安全生产法》、《中华人民共和国道路运输条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_299b4f41a4cb_1 (e : Evidence) :
    review check_299b4f41a4cb_1 e = .allSupported ↔ aligned check_299b4f41a4cb_1 e :=
  allSupported_iff check_299b4f41a4cb_1 e
example : tests check_299b4f41a4cb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文节选
第一条（节选）　为了保障邮政普遍服务，规范邮政市场秩序，维护邮政通信畅通和安全，促进邮政业健康发展，根据《中华人民共和国邮政法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0a109722ec7b_1 : Rule :=
  ⟨"保障邮政普遍服务", "规范邮政市场秩序", ["维护邮政通信畅通和安全", "促进邮政业健康发展"], (some "根据《中华人民共和国邮政法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_0a109722ec7b_1 (e : Evidence) :
    review check_0a109722ec7b_1 e = .allSupported ↔ aligned check_0a109722ec7b_1 e :=
  allSupported_iff check_0a109722ec7b_1 e
example : tests check_0a109722ec7b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e8130a8811771
原文节选
第一条（节选）　为了加强非物质文化遗产系统性保护，继承和弘扬中华优秀传统文化，促进社会主义精神文明建设，根据《中华人民共和国非物质文化遗产法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_44f8e6b58630_1 : Rule :=
  ⟨"加强非物质文化遗产系统性保护", "继承和弘扬中华优秀传统文化", ["促进社会主义精神文明建设"], (some "根据《中华人民共和国非物质文化遗产法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_44f8e6b58630_1 (e : Evidence) :
    review check_44f8e6b58630_1 e = .allSupported ↔ aligned check_44f8e6b58630_1 e :=
  allSupported_iff check_44f8e6b58630_1 e
example : tests check_44f8e6b58630_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省预防和制止餐饮浪费规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1
原文节选
第一条（节选）　为了预防和制止餐饮浪费，营造厉行勤俭节约、反对餐饮浪费的社会风尚，弘扬传承中华民族崇尚节俭传统美德，根据有关法律、行政法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_d1ab33cc2c2b_1 : Rule :=
  ⟨"预防和制止餐饮浪费", "营造厉行勤俭节约、反对餐饮浪费的社会风尚", ["弘扬传承中华民族崇尚节俭传统美德"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d1ab33cc2c2b_1 (e : Evidence) :
    review check_d1ab33cc2c2b_1 e = .allSupported ↔ aligned check_d1ab33cc2c2b_1 e :=
  allSupported_iff check_d1ab33cc2c2b_1 e
example : tests check_d1ab33cc2c2b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
原文节选
第一条（节选）　为了规范预防职务犯罪工作，促进国家工作人员依法履行职务，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cbf45a24c78a_1 : Rule :=
  ⟨"规范预防职务犯罪工作", "促进国家工作人员依法履行职务", [], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_cbf45a24c78a_1 (e : Evidence) :
    review check_cbf45a24c78a_1 e = .allSupported ↔ aligned check_cbf45a24c78a_1 e :=
  allSupported_iff check_cbf45a24c78a_1 e
example : tests check_cbf45a24c78a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第一条（节选）　为有效保护和合理利用风景名胜资源，加强对风景名胜区的管理，根据国家《风景名胜区条例》和其他有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3b799e172a21_1 : Rule :=
  ⟨"有效保护和合理利用风景名胜资源", "加强对风景名胜区的管理", [], (some "根据国家《风景名胜区条例》和其他有关法律、法规"), (some "结合本省实际")⟩
theorem rule_3b799e172a21_1 (e : Evidence) :
    review check_3b799e172a21_1 e = .allSupported ↔ aligned check_3b799e172a21_1 e :=
  allSupported_iff check_3b799e172a21_1 e
example : tests check_3b799e172a21_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第一条（节选）　为了规范食品小作坊、小经营店和小摊点生产经营活动，保证食品安全，方便群众生活，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》和其他有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e87f9fb5337d_1 : Rule :=
  ⟨"规范食品小作坊、小经营店和小摊点生产经营活动", "保证食品安全", ["方便群众生活", "保障公众身体健康和生命安全"], (some "根据《中华人民共和国食品安全法》和其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_e87f9fb5337d_1 (e : Evidence) :
    review check_e87f9fb5337d_1 e = .allSupported ↔ aligned check_e87f9fb5337d_1 e :=
  allSupported_iff check_e87f9fb5337d_1 e
example : tests check_e87f9fb5337d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第一条（节选）　为了规范高速公路管理，保障高速公路完好、安全和畅通，提升高速公路服务水平，维护高速公路使用者和经营者的合法权益，根据《中华人民共和国公路法》、《中华人民共和国道路交通安全法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bc3d1024eb4a_1 : Rule :=
  ⟨"规范高速公路管理", "保障高速公路完好、安全和畅通", ["提升高速公路服务水平", "维护高速公路使用者和经营者的合法权益"], (some "根据《中华人民共和国公路法》、《中华人民共和国道路交通安全法》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_bc3d1024eb4a_1 (e : Evidence) :
    review check_bc3d1024eb4a_1 e = .allSupported ↔ aligned check_bc3d1024eb4a_1 e :=
  allSupported_iff check_bc3d1024eb4a_1 e
example : tests check_bc3d1024eb4a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《山西省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b
原文节选
第一条（节选）　为了加强黄河流域生态保护，推动生态文明建设，推进水资源节约集约利用，促进高质量发展，根据《中华人民共和国黄河保护法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e0ce3311300c_1 : Rule :=
  ⟨"加强黄河流域生态保护", "推动生态文明建设", ["推进水资源节约集约利用", "促进高质量发展"], (some "根据《中华人民共和国黄河保护法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e0ce3311300c_1 (e : Evidence) :
    review check_e0ce3311300c_1 e = .allSupported ↔ aligned check_e0ce3311300c_1 e :=
  allSupported_iff check_e0ce3311300c_1 e
example : tests check_e0ce3311300c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
