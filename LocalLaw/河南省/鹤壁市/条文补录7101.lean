import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《鹤壁市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed89d353e7b62
原文节选
第一条（节选）　为了加强传统村落保护，传承中华民族优秀历史文化，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dae0d98ef92d_1 : Rule :=
  ⟨"加强传统村落保护", "传承中华民族优秀历史文化", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_dae0d98ef92d_1 (e : Evidence) :
    review check_dae0d98ef92d_1 e = .allSupported ↔ aligned check_dae0d98ef92d_1 e :=
  allSupported_iff check_dae0d98ef92d_1 e
example : tests check_dae0d98ef92d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鹤壁市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c
原文节选
第一条（节选）　为了加强公园管理，改善城市生态和人居环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5c0c15245c16_1 : Rule :=
  ⟨"加强公园管理", "改善城市生态和人居环境", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5c0c15245c16_1 (e : Evidence) :
    review check_5c0c15245c16_1 e = .allSupported ↔ aligned check_5c0c15245c16_1 e :=
  allSupported_iff check_5c0c15245c16_1 e
example : tests check_5c0c15245c16_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鹤壁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444
原文节选
第一条（节选）　为了规范农村人居环境治理，建设宜居宜业和美乡村，全面实施乡村振兴战略，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7695cffe7983_1 : Rule :=
  ⟨"规范农村人居环境治理", "建设宜居宜业和美乡村", ["全面实施乡村振兴战略"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7695cffe7983_1 (e : Evidence) :
    review check_7695cffe7983_1 e = .allSupported ↔ aligned check_7695cffe7983_1 e :=
  allSupported_iff check_7695cffe7983_1 e
example : tests check_7695cffe7983_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文节选
第一条（节选）　为了加强地下水保护，科学合理开采地下水，防治地下水污染，促进地下水可持续利用，保障生态环境安全，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dbaa281283b3_1 : Rule :=
  ⟨"加强地下水保护", "科学合理开采地下水", ["防治地下水污染", "促进地下水可持续利用", "保障生态环境安全"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_dbaa281283b3_1 (e : Evidence) :
    review check_dbaa281283b3_1 e = .allSupported ↔ aligned check_dbaa281283b3_1 e :=
  allSupported_iff check_dbaa281283b3_1 e
example : tests check_dbaa281283b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第一条（节选）　为了规范地方立法活动，完善地方立法程序，健全地方立法制度，提高地方立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国立法法》、《河南省地方立法条例》和其他相关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5839faa4836e_1 : Rule :=
  ⟨"规范地方立法活动", "完善地方立法程序", ["健全地方立法制度", "提高地方立法质量", "发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国立法法》、《河南省地方立法条例》和其他相关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_5839faa4836e_1 (e : Evidence) :
    review check_5839faa4836e_1 e = .allSupported ↔ aligned check_5839faa4836e_1 e :=
  allSupported_iff check_5839faa4836e_1 e
example : tests check_5839faa4836e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第一条（节选）　为了弘扬社会主义核心价值观，建设文明城市，加强城市市容和环境卫生管理，营造洁净、有序、优美、宜居的环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c9df224107f8_1 : Rule :=
  ⟨"弘扬社会主义核心价值观", "建设文明城市", ["加强城市市容和环境卫生管理", "营造洁净、有序、优美、宜居的环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c9df224107f8_1 (e : Evidence) :
    review check_c9df224107f8_1 e = .allSupported ↔ aligned check_c9df224107f8_1 e :=
  allSupported_iff check_c9df224107f8_1 e
example : tests check_c9df224107f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鹤壁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f20ebd14589
原文节选
第一条（节选）　为了加强城市生活垃圾分类管理，改善人居环境，节约资源，推进生态文明建设，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2c08dbbbb647_1 : Rule :=
  ⟨"加强城市生活垃圾分类管理", "改善人居环境", ["节约资源", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_2c08dbbbb647_1 (e : Evidence) :
    review check_2c08dbbbb647_1 e = .allSupported ↔ aligned check_2c08dbbbb647_1 e :=
  allSupported_iff check_2c08dbbbb647_1 e
example : tests check_2c08dbbbb647_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第一条（节选）　为了加强大气污染防治，改善环境空气质量，保障公众健康和生态环境权益，维护生态安全，推动绿色低碳发展，建设生态文明，全面推进美丽鹤壁建设，加快推进人与自然和谐共生的现代化，根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1b642e31db52_1 : Rule :=
  ⟨"加强大气污染防治", "改善环境空气质量", ["保障公众健康和生态环境权益", "维护生态安全", "推动绿色低碳发展", "建设生态文明", "全面推进美丽鹤壁建设", "加快推进人与自然和谐共生的现代化"], (some "根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1b642e31db52_1 (e : Evidence) :
    review check_1b642e31db52_1 e = .allSupported ↔ aligned check_1b642e31db52_1 e :=
  allSupported_iff check_1b642e31db52_1 e
example : tests check_1b642e31db52_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鹤壁市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995
原文节选
第一条（节选）　为了积极应对人口老龄化，规范居家社区养老服务工作，满足老年人居家社区养老服务需求，促进养老服务事业健康发展，根据《中华人民共和国老年人权益保障法》、《河南省养老服务条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cf4b205d10d3_1 : Rule :=
  ⟨"积极应对人口老龄化", "规范居家社区养老服务工作", ["满足老年人居家社区养老服务需求", "促进养老服务事业健康发展"], (some "根据《中华人民共和国老年人权益保障法》、《河南省养老服务条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_cf4b205d10d3_1 (e : Evidence) :
    review check_cf4b205d10d3_1 e = .allSupported ↔ aligned check_cf4b205d10d3_1 e :=
  allSupported_iff check_cf4b205d10d3_1 e
example : tests check_cf4b205d10d3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第一条（节选）　为了促进生态城市建设，推进循环发展、低碳发展、绿色发展，实现减量化、再利用、资源化，根据《中华人民共和国生态环境法典》等相关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_815670e9a2aa_1 : Rule :=
  ⟨"促进生态城市建设", "推进循环发展、低碳发展、绿色发展", ["实现减量化、再利用、资源化"], (some "根据《中华人民共和国生态环境法典》等相关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_815670e9a2aa_1 (e : Evidence) :
    review check_815670e9a2aa_1 e = .allSupported ↔ aligned check_815670e9a2aa_1 e :=
  allSupported_iff check_815670e9a2aa_1 e
example : tests check_815670e9a2aa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鹤壁市民营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc
原文节选
第一条（节选）　为了保障民营企业合法权益，优化民营经济发展环境，促进民营经济高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ca5b4197d59e_1 : Rule :=
  ⟨"保障民营企业合法权益", "优化民营经济发展环境", ["促进民营经济高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ca5b4197d59e_1 (e : Evidence) :
    review check_ca5b4197d59e_1 e = .allSupported ↔ aligned check_ca5b4197d59e_1 e :=
  allSupported_iff check_ca5b4197d59e_1 e
example : tests check_ca5b4197d59e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
原文节选
第一条（节选）　为了加强浚县古城保护，传承和弘扬优秀历史文化，根据《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等法律、法规，结合浚县古城实际，制定本条例。
并列立法目的与制定依据
-/
def check_a41118621cb2_1 : Rule :=
  ⟨"加强浚县古城保护", "传承和弘扬优秀历史文化", [], (some "根据《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等法律、法规"), (some "结合浚县古城实际")⟩
theorem rule_a41118621cb2_1 (e : Evidence) :
    review check_a41118621cb2_1 e = .allSupported ↔ aligned check_a41118621cb2_1 e :=
  allSupported_iff check_a41118621cb2_1 e
example : tests check_a41118621cb2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文节选
第一条（节选）　为了保护淇河生态环境，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b57c8a14ed80_1 : Rule :=
  ⟨"保护淇河生态环境", "推进生态文明建设", ["促进经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b57c8a14ed80_1 (e : Evidence) :
    review check_b57c8a14ed80_1 e = .allSupported ↔ aligned check_b57c8a14ed80_1 e :=
  allSupported_iff check_b57c8a14ed80_1 e
example : tests check_b57c8a14ed80_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鹤壁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183830e3ee9024a
原文节选
第一条（节选）　为了加强电动自行车管理，维护道路交通秩序，保障公民人身和财产安全，提升城市文明和管理水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9360361b7127_1 : Rule :=
  ⟨"加强电动自行车管理", "维护道路交通秩序", ["保障公民人身和财产安全", "提升城市文明和管理水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9360361b7127_1 (e : Evidence) :
    review check_9360361b7127_1 e = .allSupported ↔ aligned check_9360361b7127_1 e :=
  allSupported_iff check_9360361b7127_1 e
example : tests check_9360361b7127_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鹤壁市辛村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185816823860b19
原文节选
第一条（节选）　为了加强对辛村遗址的保护，传承弘扬优秀历史文化，根据《中华人民共和国文物保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1caf5587da9b_1 : Rule :=
  ⟨"加强对辛村遗址的保护", "传承弘扬优秀历史文化", [], (some "根据《中华人民共和国文物保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1caf5587da9b_1 (e : Evidence) :
    review check_1caf5587da9b_1 e = .allSupported ↔ aligned check_1caf5587da9b_1 e :=
  allSupported_iff check_1caf5587da9b_1 e
example : tests check_1caf5587da9b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
