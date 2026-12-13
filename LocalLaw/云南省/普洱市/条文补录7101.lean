import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d7c735d0cee7_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定"), (some "结合本市实际")⟩
theorem rule_d7c735d0cee7_1 (e : Evidence) :
    review check_d7c735d0cee7_1 e = .allSupported ↔ aligned check_d7c735d0cee7_1 e :=
  allSupported_iff check_d7c735d0cee7_1 e
example : tests check_d7c735d0cee7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第一条（节选）　为了规范养老服务工作，完善养老服务体系，促进养老服务事业健康发展，弘扬中华民族敬老、养老、助老的传统美德，根据《中华人民共和国老年人权益保障法》《云南省老年人权益保障条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0e62bd00764a_1 : Rule :=
  ⟨"规范养老服务工作", "完善养老服务体系", ["促进养老服务事业健康发展", "弘扬中华民族敬老、养老、助老的传统美德"], (some "根据《中华人民共和国老年人权益保障法》《云南省老年人权益保障条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_0e62bd00764a_1 (e : Evidence) :
    review check_0e62bd00764a_1 e = .allSupported ↔ aligned check_0e62bd00764a_1 e :=
  allSupported_iff check_0e62bd00764a_1 e
example : tests check_0e62bd00764a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文节选
第一条（节选）　为了加强古茶树资源保护，规范古茶树资源管理和开发利用活动，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c20b556d0919_1 : Rule :=
  ⟨"加强古茶树资源保护", "规范古茶树资源管理和开发利用活动", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c20b556d0919_1 (e : Evidence) :
    review check_c20b556d0919_1 e = .allSupported ↔ aligned check_c20b556d0919_1 e :=
  allSupported_iff check_c20b556d0919_1 e
example : tests check_c20b556d0919_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《普洱市景迈山古茶林文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185767926541cd4
原文节选
第一条（节选）　为了加强普洱市景迈山古茶林文化景观的保护、管理，促进文化传承、生态保护及可持续发展，根据《中华人民共和国文物保护法》《中华人民共和国城乡规划法》《中华人民共和国环境保护法》《中华人民共和国森林法》等有关法律法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_a29d372d04ca_1 : Rule :=
  ⟨"加强普洱市景迈山古茶林文化景观的保护、管理", "促进文化传承、生态保护及可持续发展", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国城乡规划法》《中华人民共和国环境保护法》《中华人民共和国森林法》等有关法律法规"), (some "结合实际")⟩
theorem rule_a29d372d04ca_1 (e : Evidence) :
    review check_a29d372d04ca_1 e = .allSupported ↔ aligned check_a29d372d04ca_1 e :=
  allSupported_iff check_a29d372d04ca_1 e
example : tests check_a29d372d04ca_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业使用人和物业服务人等物业管理活动中各方的合法权益，营造和谐、安全、文明的居住和工作环境，根据《中华人民共和国民法典》《物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_445492ab2ce7_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业使用人和物业服务人等物业管理活动中各方的合法权益", ["营造和谐、安全、文明的居住和工作环境"], (some "根据《中华人民共和国民法典》《物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_445492ab2ce7_1 (e : Evidence) :
    review check_445492ab2ce7_1 e = .allSupported ↔ aligned check_445492ab2ce7_1 e :=
  allSupported_iff check_445492ab2ce7_1 e
example : tests check_445492ab2ce7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
