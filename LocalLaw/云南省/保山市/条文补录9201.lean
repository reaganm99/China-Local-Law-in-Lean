import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
原文节选
第三条（节选）　本条例所称的昌宁田园城市是指昌宁县在发展中形成的城市与乡村高度融合、传统与现代有机结合、人与自然和谐共处，山水环绕、田城相拥、生态宜居的城市空间体系。
术语与末尾属类同一对象核对
-/
def check_d7ca7bd1ef78_3 : Rule :=
  ⟨"昌宁田园城市", "昌宁县在发展中形成的城市与乡村高度融合、传统与现代有机结合、人与自然和谐共处，山水环绕、田城相拥、生态宜居", "城市空间体系", none⟩
theorem rule_d7ca7bd1ef78_3 (e : Evidence) :
    positive (review check_d7ca7bd1ef78_3 e) ↔ confirmed check_d7ca7bd1ef78_3 e :=
  positive_iff check_d7ca7bd1ef78_3 e
example : tests check_d7ca7bd1ef78_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《保山市龙陵松山战役战场遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016684ab6c2b05b3
原文节选
第二条（节选）　本条例所称松山战役战场遗址，是指位于龙陵县腊勐镇范围内的大松山、小松山、阴登山、黄土坡、大垭口、滚龙坡、温古坪子、竹子坡、长岭岗、大尖山、董别大山的松山战役遗存。
术语与末尾属类同一对象核对
-/
def check_43f55ebdc6cc_2 : Rule :=
  ⟨"松山战役战场遗址", "位于龙陵县腊勐镇范围内的大松山、小松山、阴登山、黄土坡、大垭口、滚龙坡、温古坪子、竹子坡、长岭岗、大尖山、董别大山", "松山战役遗存", none⟩
theorem rule_43f55ebdc6cc_2 (e : Evidence) :
    positive (review check_43f55ebdc6cc_2 e) ↔ confirmed check_43f55ebdc6cc_2 e :=
  positive_iff check_43f55ebdc6cc_2 e
example : tests check_43f55ebdc6cc_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
