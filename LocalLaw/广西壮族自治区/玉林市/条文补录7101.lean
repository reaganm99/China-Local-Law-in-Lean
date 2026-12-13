import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第一条（节选）　为了改善和保护九洲江流域水质，防治水污染，保障公众健康，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5958eb69a7e1_1 : Rule :=
  ⟨"改善和保护九洲江流域水质", "防治水污染", ["保障公众健康", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律法规"), (some "结合本市实际")⟩
theorem rule_5958eb69a7e1_1 (e : Evidence) :
    review check_5958eb69a7e1_1 e = .allSupported ↔ aligned check_5958eb69a7e1_1 e :=
  allSupported_iff check_5958eb69a7e1_1 e
example : tests check_5958eb69a7e1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《玉林市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2ab1c3f4e81
原文节选
第一条（节选）　为了持续优化营商环境，保障市场主体合法权益，激发市场主体活力，推动经济社会高质量发展，根据国务院《优化营商环境条例》、《广西壮族自治区优化营商环境条例》等有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_5098b20a3cfb_1 : Rule :=
  ⟨"持续优化营商环境", "保障市场主体合法权益", ["激发市场主体活力", "推动经济社会高质量发展"], (some "根据国务院《优化营商环境条例》、《广西壮族自治区优化营商环境条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5098b20a3cfb_1 (e : Evidence) :
    review check_5098b20a3cfb_1 e = .allSupported ↔ aligned check_5098b20a3cfb_1 e :=
  allSupported_iff check_5098b20a3cfb_1 e
example : tests check_5098b20a3cfb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第一条（节选）　为了加强传统村落保护和利用，维护传统村落风貌，传承优秀历史文化遗产，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》和《历史文化名城名镇名村保护条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_654e8fc2e62e_1 : Rule :=
  ⟨"加强传统村落保护和利用", "维护传统村落风貌", ["传承优秀历史文化遗产"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》和《历史文化名城名镇名村保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_654e8fc2e62e_1 (e : Evidence) :
    review check_654e8fc2e62e_1 e = .allSupported ↔ aligned check_654e8fc2e62e_1 e :=
  allSupported_iff check_654e8fc2e62e_1 e
example : tests check_654e8fc2e62e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《玉林市北流河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
原文节选
第一条（节选）　为了保护北流河流域生态环境，加强水污染防治，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》《广西壮族自治区环境保护条例》《广西壮族自治区水污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2494185dbe1c_1 : Rule :=
  ⟨"保护北流河流域生态环境", "加强水污染防治", ["促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》《广西壮族自治区环境保护条例》《广西壮族自治区水污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_2494185dbe1c_1 (e : Evidence) :
    review check_2494185dbe1c_1 e = .allSupported ↔ aligned check_2494185dbe1c_1 e :=
  allSupported_iff check_2494185dbe1c_1 e
example : tests check_2494185dbe1c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第一条（节选）　为了保护和改善南流江流域水环境，防治水污染，保障公众健康，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1a77aa2fed82_1 : Rule :=
  ⟨"保护和改善南流江流域水环境", "防治水污染", ["保障公众健康", "促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律法规"), (some "结合本市实际")⟩
theorem rule_1a77aa2fed82_1 (e : Evidence) :
    review check_1a77aa2fed82_1 e = .allSupported ↔ aligned check_1a77aa2fed82_1 e :=
  allSupported_iff check_1a77aa2fed82_1 e
example : tests check_1a77aa2fed82_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造和维护整洁、优美、文明的城市环境，依据国务院《城市市容和环境卫生管理条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cd9587d1fa35_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造和维护整洁、优美、文明的城市环境", [], (some "依据国务院《城市市容和环境卫生管理条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_cd9587d1fa35_1 (e : Evidence) :
    review check_cd9587d1fa35_1 e = .allSupported ↔ aligned check_cd9587d1fa35_1 e :=
  allSupported_iff check_cd9587d1fa35_1 e
example : tests check_cd9587d1fa35_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第一条（节选）　为了推进文化和旅游深度融合，促进文化和旅游高质量发展，建设文化和旅游强市，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7fd1e2458ee1_1 : Rule :=
  ⟨"推进文化和旅游深度融合", "促进文化和旅游高质量发展", ["建设文化和旅游强市"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7fd1e2458ee1_1 (e : Evidence) :
    review check_7fd1e2458ee1_1 e = .allSupported ↔ aligned check_7fd1e2458ee1_1 e :=
  allSupported_iff check_7fd1e2458ee1_1 e
example : tests check_7fd1e2458ee1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《玉林市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce10ed44196
原文节选
第一条（节选）　为了促进法治乡村建设，推动乡村治理体系和治理能力现代化，服务和保障乡村振兴战略的实施，根据《中华人民共和国村民委员会组织法》《中华人民共和国乡村振兴促进法》《广西壮族自治区乡村振兴促进条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_64aa5dbb1016_1 : Rule :=
  ⟨"促进法治乡村建设", "推动乡村治理体系和治理能力现代化", ["服务和保障乡村振兴战略的实施"], (some "根据《中华人民共和国村民委员会组织法》《中华人民共和国乡村振兴促进法》《广西壮族自治区乡村振兴促进条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_64aa5dbb1016_1 (e : Evidence) :
    review check_64aa5dbb1016_1 e = .allSupported ↔ aligned check_64aa5dbb1016_1 e :=
  allSupported_iff check_64aa5dbb1016_1 e
example : tests check_64aa5dbb1016_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《玉林市禁止生产销售使用含磷洗涤用品条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d0b2af157fb8
原文节选
第一条（节选）　为减少磷排放，防治水污染，改善水环境质量，保障水质安全，根据《中华人民共和国环境保护法》《广西壮族自治区水污染防治条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_52205bd049f5_1 : Rule :=
  ⟨"减少磷排放", "防治水污染", ["改善水环境质量", "保障水质安全"], (some "根据《中华人民共和国环境保护法》《广西壮族自治区水污染防治条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_52205bd049f5_1 (e : Evidence) :
    review check_52205bd049f5_1 e = .allSupported ↔ aligned check_52205bd049f5_1 e :=
  allSupported_iff check_52205bd049f5_1 e
example : tests check_52205bd049f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《玉林市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8
原文节选
第一条（节选）　为了加强秸秆露天禁烧管理工作，促进秸秆综合利用，防治大气污染，保障公众健康，推进生态文明建设，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《广西壮族自治区大气污染防治条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3d3bfb6d609e_1 : Rule :=
  ⟨"加强秸秆露天禁烧管理工作", "促进秸秆综合利用", ["防治大气污染", "保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《广西壮族自治区大气污染防治条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_3d3bfb6d609e_1 (e : Evidence) :
    review check_3d3bfb6d609e_1 e = .allSupported ↔ aligned check_3d3bfb6d609e_1 e :=
  allSupported_iff check_3d3bfb6d609e_1 e
example : tests check_3d3bfb6d609e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第一条（节选）　为了规范本市的立法活动，提高立法质量和效率，发挥立法的引领和推动作用，全面推进法治玉林建设，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ff8c0b74d175_1 : Rule :=
  ⟨"规范本市的立法活动", "提高立法质量和效率", ["发挥立法的引领和推动作用", "全面推进法治玉林建设"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_ff8c0b74d175_1 (e : Evidence) :
    review check_ff8c0b74d175_1 e = .allSupported ↔ aligned check_ff8c0b74d175_1 e :=
  allSupported_iff check_ff8c0b74d175_1 e
example : tests check_ff8c0b74d175_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文节选
第一条（节选）　为规范和加强绩效管理，提升公共管理和服务水平，推进治理现代化，促进经济社会高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9e157b928472_1 : Rule :=
  ⟨"规范和加强绩效管理", "提升公共管理和服务水平", ["推进治理现代化", "促进经济社会高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9e157b928472_1 (e : Evidence) :
    review check_9e157b928472_1 e = .allSupported ↔ aligned check_9e157b928472_1 e :=
  allSupported_iff check_9e157b928472_1 e
example : tests check_9e157b928472_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文节选
第一条（节选）　为了加强苏烟水库饮用水水源保护，保障饮水安全，根据《中华人民共和国水法》《中华人民共和国水污染防治法》和《广西壮族自治区饮用水水源保护条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f9cf6eaa915d_1 : Rule :=
  ⟨"加强苏烟水库饮用水水源保护", "保障饮水安全", [], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》和《广西壮族自治区饮用水水源保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_f9cf6eaa915d_1 (e : Evidence) :
    review check_f9cf6eaa915d_1 e = .allSupported ↔ aligned check_f9cf6eaa915d_1 e :=
  allSupported_iff check_f9cf6eaa915d_1 e
example : tests check_f9cf6eaa915d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
