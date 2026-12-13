import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《济南市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79
原文节选
第一条（节选）　为了保障和规范市人民代表大会常务委员会依法有效地行使讨论、决定重大事项的职权，促进决策科学化、民主化、法治化，根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律、法规的有关规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_a7862a613140_1 : Rule :=
  ⟨"保障和规范市人民代表大会常务委员会依法有效地行使讨论、决定重大事项的职权", "促进决策科学化、民主化、法治化", [], (some "根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律、法规的有关规定"), (some "结合本市实际")⟩
theorem rule_a7862a613140_1 (e : Evidence) :
    review check_a7862a613140_1 e = .allSupported ↔ aligned check_a7862a613140_1 e :=
  allSupported_iff check_a7862a613140_1 e
example : tests check_a7862a613140_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第一条（节选）　为加强企业民主管理，保障职工依法行使民主权利，维护职工的合法权益，构建和谐劳动关系，促进企业科学发展，根据宪法和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_441b8cf717e2_1 : Rule :=
  ⟨"加强企业民主管理", "保障职工依法行使民主权利", ["维护职工的合法权益", "构建和谐劳动关系", "促进企业科学发展"], (some "根据宪法和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_441b8cf717e2_1 (e : Evidence) :
    review check_441b8cf717e2_1 e = .allSupported ↔ aligned check_441b8cf717e2_1 e :=
  allSupported_iff check_441b8cf717e2_1 e
example : tests check_441b8cf717e2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第一条（节选）　为了持续优化营商环境，激发市场主体活力，维护市场主体合法权益，推进治理体系和治理能力现代化建设，推动高质量发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3f81740941e3_1 : Rule :=
  ⟨"持续优化营商环境", "激发市场主体活力", ["维护市场主体合法权益", "推进治理体系和治理能力现代化建设", "推动高质量发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_3f81740941e3_1 (e : Evidence) :
    review check_3f81740941e3_1 e = .allSupported ↔ aligned check_3f81740941e3_1 e :=
  allSupported_iff check_3f81740941e3_1 e
example : tests check_3f81740941e3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第一条（节选）　为了促进企业技术进步，增强企业创新和市场竞争能力，加快推进新型工业化，培育发展新质生产力，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0a7fa5f7b162_1 : Rule :=
  ⟨"促进企业技术进步", "增强企业创新和市场竞争能力", ["加快推进新型工业化", "培育发展新质生产力"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0a7fa5f7b162_1 (e : Evidence) :
    review check_0a7fa5f7b162_1 e = .allSupported ↔ aligned check_0a7fa5f7b162_1 e :=
  allSupported_iff check_0a7fa5f7b162_1 e
example : tests check_0a7fa5f7b162_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第一条（节选）　为保障老年人合法权益，发展老年事业，弘扬中华民族敬老、养老的传统美德，促进社会主义精神文明建设，根据《中华人民共和国老年人权益保障法》，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_a7c6648bb08a_1 : Rule :=
  ⟨"保障老年人合法权益", "发展老年事业", ["弘扬中华民族敬老、养老的传统美德", "促进社会主义精神文明建设"], (some "根据《中华人民共和国老年人权益保障法》"), (some "结合本市实际")⟩
theorem rule_a7c6648bb08a_1 (e : Evidence) :
    review check_a7c6648bb08a_1 e = .allSupported ↔ aligned check_a7c6648bb08a_1 e :=
  allSupported_iff check_a7c6648bb08a_1 e
example : tests check_a7c6648bb08a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第一条（节选）　为了优化停车供给结构，规范停车秩序，满足人民群众合理停车需求，提高城市治理水平，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_097c51d32d21_1 : Rule :=
  ⟨"优化停车供给结构", "规范停车秩序", ["满足人民群众合理停车需求", "提高城市治理水平"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_097c51d32d21_1 (e : Evidence) :
    review check_097c51d32d21_1 e = .allSupported ↔ aligned check_097c51d32d21_1 e :=
  allSupported_iff check_097c51d32d21_1 e
example : tests check_097c51d32d21_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840056c7f81
原文节选
第一条（节选）　为了保障人民身体健康，保护公共环境，减少吸烟造成的危害，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_b2e6a5198328_1 : Rule :=
  ⟨"保障人民身体健康", "保护公共环境", ["减少吸烟造成的危害"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b2e6a5198328_1 (e : Evidence) :
    review check_b2e6a5198328_1 e = .allSupported ↔ aligned check_b2e6a5198328_1 e :=
  allSupported_iff check_b2e6a5198328_1 e
example : tests check_b2e6a5198328_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第一条（节选）　为了加强农村公路管理，保障农村公路安全畅通，促进农村经济社会发展，根据《中华人民共和国公路法》、《公路安全保护条例》、《山东省农村公路条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_52e8080f99df_1 : Rule :=
  ⟨"加强农村公路管理", "保障农村公路安全畅通", ["促进农村经济社会发展"], (some "根据《中华人民共和国公路法》、《公路安全保护条例》、《山东省农村公路条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_52e8080f99df_1 (e : Evidence) :
    review check_52e8080f99df_1 e = .allSupported ↔ aligned check_52e8080f99df_1 e :=
  allSupported_iff check_52e8080f99df_1 e
example : tests check_52e8080f99df_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
原文节选
第一条（节选）　为了加强单用途预付卡管理，保护消费者合法权益，维护市场秩序，促进经济社会高质量发展，根据《中华人民共和国消费者权益保护法》《中华人民共和国消费者权益保护法实施条例》《山东省消费者权益保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d69e5555fb81_1 : Rule :=
  ⟨"加强单用途预付卡管理", "保护消费者合法权益", ["维护市场秩序", "促进经济社会高质量发展"], (some "根据《中华人民共和国消费者权益保护法》《中华人民共和国消费者权益保护法实施条例》《山东省消费者权益保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d69e5555fb81_1 (e : Evidence) :
    review check_d69e5555fb81_1 e = .allSupported ↔ aligned check_d69e5555fb81_1 e :=
  allSupported_iff check_d69e5555fb81_1 e
example : tests check_d69e5555fb81_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第一条（节选）　为了加强历史文化名城保护，传承优秀历史文化遗产，促进人居环境改善和城市文化品质提升，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》和《山东省历史文化名城名镇名村保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bf198918c95b_1 : Rule :=
  ⟨"加强历史文化名城保护", "传承优秀历史文化遗产", ["促进人居环境改善和城市文化品质提升"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》和《山东省历史文化名城名镇名村保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_bf198918c95b_1 (e : Evidence) :
    review check_bf198918c95b_1 e = .allSupported ↔ aligned check_bf198918c95b_1 e :=
  allSupported_iff check_bf198918c95b_1 e
example : tests check_bf198918c95b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，推进全面依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《山东省地方立法条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c6e29f0666d5_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "推进全面依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《山东省地方立法条例》"), (some "结合本市实际")⟩
theorem rule_c6e29f0666d5_1 (e : Evidence) :
    review check_c6e29f0666d5_1 e = .allSupported ↔ aligned check_c6e29f0666d5_1 e :=
  allSupported_iff check_c6e29f0666d5_1 e
example : tests check_c6e29f0666d5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第一条（节选）　为加强城乡规划管理，协调空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》、《山东省城乡规划条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e171b07aa5df_1 : Rule :=
  ⟨"加强城乡规划管理", "协调空间布局", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》、《山东省城乡规划条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e171b07aa5df_1 (e : Evidence) :
    review check_e171b07aa5df_1 e = .allSupported ↔ aligned check_e171b07aa5df_1 e :=
  allSupported_iff check_e171b07aa5df_1 e
example : tests check_e171b07aa5df_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第一条（节选）　为了加强城市供水管理，保障城市供水安全，维护用户和供水企业的合法权益，根据《中华人民共和国水法》《供水条例》等相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9af1d8333214_1 : Rule :=
  ⟨"加强城市供水管理", "保障城市供水安全", ["维护用户和供水企业的合法权益"], (some "根据《中华人民共和国水法》《供水条例》等相关法律、法规"), (some "结合本市实际")⟩
theorem rule_9af1d8333214_1 (e : Evidence) :
    review check_9af1d8333214_1 e = .allSupported ↔ aligned check_9af1d8333214_1 e :=
  allSupported_iff check_9af1d8333214_1 e
example : tests check_9af1d8333214_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文节选
第一条（节选）　为了促进城市公共交通发展，规范城市公共交通秩序，维护乘客、经营者及其从业人员的合法权益，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_480ef3e46de0_1 : Rule :=
  ⟨"促进城市公共交通发展", "规范城市公共交通秩序", ["维护乘客、经营者及其从业人员的合法权益"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_480ef3e46de0_1 (e : Evidence) :
    review check_480ef3e46de0_1 e = .allSupported ↔ aligned check_480ef3e46de0_1 e :=
  allSupported_iff check_480ef3e46de0_1 e
example : tests check_480ef3e46de0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第一条（节选）　为了加强城市市容管理，创造整洁、有序、优美的城市环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_62465ef20e47_1 : Rule :=
  ⟨"加强城市市容管理", "创造整洁、有序、优美的城市环境", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_62465ef20e47_1 (e : Evidence) :
    review check_62465ef20e47_1 e = .allSupported ↔ aligned check_62465ef20e47_1 e :=
  allSupported_iff check_62465ef20e47_1 e
example : tests check_62465ef20e47_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市城市建设档案管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b143109ea
原文节选
第一条（节选）　为了加强城市建设档案管理，发挥城市建设档案在城市规划、建设、管理中的作用，根据《中华人民共和国档案法》、《建设工程质量管理条例》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_5c7b1c73ca37_1 : Rule :=
  ⟨"加强城市建设档案管理", "发挥城市建设档案在城市规划、建设、管理中的作用", [], (some "根据《中华人民共和国档案法》、《建设工程质量管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_5c7b1c73ca37_1 (e : Evidence) :
    review check_5c7b1c73ca37_1 e = .allSupported ↔ aligned check_5c7b1c73ca37_1 e :=
  allSupported_iff check_5c7b1c73ca37_1 e
example : tests check_5c7b1c73ca37_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第一条（节选）　为了规范和促进城市更新活动，改善人居环境，优化城市结构，提升城市功能品质，保护和传承历史文化，推动城市高质量发展，建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ee104240cedd_1 : Rule :=
  ⟨"规范和促进城市更新活动", "改善人居环境", ["优化城市结构", "提升城市功能品质", "保护和传承历史文化", "推动城市高质量发展", "建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ee104240cedd_1 (e : Evidence) :
    review check_ee104240cedd_1 e = .allSupported ↔ aligned check_ee104240cedd_1 e :=
  allSupported_iff check_ee104240cedd_1 e
example : tests check_ee104240cedd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第一条（节选）　为了促进城市轨道交通建设，加强城市轨道交通管理，保障城市轨道交通安全运营，维护各方合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_43b306a64e48_1 : Rule :=
  ⟨"促进城市轨道交通建设", "加强城市轨道交通管理", ["保障城市轨道交通安全运营", "维护各方合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_43b306a64e48_1 (e : Evidence) :
    review check_43b306a64e48_1 e = .allSupported ↔ aligned check_43b306a64e48_1 e :=
  allSupported_iff check_43b306a64e48_1 e
example : tests check_43b306a64e48_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市城市道路井盖设施管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eed4e32ea3
原文节选
第一条（节选）　为加强城市道路井盖设施的管理，保障城市道路畅通和公共安全，根据有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_50cc0b53432a_1 : Rule :=
  ⟨"加强城市道路井盖设施的管理", "保障城市道路畅通和公共安全", [], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_50cc0b53432a_1 (e : Evidence) :
    review check_50cc0b53432a_1 e = .allSupported ↔ aligned check_50cc0b53432a_1 e :=
  allSupported_iff check_50cc0b53432a_1 e
example : tests check_50cc0b53432a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第一条（节选）　为加强城市集中供热管理，节约能源，保护环境，适应生产和人民生活的需要，根据法律、法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_85792f03d51e_1 : Rule :=
  ⟨"加强城市集中供热管理", "节约能源", ["保护环境", "适应生产和人民生活的需要"], (some "根据法律、法规的有关规定"), (some "结合本市实际")⟩
theorem rule_85792f03d51e_1 (e : Evidence) :
    review check_85792f03d51e_1 e = .allSupported ↔ aligned check_85792f03d51e_1 e :=
  allSupported_iff check_85792f03d51e_1 e
example : tests check_85792f03d51e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第一条（节选）　为了防治大气污染，保护和改善环境，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》《山东省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c779bbecc27a_1 : Rule :=
  ⟨"防治大气污染", "保护和改善环境", ["推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》《山东省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c779bbecc27a_1 (e : Evidence) :
    review check_c779bbecc27a_1 e = .allSupported ↔ aligned check_c779bbecc27a_1 e :=
  allSupported_iff check_c779bbecc27a_1 e
example : tests check_c779bbecc27a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第一条（节选）　为了保障妇女的合法权益，促进男女平等，充分发挥妇女在社会主义现代化建设中的作用，根据《中华人民共和国妇女权益保障法》、《山东省实施〈中华人民共和国妇女权益保障法〉办法》和有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_579dbfe4c4c3_1 : Rule :=
  ⟨"保障妇女的合法权益", "促进男女平等", ["充分发挥妇女在社会主义现代化建设中的作用"], (some "根据《中华人民共和国妇女权益保障法》、《山东省实施〈中华人民共和国妇女权益保障法〉办法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_579dbfe4c4c3_1 (e : Evidence) :
    review check_579dbfe4c4c3_1 e = .allSupported ↔ aligned check_579dbfe4c4c3_1 e :=
  allSupported_iff check_579dbfe4c4c3_1 e
example : tests check_579dbfe4c4c3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4ffb1ac4cf33_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理", "提高宗教工作法治化水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4ffb1ac4cf33_1 (e : Evidence) :
    review check_4ffb1ac4cf33_1 e = .allSupported ↔ aligned check_4ffb1ac4cf33_1 e :=
  allSupported_iff check_4ffb1ac4cf33_1 e
example : tests check_4ffb1ac4cf33_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第一条（节选）　为保障工会在国家政治、经济和社会生活中的地位，保障职工参加和组织工会的权利，维护工会组织和职工的合法权益，发挥工会在社会主义现代化建设事业中的作用，根据《中华人民共和国工会法》和《山东省实施〈中华人民共和国工会法〉办法》及其他有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8565113714bb_1 : Rule :=
  ⟨"保障工会在国家政治、经济和社会生活中的地位", "保障职工参加和组织工会的权利", ["维护工会组织和职工的合法权益", "发挥工会在社会主义现代化建设事业中的作用"], (some "根据《中华人民共和国工会法》和《山东省实施〈中华人民共和国工会法〉办法》及其他有关法律法规"), (some "结合本市实际")⟩
theorem rule_8565113714bb_1 (e : Evidence) :
    review check_8565113714bb_1 e = .allSupported ↔ aligned check_8565113714bb_1 e :=
  allSupported_iff check_8565113714bb_1 e
example : tests check_8565113714bb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第一条（节选）　为了加强市政设施管理，充分发挥其功能作用，促进经济和社会发展，根据法律、法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1d68ba7b3e30_1 : Rule :=
  ⟨"加强市政设施管理", "充分发挥其功能作用", ["促进经济和社会发展"], (some "根据法律、法规的有关规定"), (some "结合本市实际")⟩
theorem rule_1d68ba7b3e30_1 (e : Evidence) :
    review check_1d68ba7b3e30_1 e = .allSupported ↔ aligned check_1d68ba7b3e30_1 e :=
  allSupported_iff check_1d68ba7b3e30_1 e
example : tests check_1d68ba7b3e30_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第一条（节选）　为了规范志愿服务活动，促进志愿服务事业发展，保障志愿者、志愿服务组织和志愿服务对象的合法权益，推动和谐社会建设，根据宪法和法律法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_11dc18d790f9_1 : Rule :=
  ⟨"规范志愿服务活动", "促进志愿服务事业发展", ["保障志愿者、志愿服务组织和志愿服务对象的合法权益", "推动和谐社会建设"], (some "根据宪法和法律法规的有关规定"), (some "结合本市实际")⟩
theorem rule_11dc18d790f9_1 (e : Evidence) :
    review check_11dc18d790f9_1 e = .allSupported ↔ aligned check_11dc18d790f9_1 e :=
  allSupported_iff check_11dc18d790f9_1 e
example : tests check_11dc18d790f9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第一条（节选）　为了规范户外广告和牌匾标识的管理，保护城市景观风貌，维护公共利益和公共安全，提升城市品质，服务经济社会发展，根据《中华人民共和国广告法》《中华人民共和国国家通用语言文字法》《城市市容和环境卫生管理条例》等法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3dd15d4afca7_1 : Rule :=
  ⟨"规范户外广告和牌匾标识的管理", "保护城市景观风貌", ["维护公共利益和公共安全", "提升城市品质", "服务经济社会发展"], (some "根据《中华人民共和国广告法》《中华人民共和国国家通用语言文字法》《城市市容和环境卫生管理条例》等法律、法规规定"), (some "结合本市实际")⟩
theorem rule_3dd15d4afca7_1 (e : Evidence) :
    review check_3dd15d4afca7_1 e = .allSupported ↔ aligned check_3dd15d4afca7_1 e :=
  allSupported_iff check_3dd15d4afca7_1 e
example : tests check_3dd15d4afca7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f042173005
原文节选
第一条（节选）　为了加强对教育工作的行政监督，保障教育法律、法规的实施和教育目标的实现，促进教育事业的发展，根据《中华人民共和国教育法》和其他法律、法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_193bb6ef1ee3_1 : Rule :=
  ⟨"加强对教育工作的行政监督", "保障教育法律、法规的实施和教育目标的实现", ["促进教育事业的发展"], (some "根据《中华人民共和国教育法》和其他法律、法规的有关规定"), (some "结合本市实际")⟩
theorem rule_193bb6ef1ee3_1 (e : Evidence) :
    review check_193bb6ef1ee3_1 e = .allSupported ↔ aligned check_193bb6ef1ee3_1 e :=
  allSupported_iff check_193bb6ef1ee3_1 e
example : tests check_193bb6ef1ee3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第一条（节选）　为了促进数字经济高质量发展，培育数据要素市场，推进实体经济与数字经济深度融合，发展新质生产力，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bc4d8377eac5_1 : Rule :=
  ⟨"促进数字经济高质量发展", "培育数据要素市场", ["推进实体经济与数字经济深度融合", "发展新质生产力"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_bc4d8377eac5_1 (e : Evidence) :
    review check_bc4d8377eac5_1 e = .allSupported ↔ aligned check_bc4d8377eac5_1 e :=
  allSupported_iff check_bc4d8377eac5_1 e
example : tests check_bc4d8377eac5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第一条（节选）　为了促进旅游高质量发展，满足群众多样化旅游需求，根据《中华人民共和国旅游法》《山东省旅游条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ea6bed7598ef_1 : Rule :=
  ⟨"促进旅游高质量发展", "满足群众多样化旅游需求", [], (some "根据《中华人民共和国旅游法》《山东省旅游条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ea6bed7598ef_1 (e : Evidence) :
    review check_ea6bed7598ef_1 e = .allSupported ↔ aligned check_ea6bed7598ef_1 e :=
  allSupported_iff check_ea6bed7598ef_1 e
example : tests check_ea6bed7598ef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市既有多层住宅增设电梯规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f02ce8313ecb
原文节选
第一条（节选）　为了适应社会发展，完善既有多层住宅的使用功能，方便居民生活，提高宜居水平，推进居家养老事业发展，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_42993a6cb260_1 : Rule :=
  ⟨"适应社会发展", "完善既有多层住宅的使用功能", ["方便居民生活", "提高宜居水平", "推进居家养老事业发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_42993a6cb260_1 (e : Evidence) :
    review check_42993a6cb260_1 e = .allSupported ↔ aligned check_42993a6cb260_1 e :=
  allSupported_iff check_42993a6cb260_1 e
example : tests check_42993a6cb260_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第一条（节选）　为了防治机动车和非道路移动机械排气污染，保护和改善大气环境，保障公众健康，推进生态文明建设，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e93ddb2ef599_1 : Rule :=
  ⟨"防治机动车和非道路移动机械排气污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e93ddb2ef599_1 (e : Evidence) :
    review check_e93ddb2ef599_1 e = .allSupported ↔ aligned check_e93ddb2ef599_1 e :=
  allSupported_iff check_e93ddb2ef599_1 e
example : tests check_e93ddb2ef599_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第一条（节选）　为了加强村集体财务管理，促进农村集体经济健康发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d3bbc6e4d1fc_1 : Rule :=
  ⟨"加强村集体财务管理", "促进农村集体经济健康发展", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_d3bbc6e4d1fc_1 (e : Evidence) :
    review check_d3bbc6e4d1fc_1 e = .allSupported ↔ aligned check_d3bbc6e4d1fc_1 e :=
  allSupported_iff check_d3bbc6e4d1fc_1 e
example : tests check_d3bbc6e4d1fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第一条（节选）　为加强森林资源的保护和管理，培育和合理利用森林资源，改善生态环境，根据《中华人民共和国森林法》和有关法律、法规的规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_600cb1eb0c98_1 : Rule :=
  ⟨"加强森林资源的保护和管理", "培育和合理利用森林资源", ["改善生态环境"], (some "根据《中华人民共和国森林法》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_600cb1eb0c98_1 (e : Evidence) :
    review check_600cb1eb0c98_1 e = .allSupported ↔ aligned check_600cb1eb0c98_1 e :=
  allSupported_iff check_600cb1eb0c98_1 e
example : tests check_600cb1eb0c98_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，改善生态环境，根据《中华人民共和国水土保持法》、《山东省水土保持条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3c9b7394c1ce_1 : Rule :=
  ⟨"预防和治理水土流失", "保护和合理利用水土资源", ["改善生态环境"], (some "根据《中华人民共和国水土保持法》、《山东省水土保持条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_3c9b7394c1ce_1 (e : Evidence) :
    review check_3c9b7394c1ce_1 e = .allSupported ↔ aligned check_3c9b7394c1ce_1 e :=
  allSupported_iff check_3c9b7394c1ce_1 e
example : tests check_3c9b7394c1ce_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第一条（节选）　为了加强水资源管理，实现水资源的可持续利用，促进水生态文明建设，根据《中华人民共和国水法》《中华人民共和国黄河保护法》《地下水管理条例》《山东省水资源条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c2dd07cbd482_1 : Rule :=
  ⟨"加强水资源管理", "实现水资源的可持续利用", ["促进水生态文明建设"], (some "根据《中华人民共和国水法》《中华人民共和国黄河保护法》《地下水管理条例》《山东省水资源条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c2dd07cbd482_1 (e : Evidence) :
    review check_c2dd07cbd482_1 e = .allSupported ↔ aligned check_c2dd07cbd482_1 e :=
  allSupported_iff check_c2dd07cbd482_1 e
example : tests check_c2dd07cbd482_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第一条（节选）　为了加强燃气管理，促进燃气事业健康发展，根据《城镇燃气管理条例》和《山东省燃气管理条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_828f9557fba9_1 : Rule :=
  ⟨"加强燃气管理", "促进燃气事业健康发展", [], (some "根据《城镇燃气管理条例》和《山东省燃气管理条例》"), (some "结合本市实际")⟩
theorem rule_828f9557fba9_1 (e : Evidence) :
    review check_828f9557fba9_1 e = .allSupported ↔ aligned check_828f9557fba9_1 e :=
  allSupported_iff check_828f9557fba9_1 e
example : tests check_828f9557fba9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业使用人及相关物业服务人的合法权益，营造良好的生活和工作环境，根据《中华人民共和国民法典》、国务院《物业管理条例》、《山东省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6a0924ef5b6d_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业使用人及相关物业服务人的合法权益", ["营造良好的生活和工作环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》、《山东省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6a0924ef5b6d_1 (e : Evidence) :
    review check_6a0924ef5b6d_1 e = .allSupported ↔ aligned check_6a0924ef5b6d_1 e :=
  allSupported_iff check_6a0924ef5b6d_1 e
example : tests check_6a0924ef5b6d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第一条（节选）　为了减少生活垃圾，规范生活垃圾分类管理，节约资源，保护环境，促进生态文明建设，根据《中华人民共和国生态环境法典》《中华人民共和国循环经济促进法》《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5792722dfe78_1 : Rule :=
  ⟨"减少生活垃圾", "规范生活垃圾分类管理", ["节约资源", "保护环境", "促进生态文明建设"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国循环经济促进法》《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5792722dfe78_1 (e : Evidence) :
    review check_5792722dfe78_1 e = .allSupported ↔ aligned check_5792722dfe78_1 e :=
  allSupported_iff check_5792722dfe78_1 e
example : tests check_5792722dfe78_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第一条（节选）　为了保障电力事业的发展，满足经济社会和人民生活不断增长的用电需求，保证电力安全运行，规范电力管理秩序，维护电力企业和用户的合法权益，根据《中华人民共和国电力法》、《电力供应与使用条例》、《山东省电力设施和电能保护条例》等法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_65a54c721f6f_1 : Rule :=
  ⟨"保障电力事业的发展", "满足经济社会和人民生活不断增长的用电需求", ["保证电力安全运行", "规范电力管理秩序", "维护电力企业和用户的合法权益"], (some "根据《中华人民共和国电力法》、《电力供应与使用条例》、《山东省电力设施和电能保护条例》等法律、法规规定"), (some "结合本市实际")⟩
theorem rule_65a54c721f6f_1 (e : Evidence) :
    review check_65a54c721f6f_1 e = .allSupported ↔ aligned check_65a54c721f6f_1 e :=
  allSupported_iff check_65a54c721f6f_1 e
example : tests check_65a54c721f6f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f5093f237c45
原文节选
第一条（节选）　为了加强电动自行车消防安全管理，预防和减少电动自行车火灾危害，保障人民群众人身、财产安全，维护公共安全，根据《中华人民共和国消防法》《物业管理条例》《山东省消防条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_34e99ad760b3_1 : Rule :=
  ⟨"加强电动自行车消防安全管理", "预防和减少电动自行车火灾危害", ["保障人民群众人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》《物业管理条例》《山东省消防条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_34e99ad760b3_1 (e : Evidence) :
    review check_34e99ad760b3_1 e = .allSupported ↔ aligned check_34e99ad760b3_1 e :=
  allSupported_iff check_34e99ad760b3_1 e
example : tests check_34e99ad760b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第一条（节选）　为了预防和化解矛盾纠纷，保障当事人合法权益，维护社会和谐稳定，推动社会治理现代化建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dab875d950e5_1 : Rule :=
  ⟨"预防和化解矛盾纠纷", "保障当事人合法权益", ["维护社会和谐稳定", "推动社会治理现代化建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_dab875d950e5_1 (e : Evidence) :
    review check_dab875d950e5_1 e = .allSupported ↔ aligned check_dab875d950e5_1 e :=
  allSupported_iff check_dab875d950e5_1 e
example : tests check_dab875d950e5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第一条（节选）　为了提升泉城生态环境，加快推进国土绿化，推动绿化事业高质量发展，促进生态文明建设，根据《中华人民共和国森林法》《城市绿化条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d875caf8823f_1 : Rule :=
  ⟨"提升泉城生态环境", "加快推进国土绿化", ["推动绿化事业高质量发展", "促进生态文明建设"], (some "根据《中华人民共和国森林法》《城市绿化条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d875caf8823f_1 (e : Evidence) :
    review check_d875caf8823f_1 e = .allSupported ↔ aligned check_d875caf8823f_1 e :=
  allSupported_iff check_d875caf8823f_1 e
example : tests check_d875caf8823f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市行政审批与监督管理协同联动规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f48aacb1113
原文节选
第一条（节选）　为了持续优化营商环境，发挥行政审批与监督管理协同联动作用，提升行政管理效能，根据《中华人民共和国行政许可法》、国务院《优化营商环境条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_a9954c042f91_1 : Rule :=
  ⟨"持续优化营商环境", "发挥行政审批与监督管理协同联动作用", ["提升行政管理效能"], (some "根据《中华人民共和国行政许可法》、国务院《优化营商环境条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a9954c042f91_1 (e : Evidence) :
    review check_a9954c042f91_1 e = .allSupported ↔ aligned check_a9954c042f91_1 e :=
  allSupported_iff check_a9954c042f91_1 e
example : tests check_a9954c042f91_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第一条（节选）　为了维护道路交通秩序，保障道路交通安全，根据《中华人民共和国道路交通安全法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4e3e1f2a03cc_1 : Rule :=
  ⟨"维护道路交通秩序", "保障道路交通安全", [], (some "根据《中华人民共和国道路交通安全法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_4e3e1f2a03cc_1 (e : Evidence) :
    review check_4e3e1f2a03cc_1 e = .allSupported ↔ aligned check_4e3e1f2a03cc_1 e :=
  allSupported_iff check_4e3e1f2a03cc_1 e
example : tests check_4e3e1f2a03cc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《济南市钢结构建筑应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba466d23642d
原文节选
第一条（节选）　为推进建筑产业现代化和绿色建筑发展，优化钢铁行业供给结构，促进钢结构装配式建筑应用，结合本市实际，制定本条例。
并列立法目的及地方背景
-/
def check_f3f9f3acdb3d_1 : Rule :=
  ⟨"推进建筑产业现代化和绿色建筑发展", "优化钢铁行业供给结构", ["促进钢结构装配式建筑应用"], none, (some "结合本市实际")⟩
theorem rule_f3f9f3acdb3d_1 (e : Evidence) :
    review check_f3f9f3acdb3d_1 e = .allSupported ↔ aligned check_f3f9f3acdb3d_1 e :=
  allSupported_iff check_f3f9f3acdb3d_1 e
example : tests check_f3f9f3acdb3d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《济南市黄河流域水资源节约集约利用规定》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11a84145c09
原文节选
第一条（节选）　为了全面落实黄河流域生态保护和高质量发展重大国家战略，加强水资源节约集约利用，根据《中华人民共和国水法》《中华人民共和国黄河保护法》《山东省水资源条例》《山东省节约用水条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_52433873a7c3_1 : Rule :=
  ⟨"全面落实黄河流域生态保护和高质量发展重大国家战略", "加强水资源节约集约利用", [], (some "根据《中华人民共和国水法》《中华人民共和国黄河保护法》《山东省水资源条例》《山东省节约用水条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_52433873a7c3_1 (e : Evidence) :
    review check_52433873a7c3_1 e = .allSupported ↔ aligned check_52433873a7c3_1 e :=
  allSupported_iff check_52433873a7c3_1 e
example : tests check_52433873a7c3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
