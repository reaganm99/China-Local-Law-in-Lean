import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第一条（节选）　为了加强对赣南客家围屋的保护，传承客家优秀历史文化遗产，根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《江西省文物保护条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c6344acd3aa4_1 : Rule :=
  ⟨"加强对赣南客家围屋的保护", "传承客家优秀历史文化遗产", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《江西省文物保护条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_c6344acd3aa4_1 (e : Evidence) :
    review check_c6344acd3aa4_1 e = .allSupported ↔ aligned check_c6344acd3aa4_1 e :=
  allSupported_iff check_c6344acd3aa4_1 e
example : tests check_c6344acd3aa4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第一条（节选）　为了加强赣南脐橙产业安全和品牌保护，维护赣南脐橙生产经营者、消费者等合法权益，推动赣南脐橙产业高质量发展，根据《中华人民共和国农产品质量安全法》《中华人民共和国种子法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b5b0f644db03_1 : Rule :=
  ⟨"加强赣南脐橙产业安全和品牌保护", "维护赣南脐橙生产经营者、消费者等合法权益", ["推动赣南脐橙产业高质量发展"], (some "根据《中华人民共和国农产品质量安全法》《中华人民共和国种子法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_b5b0f644db03_1 (e : Evidence) :
    review check_b5b0f644db03_1 e = .allSupported ↔ aligned check_b5b0f644db03_1 e :=
  allSupported_iff check_b5b0f644db03_1 e
example : tests check_b5b0f644db03_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第一条（节选）　为了保障市人民代表大会依法行使职权，提高议事质量和效率，根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律规定，结合本市实际，制定本规则。
并列立法目的与制定依据
-/
def check_f0f6c9e5c15a_1 : Rule :=
  ⟨"保障市人民代表大会依法行使职权", "提高议事质量和效率", [], (some "根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律规定"), (some "结合本市实际")⟩
theorem rule_f0f6c9e5c15a_1 (e : Evidence) :
    review check_f0f6c9e5c15a_1 e = .allSupported ↔ aligned check_f0f6c9e5c15a_1 e :=
  allSupported_iff check_f0f6c9e5c15a_1 e
example : tests check_f0f6c9e5c15a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第一条（节选）　为了规范农村住房建设管理，改善农村人居环境，合理利用土地，促进乡村振兴，根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》《中华人民共和国乡村振兴促进法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_714b3f54f059_1 : Rule :=
  ⟨"规范农村住房建设管理", "改善农村人居环境", ["合理利用土地", "促进乡村振兴"], (some "根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》《中华人民共和国乡村振兴促进法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_714b3f54f059_1 (e : Evidence) :
    review check_714b3f54f059_1 e = .allSupported ↔ aligned check_714b3f54f059_1 e :=
  allSupported_iff check_714b3f54f059_1 e
example : tests check_714b3f54f059_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《赣州市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192e16bd4024271
原文节选
第一条（节选）　为了加强城市机动车停车管理，规范停车秩序，便利市民出行，促进城市交通有序、安全、畅通，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c3134cfab60c_1 : Rule :=
  ⟨"加强城市机动车停车管理", "规范停车秩序", ["便利市民出行", "促进城市交通有序、安全、畅通"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c3134cfab60c_1 (e : Evidence) :
    review check_c3134cfab60c_1 e = .allSupported ↔ aligned check_c3134cfab60c_1 e :=
  allSupported_iff check_c3134cfab60c_1 e
example : tests check_c3134cfab60c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第一条（节选）　为了规范城市管理，提高城市公共服务水平，优化城市环境，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cbe634df6daf_1 : Rule :=
  ⟨"规范城市管理", "提高城市公共服务水平", ["优化城市环境"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_cbe634df6daf_1 (e : Evidence) :
    review check_cbe634df6daf_1 e = .allSupported ↔ aligned check_cbe634df6daf_1 e :=
  allSupported_iff check_cbe634df6daf_1 e
example : tests check_cbe634df6daf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第一条（节选）　为了规范城市道路车辆通行秩序，保障城市道路交通有序、安全、畅通，根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《江西省实施〈中华人民共和国道路交通安全法〉办法》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_ea365291c51e_1 : Rule :=
  ⟨"规范城市道路车辆通行秩序", "保障城市道路交通有序、安全、畅通", [], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《江西省实施〈中华人民共和国道路交通安全法〉办法》等法律法规"), (some "结合本市实际")⟩
theorem rule_ea365291c51e_1 (e : Evidence) :
    review check_ea365291c51e_1 e = .allSupported ↔ aligned check_ea365291c51e_1 e :=
  allSupported_iff check_ea365291c51e_1 e
example : tests check_ea365291c51e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文节选
第一条（节选）　为了防治扬尘污染，保护和改善大气环境，保障公众健康，推进生态文明建设，根据《中华人民共和国生态环境法典》、《江西省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7c48223a669e_1 : Rule :=
  ⟨"防治扬尘污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《江西省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7c48223a669e_1 (e : Evidence) :
    review check_7c48223a669e_1 e = .allSupported ↔ aligned check_7c48223a669e_1 e :=
  allSupported_iff check_7c48223a669e_1 e
example : tests check_7c48223a669e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，保障公民生命、财产安全和公共安全，维护燃气经营者和燃气用户的合法权益，促进燃气事业健康发展，根据国务院《城镇燃气管理条例》和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0193af348d4b_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应", ["保障公民生命、财产安全和公共安全", "维护燃气经营者和燃气用户的合法权益", "促进燃气事业健康发展"], (some "根据国务院《城镇燃气管理条例》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_0193af348d4b_1 (e : Evidence) :
    review check_0193af348d4b_1 e = .allSupported ↔ aligned check_0193af348d4b_1 e :=
  allSupported_iff check_0193af348d4b_1 e
example : tests check_0193af348d4b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第一条（节选）　为了实施创新驱动发展战略，促进科技成果转化，发展新质生产力，推进赣州建设省域副中心城市和革命老区高质量发展示范区，根据《中华人民共和国科学技术进步法》《中华人民共和国促进科技成果转化法》《江西省科技创新促进条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ebc53005dcdc_1 : Rule :=
  ⟨"实施创新驱动发展战略", "促进科技成果转化", ["发展新质生产力", "推进赣州建设省域副中心城市和革命老区高质量发展示范区"], (some "根据《中华人民共和国科学技术进步法》《中华人民共和国促进科技成果转化法》《江西省科技创新促进条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ebc53005dcdc_1 (e : Evidence) :
    review check_ebc53005dcdc_1 e = .allSupported ↔ aligned check_ebc53005dcdc_1 e :=
  allSupported_iff check_ebc53005dcdc_1 e
example : tests check_ebc53005dcdc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第一条（节选）　为了规范地方立法活动，提高地方立法质量，发挥立法的引领和推动作用，全面推进依法治市，建设法治赣州，根据《中华人民共和国立法法》和《江西省立法条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b2672f70f034_1 : Rule :=
  ⟨"规范地方立法活动", "提高地方立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市", "建设法治赣州"], (some "根据《中华人民共和国立法法》和《江西省立法条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_b2672f70f034_1 (e : Evidence) :
    review check_b2672f70f034_1 e = .allSupported ↔ aligned check_b2672f70f034_1 e :=
  allSupported_iff check_b2672f70f034_1 e
example : tests check_b2672f70f034_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水安全，维护公众身体健康和生命安全，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》《中华人民共和国水法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a65a7667c67c_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全", ["维护公众身体健康和生命安全"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》《中华人民共和国水法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_a65a7667c67c_1 (e : Evidence) :
    review check_a65a7667c67c_1 e = .allSupported ↔ aligned check_a65a7667c67c_1 e :=
  allSupported_iff check_a65a7667c67c_1 e
example : tests check_a65a7667c67c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
