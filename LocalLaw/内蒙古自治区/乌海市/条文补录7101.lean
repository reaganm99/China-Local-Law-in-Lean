import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国立法法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_41f2a22450c3_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国立法法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_41f2a22450c3_1 (e : Evidence) :
    review check_41f2a22450c3_1 e = .allSupported ↔ aligned check_41f2a22450c3_1 e :=
  allSupported_iff check_41f2a22450c3_1 e
example : tests check_41f2a22450c3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文节选
第一条（节选）　为了规范住宅物业管理活动，维护住宅业主和物业服务人的合法权益，营造良好的生活环境，根据国务院《物业管理条例》《内蒙古自治区物业管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c3302dcfc62a_1 : Rule :=
  ⟨"规范住宅物业管理活动", "维护住宅业主和物业服务人的合法权益", ["营造良好的生活环境"], (some "根据国务院《物业管理条例》《内蒙古自治区物业管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c3302dcfc62a_1 (e : Evidence) :
    review check_c3302dcfc62a_1 e = .allSupported ↔ aligned check_c3302dcfc62a_1 e :=
  allSupported_iff check_c3302dcfc62a_1 e
example : tests check_c3302dcfc62a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌海市促进可降解材料产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45d0bab258a7
原文节选
第一条（节选）　为了保护和改善生态环境，促进可降解材料产业高质量发展，根据《中华人民共和国循环经济促进法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e23b1d2ad508_1 : Rule :=
  ⟨"保护和改善生态环境", "促进可降解材料产业高质量发展", [], (some "根据《中华人民共和国循环经济促进法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e23b1d2ad508_1 (e : Evidence) :
    review check_e23b1d2ad508_1 e = .allSupported ↔ aligned check_e23b1d2ad508_1 e :=
  allSupported_iff check_e23b1d2ad508_1 e
example : tests check_e23b1d2ad508_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
原文节选
第一条（节选）　为了加强地下水保护工作，科学合理利用地下水，防治地下水污染，保障生态环境安全，根据《中华人民共和国生态环境法典》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_219fd1f3191a_1 : Rule :=
  ⟨"加强地下水保护工作", "科学合理利用地下水", ["防治地下水污染", "保障生态环境安全"], (some "根据《中华人民共和国生态环境法典》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_219fd1f3191a_1 (e : Evidence) :
    review check_219fd1f3191a_1 e = .allSupported ↔ aligned check_219fd1f3191a_1 e :=
  allSupported_iff check_219fd1f3191a_1 e
example : tests check_219fd1f3191a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文节选
第一条（节选）　为了加强城市综合管理，规范城市管理执法，提高城市管理和公共服务水平，保护公民、法人和其他组织的合法权益，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_86381279d0c8_1 : Rule :=
  ⟨"加强城市综合管理", "规范城市管理执法", ["提高城市管理和公共服务水平", "保护公民、法人和其他组织的合法权益"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_86381279d0c8_1 (e : Evidence) :
    review check_86381279d0c8_1 e = .allSupported ↔ aligned check_86381279d0c8_1 e :=
  allSupported_iff check_86381279d0c8_1 e
example : tests check_86381279d0c8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文节选
第一条（节选）　为了保护工业用地土壤质量，防治土壤污染，推动工业用地土壤资源永续利用，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f521d3dd0251_1 : Rule :=
  ⟨"保护工业用地土壤质量", "防治土壤污染", ["推动工业用地土壤资源永续利用", "推进生态文明建设", "促进经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f521d3dd0251_1 (e : Evidence) :
    review check_f521d3dd0251_1 e = .allSupported ↔ aligned check_f521d3dd0251_1 e :=
  allSupported_iff check_f521d3dd0251_1 e
example : tests check_f521d3dd0251_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
原文节选
第一条（节选）　为了加强海勃湾生态涵养区的保护，保障地下水、水源地安全和生态环境持续改善，根据《中华人民共和国生态环境法典》、《中华人民共和国黄河保护法》和有关法律、法规，结合乌海市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c28a15f0abe8_1 : Rule :=
  ⟨"加强海勃湾生态涵养区的保护", "保障地下水、水源地安全和生态环境持续改善", [], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国黄河保护法》和有关法律、法规"), (some "结合乌海市实际")⟩
theorem rule_c28a15f0abe8_1 (e : Evidence) :
    review check_c28a15f0abe8_1 e = .allSupported ↔ aligned check_c28a15f0abe8_1 e :=
  allSupported_iff check_c28a15f0abe8_1 e
example : tests check_c28a15f0abe8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第一条（节选）　为了加强矿区环境综合治理，促进矿产资源有序开发利用，推动生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_57ba10c74ad3_1 : Rule :=
  ⟨"加强矿区环境综合治理", "促进矿产资源有序开发利用", ["推动生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_57ba10c74ad3_1 (e : Evidence) :
    review check_57ba10c74ad3_1 e = .allSupported ↔ aligned check_57ba10c74ad3_1 e :=
  allSupported_iff check_57ba10c74ad3_1 e
example : tests check_57ba10c74ad3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
原文节选
第一条（节选）　为了加强乌海市黄河河道保护和管理，保障防洪安全，发挥河道综合功能，促进黄河流域生态保护和高质量发展，根据《中华人民共和国黄河保护法》《中华人民共和国河道管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_913cf19ad073_1 : Rule :=
  ⟨"加强乌海市黄河河道保护和管理", "保障防洪安全", ["发挥河道综合功能", "促进黄河流域生态保护和高质量发展"], (some "根据《中华人民共和国黄河保护法》《中华人民共和国河道管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_913cf19ad073_1 (e : Evidence) :
    review check_913cf19ad073_1 e = .allSupported ↔ aligned check_913cf19ad073_1 e :=
  allSupported_iff check_913cf19ad073_1 e
example : tests check_913cf19ad073_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
