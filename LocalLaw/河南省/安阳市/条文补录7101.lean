import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第一条（节选）　为了加强中小学校、幼儿园规划建设，促进教育事业健康发展，根据《中华人民共和国教育法》《中华人民共和国义务教育法》《中华人民共和国城乡规划法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1854fdbb75aa_1 : Rule :=
  ⟨"加强中小学校、幼儿园规划建设", "促进教育事业健康发展", [], (some "根据《中华人民共和国教育法》《中华人民共和国义务教育法》《中华人民共和国城乡规划法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1854fdbb75aa_1 (e : Evidence) :
    review check_1854fdbb75aa_1 e = .allSupported ↔ aligned check_1854fdbb75aa_1 e :=
  allSupported_iff check_1854fdbb75aa_1 e
example : tests check_1854fdbb75aa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安阳市南海泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018996c5ec08310a
原文节选
第一条（节选）　为了加强南海泉域水资源保护，推进生态文明建设，促进经济社会可持续发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fb2c2dd231f7_1 : Rule :=
  ⟨"加强南海泉域水资源保护", "推进生态文明建设", ["促进经济社会可持续发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_fb2c2dd231f7_1 (e : Evidence) :
    review check_fb2c2dd231f7_1 e = .allSupported ↔ aligned check_fb2c2dd231f7_1 e :=
  allSupported_iff check_fb2c2dd231f7_1 e
example : tests check_fb2c2dd231f7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造和维护整洁、优美、文明、宜居的城市环境，根据国务院《城市市容和环境卫生管理条例》和有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9c84fe52b9f0_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造和维护整洁、优美、文明、宜居的城市环境", [], (some "根据国务院《城市市容和环境卫生管理条例》和有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_9c84fe52b9f0_1 (e : Evidence) :
    review check_9c84fe52b9f0_1 e = .allSupported ↔ aligned check_9c84fe52b9f0_1 e :=
  allSupported_iff check_9c84fe52b9f0_1 e
example : tests check_9c84fe52b9f0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第一条（节选）　为提高城市管理水平，规范城市管理综合执法行为,促进依法行政，保护公民、法人和其他组织的合法权益，根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_075d1a84ec31_1 : Rule :=
  ⟨"提高城市管理水平", "规范城市管理综合执法行为,促进依法行政", ["保护公民、法人和其他组织的合法权益"], (some "根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_075d1a84ec31_1 (e : Evidence) :
    review check_075d1a84ec31_1 e = .allSupported ↔ aligned check_075d1a84ec31_1 e :=
  allSupported_iff check_075d1a84ec31_1 e
example : tests check_075d1a84ec31_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第一条（节选）　为了发展城市园林绿化事业，保护和改善生态环境，建设宜居城市，根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8fc54c951ed8_1 : Rule :=
  ⟨"发展城市园林绿化事业", "保护和改善生态环境", ["建设宜居城市"], (some "根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_8fc54c951ed8_1 (e : Evidence) :
    review check_8fc54c951ed8_1 e = .allSupported ↔ aligned check_8fc54c951ed8_1 e :=
  allSupported_iff check_8fc54c951ed8_1 e
example : tests check_8fc54c951ed8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文节选
第一条（节选）　为了提高城镇居民二次供水设施建设和管理水平，保障城镇居民生活用水质量和安全，促进节能降耗，根据国务院《城市供水条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2d399d8d95c9_1 : Rule :=
  ⟨"提高城镇居民二次供水设施建设和管理水平", "保障城镇居民生活用水质量和安全", ["促进节能降耗"], (some "根据国务院《城市供水条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_2d399d8d95c9_1 (e : Evidence) :
    review check_2d399d8d95c9_1 e = .allSupported ↔ aligned check_2d399d8d95c9_1 e :=
  allSupported_iff check_2d399d8d95c9_1 e
example : tests check_2d399d8d95c9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第一条（节选）　为了保护和改善大气环境，防治大气污染，保障公众健康和生态环境权益，维护生态安全，推动绿色低碳发展，建设生态文明，全面推进美丽安阳建设，加快推进人与自然和谐共生的现代化，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_69e1f0ff1adc_1 : Rule :=
  ⟨"保护和改善大气环境", "防治大气污染", ["保障公众健康和生态环境权益", "维护生态安全", "推动绿色低碳发展", "建设生态文明", "全面推进美丽安阳建设", "加快推进人与自然和谐共生的现代化"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_69e1f0ff1adc_1 (e : Evidence) :
    review check_69e1f0ff1adc_1 e = .allSupported ↔ aligned check_69e1f0ff1adc_1 e :=
  allSupported_iff check_69e1f0ff1adc_1 e
example : tests check_69e1f0ff1adc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安阳市小型生产经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087
原文节选
第一条（节选）　为了加强小型生产经营场所消防安全管理，预防火灾和减少火灾危害，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ed58b16a7439_1 : Rule :=
  ⟨"加强小型生产经营场所消防安全管理", "预防火灾和减少火灾危害", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ed58b16a7439_1 (e : Evidence) :
    review check_ed58b16a7439_1 e = .allSupported ↔ aligned check_ed58b16a7439_1 e :=
  allSupported_iff check_ed58b16a7439_1 e
example : tests check_ed58b16a7439_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第一条（节选）　为了积极应对人口老龄化，促进居家社区养老服务高质量发展，满足居家老年人养老服务需求，根据《中华人民共和国老年人权益保障法》、《河南省养老服务条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0f3e22b9d0dd_1 : Rule :=
  ⟨"积极应对人口老龄化", "促进居家社区养老服务高质量发展", ["满足居家老年人养老服务需求"], (some "根据《中华人民共和国老年人权益保障法》、《河南省养老服务条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0f3e22b9d0dd_1 (e : Evidence) :
    review check_0f3e22b9d0dd_1 e = .allSupported ↔ aligned check_0f3e22b9d0dd_1 e :=
  allSupported_iff check_0f3e22b9d0dd_1 e
example : tests check_0f3e22b9d0dd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文节选
第一条（节选）　为了加强对红旗渠的保护，弘扬红旗渠精神，传承红旗渠文化，促进红旗渠沿线经济社会全面协调可持续发展，根据《中华人民共和国文物保护法》等法律、法规，结合本地实际，制定本条例。
并列立法目的与制定依据
-/
def check_b7491f1d1ecf_1 : Rule :=
  ⟨"加强对红旗渠的保护", "弘扬红旗渠精神", ["传承红旗渠文化", "促进红旗渠沿线经济社会全面协调可持续发展"], (some "根据《中华人民共和国文物保护法》等法律、法规"), (some "结合本地实际")⟩
theorem rule_b7491f1d1ecf_1 (e : Evidence) :
    review check_b7491f1d1ecf_1 e = .allSupported ↔ aligned check_b7491f1d1ecf_1 e :=
  allSupported_iff check_b7491f1d1ecf_1 e
example : tests check_b7491f1d1ecf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，维护燃气用户和燃气经营者合法权益，保护公民生命财产安全和社会公共安全，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d80167cab51c_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应", ["维护燃气用户和燃气经营者合法权益", "保护公民生命财产安全和社会公共安全"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d80167cab51c_1 (e : Evidence) :
    review check_d80167cab51c_1 e = .allSupported ↔ aligned check_d80167cab51c_1 e :=
  allSupported_iff check_d80167cab51c_1 e
example : tests check_d80167cab51c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第一条（节选）　为了加强和创新社会治理工作，建设平安和谐安阳，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_04113739a785_1 : Rule :=
  ⟨"加强和创新社会治理工作", "建设平安和谐安阳", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_04113739a785_1 (e : Evidence) :
    review check_04113739a785_1 e = .allSupported ↔ aligned check_04113739a785_1 e :=
  allSupported_iff check_04113739a785_1 e
example : tests check_04113739a785_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安阳市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07
原文节选
第一条（节选）　为了加强餐厨垃圾管理，维护环境卫生，促进餐厨垃圾无害化处理和资源化利用，保障食品安全和公众身体健康，推进生态文明建设，根据《中华人民共和国生态环境法典》和国务院《城市市容和环境卫生管理条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e2ec6d5a174b_1 : Rule :=
  ⟨"加强餐厨垃圾管理", "维护环境卫生", ["促进餐厨垃圾无害化处理和资源化利用", "保障食品安全和公众身体健康", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》和国务院《城市市容和环境卫生管理条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_e2ec6d5a174b_1 (e : Evidence) :
    review check_e2ec6d5a174b_1 e = .allSupported ↔ aligned check_e2ec6d5a174b_1 e :=
  allSupported_iff check_e2ec6d5a174b_1 e
example : tests check_e2ec6d5a174b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
