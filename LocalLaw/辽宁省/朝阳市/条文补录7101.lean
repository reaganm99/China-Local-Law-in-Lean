import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《朝阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c61e5403745d1
原文节选
第一条（节选）　为了改善人居环境，建设美丽宜居乡村，推动乡村振兴，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2d3b9e49639d_1 : Rule :=
  ⟨"改善人居环境", "建设美丽宜居乡村", ["推动乡村振兴"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2d3b9e49639d_1 (e : Evidence) :
    review check_2d3b9e49639d_1 e = .allSupported ↔ aligned check_2d3b9e49639d_1 e :=
  allSupported_iff check_2d3b9e49639d_1 e
example : tests check_2d3b9e49639d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第一条（节选）　为了规范地方立法活动，健全地方立法制度，提高地方立法质量，根据《中华人民共和国立法法》等有关法律的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a4c7a87c16d3_1 : Rule :=
  ⟨"规范地方立法活动", "健全地方立法制度", ["提高地方立法质量"], (some "根据《中华人民共和国立法法》等有关法律的规定"), (some "结合本市实际")⟩
theorem rule_a4c7a87c16d3_1 (e : Evidence) :
    review check_a4c7a87c16d3_1 e = .allSupported ↔ aligned check_a4c7a87c16d3_1 e :=
  allSupported_iff check_a4c7a87c16d3_1 e
example : tests check_a4c7a87c16d3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第一条（节选）　为了加强本市历史文化名城保护，传承和弘扬优秀历史文化，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5a7a2972cd09_1 : Rule :=
  ⟨"加强本市历史文化名城保护", "传承和弘扬优秀历史文化", [], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_5a7a2972cd09_1 (e : Evidence) :
    review check_5a7a2972cd09_1 e = .allSupported ↔ aligned check_5a7a2972cd09_1 e :=
  allSupported_iff check_5a7a2972cd09_1 e
example : tests check_5a7a2972cd09_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第一条（节选）　为了加强城市供热管理，维护热用户、供热单位和热源单位的合法权益，实现安全稳定供热、节约能源和保护环境，促进城市供热高质量发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_61d3247671f5_1 : Rule :=
  ⟨"加强城市供热管理", "维护热用户、供热单位和热源单位的合法权益", ["实现安全稳定供热、节约能源和保护环境", "促进城市供热高质量发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_61d3247671f5_1 (e : Evidence) :
    review check_61d3247671f5_1 e = .allSupported ↔ aligned check_61d3247671f5_1 e :=
  allSupported_iff check_61d3247671f5_1 e
example : tests check_61d3247671f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文节选
第一条（节选）　为加强停车设施建设和管理，规范停车秩序，改善道路交通环境，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5464e99e9e12_1 : Rule :=
  ⟨"加强停车设施建设和管理", "规范停车秩序", ["改善道路交通环境"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5464e99e9e12_1 (e : Evidence) :
    review check_5464e99e9e12_1 e = .allSupported ↔ aligned check_5464e99e9e12_1 e :=
  allSupported_iff check_5464e99e9e12_1 e
example : tests check_5464e99e9e12_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《朝阳市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3
原文节选
第一条（节选）　为了加强户外广告和招牌设置管理，维护市容环境，保障公共安全，根据《中华人民共和国广告法》《城市市容和环境卫生管理条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7f7d1a29a307_1 : Rule :=
  ⟨"加强户外广告和招牌设置管理", "维护市容环境", ["保障公共安全"], (some "根据《中华人民共和国广告法》《城市市容和环境卫生管理条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_7f7d1a29a307_1 (e : Evidence) :
    review check_7f7d1a29a307_1 e = .allSupported ↔ aligned check_7f7d1a29a307_1 e :=
  allSupported_iff check_7f7d1a29a307_1 e
example : tests check_7f7d1a29a307_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善城乡人居环境，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_56f412c2b1ac_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善城乡人居环境", ["促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_56f412c2b1ac_1 (e : Evidence) :
    review check_56f412c2b1ac_1 e = .allSupported ↔ aligned check_56f412c2b1ac_1 e :=
  allSupported_iff check_56f412c2b1ac_1 e
example : tests check_56f412c2b1ac_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
原文节选
第一条（节选）　为了修复矿山生态，促进经济社会和生态环境协调可持续发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_727bdd820ceb_1 : Rule :=
  ⟨"修复矿山生态", "促进经济社会和生态环境协调可持续发展", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_727bdd820ceb_1 (e : Evidence) :
    review check_727bdd820ceb_1 e = .allSupported ↔ aligned check_727bdd820ceb_1 e :=
  allSupported_iff check_727bdd820ceb_1 e
example : tests check_727bdd820ceb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第一条（节选）　为了促进社会信用体系建设，提高诚信意识和社会信用水平，优化营商环境，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a432044acb04_1 : Rule :=
  ⟨"促进社会信用体系建设", "提高诚信意识和社会信用水平", ["优化营商环境"], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_a432044acb04_1 (e : Evidence) :
    review check_a432044acb04_1 e = .allSupported ↔ aligned check_a432044acb04_1 e :=
  allSupported_iff check_a432044acb04_1 e
example : tests check_a432044acb04_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
