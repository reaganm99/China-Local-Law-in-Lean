import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《曲靖市严重精神障碍患者救助保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b458fd2e004c2
原文节选
第一条（节选）　为了加强严重精神障碍患者救助保障工作，维护严重精神障碍患者的合法权益，促进社会和谐稳定，根据《中华人民共和国精神卫生法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4941c8b91a10_1 : Rule :=
  ⟨"加强严重精神障碍患者救助保障工作", "维护严重精神障碍患者的合法权益", ["促进社会和谐稳定"], (some "根据《中华人民共和国精神卫生法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_4941c8b91a10_1 (e : Evidence) :
    review check_4941c8b91a10_1 e = .allSupported ↔ aligned check_4941c8b91a10_1 e :=
  allSupported_iff check_4941c8b91a10_1 e
example : tests check_4941c8b91a10_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《曲靖市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856243182e7bae
原文节选
第一条（节选）　为了改善乡村人居环境，建设美丽宜居乡村，根据《中华人民共和国乡村振兴促进法》《中华人民共和国环境保护法》等法律法规，结合曲靖市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7eb5eaa6fd6e_1 : Rule :=
  ⟨"改善乡村人居环境", "建设美丽宜居乡村", [], (some "根据《中华人民共和国乡村振兴促进法》《中华人民共和国环境保护法》等法律法规"), (some "结合曲靖市实际")⟩
theorem rule_7eb5eaa6fd6e_1 (e : Evidence) :
    review check_7eb5eaa6fd6e_1 e = .allSupported ↔ aligned check_7eb5eaa6fd6e_1 e :=
  allSupported_iff check_7eb5eaa6fd6e_1 e
example : tests check_7eb5eaa6fd6e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_79d7e9ae22cb_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定"), (some "结合本市实际")⟩
theorem rule_79d7e9ae22cb_1 (e : Evidence) :
    review check_79d7e9ae22cb_1 e = .allSupported ↔ aligned check_79d7e9ae22cb_1 e :=
  allSupported_iff check_79d7e9ae22cb_1 e
example : tests check_79d7e9ae22cb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《曲靖市会泽历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
原文节选
第一条（节选）　为了加强会泽历史文化名城（以下简称名城）的保护、管理和利用，传承和弘扬优秀历史文化，促进历史文化遗产保护和经济社会协调发展，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》和国务院《历史文化名城名镇名村保护条例》等法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_0fee583408cd_1 : Rule :=
  ⟨"加强会泽历史文化名城（以下简称名城）的保护、管理和利用", "传承和弘扬优秀历史文化", ["促进历史文化遗产保护和经济社会协调发展"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》和国务院《历史文化名城名镇名村保护条例》等法律、法规"), (some "结合实际")⟩
theorem rule_0fee583408cd_1 (e : Evidence) :
    review check_0fee583408cd_1 e = .allSupported ↔ aligned check_0fee583408cd_1 e :=
  allSupported_iff check_0fee583408cd_1 e
example : tests check_0fee583408cd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第一条（节选）　为了规范养老服务工作，健全养老服务体系，促进养老服务发展，根据《中华人民共和国老年人权益保障法》《云南省老年人权益保障条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_05e5cb713eb2_1 : Rule :=
  ⟨"规范养老服务工作", "健全养老服务体系", ["促进养老服务发展"], (some "根据《中华人民共和国老年人权益保障法》《云南省老年人权益保障条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_05e5cb713eb2_1 (e : Evidence) :
    review check_05e5cb713eb2_1 e = .allSupported ↔ aligned check_05e5cb713eb2_1 e :=
  allSupported_iff check_05e5cb713eb2_1 e
example : tests check_05e5cb713eb2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《曲靖市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182a100f90182b57c693c6e1e
原文节选
第一条（节选）　为了规范城乡网格化服务管理工作，完善基层治理机制，推进社会治理体系和治理能力现代化，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_618d67787c0f_1 : Rule :=
  ⟨"规范城乡网格化服务管理工作", "完善基层治理机制", ["推进社会治理体系和治理能力现代化"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_618d67787c0f_1 (e : Evidence) :
    review check_618d67787c0f_1 e = .allSupported ↔ aligned check_618d67787c0f_1 e :=
  allSupported_iff check_618d67787c0f_1 e
example : tests check_618d67787c0f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第一条（节选）　为了规范和促进多元化解纠纷工作，保障当事人合法权益，维护社会和谐稳定，推进社会治理体系与治理能力现代化，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4a84919ae7a7_1 : Rule :=
  ⟨"规范和促进多元化解纠纷工作", "保障当事人合法权益", ["维护社会和谐稳定", "推进社会治理体系与治理能力现代化"], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_4a84919ae7a7_1 (e : Evidence) :
    review check_4a84919ae7a7_1 e = .allSupported ↔ aligned check_4a84919ae7a7_1 e :=
  allSupported_iff check_4a84919ae7a7_1 e
example : tests check_4a84919ae7a7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第一条（节选）　为了加强建设工程施工现场管理，保障建设工程安全、绿色、文明施工，保护和改善城乡环境，根据《中华人民共和国建筑法》《建设工程安全生产管理条例》等有关法律、法规，结合曲靖市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cb872867fa85_1 : Rule :=
  ⟨"加强建设工程施工现场管理", "保障建设工程安全、绿色、文明施工", ["保护和改善城乡环境"], (some "根据《中华人民共和国建筑法》《建设工程安全生产管理条例》等有关法律、法规"), (some "结合曲靖市实际")⟩
theorem rule_cb872867fa85_1 (e : Evidence) :
    review check_cb872867fa85_1 e = .allSupported ↔ aligned check_cb872867fa85_1 e :=
  allSupported_iff check_cb872867fa85_1 e
example : tests check_cb872867fa85_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文节选
第一条（节选）　为了加强河湖岸线保护管理，提升岸线生态功能，合理利用岸线资源，促进人与自然和谐共生，根据《中华人民共和国水法》、《中华人民共和国河道管理条例》、《云南省水利工程管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_619024c77c1d_1 : Rule :=
  ⟨"加强河湖岸线保护管理", "提升岸线生态功能", ["合理利用岸线资源", "促进人与自然和谐共生"], (some "根据《中华人民共和国水法》、《中华人民共和国河道管理条例》、《云南省水利工程管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_619024c77c1d_1 (e : Evidence) :
    review check_619024c77c1d_1 e = .allSupported ↔ aligned check_619024c77c1d_1 e :=
  allSupported_iff check_619024c77c1d_1 e
example : tests check_619024c77c1d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文节选
第一条（节选）　为了加强集中式饮用水水源地保护和管理，保障饮用水安全，维护公众健康，根据《中华人民共和国水法》《中华人民共和国水污染防治法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d30f74bd1776_1 : Rule :=
  ⟨"加强集中式饮用水水源地保护和管理", "保障饮用水安全", ["维护公众健康"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d30f74bd1776_1 (e : Evidence) :
    review check_d30f74bd1776_1 e = .allSupported ↔ aligned check_d30f74bd1776_1 e :=
  allSupported_iff check_d30f74bd1776_1 e
example : tests check_d30f74bd1776_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
