import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第一条（节选）　为了传承通化人参文化，提升通化人参品质，促进通化人参产业高质量发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_85df2b7f3237_1 : Rule :=
  ⟨"传承通化人参文化", "提升通化人参品质", ["促进通化人参产业高质量发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_85df2b7f3237_1 (e : Evidence) :
    review check_85df2b7f3237_1 e = .allSupported ↔ aligned check_85df2b7f3237_1 e :=
  allSupported_iff check_85df2b7f3237_1 e
example : tests check_85df2b7f3237_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第一条（节选）　为了实施人才强市战略，激发人才创新创业活力，建设创新型城市，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_34d62b761880_1 : Rule :=
  ⟨"实施人才强市战略", "激发人才创新创业活力", ["建设创新型城市"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_34d62b761880_1 (e : Evidence) :
    review check_34d62b761880_1 e = .allSupported ↔ aligned check_34d62b761880_1 e :=
  allSupported_iff check_34d62b761880_1 e
example : tests check_34d62b761880_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第一条（节选）　为了健全市人民代表大会常务委员会的议事程序，保障和规范其行使职权，根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律法规，结合本市实际，制定本规则。
并列立法目的与制定依据
-/
def check_f389d2a4726d_1 : Rule :=
  ⟨"健全市人民代表大会常务委员会的议事程序", "保障和规范其行使职权", [], (some "根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律法规"), (some "结合本市实际")⟩
theorem rule_f389d2a4726d_1 (e : Evidence) :
    review check_f389d2a4726d_1 e = .allSupported ↔ aligned check_f389d2a4726d_1 e :=
  allSupported_iff check_f389d2a4726d_1 e
example : tests check_f389d2a4726d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理相关主体的合法权益，营造和谐有序的生活环境，根据《中华人民共和国民法典》、《物业管理条例》、《吉林省物业管理条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_60b93c32470a_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理相关主体的合法权益", ["营造和谐有序的生活环境"], (some "根据《中华人民共和国民法典》、《物业管理条例》、《吉林省物业管理条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_60b93c32470a_1 (e : Evidence) :
    review check_60b93c32470a_1 e = .allSupported ↔ aligned check_60b93c32470a_1 e :=
  allSupported_iff check_60b93c32470a_1 e
example : tests check_60b93c32470a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第一条（节选）　为了加强对哈泥河饮用水水源的保护，保证饮用水水源的水环境质量，根据《中华人民共和国水污染防治法》《吉林省城镇饮用水水源保护条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b376b9c9558a_1 : Rule :=
  ⟨"加强对哈泥河饮用水水源的保护", "保证饮用水水源的水环境质量", [], (some "根据《中华人民共和国水污染防治法》《吉林省城镇饮用水水源保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_b376b9c9558a_1 (e : Evidence) :
    review check_b376b9c9558a_1 e = .allSupported ↔ aligned check_b376b9c9558a_1 e :=
  allSupported_iff check_b376b9c9558a_1 e
example : tests check_b376b9c9558a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第一条（节选）　为了规范国有土地上房屋征收与补偿活动，维护公共利益，保障被征收房屋所有权人的合法权益，根据《国有土地上房屋征收与补偿条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bd5c2bb2fe08_1 : Rule :=
  ⟨"规范国有土地上房屋征收与补偿活动", "维护公共利益", ["保障被征收房屋所有权人的合法权益"], (some "根据《国有土地上房屋征收与补偿条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_bd5c2bb2fe08_1 (e : Evidence) :
    review check_bd5c2bb2fe08_1 e = .allSupported ↔ aligned check_bd5c2bb2fe08_1 e :=
  allSupported_iff check_bd5c2bb2fe08_1 e
example : tests check_bd5c2bb2fe08_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，保障和发展社会主义民主，全面推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》和《吉林省地方立法条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1eeca84e8c15_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "保障和发展社会主义民主", "全面推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》和《吉林省地方立法条例》"), (some "结合本市实际")⟩
theorem rule_1eeca84e8c15_1 (e : Evidence) :
    review check_1eeca84e8c15_1 e = .allSupported ↔ aligned check_1eeca84e8c15_1 e :=
  allSupported_iff check_1eeca84e8c15_1 e
example : tests check_1eeca84e8c15_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第一条（节选）　为了加强城乡规划管理，统筹城乡规划建设，协调城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》、《吉林省城乡规划条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b6e1b55a61ba_1 : Rule :=
  ⟨"加强城乡规划管理", "统筹城乡规划建设", ["协调城乡空间布局", "改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》、《吉林省城乡规划条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b6e1b55a61ba_1 (e : Evidence) :
    review check_b6e1b55a61ba_1 e = .allSupported ↔ aligned check_b6e1b55a61ba_1 e :=
  allSupported_iff check_b6e1b55a61ba_1 e
example : tests check_b6e1b55a61ba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第一条（节选）　为了保障民生，规范供热市场秩序，维护用户、热经营企业和热生产企业的合法权益，促进供用热市场有序发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_46eb281add11_1 : Rule :=
  ⟨"保障民生", "规范供热市场秩序", ["维护用户、热经营企业和热生产企业的合法权益", "促进供用热市场有序发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_46eb281add11_1 (e : Evidence) :
    review check_46eb281add11_1 e = .allSupported ↔ aligned check_46eb281add11_1 e :=
  allSupported_iff check_46eb281add11_1 e
example : tests check_46eb281add11_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第一条（节选）　为了保护浑江流域水环境，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8f5c0d76b74b_1 : Rule :=
  ⟨"保护浑江流域水环境", "推进生态文明建设", ["促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律法规"), (some "结合本市实际")⟩
theorem rule_8f5c0d76b74b_1 (e : Evidence) :
    review check_8f5c0d76b74b_1 e = .allSupported ↔ aligned check_8f5c0d76b74b_1 e :=
  allSupported_iff check_8f5c0d76b74b_1 e
example : tests check_8f5c0d76b74b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第一条（节选）　为了提高社区治理水平，推进基层治理体系和治理能力现代化，促进社会和谐稳定，根据《中华人民共和国城市居民委员会组织法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4c18786bd49a_1 : Rule :=
  ⟨"提高社区治理水平", "推进基层治理体系和治理能力现代化", ["促进社会和谐稳定"], (some "根据《中华人民共和国城市居民委员会组织法》等法律法规"), (some "结合本市实际")⟩
theorem rule_4c18786bd49a_1 (e : Evidence) :
    review check_4c18786bd49a_1 e = .allSupported ↔ aligned check_4c18786bd49a_1 e :=
  allSupported_iff check_4c18786bd49a_1 e
example : tests check_4c18786bd49a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第一条（节选）　为了保护和合理利用红色资源，传承红色基因、弘扬红色文化，培育和践行社会主义核心价值观，促进红色旅游高质量发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_910aefe264df_1 : Rule :=
  ⟨"保护和合理利用红色资源", "传承红色基因、弘扬红色文化", ["培育和践行社会主义核心价值观", "促进红色旅游高质量发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_910aefe264df_1 (e : Evidence) :
    review check_910aefe264df_1 e = .allSupported ↔ aligned check_910aefe264df_1 e :=
  allSupported_iff check_910aefe264df_1 e
example : tests check_910aefe264df_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文节选
第一条（节选）　为了加强网络虚假信息治理，规范网络传播秩序，维护国家安全和社会公共利益，保护公民、法人和其他组织的合法权益，根据有关法律、行政法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_c0d975ff62b2_1 : Rule :=
  ⟨"加强网络虚假信息治理", "规范网络传播秩序", ["维护国家安全和社会公共利益", "保护公民、法人和其他组织的合法权益"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c0d975ff62b2_1 (e : Evidence) :
    review check_c0d975ff62b2_1 e = .allSupported ↔ aligned check_c0d975ff62b2_1 e :=
  allSupported_iff check_c0d975ff62b2_1 e
example : tests check_c0d975ff62b2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
