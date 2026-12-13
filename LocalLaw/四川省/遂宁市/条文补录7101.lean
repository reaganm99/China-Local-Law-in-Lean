import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第一条（节选）　为了规范遂宁市人民代表大会及其常务委员会的立法活动，提高地方立法的质量，发挥地方立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国立法法》等有关规定，结合遂宁市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2b25cd94db11_1 : Rule :=
  ⟨"规范遂宁市人民代表大会及其常务委员会的立法活动", "提高地方立法的质量", ["发挥地方立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国立法法》等有关规定"), (some "结合遂宁市实际")⟩
theorem rule_2b25cd94db11_1 (e : Evidence) :
    review check_2b25cd94db11_1 e = .allSupported ↔ aligned check_2b25cd94db11_1 e :=
  allSupported_iff check_2b25cd94db11_1 e
example : tests check_2b25cd94db11_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《遂宁市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042781a6a0e6c
原文节选
第一条（节选）　为了规范养老机构管理，促进养老服务业健康发展，根据《中华人民共和国老年人权益保障法》、《四川省老年人权益保障条例》等法律法规，结合遂宁市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5c7da169b3a0_1 : Rule :=
  ⟨"规范养老机构管理", "促进养老服务业健康发展", [], (some "根据《中华人民共和国老年人权益保障法》、《四川省老年人权益保障条例》等法律法规"), (some "结合遂宁市实际")⟩
theorem rule_5c7da169b3a0_1 (e : Evidence) :
    review check_5c7da169b3a0_1 e = .allSupported ↔ aligned check_5c7da169b3a0_1 e :=
  allSupported_iff check_5c7da169b3a0_1 e
example : tests check_5c7da169b3a0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第一条（节选）　为了规范城区农贸市场建设和管理，维护农贸市场经营秩序，促进农贸市场健康发展，根据有关法律、法规规定，结合遂宁市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e89975e9bbcb_1 : Rule :=
  ⟨"规范城区农贸市场建设和管理", "维护农贸市场经营秩序", ["促进农贸市场健康发展"], (some "根据有关法律、法规规定"), (some "结合遂宁市实际")⟩
theorem rule_e89975e9bbcb_1 (e : Evidence) :
    review check_e89975e9bbcb_1 e = .allSupported ↔ aligned check_e89975e9bbcb_1 e :=
  allSupported_iff check_e89975e9bbcb_1 e
example : tests check_e89975e9bbcb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文节选
第一条（节选）　为了加强城市生活垃圾分类管理，提高城市生活垃圾减量化、资源化、无害化水平，根据《中华人民共和国生态环境法典》、《四川省固体废物污染环境防治条例》、《四川省城乡环境综合治理条例》等法律法规，结合遂宁市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b6a3b6533ec8_1 : Rule :=
  ⟨"加强城市生活垃圾分类管理", "提高城市生活垃圾减量化、资源化、无害化水平", [], (some "根据《中华人民共和国生态环境法典》、《四川省固体废物污染环境防治条例》、《四川省城乡环境综合治理条例》等法律法规"), (some "结合遂宁市实际")⟩
theorem rule_b6a3b6533ec8_1 (e : Evidence) :
    review check_b6a3b6533ec8_1 e = .allSupported ↔ aligned check_b6a3b6533ec8_1 e :=
  allSupported_iff check_b6a3b6533ec8_1 e
example : tests check_b6a3b6533ec8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第一条（节选）　为加强城市管理，提高公共服务水平，营造绿色生态、宜居宜业、文明有序的城市环境，根据相关法律法规，结合遂宁市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7a4e2b8569ae_1 : Rule :=
  ⟨"加强城市管理", "提高公共服务水平", ["营造绿色生态、宜居宜业、文明有序的城市环境"], (some "根据相关法律法规"), (some "结合遂宁市实际")⟩
theorem rule_7a4e2b8569ae_1 (e : Evidence) :
    review check_7a4e2b8569ae_1 e = .allSupported ↔ aligned check_7a4e2b8569ae_1 e :=
  allSupported_iff check_7a4e2b8569ae_1 e
example : tests check_7a4e2b8569ae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第一条（节选）　为了加快推进海绵城市建设，规范海绵城市建设管理，根据有关法律法规规定，结合遂宁市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e854c666f069_1 : Rule :=
  ⟨"加快推进海绵城市建设", "规范海绵城市建设管理", [], (some "根据有关法律法规规定"), (some "结合遂宁市实际")⟩
theorem rule_e854c666f069_1 (e : Evidence) :
    review check_e854c666f069_1 e = .allSupported ↔ aligned check_e854c666f069_1 e :=
  allSupported_iff check_e854c666f069_1 e
example : tests check_e854c666f069_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理各方的合法权益，推进基层治理现代化，营造安全、舒适、文明、和谐的居住和工作环境，根据《中华人民共和国民法典》、国务院《物业管理条例》、《四川省物业管理条例》等法律法规，结合遂宁市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8fcc0df56b5b_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理各方的合法权益", ["推进基层治理现代化", "营造安全、舒适、文明、和谐的居住和工作环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》、《四川省物业管理条例》等法律法规"), (some "结合遂宁市实际")⟩
theorem rule_8fcc0df56b5b_1 (e : Evidence) :
    review check_8fcc0df56b5b_1 e = .allSupported ↔ aligned check_8fcc0df56b5b_1 e :=
  allSupported_iff check_8fcc0df56b5b_1 e
example : tests check_8fcc0df56b5b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《遂宁市观音湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2
原文节选
第一条（节选）　为了加强观音湖保护，防治环境污染和生态破坏，促进绿色、可持续发展，根据《中华人民共和国生态环境法典》等法律法规，结合遂宁市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9e0923b58264_1 : Rule :=
  ⟨"加强观音湖保护", "防治环境污染和生态破坏", ["促进绿色、可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合遂宁市实际")⟩
theorem rule_9e0923b58264_1 (e : Evidence) :
    review check_9e0923b58264_1 e = .allSupported ↔ aligned check_9e0923b58264_1 e :=
  allSupported_iff check_9e0923b58264_1 e
example : tests check_9e0923b58264_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第一条（节选）　为了加强集中式饮用水水源保护，保障集中式饮用水水源安全，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《四川省饮用水水源保护管理条例》等法律法规，结合遂宁市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8b097fe53623_1 : Rule :=
  ⟨"加强集中式饮用水水源保护", "保障集中式饮用水水源安全", [], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《四川省饮用水水源保护管理条例》等法律法规"), (some "结合遂宁市实际")⟩
theorem rule_8b097fe53623_1 (e : Evidence) :
    review check_8b097fe53623_1 e = .allSupported ↔ aligned check_8b097fe53623_1 e :=
  allSupported_iff check_8b097fe53623_1 e
example : tests check_8b097fe53623_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
