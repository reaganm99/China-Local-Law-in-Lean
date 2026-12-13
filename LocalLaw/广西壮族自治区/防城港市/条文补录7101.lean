import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《防城港市京族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe2dc86d5d8f
原文节选
第一条（节选）　为了传承和弘扬中华优秀传统文化，加强京族文化保护，促进民族团结进步和经济社会高质量发展，根据《中华人民共和国民族团结进步促进法》、《中华人民共和国文物保护法》、《中华人民共和国非物质文化遗产法》、《广西壮族自治区文物保护条例》、《广西壮族自治区非物质文化遗产保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f631fac10cb9_1 : Rule :=
  ⟨"传承和弘扬中华优秀传统文化", "加强京族文化保护", ["促进民族团结进步和经济社会高质量发展"], (some "根据《中华人民共和国民族团结进步促进法》、《中华人民共和国文物保护法》、《中华人民共和国非物质文化遗产法》、《广西壮族自治区文物保护条例》、《广西壮族自治区非物质文化遗产保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f631fac10cb9_1 (e : Evidence) :
    review check_f631fac10cb9_1 e = .allSupported ↔ aligned check_f631fac10cb9_1 e :=
  allSupported_iff check_f631fac10cb9_1 e
example : tests check_f631fac10cb9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《防城港市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190529a047351e8
原文节选
第一条（节选）　为了持续优化营商环境，维护市场主体合法权益，激发市场主体活力，推动经济社会高质量发展，根据国务院《优化营商环境条例》《广西壮族自治区优化营商环境条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_cad716ad2233_1 : Rule :=
  ⟨"持续优化营商环境", "维护市场主体合法权益", ["激发市场主体活力", "推动经济社会高质量发展"], (some "根据国务院《优化营商环境条例》《广西壮族自治区优化营商环境条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_cad716ad2233_1 (e : Evidence) :
    review check_cad716ad2233_1 e = .allSupported ↔ aligned check_cad716ad2233_1 e :=
  allSupported_iff check_cad716ad2233_1 e
example : tests check_cad716ad2233_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文节选
第一条（节选）　为了加强本市公共汽车客运管理，规范公共交通秩序，保障运营安全，提高服务质量，维护乘客、运营企业及其从业人员合法权益，促进公共汽车客运事业健康有序发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3ef4a50c3a1c_1 : Rule :=
  ⟨"加强本市公共汽车客运管理", "规范公共交通秩序", ["保障运营安全", "提高服务质量", "维护乘客、运营企业及其从业人员合法权益", "促进公共汽车客运事业健康有序发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_3ef4a50c3a1c_1 (e : Evidence) :
    review check_3ef4a50c3a1c_1 e = .allSupported ↔ aligned check_3ef4a50c3a1c_1 e :=
  allSupported_iff check_3ef4a50c3a1c_1 e
example : tests check_3ef4a50c3a1c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文节选
第一条（节选）　为了规范农贸市场建设和管理，维护农贸市场秩序，保护农贸市场开办者、经营者和消费者合法权益，促进农贸市场健康发展，根据《中华人民共和国城乡规划法》《广西壮族自治区商品交易市场管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_46ffe9ea3ee1_1 : Rule :=
  ⟨"规范农贸市场建设和管理", "维护农贸市场秩序", ["保护农贸市场开办者、经营者和消费者合法权益", "促进农贸市场健康发展"], (some "根据《中华人民共和国城乡规划法》《广西壮族自治区商品交易市场管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_46ffe9ea3ee1_1 (e : Evidence) :
    review check_46ffe9ea3ee1_1 e = .allSupported ↔ aligned check_46ffe9ea3ee1_1 e :=
  allSupported_iff check_46ffe9ea3ee1_1 e
example : tests check_46ffe9ea3ee1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第一条（节选）　为了加强市容和环境卫生管理，创造和维护整洁、优美、文明的城市环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4ea739918036_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "创造和维护整洁、优美、文明的城市环境", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4ea739918036_1 (e : Evidence) :
    review check_4ea739918036_1 e = .allSupported ↔ aligned check_4ea739918036_1 e :=
  allSupported_iff check_4ea739918036_1 e
example : tests check_4ea739918036_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文节选
第一条（节选）　为了加强城市建筑垃圾管理，维护城市市容和环境卫生，推进建筑垃圾综合利用，保护和改善生态环境，根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_896600d8b3fc_1 : Rule :=
  ⟨"加强城市建筑垃圾管理", "维护城市市容和环境卫生", ["推进建筑垃圾综合利用", "保护和改善生态环境"], (some "根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_896600d8b3fc_1 (e : Evidence) :
    review check_896600d8b3fc_1 e = .allSupported ↔ aligned check_896600d8b3fc_1 e :=
  allSupported_iff check_896600d8b3fc_1 e
example : tests check_896600d8b3fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文节选
第一条（节选）　为了加强城市机动车停车设施规划、建设和管理，规范停车秩序，改善停车环境与道路通行状况，促进城市综合交通体系协调发展，根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_834900aadf97_1 : Rule :=
  ⟨"加强城市机动车停车设施规划、建设和管理", "规范停车秩序", ["改善停车环境与道路通行状况", "促进城市综合交通体系协调发展"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_834900aadf97_1 (e : Evidence) :
    review check_834900aadf97_1 e = .allSupported ↔ aligned check_834900aadf97_1 e :=
  allSupported_iff check_834900aadf97_1 e
example : tests check_834900aadf97_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《防城港市海域污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a254bfeb05ddf
原文节选
第一条（节选）　为了防治海域污染损害，保护海洋生态环境，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国海洋环境保护法》、《广西壮族自治区海洋环境保护条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_0afc9aad1b2a_1 : Rule :=
  ⟨"防治海域污染损害", "保护海洋生态环境", ["推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国海洋环境保护法》、《广西壮族自治区海洋环境保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0afc9aad1b2a_1 (e : Evidence) :
    review check_0afc9aad1b2a_1 e = .allSupported ↔ aligned check_0afc9aad1b2a_1 e :=
  allSupported_iff check_0afc9aad1b2a_1 e
example : tests check_0afc9aad1b2a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第一条（节选）　为了加强海岸带生态环境保护，合理利用海岸带资源，充分发挥海岸带在经济、社会、文化以及生态文明建设中的重要作用，根据《中华人民共和国海洋环境保护法》《中华人民共和国海域使用管理法》《中华人民共和国城乡规划法》《广西壮族自治区海域使用管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dde4cba85065_1 : Rule :=
  ⟨"加强海岸带生态环境保护", "合理利用海岸带资源", ["充分发挥海岸带在经济、社会、文化以及生态文明建设中的重要作用"], (some "根据《中华人民共和国海洋环境保护法》《中华人民共和国海域使用管理法》《中华人民共和国城乡规划法》《广西壮族自治区海域使用管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_dde4cba85065_1 (e : Evidence) :
    review check_dde4cba85065_1 e = .allSupported ↔ aligned check_dde4cba85065_1 e :=
  allSupported_iff check_dde4cba85065_1 e
example : tests check_dde4cba85065_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第一条（节选）　为了规范本市的立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进法治防城港建设，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_738e59bdae18_1 : Rule :=
  ⟨"规范本市的立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进法治防城港建设"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_738e59bdae18_1 (e : Evidence) :
    review check_738e59bdae18_1 e = .allSupported ↔ aligned check_738e59bdae18_1 e :=
  allSupported_iff check_738e59bdae18_1 e
example : tests check_738e59bdae18_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文节选
第一条（节选）　为了保护和改善防城江流域水环境，防治水污染，保障饮用水安全，维护公众健康，促进经济社会全面协调可持续发展，根据《中华人民共和国水污染防治法》《中华人民共和国水法》《广西壮族自治区水污染防治条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dd01acd33b9b_1 : Rule :=
  ⟨"保护和改善防城江流域水环境", "防治水污染", ["保障饮用水安全", "维护公众健康", "促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国水污染防治法》《中华人民共和国水法》《广西壮族自治区水污染防治条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_dd01acd33b9b_1 (e : Evidence) :
    review check_dd01acd33b9b_1 e = .allSupported ↔ aligned check_dd01acd33b9b_1 e :=
  allSupported_iff check_dd01acd33b9b_1 e
example : tests check_dd01acd33b9b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
