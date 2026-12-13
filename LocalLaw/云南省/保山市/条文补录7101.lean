import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《保山市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a
原文节选
第一条（节选）　为了促进乡村清洁，改善乡村人居环境，加强生态文明建设，推动乡村振兴，根据有关法律法规，结合保山实际，制定本条例。
并列立法目的与制定依据
-/
def check_84cd01a5f514_1 : Rule :=
  ⟨"促进乡村清洁", "改善乡村人居环境", ["加强生态文明建设", "推动乡村振兴"], (some "根据有关法律法规"), (some "结合保山实际")⟩
theorem rule_84cd01a5f514_1 (e : Evidence) :
    review check_84cd01a5f514_1 e = .allSupported ↔ aligned check_84cd01a5f514_1 e :=
  allSupported_iff check_84cd01a5f514_1 e
example : tests check_84cd01a5f514_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6ff3f224b483_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定"), (some "结合本市实际")⟩
theorem rule_6ff3f224b483_1 (e : Evidence) :
    review check_6ff3f224b483_1 e = .allSupported ↔ aligned check_6ff3f224b483_1 e :=
  allSupported_iff check_6ff3f224b483_1 e
example : tests check_6ff3f224b483_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第一条（节选）　为了满足老年人养老服务需求，规范养老服务工作，完善养老服务体系，促进养老服务事业持续健康发展，根据《中华人民共和国老年人权益保障法》、《云南省老年人权益保障条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a71f237d9f2d_1 : Rule :=
  ⟨"满足老年人养老服务需求", "规范养老服务工作", ["完善养老服务体系", "促进养老服务事业持续健康发展"], (some "根据《中华人民共和国老年人权益保障法》、《云南省老年人权益保障条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a71f237d9f2d_1 (e : Evidence) :
    review check_a71f237d9f2d_1 e = .allSupported ↔ aligned check_a71f237d9f2d_1 e :=
  allSupported_iff check_a71f237d9f2d_1 e
example : tests check_a71f237d9f2d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《保山市和顺古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497
原文节选
第一条（节选）　为了加强和顺古镇的保护和管理，继承和弘扬优秀历史文化，促进历史文化遗产保护和经济社会协调发展，根据有关法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_28c0b26859f3_1 : Rule :=
  ⟨"加强和顺古镇的保护和管理", "继承和弘扬优秀历史文化", ["促进历史文化遗产保护和经济社会协调发展"], (some "根据有关法律、法规"), (some "结合实际")⟩
theorem rule_28c0b26859f3_1 (e : Evidence) :
    review check_28c0b26859f3_1 e = .allSupported ↔ aligned check_28c0b26859f3_1 e :=
  allSupported_iff check_28c0b26859f3_1 e
example : tests check_28c0b26859f3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
原文节选
第一条（节选）　为了加强昌宁田园城市的保护，规范昌宁田园城市的规划、建设和管理，根据有关法律、法规，结合昌宁县实际，制定本条例。
并列立法目的与制定依据
-/
def check_d7ca7bd1ef78_1 : Rule :=
  ⟨"加强昌宁田园城市的保护", "规范昌宁田园城市的规划、建设和管理", [], (some "根据有关法律、法规"), (some "结合昌宁县实际")⟩
theorem rule_d7ca7bd1ef78_1 (e : Evidence) :
    review check_d7ca7bd1ef78_1 e = .allSupported ↔ aligned check_d7ca7bd1ef78_1 e :=
  allSupported_iff check_d7ca7bd1ef78_1 e
example : tests check_d7ca7bd1ef78_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文节选
第一条（节选）　为了加强集中式饮用水水源地保护和管理，保障饮用水安全，维护公众健康，根据《中华人民共和国水污染防治法》《中华人民共和国水法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_98ccfe2faed2_1 : Rule :=
  ⟨"加强集中式饮用水水源地保护和管理", "保障饮用水安全", ["维护公众健康"], (some "根据《中华人民共和国水污染防治法》《中华人民共和国水法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_98ccfe2faed2_1 (e : Evidence) :
    review check_98ccfe2faed2_1 e = .allSupported ↔ aligned check_98ccfe2faed2_1 e :=
  allSupported_iff check_98ccfe2faed2_1 e
example : tests check_98ccfe2faed2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
