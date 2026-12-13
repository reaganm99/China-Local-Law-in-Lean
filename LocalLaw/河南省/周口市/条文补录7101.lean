import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文节选
第一条（节选）　为了促进公园事业健康发展，改善生态和人居环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e469d20e0ef2_1 : Rule :=
  ⟨"促进公园事业健康发展", "改善生态和人居环境", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e469d20e0ef2_1 (e : Evidence) :
    review check_e469d20e0ef2_1 e = .allSupported ↔ aligned check_e469d20e0ef2_1 e :=
  allSupported_iff check_e469d20e0ef2_1 e
example : tests check_e469d20e0ef2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第一条（节选）　为了保护和改善环境，防治大气污染，保障公众健康和生态环境权益，维护生态安全，推动绿色低碳发展，建设生态文明，全面推进美丽周口建设，加快推进人与自然和谐共生的现代化，根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d287388a737c_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康和生态环境权益", "维护生态安全", "推动绿色低碳发展", "建设生态文明", "全面推进美丽周口建设", "加快推进人与自然和谐共生的现代化"], (some "根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d287388a737c_1 (e : Evidence) :
    review check_d287388a737c_1 e = .allSupported ↔ aligned check_d287388a737c_1 e :=
  allSupported_iff check_d287388a737c_1 e
example : tests check_d287388a737c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第一条（节选）　为了满足老年人养老服务需求，规范居家社区养老服务活动，促进居家社区养老服务高质量发展，根据《中华人民共和国老年人权益保障法》、《河南省养老服务条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c46b76b7736f_1 : Rule :=
  ⟨"满足老年人养老服务需求", "规范居家社区养老服务活动", ["促进居家社区养老服务高质量发展"], (some "根据《中华人民共和国老年人权益保障法》、《河南省养老服务条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c46b76b7736f_1 (e : Evidence) :
    review check_c46b76b7736f_1 e = .allSupported ↔ aligned check_c46b76b7736f_1 e :=
  allSupported_iff check_c46b76b7736f_1 e
example : tests check_c46b76b7736f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《周口市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a
原文节选
第一条（节选）　为了加强水资源管理，实现水资源的可持续利用，保障经济社会高质量发展，根据《中华人民共和国水法》《河南省实施〈中华人民共和国水法〉办法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_15da487a9699_1 : Rule :=
  ⟨"加强水资源管理", "实现水资源的可持续利用", ["保障经济社会高质量发展"], (some "根据《中华人民共和国水法》《河南省实施〈中华人民共和国水法〉办法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_15da487a9699_1 (e : Evidence) :
    review check_15da487a9699_1 e = .allSupported ↔ aligned check_15da487a9699_1 e :=
  allSupported_iff check_15da487a9699_1 e
example : tests check_15da487a9699_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第一条（节选）　为了加强本市淮阳龙湖保护，改善淮阳龙湖生态环境，推进生态文明建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9205a9b4e796_1 : Rule :=
  ⟨"加强本市淮阳龙湖保护", "改善淮阳龙湖生态环境", ["推进生态文明建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9205a9b4e796_1 (e : Evidence) :
    review check_9205a9b4e796_1 e = .allSupported ↔ aligned check_9205a9b4e796_1 e :=
  allSupported_iff check_9205a9b4e796_1 e
example : tests check_9205a9b4e796_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第一条（节选）　为了维护港口安全和生产经营秩序，保障航道畅通及通航安全，促进港口和航道事业发展，建设中原港城，推动经济社会高质量发展，根据《中华人民共和国港口法》《中华人民共和国航道法》《中华人民共和国航道管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d8893af754f2_1 : Rule :=
  ⟨"维护港口安全和生产经营秩序", "保障航道畅通及通航安全", ["促进港口和航道事业发展", "建设中原港城", "推动经济社会高质量发展"], (some "根据《中华人民共和国港口法》《中华人民共和国航道法》《中华人民共和国航道管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d8893af754f2_1 (e : Evidence) :
    review check_d8893af754f2_1 e = .allSupported ↔ aligned check_d8893af754f2_1 e :=
  allSupported_iff check_d8893af754f2_1 e
example : tests check_d8893af754f2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《周口市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_088736a29cc9_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_088736a29cc9_1 (e : Evidence) :
    review check_088736a29cc9_1 e = .allSupported ↔ aligned check_088736a29cc9_1 e :=
  allSupported_iff check_088736a29cc9_1 e
example : tests check_088736a29cc9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第一条（节选）　为了加强高标准农田建设和保护，提高粮食和重要农产品生产能力，保障粮食安全，促进农业高质量发展，根据《中华人民共和国农业法》、国务院《基本农田保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_04415d1bb956_1 : Rule :=
  ⟨"加强高标准农田建设和保护", "提高粮食和重要农产品生产能力", ["保障粮食安全", "促进农业高质量发展"], (some "根据《中华人民共和国农业法》、国务院《基本农田保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_04415d1bb956_1 (e : Evidence) :
    review check_04415d1bb956_1 e = .allSupported ↔ aligned check_04415d1bb956_1 e :=
  allSupported_iff check_04415d1bb956_1 e
example : tests check_04415d1bb956_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第一条（节选）　为了实施创新驱动发展战略和乡村振兴战略，保障促进河南周口国家农业高新技术产业示范区（以下简称农高区）高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_35dabc10bc83_1 : Rule :=
  ⟨"实施创新驱动发展战略和乡村振兴战略", "保障促进河南周口国家农业高新技术产业示范区（以下简称农高区）高质量发展", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_35dabc10bc83_1 (e : Evidence) :
    review check_35dabc10bc83_1 e = .allSupported ↔ aligned check_35dabc10bc83_1 e :=
  allSupported_iff check_35dabc10bc83_1 e
example : tests check_35dabc10bc83_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
