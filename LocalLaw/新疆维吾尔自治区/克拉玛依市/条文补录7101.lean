import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第一条（节选）　为了规范克拉玛依市人民代表大会议事活动，保障其依法行使职权，提高议事质量和效率，根据宪法、组织法等法律规定，结合本市人民代表大会的工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_7867c84ff0fc_1 : Rule :=
  ⟨"规范克拉玛依市人民代表大会议事活动", "保障其依法行使职权", ["提高议事质量和效率"], (some "根据宪法、组织法等法律规定"), (some "结合本市人民代表大会的工作实际")⟩
theorem rule_7867c84ff0fc_1 (e : Evidence) :
    review check_7867c84ff0fc_1 e = .allSupported ↔ aligned check_7867c84ff0fc_1 e :=
  allSupported_iff check_7867c84ff0fc_1 e
example : tests check_7867c84ff0fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《克拉玛依市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197822ca036036a
原文节选
第一条（节选）　为了加强农贸市场管理，规范农贸市场经营秩序，促进农贸市场健康发展，发挥农贸市场服务保障民生功能，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a2056ca709d1_1 : Rule :=
  ⟨"加强农贸市场管理", "规范农贸市场经营秩序", ["促进农贸市场健康发展", "发挥农贸市场服务保障民生功能"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a2056ca709d1_1 (e : Evidence) :
    review check_a2056ca709d1_1 e = .allSupported ↔ aligned check_a2056ca709d1_1 e :=
  allSupported_iff check_a2056ca709d1_1 e
example : tests check_a2056ca709d1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第一条（节选）　为了加强城乡规划管理，统筹城乡空间布局，改善人居环境，促进克拉玛依市经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》《新疆维吾尔自治区实施〈中华人民共和国城乡规划法〉办法》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_19c1c03c1a7a_1 : Rule :=
  ⟨"加强城乡规划管理", "统筹城乡空间布局", ["改善人居环境", "促进克拉玛依市经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》《新疆维吾尔自治区实施〈中华人民共和国城乡规划法〉办法》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_19c1c03c1a7a_1 (e : Evidence) :
    review check_19c1c03c1a7a_1 e = .allSupported ↔ aligned check_19c1c03c1a7a_1 e :=
  allSupported_iff check_19c1c03c1a7a_1 e
example : tests check_19c1c03c1a7a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《克拉玛依市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192aebe00557a3e
原文节选
第一条（节选）　为了加强城市公园广场的管理，改善城市生态和人居环境，提高人民群众生活质量，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1ef173631a3d_1 : Rule :=
  ⟨"加强城市公园广场的管理", "改善城市生态和人居环境", ["提高人民群众生活质量"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_1ef173631a3d_1 (e : Evidence) :
    review check_1ef173631a3d_1 e = .allSupported ↔ aligned check_1ef173631a3d_1 e :=
  allSupported_iff check_1ef173631a3d_1 e
example : tests check_1ef173631a3d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文节选
第一条（节选）　为了加强城市绿化建设和管理，保护和改善城市生态环境，建设生态园林城市，根据国务院《城市绿化条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bf6d1108ee5d_1 : Rule :=
  ⟨"加强城市绿化建设和管理", "保护和改善城市生态环境", ["建设生态园林城市"], (some "根据国务院《城市绿化条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_bf6d1108ee5d_1 (e : Evidence) :
    review check_bf6d1108ee5d_1 e = .allSupported ↔ aligned check_bf6d1108ee5d_1 e :=
  allSupported_iff check_bf6d1108ee5d_1 e
example : tests check_bf6d1108ee5d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文节选
第一条（节选）　为了维护城市道路交通秩序，保障城市道路交通文明、有序、安全、畅通，根据《中华人民共和国道路交通安全法》《新疆维吾尔自治区实施〈中华人民共和国道路交通安全法〉办法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d722b24661b9_1 : Rule :=
  ⟨"维护城市道路交通秩序", "保障城市道路交通文明、有序、安全、畅通", [], (some "根据《中华人民共和国道路交通安全法》《新疆维吾尔自治区实施〈中华人民共和国道路交通安全法〉办法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_d722b24661b9_1 (e : Evidence) :
    review check_d722b24661b9_1 e = .allSupported ↔ aligned check_d722b24661b9_1 e :=
  allSupported_iff check_d722b24661b9_1 e
example : tests check_d722b24661b9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文节选
第一条（节选）　为保护和改善环境，防治大气污染，保障公众健康，推进生态文明建设，根据《中华人民共和国大气污染防治法》《新疆维吾尔自治区大气污染防治条例》等法律、法规，结合克拉玛依市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d3d6930a6fa9_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国大气污染防治法》《新疆维吾尔自治区大气污染防治条例》等法律、法规"), (some "结合克拉玛依市实际")⟩
theorem rule_d3d6930a6fa9_1 (e : Evidence) :
    review check_d3d6930a6fa9_1 e = .allSupported ↔ aligned check_d3d6930a6fa9_1 e :=
  allSupported_iff check_d3d6930a6fa9_1 e
example : tests check_d3d6930a6fa9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第一条（节选）　为了加快智慧城市建设，促进数字经济发展，推动信息技术与城市发展深度融合，推进资源型城市转型升级，提升社会高效治理能力，改善民生服务与生活质量，实现城市高质量发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5c48229f8231_1 : Rule :=
  ⟨"加快智慧城市建设", "促进数字经济发展", ["推动信息技术与城市发展深度融合", "推进资源型城市转型升级", "提升社会高效治理能力", "改善民生服务与生活质量", "实现城市高质量发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_5c48229f8231_1 (e : Evidence) :
    review check_5c48229f8231_1 e = .allSupported ↔ aligned check_5c48229f8231_1 e :=
  allSupported_iff check_5c48229f8231_1 e
example : tests check_5c48229f8231_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文节选
第一条（节选）　为了加强对石油工业遗产的保护，传承和弘扬石油工业历史文化，根据有关法律、法规，结合克拉玛依市实际，制定本条例。
并列立法目的与制定依据
-/
def check_14f25fe57614_1 : Rule :=
  ⟨"加强对石油工业遗产的保护", "传承和弘扬石油工业历史文化", [], (some "根据有关法律、法规"), (some "结合克拉玛依市实际")⟩
theorem rule_14f25fe57614_1 (e : Evidence) :
    review check_14f25fe57614_1 e = .allSupported ↔ aligned check_14f25fe57614_1 e :=
  allSupported_iff check_14f25fe57614_1 e
example : tests check_14f25fe57614_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
