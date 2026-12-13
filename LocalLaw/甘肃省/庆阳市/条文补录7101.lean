import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会立法程序，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等法律、法规，结合本市实际，制定本规则。
并列立法目的与制定依据
-/
def check_ccda66aa0b63_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会立法程序", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ccda66aa0b63_1 (e : Evidence) :
    review check_ccda66aa0b63_1 e = .allSupported ↔ aligned check_ccda66aa0b63_1 e :=
  allSupported_iff check_ccda66aa0b63_1 e
example : tests check_ccda66aa0b63_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第一条（节选）　为了加强农村住房建设管理，节约集约用地，保障农村住房质量安全，促进宜居宜业和美乡村建设，根据《中华人民共和国城乡规划法》《中华人民共和国土地管理法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f78c0f63a0fc_1 : Rule :=
  ⟨"加强农村住房建设管理", "节约集约用地", ["保障农村住房质量安全", "促进宜居宜业和美乡村建设"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国土地管理法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f78c0f63a0fc_1 (e : Evidence) :
    review check_f78c0f63a0fc_1 e = .allSupported ↔ aligned check_f78c0f63a0fc_1 e :=
  allSupported_iff check_f78c0f63a0fc_1 e
example : tests check_f78c0f63a0fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第一条（节选）　为了引导和推动机动车停车设施有效供给，规范停车秩序，提升城乡停车治理科学化、精细化和智能化水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_75c11ec3df8f_1 : Rule :=
  ⟨"引导和推动机动车停车设施有效供给", "规范停车秩序", ["提升城乡停车治理科学化、精细化和智能化水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_75c11ec3df8f_1 (e : Evidence) :
    review check_75c11ec3df8f_1 e = .allSupported ↔ aligned check_75c11ec3df8f_1 e :=
  allSupported_iff check_75c11ec3df8f_1 e
example : tests check_75c11ec3df8f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第一条（节选）　为了加强燃气管理，保障燃气稳定供应，保护公民生命财产安全和社会公共安全，维护燃气用户和燃气经营者的合法权益，根据国务院《城镇燃气管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a9765f70e928_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气稳定供应", ["保护公民生命财产安全和社会公共安全", "维护燃气用户和燃气经营者的合法权益"], (some "根据国务院《城镇燃气管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a9765f70e928_1 (e : Evidence) :
    review check_a9765f70e928_1 e = .allSupported ↔ aligned check_a9765f70e928_1 e :=
  allSupported_iff check_a9765f70e928_1 e
example : tests check_a9765f70e928_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第一条（节选）　为了规范物业管理活动，维护业主和物业服务人的合法权益，营造良好的生活和工作环境，促进社会和谐稳定，根据《中华人民共和国民法典》、国务院《物业管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e39cb1f0f207_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主和物业服务人的合法权益", ["营造良好的生活和工作环境", "促进社会和谐稳定"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e39cb1f0f207_1 (e : Evidence) :
    review check_e39cb1f0f207_1 e = .allSupported ↔ aligned check_e39cb1f0f207_1 e :=
  allSupported_iff check_e39cb1f0f207_1 e
example : tests check_e39cb1f0f207_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《庆阳市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c16f5c0453c21
原文节选
第一条（节选）　为了保护和培育林草植被，全面推进生态文明建设，根据有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bfba18517205_1 : Rule :=
  ⟨"保护和培育林草植被", "全面推进生态文明建设", [], (some "根据有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_bfba18517205_1 (e : Evidence) :
    review check_bfba18517205_1 e = .allSupported ↔ aligned check_bfba18517205_1 e :=
  allSupported_iff check_bfba18517205_1 e
example : tests check_bfba18517205_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第一条（节选）　为了加强董志塬保护，防止塬面萎缩，促进文化保护传承和绿色发展，根据《中华人民共和国黄河保护法》《中华人民共和国水土保持法》等法律、法规，结合区域实际，制定本条例。
并列立法目的与制定依据
-/
def check_56798317ad8d_1 : Rule :=
  ⟨"加强董志塬保护", "防止塬面萎缩", ["促进文化保护传承和绿色发展"], (some "根据《中华人民共和国黄河保护法》《中华人民共和国水土保持法》等法律、法规"), (some "结合区域实际")⟩
theorem rule_56798317ad8d_1 (e : Evidence) :
    review check_56798317ad8d_1 e = .allSupported ↔ aligned check_56798317ad8d_1 e :=
  allSupported_iff check_56798317ad8d_1 e
example : tests check_56798317ad8d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
