import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《马鞍山优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcfeb47d3469
原文节选
第一条（节选）　为了持续优化营商环境，激发市场活力和社会创造力，加快构建新发展格局，推动高质量发展，根据国务院《优化营商环境条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1135e221887c_1 : Rule :=
  ⟨"持续优化营商环境", "激发市场活力和社会创造力", ["加快构建新发展格局", "推动高质量发展"], (some "根据国务院《优化营商环境条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_1135e221887c_1 (e : Evidence) :
    review check_1135e221887c_1 e = .allSupported ↔ aligned check_1135e221887c_1 e :=
  allSupported_iff check_1135e221887c_1 e
example : tests check_1135e221887c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第一条（节选）　为了规范养老服务工作，完善养老服务体系，促进养老服务业健康发展，根据《中华人民共和国老年人权益保障法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9fdd23174186_1 : Rule :=
  ⟨"规范养老服务工作", "完善养老服务体系", ["促进养老服务业健康发展"], (some "根据《中华人民共和国老年人权益保障法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_9fdd23174186_1 (e : Evidence) :
    review check_9fdd23174186_1 e = .allSupported ↔ aligned check_9fdd23174186_1 e :=
  allSupported_iff check_9fdd23174186_1 e
example : tests check_9fdd23174186_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《马鞍山市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ac0a44d07
原文节选
第一条（节选）　为了规范和促进城市更新，推动城市高质量发展，建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3c89a3d34a41_1 : Rule :=
  ⟨"规范和促进城市更新", "推动城市高质量发展", ["建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_3c89a3d34a41_1 (e : Evidence) :
    review check_3c89a3d34a41_1 e = .allSupported ↔ aligned check_3c89a3d34a41_1 e :=
  allSupported_iff check_3c89a3d34a41_1 e
example : tests check_3c89a3d34a41_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《马鞍山市机动车停车管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0eef1a920a8
原文节选
第一条（节选）　为了加强机动车停车管理，规范停车秩序，改善交通环境，根据有关法律、行政法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_c77c1758e643_1 : Rule :=
  ⟨"加强机动车停车管理", "规范停车秩序", ["改善交通环境"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c77c1758e643_1 (e : Evidence) :
    review check_c77c1758e643_1 e = .allSupported ↔ aligned check_c77c1758e643_1 e :=
  allSupported_iff check_c77c1758e643_1 e
example : tests check_c77c1758e643_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《马鞍山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e
原文节选
第一条（节选）　为了规范海绵城市建设管理，保护和改善城市生态环境，建设长三角滨江多雨工矿型海绵城市，实现雨水自然积存、自然渗透、自然净化，推动绿色发展，促进人与自然和谐共生，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b3a2da714978_1 : Rule :=
  ⟨"规范海绵城市建设管理", "保护和改善城市生态环境", ["建设长三角滨江多雨工矿型海绵城市", "实现雨水自然积存、自然渗透、自然净化", "推动绿色发展", "促进人与自然和谐共生"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_b3a2da714978_1 (e : Evidence) :
    review check_b3a2da714978_1 e = .allSupported ↔ aligned check_b3a2da714978_1 e :=
  allSupported_iff check_b3a2da714978_1 e
example : tests check_b3a2da714978_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第一条（节选）　为了加强生活垃圾分类管理，促进生活垃圾减量化、资源化、无害化，根据《中华人民共和国生态环境法典》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4bf8addc7eae_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "促进生活垃圾减量化、资源化、无害化", [], (some "根据《中华人民共和国生态环境法典》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_4bf8addc7eae_1 (e : Evidence) :
    review check_4bf8addc7eae_1 e = .allSupported ↔ aligned check_4bf8addc7eae_1 e :=
  allSupported_iff check_4bf8addc7eae_1 e
example : tests check_4bf8addc7eae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文节选
第一条（节选）　为了加强电梯安全管理，保障人民生命财产安全，根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_65c545c4f346_1 : Rule :=
  ⟨"加强电梯安全管理", "保障人民生命财产安全", [], (some "根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_65c545c4f346_1 (e : Evidence) :
    review check_65c545c4f346_1 e = .allSupported ↔ aligned check_65c545c4f346_1 e :=
  allSupported_iff check_65c545c4f346_1 e
example : tests check_65c545c4f346_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文节选
第一条（节选）　为了加强对采石风景名胜区的保护和管理，合理利用风景名胜资源，根据国务院《风景名胜区条例》和有关法律、行政法规，结合采石风景名胜区实际，制定本条例。
并列立法目的与制定依据
-/
def check_0d0b2a2ed124_1 : Rule :=
  ⟨"加强对采石风景名胜区的保护和管理", "合理利用风景名胜资源", [], (some "根据国务院《风景名胜区条例》和有关法律、行政法规"), (some "结合采石风景名胜区实际")⟩
theorem rule_0d0b2a2ed124_1 (e : Evidence) :
    review check_0d0b2a2ed124_1 e = .allSupported ↔ aligned check_0d0b2a2ed124_1 e :=
  allSupported_iff check_0d0b2a2ed124_1 e
example : tests check_0d0b2a2ed124_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文节选
第一条（节选）　为了进一步加强非物质文化遗产工作，继承和弘扬优秀传统文化，推进文化强市建设，根据《中华人民共和国非物质文化遗产法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_db93bfc20414_1 : Rule :=
  ⟨"进一步加强非物质文化遗产工作", "继承和弘扬优秀传统文化", ["推进文化强市建设"], (some "根据《中华人民共和国非物质文化遗产法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_db93bfc20414_1 (e : Evidence) :
    review check_db93bfc20414_1 e = .allSupported ↔ aligned check_db93bfc20414_1 e :=
  allSupported_iff check_db93bfc20414_1 e
example : tests check_db93bfc20414_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
