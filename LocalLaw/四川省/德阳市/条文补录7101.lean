import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第一条（节选）　为了规范德阳市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《四川省人民代表大会及其常务委员会立法条例》等法律、法规的规定，结合德阳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bf0f55f0c6b3_1 : Rule :=
  ⟨"规范德阳市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《四川省人民代表大会及其常务委员会立法条例》等法律、法规的规定"), (some "结合德阳市实际")⟩
theorem rule_bf0f55f0c6b3_1 (e : Evidence) :
    review check_bf0f55f0c6b3_1 e = .allSupported ↔ aligned check_bf0f55f0c6b3_1 e :=
  allSupported_iff check_bf0f55f0c6b3_1 e
example : tests check_bf0f55f0c6b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第一条（节选）　为了持续优化营商环境，激发市场主体活力，维护市场主体合法权益，促进德阳经济社会高质量发展，推动成德眉资同城化发展，根据国务院《优化营商环境条例》、《四川省优化营商环境条例》和有关法律法规，结合德阳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_493a3e7989c6_1 : Rule :=
  ⟨"持续优化营商环境", "激发市场主体活力", ["维护市场主体合法权益", "促进德阳经济社会高质量发展", "推动成德眉资同城化发展"], (some "根据国务院《优化营商环境条例》、《四川省优化营商环境条例》和有关法律法规"), (some "结合德阳市实际")⟩
theorem rule_493a3e7989c6_1 (e : Evidence) :
    review check_493a3e7989c6_1 e = .allSupported ↔ aligned check_493a3e7989c6_1 e :=
  allSupported_iff check_493a3e7989c6_1 e
example : tests check_493a3e7989c6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《德阳市华强沟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0424d77620cac
原文节选
第一条（节选）　为了加强德阳市华强沟水库饮用水水源保护，保障饮用水安全，根据《中华人民共和国生态环境法典》和相关法律法规，结合德阳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_423f8109b586_1 : Rule :=
  ⟨"加强德阳市华强沟水库饮用水水源保护", "保障饮用水安全", [], (some "根据《中华人民共和国生态环境法典》和相关法律法规"), (some "结合德阳市实际")⟩
theorem rule_423f8109b586_1 (e : Evidence) :
    review check_423f8109b586_1 e = .allSupported ↔ aligned check_423f8109b586_1 e :=
  allSupported_iff check_423f8109b586_1 e
example : tests check_423f8109b586_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文节选
第一条（节选）　为了加强城市管理，提高公共服务水平，建设文明、和谐、生态、宜居的城市环境，根据有关法律法规，结合德阳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_44fc5c5e9d0f_1 : Rule :=
  ⟨"加强城市管理", "提高公共服务水平", ["建设文明、和谐、生态、宜居的城市环境"], (some "根据有关法律法规"), (some "结合德阳市实际")⟩
theorem rule_44fc5c5e9d0f_1 (e : Evidence) :
    review check_44fc5c5e9d0f_1 e = .allSupported ↔ aligned check_44fc5c5e9d0f_1 e :=
  allSupported_iff check_44fc5c5e9d0f_1 e
example : tests check_44fc5c5e9d0f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第一条（节选）　为了保护和改善环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》和相关法律法规，结合德阳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2f28138581ab_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》和相关法律法规"), (some "结合德阳市实际")⟩
theorem rule_2f28138581ab_1 (e : Evidence) :
    review check_2f28138581ab_1 e = .allSupported ↔ aligned check_2f28138581ab_1 e :=
  allSupported_iff check_2f28138581ab_1 e
example : tests check_2f28138581ab_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《德阳市孝文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d
原文节选
第一条（节选）　为了继承和弘扬中华民族优秀传统文化，加强孝文化资源的保护传承，促进文化和旅游深度融合发展，根据《中华人民共和国文物保护法》、《中华人民共和国非物质文化遗产法》、《四川省非物质文化遗产条例》等法律法规，结合德阳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_14dd5fec70dc_1 : Rule :=
  ⟨"继承和弘扬中华民族优秀传统文化", "加强孝文化资源的保护传承", ["促进文化和旅游深度融合发展"], (some "根据《中华人民共和国文物保护法》、《中华人民共和国非物质文化遗产法》、《四川省非物质文化遗产条例》等法律法规"), (some "结合德阳市实际")⟩
theorem rule_14dd5fec70dc_1 (e : Evidence) :
    review check_14dd5fec70dc_1 e = .allSupported ↔ aligned check_14dd5fec70dc_1 e :=
  allSupported_iff check_14dd5fec70dc_1 e
example : tests check_14dd5fec70dc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理各方的合法权益，营造安全、舒适、文明、和谐的居住和工作环境，根据《中华人民共和国民法典》、国务院《物业管理条例》、《四川省物业管理条例》等法律法规，结合德阳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_aaa98b92eee5_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理各方的合法权益", ["营造安全、舒适、文明、和谐的居住和工作环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》、《四川省物业管理条例》等法律法规"), (some "结合德阳市实际")⟩
theorem rule_aaa98b92eee5_1 (e : Evidence) :
    review check_aaa98b92eee5_1 e = .allSupported ↔ aligned check_aaa98b92eee5_1 e :=
  allSupported_iff check_aaa98b92eee5_1 e
example : tests check_aaa98b92eee5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《德阳市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24a6af02564d
原文节选
第一条（节选）　为了提升社区治理能力和水平，推进基层治理体系和治理能力现代化，建设人人有责、人人尽责、人人享有的社会治理共同体，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_62f0ed91e0b8_1 : Rule :=
  ⟨"提升社区治理能力和水平", "推进基层治理体系和治理能力现代化", ["建设人人有责、人人尽责、人人享有的社会治理共同体"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_62f0ed91e0b8_1 (e : Evidence) :
    review check_62f0ed91e0b8_1 e = .allSupported ↔ aligned check_62f0ed91e0b8_1 e :=
  allSupported_iff check_62f0ed91e0b8_1 e
example : tests check_62f0ed91e0b8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《德阳市绵竹年画保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a
原文节选
第一条（节选）　为了继承和弘扬优秀传统文化，加强对绵竹年画的保护工作，根据《中华人民共和国非物质文化遗产法》《四川省非物质文化遗产条例》等法律法规，结合德阳市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2ce8be850ce8_1 : Rule :=
  ⟨"继承和弘扬优秀传统文化", "加强对绵竹年画的保护工作", [], (some "根据《中华人民共和国非物质文化遗产法》《四川省非物质文化遗产条例》等法律法规"), (some "结合德阳市实际")⟩
theorem rule_2ce8be850ce8_1 (e : Evidence) :
    review check_2ce8be850ce8_1 e = .allSupported ↔ aligned check_2ce8be850ce8_1 e :=
  allSupported_iff check_2ce8be850ce8_1 e
example : tests check_2ce8be850ce8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
