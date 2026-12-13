import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第一条（节选）　为了加强中小学校、幼儿园的规划和建设，促进教育事业健康发展，根据《中华人民共和国教育法》《中华人民共和国义务教育法》《中华人民共和国城乡规划法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_190ef75e96d2_1 : Rule :=
  ⟨"加强中小学校、幼儿园的规划和建设", "促进教育事业健康发展", [], (some "根据《中华人民共和国教育法》《中华人民共和国义务教育法》《中华人民共和国城乡规划法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_190ef75e96d2_1 (e : Evidence) :
    review check_190ef75e96d2_1 e = .allSupported ↔ aligned check_190ef75e96d2_1 e :=
  allSupported_iff check_190ef75e96d2_1 e
example : tests check_190ef75e96d2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南阳市中心城区工业用地控制线管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930957cc3c2078
原文节选
第一条（节选）　为了加强本市中心城区工业用地控制线管理，保障工业发展空间，提高土地集约节约利用水平，推动工业高质量发展，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_e2f170ec8502_1 : Rule :=
  ⟨"加强本市中心城区工业用地控制线管理", "保障工业发展空间", ["提高土地集约节约利用水平", "推动工业高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e2f170ec8502_1 (e : Evidence) :
    review check_e2f170ec8502_1 e = .allSupported ↔ aligned check_e2f170ec8502_1 e :=
  allSupported_iff check_e2f170ec8502_1 e
example : tests check_e2f170ec8502_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文节选
第一条（节选）　为了规范公共停车场的建设与管理，满足人民群众合理停车需求，改善城市交通环境，提升城市管理水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_076b07001083_1 : Rule :=
  ⟨"规范公共停车场的建设与管理", "满足人民群众合理停车需求", ["改善城市交通环境", "提升城市管理水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_076b07001083_1 (e : Evidence) :
    review check_076b07001083_1 e = .allSupported ↔ aligned check_076b07001083_1 e :=
  allSupported_iff check_076b07001083_1 e
example : tests check_076b07001083_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第一条（节选）　为了规范城市管理综合执法行为,维护城市管理秩序，提高城市管理和服务水平，促进依法行政，保护公民、法人和其他组织的合法权益，根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_510eb21a9bfa_1 : Rule :=
  ⟨"规范城市管理综合执法行为,维护城市管理秩序", "提高城市管理和服务水平", ["促进依法行政", "保护公民、法人和其他组织的合法权益"], (some "根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_510eb21a9bfa_1 (e : Evidence) :
    review check_510eb21a9bfa_1 e = .allSupported ↔ aligned check_510eb21a9bfa_1 e :=
  allSupported_iff check_510eb21a9bfa_1 e
example : tests check_510eb21a9bfa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第一条（节选）　为了防治大气污染，保护和改善环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3c1549533e0f_1 : Rule :=
  ⟨"防治大气污染", "保护和改善环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_3c1549533e0f_1 (e : Evidence) :
    review check_3c1549533e0f_1 e = .allSupported ↔ aligned check_3c1549533e0f_1 e :=
  allSupported_iff check_3c1549533e0f_1 e
example : tests check_3c1549533e0f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南阳市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f35c00d564c0
原文节选
第一条（节选）　为了加强学校食品安全管理，保障师生饮食安全和健康营养，根据《中华人民共和国食品安全法》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_8770546c87ce_1 : Rule :=
  ⟨"加强学校食品安全管理", "保障师生饮食安全和健康营养", [], (some "根据《中华人民共和国食品安全法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_8770546c87ce_1 (e : Evidence) :
    review check_8770546c87ce_1 e = .allSupported ↔ aligned check_8770546c87ce_1 e :=
  allSupported_iff check_8770546c87ce_1 e
example : tests check_8770546c87ce_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文节选
第一条（节选）　为了规范居民住宅区消防安全管理，预防火灾和减少火灾危害，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》《河南省消防条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_70fb1203820c_1 : Rule :=
  ⟨"规范居民住宅区消防安全管理", "预防火灾和减少火灾危害", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》《河南省消防条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_70fb1203820c_1 (e : Evidence) :
    review check_70fb1203820c_1 e = .allSupported ↔ aligned check_70fb1203820c_1 e :=
  allSupported_iff check_70fb1203820c_1 e
example : tests check_70fb1203820c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进公民文明行为养成，提升公民文明素质和社会文明程度，推进精神文明建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8f3d0a0a6e65_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "引导和促进公民文明行为养成", ["提升公民文明素质和社会文明程度", "推进精神文明建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8f3d0a0a6e65_1 (e : Evidence) :
    review check_8f3d0a0a6e65_1 e = .allSupported ↔ aligned check_8f3d0a0a6e65_1 e :=
  allSupported_iff check_8f3d0a0a6e65_1 e
example : tests check_8f3d0a0a6e65_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文节选
第一条（节选）　为了加强文物保护，继承优秀历史文化遗产，弘扬中华优秀传统文化，根据《中华人民共和国文物保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c1b4f83ac9bc_1 : Rule :=
  ⟨"加强文物保护", "继承优秀历史文化遗产", ["弘扬中华优秀传统文化"], (some "根据《中华人民共和国文物保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c1b4f83ac9bc_1 (e : Evidence) :
    review check_c1b4f83ac9bc_1 e = .allSupported ↔ aligned check_c1b4f83ac9bc_1 e :=
  allSupported_iff check_c1b4f83ac9bc_1 e
example : tests check_c1b4f83ac9bc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第一条（节选）　为了加强南阳月季优势资源保护，促进月季文化传承与传播，推动南阳月季产业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_16e515d3cf45_1 : Rule :=
  ⟨"加强南阳月季优势资源保护", "促进月季文化传承与传播", ["推动南阳月季产业高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_16e515d3cf45_1 (e : Evidence) :
    review check_16e515d3cf45_1 e = .allSupported ↔ aligned check_16e515d3cf45_1 e :=
  allSupported_iff check_16e515d3cf45_1 e
example : tests check_16e515d3cf45_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第一条（节选）　为了加强河湖保护与管理，改善水生态与水环境，发挥河湖综合效益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3ecf2e2ebba4_1 : Rule :=
  ⟨"加强河湖保护与管理", "改善水生态与水环境", ["发挥河湖综合效益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3ecf2e2ebba4_1 (e : Evidence) :
    review check_3ecf2e2ebba4_1 e = .allSupported ↔ aligned check_3ecf2e2ebba4_1 e :=
  allSupported_iff check_3ecf2e2ebba4_1 e
example : tests check_3ecf2e2ebba4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第一条（节选）　为了落实新发展理念，促进生态文明建设，保障人与自然和谐共生，实现经济社会可持续发展，建设美丽南阳，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1626f539fee1_1 : Rule :=
  ⟨"落实新发展理念", "促进生态文明建设", ["保障人与自然和谐共生", "实现经济社会可持续发展", "建设美丽南阳"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_1626f539fee1_1 (e : Evidence) :
    review check_1626f539fee1_1 e = .allSupported ↔ aligned check_1626f539fee1_1 e :=
  allSupported_iff check_1626f539fee1_1 e
example : tests check_1626f539fee1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文节选
第一条（节选）　为了加强电梯安全管理，提高电梯安全使用水平，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_21708708c562_1 : Rule :=
  ⟨"加强电梯安全管理", "提高电梯安全使用水平", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_21708708c562_1 (e : Evidence) :
    review check_21708708c562_1 e = .allSupported ↔ aligned check_21708708c562_1 e :=
  allSupported_iff check_21708708c562_1 e
example : tests check_21708708c562_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文节选
第一条（节选）　为了保护和改善白河水系水环境，防治水污染，保障饮用水安全，促进经济社会全面协调可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_041fa2996583_1 : Rule :=
  ⟨"保护和改善白河水系水环境", "防治水污染", ["保障饮用水安全", "促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律法规"), (some "结合本市实际")⟩
theorem rule_041fa2996583_1 (e : Evidence) :
    review check_041fa2996583_1 e = .allSupported ↔ aligned check_041fa2996583_1 e :=
  allSupported_iff check_041fa2996583_1 e
example : tests check_041fa2996583_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
