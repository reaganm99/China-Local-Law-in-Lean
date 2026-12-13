import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，完善地方立法程序，提高立法质量，发挥立法的引领和推动作用，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《辽宁省人民代表大会及其常务委员会立法条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4aa6790e2e10_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "完善地方立法程序", ["提高立法质量", "发挥立法的引领和推动作用"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《辽宁省人民代表大会及其常务委员会立法条例》"), (some "结合本市实际")⟩
theorem rule_4aa6790e2e10_1 (e : Evidence) :
    review check_4aa6790e2e10_1 e = .allSupported ↔ aligned check_4aa6790e2e10_1 e :=
  allSupported_iff check_4aa6790e2e10_1 e
example : tests check_4aa6790e2e10_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164833b538a0185
原文节选
第一条（节选）　为了优化营商环境，保护各类市场主体的合法权益，促进本市经济和社会持续、健康发展，根据《辽宁省优化营商环境条例》及相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f0533ce8fba7_1 : Rule :=
  ⟨"优化营商环境", "保护各类市场主体的合法权益", ["促进本市经济和社会持续、健康发展"], (some "根据《辽宁省优化营商环境条例》及相关法律、法规"), (some "结合本市实际")⟩
theorem rule_f0533ce8fba7_1 (e : Evidence) :
    review check_f0533ce8fba7_1 e = .allSupported ↔ aligned check_f0533ce8fba7_1 e :=
  allSupported_iff check_f0533ce8fba7_1 e
example : tests check_f0533ce8fba7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文节选
第一条（节选）　为了加强对本市历史文化名城的保护和管理，传承优秀历史文化，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_645ab9e87136_1 : Rule :=
  ⟨"加强对本市历史文化名城的保护和管理", "传承优秀历史文化", [], (some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_645ab9e87136_1 (e : Evidence) :
    review check_645ab9e87136_1 e = .allSupported ↔ aligned check_645ab9e87136_1 e :=
  allSupported_iff check_645ab9e87136_1 e
example : tests check_645ab9e87136_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
原文节选
第一条（节选）　为促进和保障学前教育健康发展，提高学前教育质量，根据《中华人民共和国教育法》《辽宁省学前教育条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fc7537a5f477_1 : Rule :=
  ⟨"促进和保障学前教育健康发展", "提高学前教育质量", [], (some "根据《中华人民共和国教育法》《辽宁省学前教育条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_fc7537a5f477_1 (e : Evidence) :
    review check_fc7537a5f477_1 e = .allSupported ↔ aligned check_fc7537a5f477_1 e :=
  allSupported_iff check_fc7537a5f477_1 e
example : tests check_fc7537a5f477_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第一条（节选）　为了合理开发利用本市旅游资源，丰富旅游产业业态，规范旅游市场秩序，优化旅游发展环境，保障旅游经营主体、从业人员和旅游者的合法权益，促进旅游业高质量发展，根据《中华人民共和国旅游法》《辽宁省旅游条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a1555adecda5_1 : Rule :=
  ⟨"合理开发利用本市旅游资源", "丰富旅游产业业态", ["规范旅游市场秩序", "优化旅游发展环境", "保障旅游经营主体、从业人员和旅游者的合法权益", "促进旅游业高质量发展"], (some "根据《中华人民共和国旅游法》《辽宁省旅游条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a1555adecda5_1 (e : Evidence) :
    review check_a1555adecda5_1 e = .allSupported ↔ aligned check_a1555adecda5_1 e :=
  allSupported_iff check_a1555adecda5_1 e
example : tests check_a1555adecda5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第一条（节选）　为了优化民营经济发展环境，保护民营经济组织合法权益，激发民营经济组织活力和创造力，促进民营经济高质量发展，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ff4d8589746a_1 : Rule :=
  ⟨"优化民营经济发展环境", "保护民营经济组织合法权益", ["激发民营经济组织活力和创造力", "促进民营经济高质量发展"], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_ff4d8589746a_1 (e : Evidence) :
    review check_ff4d8589746a_1 e = .allSupported ↔ aligned check_ff4d8589746a_1 e :=
  allSupported_iff check_ff4d8589746a_1 e
example : tests check_ff4d8589746a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
原文节选
第一条（节选）　为了加强汤河水库饮用水水源保护，保障饮用水安全，维护公众健康，促进经济社会可持续发展，根据《中华人民共和国水法》《中华人民共和国水污染防治法》《辽宁省水污染防治条例》等法律、法规的规定，结合我市实际，制定本条例。
并列立法目的与制定依据
-/
def check_474d8c5b5e06_1 : Rule :=
  ⟨"加强汤河水库饮用水水源保护", "保障饮用水安全", ["维护公众健康", "促进经济社会可持续发展"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》《辽宁省水污染防治条例》等法律、法规的规定"), (some "结合我市实际")⟩
theorem rule_474d8c5b5e06_1 (e : Evidence) :
    review check_474d8c5b5e06_1 e = .allSupported ↔ aligned check_474d8c5b5e06_1 e :=
  allSupported_iff check_474d8c5b5e06_1 e
example : tests check_474d8c5b5e06_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第一条（节选）　为加强本市生活垃圾分类管理，保护和改善人居环境，节约资源，推进生态文明建设，实现可持续发展，根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_83e6d764a761_1 : Rule :=
  ⟨"加强本市生活垃圾分类管理", "保护和改善人居环境", ["节约资源", "推进生态文明建设", "实现可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_83e6d764a761_1 (e : Evidence) :
    review check_83e6d764a761_1 e = .allSupported ↔ aligned check_83e6d764a761_1 e :=
  allSupported_iff check_83e6d764a761_1 e
example : tests check_83e6d764a761_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
