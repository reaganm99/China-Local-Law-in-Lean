import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会立法程序，健全本市地方立法机制，提高立法质量，维护法制统一，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等法律法规，结合本市实际，制定本规则。
并列立法目的与制定依据
-/
def check_344d81a25f43_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会立法程序", "健全本市地方立法机制", ["提高立法质量", "维护法制统一", "发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等法律法规"), (some "结合本市实际")⟩
theorem rule_344d81a25f43_1 (e : Evidence) :
    review check_344d81a25f43_1 e = .allSupported ↔ aligned check_344d81a25f43_1 e :=
  allSupported_iff check_344d81a25f43_1 e
example : tests check_344d81a25f43_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第一条（节选）　为加强农村留守儿童的关爱保护工作，保障其合法权益和身心健康，根据《中华人民共和国民法典》《中华人民共和国未成年人保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6181c52bb955_1 : Rule :=
  ⟨"加强农村留守儿童的关爱保护工作", "保障其合法权益和身心健康", [], (some "根据《中华人民共和国民法典》《中华人民共和国未成年人保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6181c52bb955_1 (e : Evidence) :
    review check_6181c52bb955_1 e = .allSupported ↔ aligned check_6181c52bb955_1 e :=
  allSupported_iff check_6181c52bb955_1 e
example : tests check_6181c52bb955_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第一条（节选）　为了建设宜居宜业、和谐善治的和美乡村，全面实施乡村振兴战略，根据《中华人民共和国乡村振兴促进法》《中华人民共和国城乡规划法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a64400ca802b_1 : Rule :=
  ⟨"建设宜居宜业、和谐善治的和美乡村", "全面实施乡村振兴战略", [], (some "根据《中华人民共和国乡村振兴促进法》《中华人民共和国城乡规划法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a64400ca802b_1 (e : Evidence) :
    review check_a64400ca802b_1 e = .allSupported ↔ aligned check_a64400ca802b_1 e :=
  allSupported_iff check_a64400ca802b_1 e
example : tests check_a64400ca802b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文节选
第一条（节选）　为了加强哈达铺红军长征旧址的保护，规范监督管理，传承红色基因，弘扬长征精神，根据《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》、《甘肃省文物保护条例》等法律、法规，结合我市实际，制定本条例。
并列立法目的与制定依据
-/
def check_df932d460ccb_1 : Rule :=
  ⟨"加强哈达铺红军长征旧址的保护", "规范监督管理", ["传承红色基因", "弘扬长征精神"], (some "根据《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》、《甘肃省文物保护条例》等法律、法规"), (some "结合我市实际")⟩
theorem rule_df932d460ccb_1 (e : Evidence) :
    review check_df932d460ccb_1 e = .allSupported ↔ aligned check_df932d460ccb_1 e :=
  allSupported_iff check_df932d460ccb_1 e
example : tests check_df932d460ccb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第一条（节选）　为了加强城乡环境卫生综合治理工作，创造和维护整洁、优美、文明、有序的城乡环境，保护人民身体健康，促进陇南经济社会高质量发展，根据《中华人民共和国生态环境法典》、国务院《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f6fb202c9c35_1 : Rule :=
  ⟨"加强城乡环境卫生综合治理工作", "创造和维护整洁、优美、文明、有序的城乡环境", ["保护人民身体健康", "促进陇南经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》、国务院《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f6fb202c9c35_1 (e : Evidence) :
    review check_f6fb202c9c35_1 e = .allSupported ↔ aligned check_f6fb202c9c35_1 e :=
  allSupported_iff check_f6fb202c9c35_1 e
example : tests check_f6fb202c9c35_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文节选
第一条（节选）　为了加强机动车停车场综合管理，科学引导停车需求，规范停车秩序，提升停车服务水平，保障道路畅通，促进城乡交通协调发展，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》《甘肃省道路交通安全条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0eab1c420efe_1 : Rule :=
  ⟨"加强机动车停车场综合管理", "科学引导停车需求", ["规范停车秩序", "提升停车服务水平", "保障道路畅通", "促进城乡交通协调发展"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》《甘肃省道路交通安全条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_0eab1c420efe_1 (e : Evidence) :
    review check_0eab1c420efe_1 e = .allSupported ↔ aligned check_0eab1c420efe_1 e :=
  allSupported_iff check_0eab1c420efe_1 e
example : tests check_0eab1c420efe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陇南市武都城区南北两山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcc8a44643a89
原文节选
第一条（节选）　为了提高陇南市武都城区南北两山绿化水平，防止水土流失，巩固绿化成果，改善生态环境，促进经济社会高质量发展，根据《中华人民共和国森林法》等法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_2147d27e730c_1 : Rule :=
  ⟨"提高陇南市武都城区南北两山绿化水平", "防止水土流失", ["巩固绿化成果", "改善生态环境", "促进经济社会高质量发展"], (some "根据《中华人民共和国森林法》等法律、法规"), (some "结合实际")⟩
theorem rule_2147d27e730c_1 (e : Evidence) :
    review check_2147d27e730c_1 e = .allSupported ↔ aligned check_2147d27e730c_1 e :=
  allSupported_iff check_2147d27e730c_1 e
example : tests check_2147d27e730c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第一条（节选）　为了加强饮用水水源地保护，保障饮用水安全，维护人民群众身体健康和生命安全，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_83f1837a87aa_1 : Rule :=
  ⟨"加强饮用水水源地保护", "保障饮用水安全", ["维护人民群众身体健康和生命安全"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_83f1837a87aa_1 (e : Evidence) :
    review check_83f1837a87aa_1 e = .allSupported ↔ aligned check_83f1837a87aa_1 e :=
  allSupported_iff check_83f1837a87aa_1 e
example : tests check_83f1837a87aa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
