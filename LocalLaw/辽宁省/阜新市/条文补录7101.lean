import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《阜新市互联网租赁自行车投放停放管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819951e052019956406d6014c5
原文节选
第一条（节选）　为了加强互联网租赁自行车投放停放管理，推进绿色出行发展，维护良好的公共秩序和市容环境，根据《中华人民共和国道路交通安全法》《城市道路管理条例》《城市市容和环境卫生管理条例》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_7913bbd32ba7_1 : Rule :=
  ⟨"加强互联网租赁自行车投放停放管理", "推进绿色出行发展", ["维护良好的公共秩序和市容环境"], (some "根据《中华人民共和国道路交通安全法》《城市道路管理条例》《城市市容和环境卫生管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_7913bbd32ba7_1 (e : Evidence) :
    review check_7913bbd32ba7_1 e = .allSupported ↔ aligned check_7913bbd32ba7_1 e :=
  allSupported_iff check_7913bbd32ba7_1 e
example : tests check_7913bbd32ba7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，完善地方立法程序，提高立法质量，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《辽宁省人民代表大会及其常务委员会立法条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d7aad9c26b2b_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "完善地方立法程序", ["提高立法质量"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《辽宁省人民代表大会及其常务委员会立法条例》"), (some "结合本市实际")⟩
theorem rule_d7aad9c26b2b_1 (e : Evidence) :
    review check_d7aad9c26b2b_1 e = .allSupported ↔ aligned check_d7aad9c26b2b_1 e :=
  allSupported_iff check_d7aad9c26b2b_1 e
example : tests check_d7aad9c26b2b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阜新市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1
原文节选
第一条（节选）　为了营造市场化、法治化、国际化的一流营商环境，维护市场主体合法权益，激发市场活力和社会创造力，推动经济高质量发展，实现阜新市全面振兴新突破，根据国务院《优化营商环境条例》《辽宁省优化营商环境条例》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_be9b4bb2d1ff_1 : Rule :=
  ⟨"营造市场化、法治化、国际化的一流营商环境", "维护市场主体合法权益", ["激发市场活力和社会创造力", "推动经济高质量发展", "实现阜新市全面振兴新突破"], (some "根据国务院《优化营商环境条例》《辽宁省优化营商环境条例》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_be9b4bb2d1ff_1 (e : Evidence) :
    review check_be9b4bb2d1ff_1 e = .allSupported ↔ aligned check_be9b4bb2d1ff_1 e :=
  allSupported_iff check_be9b4bb2d1ff_1 e
example : tests check_be9b4bb2d1ff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第一条（节选）　为了加强农村垃圾治理，促进宜居宜业美丽乡村建设，保障乡村振兴战略实施，加快农业农村现代化，根据《中华人民共和国生态环境法典》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d37c537ce573_1 : Rule :=
  ⟨"加强农村垃圾治理", "促进宜居宜业美丽乡村建设", ["保障乡村振兴战略实施", "加快农业农村现代化"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合本市实际")⟩
theorem rule_d37c537ce573_1 (e : Evidence) :
    review check_d37c537ce573_1 e = .allSupported ↔ aligned check_d37c537ce573_1 e :=
  allSupported_iff check_d37c537ce573_1 e
example : tests check_d37c537ce573_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阜新市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d850eb9411b3
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，推进城市高质量发展，建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市，根据国务院《城市市容和环境卫生管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7e4537d1923e_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "推进城市高质量发展", ["建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市"], (some "根据国务院《城市市容和环境卫生管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_7e4537d1923e_1 (e : Evidence) :
    review check_7e4537d1923e_1 e = .allSupported ↔ aligned check_7e4537d1923e_1 e :=
  allSupported_iff check_7e4537d1923e_1 e
example : tests check_7e4537d1923e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阜新市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926631fe2e57f3
原文节选
第一条（节选）　为了优化停车资源供给，规范停车秩序，促进文明城市建设，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_51a6279df315_1 : Rule :=
  ⟨"优化停车资源供给", "规范停车秩序", ["促进文明城市建设"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等法律法规"), (some "结合本市实际")⟩
theorem rule_51a6279df315_1 (e : Evidence) :
    review check_51a6279df315_1 e = .allSupported ↔ aligned check_51a6279df315_1 e :=
  allSupported_iff check_51a6279df315_1 e
example : tests check_51a6279df315_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阜新市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5
原文节选
第一条（节选）　为了加强工业遗产的保护和利用，传承阜新工业文化，弘扬阜新工业精神，根据有关法律法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4ce0517cf3b1_1 : Rule :=
  ⟨"加强工业遗产的保护和利用", "传承阜新工业文化", ["弘扬阜新工业精神"], (some "根据有关法律法规规定"), (some "结合本市实际")⟩
theorem rule_4ce0517cf3b1_1 (e : Evidence) :
    review check_4ce0517cf3b1_1 e = .allSupported ↔ aligned check_4ce0517cf3b1_1 e :=
  allSupported_iff check_4ce0517cf3b1_1 e
example : tests check_4ce0517cf3b1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阜新市清洁取暖促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb1b0497
原文节选
第一条（节选）　为了有序促进清洁取暖，保障公众健康，改善大气环境质量，根据《中华人民共和国生态环境法典》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_272fcc10bcc2_1 : Rule :=
  ⟨"有序促进清洁取暖", "保障公众健康", ["改善大气环境质量"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合本市实际")⟩
theorem rule_272fcc10bcc2_1 (e : Evidence) :
    review check_272fcc10bcc2_1 e = .allSupported ↔ aligned check_272fcc10bcc2_1 e :=
  allSupported_iff check_272fcc10bcc2_1 e
example : tests check_272fcc10bcc2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阜新市温泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016883460a621927
原文节选
第一条（节选）　为了加强温泉水资源保护，实现温泉水资源合理开发和可持续利用，根据《中华人民共和国水法》《中华人民共和国矿产资源法》《中华人民共和国水污染防治法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_690f2cf3bbcb_1 : Rule :=
  ⟨"加强温泉水资源保护", "实现温泉水资源合理开发和可持续利用", [], (some "根据《中华人民共和国水法》《中华人民共和国矿产资源法》《中华人民共和国水污染防治法》等法律法规"), (some "结合本市实际")⟩
theorem rule_690f2cf3bbcb_1 (e : Evidence) :
    review check_690f2cf3bbcb_1 e = .allSupported ↔ aligned check_690f2cf3bbcb_1 e :=
  allSupported_iff check_690f2cf3bbcb_1 e
example : tests check_690f2cf3bbcb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阜新市草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984c1457141f
原文节选
第一条（节选）　为了加强草原生态保护，实现草原资源休养生息和永续利用，根据《中华人民共和国草原法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bdeef2c0502c_1 : Rule :=
  ⟨"加强草原生态保护", "实现草原资源休养生息和永续利用", [], (some "根据《中华人民共和国草原法》等法律法规"), (some "结合本市实际")⟩
theorem rule_bdeef2c0502c_1 (e : Evidence) :
    review check_bdeef2c0502c_1 e = .allSupported ↔ aligned check_bdeef2c0502c_1 e :=
  allSupported_iff check_bdeef2c0502c_1 e
example : tests check_bdeef2c0502c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阜新市辽代城址塔墓葬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb5f83742439
原文节选
第一条（节选）　为了加强辽代城址、塔、墓葬的保护和利用，传承中华文明，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4552e5af0e39_1 : Rule :=
  ⟨"加强辽代城址、塔、墓葬的保护和利用", "传承中华文明", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_4552e5af0e39_1 (e : Evidence) :
    review check_4552e5af0e39_1 e = .allSupported ↔ aligned check_4552e5af0e39_1 e :=
  allSupported_iff check_4552e5af0e39_1 e
example : tests check_4552e5af0e39_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
