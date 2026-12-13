import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《昭通市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f1313e96c7fa0
原文节选
第一条（节选）　为了促进乡村清洁，改善乡村人居环境，建设宜居宜业和美乡村，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_27e85ef42534_1 : Rule :=
  ⟨"促进乡村清洁", "改善乡村人居环境", ["建设宜居宜业和美乡村"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_27e85ef42534_1 (e : Evidence) :
    review check_27e85ef42534_1 e = .allSupported ↔ aligned check_27e85ef42534_1 e :=
  allSupported_iff check_27e85ef42534_1 e
example : tests check_27e85ef42534_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c0867edde735_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定"), (some "结合本市实际")⟩
theorem rule_c0867edde735_1 (e : Evidence) :
    review check_c0867edde735_1 e = .allSupported ↔ aligned check_c0867edde735_1 e :=
  allSupported_iff check_c0867edde735_1 e
example : tests check_c0867edde735_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第一条（节选）　为了规范养老服务工作，健全养老服务体系，促进养老服务事业健康发展，根据《中华人民共和国老年人权益保障法》、《云南省老年人权益保障条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0acd04453aeb_1 : Rule :=
  ⟨"规范养老服务工作", "健全养老服务体系", ["促进养老服务事业健康发展"], (some "根据《中华人民共和国老年人权益保障法》、《云南省老年人权益保障条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0acd04453aeb_1 (e : Evidence) :
    review check_0acd04453aeb_1 e = .allSupported ↔ aligned check_0acd04453aeb_1 e :=
  allSupported_iff check_0acd04453aeb_1 e
example : tests check_0acd04453aeb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文节选
第一条（节选）　为了规范城市管理，提高城市公共服务水平，建设整洁有序、文明和谐、生态宜居的城市环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7e1e9b627027_1 : Rule :=
  ⟨"规范城市管理", "提高城市公共服务水平", ["建设整洁有序、文明和谐、生态宜居的城市环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7e1e9b627027_1 (e : Evidence) :
    review check_7e1e9b627027_1 e = .allSupported ↔ aligned check_7e1e9b627027_1 e :=
  allSupported_iff check_7e1e9b627027_1 e
example : tests check_7e1e9b627027_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昭通市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
原文节选
第一条（节选）　为了防治扬尘污染，改善大气环境质量，保障公众健康，推进生态文明建设，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《云南省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fa9499f38c15_1 : Rule :=
  ⟨"防治扬尘污染", "改善大气环境质量", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《云南省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_fa9499f38c15_1 (e : Evidence) :
    review check_fa9499f38c15_1 e = .allSupported ↔ aligned check_fa9499f38c15_1 e :=
  allSupported_iff check_fa9499f38c15_1 e
example : tests check_fa9499f38c15_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
