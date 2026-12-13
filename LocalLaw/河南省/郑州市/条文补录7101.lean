import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文节选
第一条（节选）　为保障企业职工退休后的基本生活，完善基本养老保险制度，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、国务院《社会保险费征缴暂行条例》等有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4f0a86bc985c_1 : Rule :=
  ⟨"保障企业职工退休后的基本生活", "完善基本养老保险制度", [], (some "根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、国务院《社会保险费征缴暂行条例》等有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_4f0a86bc985c_1 (e : Evidence) :
    review check_4f0a86bc985c_1 e = .allSupported ↔ aligned check_4f0a86bc985c_1 e :=
  allSupported_iff check_4f0a86bc985c_1 e
example : tests check_4f0a86bc985c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文节选
第一条（节选）　为了规范住房租赁活动，维护租赁当事人合法权益，促进住房租赁市场健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_607d4feb01b4_1 : Rule :=
  ⟨"规范住房租赁活动", "维护租赁当事人合法权益", ["促进住房租赁市场健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_607d4feb01b4_1 (e : Evidence) :
    review check_607d4feb01b4_1 e = .allSupported ↔ aligned check_607d4feb01b4_1 e :=
  allSupported_iff check_607d4feb01b4_1 e
example : tests check_607d4feb01b4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第一条（节选）　为了加强停车场建设和管理，合理引导停车需求，规范停车秩序，促进道路畅通，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_35b11c7e1a24_1 : Rule :=
  ⟨"加强停车场建设和管理", "合理引导停车需求", ["规范停车秩序", "促进道路畅通"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_35b11c7e1a24_1 (e : Evidence) :
    review check_35b11c7e1a24_1 e = .allSupported ↔ aligned check_35b11c7e1a24_1 e :=
  allSupported_iff check_35b11c7e1a24_1 e
example : tests check_35b11c7e1a24_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市公共场所禁止吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019309500ce003fa
原文节选
第一条（节选）　为了保障公民身体健康，促进文明、卫生城市建设，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c7120acc21f7_1 : Rule :=
  ⟨"保障公民身体健康", "促进文明、卫生城市建设", [], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_c7120acc21f7_1 (e : Evidence) :
    review check_c7120acc21f7_1 e = .allSupported ↔ aligned check_c7120acc21f7_1 e :=
  allSupported_iff check_c7120acc21f7_1 e
example : tests check_c7120acc21f7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文节选
第一条（节选）　为加强公路路政管理，保障公路安全畅通，根据《中华人民共和国公路管理条例》及国家有关法律、法规规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_af0f8ff53a8a_1 : Rule :=
  ⟨"加强公路路政管理", "保障公路安全畅通", [], (some "根据《中华人民共和国公路管理条例》及国家有关法律、法规规定"), (some "结合本市实际情况")⟩
theorem rule_af0f8ff53a8a_1 (e : Evidence) :
    review check_af0f8ff53a8a_1 e = .allSupported ↔ aligned check_af0f8ff53a8a_1 e :=
  allSupported_iff check_af0f8ff53a8a_1 e
example : tests check_af0f8ff53a8a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文节选
第一条（节选）　为保障农业投资稳定增长和合理使用，提高农业综合生产能力及投资效益，促进农业和农村经济持续、稳定、协调发展，根据《中华人民共和国农业法》及其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d4abce5eb44e_1 : Rule :=
  ⟨"保障农业投资稳定增长和合理使用", "提高农业综合生产能力及投资效益", ["促进农业和农村经济持续、稳定、协调发展"], (some "根据《中华人民共和国农业法》及其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d4abce5eb44e_1 (e : Evidence) :
    review check_d4abce5eb44e_1 e = .allSupported ↔ aligned check_d4abce5eb44e_1 e :=
  allSupported_iff check_d4abce5eb44e_1 e
example : tests check_d4abce5eb44e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第一条（节选）　为加强农村财务管理，保障农村集体资产不受损失，维护农民的合法权益，促进农村集体经济健康发展，根据国家有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_ca8aee5d1914_1 : Rule :=
  ⟨"加强农村财务管理", "保障农村集体资产不受损失", ["维护农民的合法权益", "促进农村集体经济健康发展"], (some "根据国家有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_ca8aee5d1914_1 (e : Evidence) :
    review check_ca8aee5d1914_1 e = .allSupported ↔ aligned check_ca8aee5d1914_1 e :=
  allSupported_iff check_ca8aee5d1914_1 e
example : tests check_ca8aee5d1914_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市双槐树遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919b9aae062675
原文节选
第一条（节选）　为了加强双槐树遗址的保护、管理、利用，推进中华文明探源工程，传承弘扬优秀历史文化，根据《中华人民共和国文物保护法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_999762774db8_1 : Rule :=
  ⟨"加强双槐树遗址的保护、管理、利用", "推进中华文明探源工程", ["传承弘扬优秀历史文化"], (some "根据《中华人民共和国文物保护法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_999762774db8_1 (e : Evidence) :
    review check_999762774db8_1 e = .allSupported ↔ aligned check_999762774db8_1 e :=
  allSupported_iff check_999762774db8_1 e
example : tests check_999762774db8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文节选
第一条（节选）　为了加强对古树名木及古树后备资源的保护，传承中原历史文化，促进生态文明建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c7ab1e3d7b23_1 : Rule :=
  ⟨"加强对古树名木及古树后备资源的保护", "传承中原历史文化", ["促进生态文明建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c7ab1e3d7b23_1 (e : Evidence) :
    review check_c7ab1e3d7b23_1 e = .allSupported ↔ aligned check_c7ab1e3d7b23_1 e :=
  allSupported_iff check_c7ab1e3d7b23_1 e
example : tests check_c7ab1e3d7b23_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第一条（节选）　为了规范地方立法活动，提高地方立法质量，发挥立法的引领和推动作用，保障和发展社会主义民主，全面推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》和《河南省地方立法条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c00845561029_1 : Rule :=
  ⟨"规范地方立法活动", "提高地方立法质量", ["发挥立法的引领和推动作用", "保障和发展社会主义民主", "全面推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》和《河南省地方立法条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c00845561029_1 (e : Evidence) :
    review check_c00845561029_1 e = .allSupported ↔ aligned check_c00845561029_1 e :=
  allSupported_iff check_c00845561029_1 e
example : tests check_c00845561029_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第一条（节选）　为加强城乡规划管理，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_61601bbe5521_1 : Rule :=
  ⟨"加强城乡规划管理", "促进城乡经济社会全面协调可持续发展", [], (some "根据《中华人民共和国城乡规划法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_61601bbe5521_1 (e : Evidence) :
    review check_61601bbe5521_1 e = .allSupported ↔ aligned check_61601bbe5521_1 e :=
  allSupported_iff check_61601bbe5521_1 e
example : tests check_61601bbe5521_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a
原文节选
第一条（节选）　为保证城市中小学校、幼儿园的规划建设与城市发展、人口增长相适应，促进教育事业发展，根据《中华人民共和国教育法》、《中华人民共和国城乡规划法》等有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8967444abba4_1 : Rule :=
  ⟨"保证城市中小学校、幼儿园的规划建设与城市发展、人口增长相适应", "促进教育事业发展", [], (some "根据《中华人民共和国教育法》、《中华人民共和国城乡规划法》等有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_8967444abba4_1 (e : Evidence) :
    review check_8967444abba4_1 e = .allSupported ↔ aligned check_8967444abba4_1 e :=
  allSupported_iff check_8967444abba4_1 e
example : tests check_8967444abba4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第一条（节选）　为加强城市供水管理，保障城市生活、生产用水和其他各项建设用水，根据《中华人民共和国水法》、国务院《城市供水条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9ce0e58db64b_1 : Rule :=
  ⟨"加强城市供水管理", "保障城市生活、生产用水和其他各项建设用水", [], (some "根据《中华人民共和国水法》、国务院《城市供水条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9ce0e58db64b_1 (e : Evidence) :
    review check_9ce0e58db64b_1 e = .allSupported ↔ aligned check_9ce0e58db64b_1 e :=
  allSupported_iff check_9ce0e58db64b_1 e
example : tests check_9ce0e58db64b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第一条（节选）　为了规范城市公共汽车客运活动，保障运营安全，提高服务水平，引导绿色出行，促进城市公共汽车客运事业健康有序发展，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_30f08d120002_1 : Rule :=
  ⟨"规范城市公共汽车客运活动", "保障运营安全", ["提高服务水平", "引导绿色出行", "促进城市公共汽车客运事业健康有序发展"], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_30f08d120002_1 (e : Evidence) :
    review check_30f08d120002_1 e = .allSupported ↔ aligned check_30f08d120002_1 e :=
  allSupported_iff check_30f08d120002_1 e
example : tests check_30f08d120002_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第一条（节选）　为加强城市公有房屋管理，保护社会主义公共财产，保障城市公有房屋所有权人和使用人的合法效益，根据国家有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_412aa4014a8c_1 : Rule :=
  ⟨"加强城市公有房屋管理", "保护社会主义公共财产", ["保障城市公有房屋所有权人和使用人的合法效益"], (some "根据国家有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_412aa4014a8c_1 (e : Evidence) :
    review check_412aa4014a8c_1 e = .allSupported ↔ aligned check_412aa4014a8c_1 e :=
  allSupported_iff check_412aa4014a8c_1 e
example : tests check_412aa4014a8c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第一条（节选）　为加强城市园林绿化建设和管理，保护和改善城市生态环境，根据国务院《城市绿化条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_69f5f8104f3f_1 : Rule :=
  ⟨"加强城市园林绿化建设和管理", "保护和改善城市生态环境", [], (some "根据国务院《城市绿化条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_69f5f8104f3f_1 (e : Evidence) :
    review check_69f5f8104f3f_1 e = .allSupported ↔ aligned check_69f5f8104f3f_1 e :=
  allSupported_iff check_69f5f8104f3f_1 e
example : tests check_69f5f8104f3f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第一条（节选）　为加强城市市容和环境卫生管理，创造整洁、优美、宜居的城市环境，根据国务院《城市市容和环境卫生管理条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6c397e3ba8c3_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、宜居的城市环境", [], (some "根据国务院《城市市容和环境卫生管理条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6c397e3ba8c3_1 (e : Evidence) :
    review check_6c397e3ba8c3_1 e = .allSupported ↔ aligned check_6c397e3ba8c3_1 e :=
  allSupported_iff check_6c397e3ba8c3_1 e
example : tests check_6c397e3ba8c3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第一条（节选）　为加强城市房地产市场管理，维护房地产市场秩序，保护当事人的合法权益，促进房地产业的发展，根据《中华人民共和国城市房地产管理法》及有关法律、法规规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_1f60d6f30c91_1 : Rule :=
  ⟨"加强城市房地产市场管理", "维护房地产市场秩序", ["保护当事人的合法权益", "促进房地产业的发展"], (some "根据《中华人民共和国城市房地产管理法》及有关法律、法规规定"), (some "结合本市实际情况")⟩
theorem rule_1f60d6f30c91_1 (e : Evidence) :
    review check_1f60d6f30c91_1 e = .allSupported ↔ aligned check_1f60d6f30c91_1 e :=
  allSupported_iff check_1f60d6f30c91_1 e
example : tests check_1f60d6f30c91_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第一条（节选）　为了维护城市道路交通秩序，预防和减少交通事故，提高城市道路通行效率，根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》等法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_aa2dbb1b1725_1 : Rule :=
  ⟨"维护城市道路交通秩序", "预防和减少交通事故", ["提高城市道路通行效率"], (some "根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》等法律、法规规定"), (some "结合本市实际")⟩
theorem rule_aa2dbb1b1725_1 (e : Evidence) :
    review check_aa2dbb1b1725_1 e = .allSupported ↔ aligned check_aa2dbb1b1725_1 e :=
  allSupported_iff check_aa2dbb1b1725_1 e
example : tests check_aa2dbb1b1725_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第一条（节选）　为了防治大气污染，保护和改善大气环境，保障公众健康和生态环境权益，维护生态安全，推动绿色低碳发展，建设生态文明，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9879d3c21ec6_1 : Rule :=
  ⟨"防治大气污染", "保护和改善大气环境", ["保障公众健康和生态环境权益", "维护生态安全", "推动绿色低碳发展", "建设生态文明"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9879d3c21ec6_1 (e : Evidence) :
    review check_9879d3c21ec6_1 e = .allSupported ↔ aligned check_9879d3c21ec6_1 e :=
  allSupported_iff check_9879d3c21ec6_1 e
example : tests check_9879d3c21ec6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018382124f184fc3
原文节选
第一条（节选）　为了促进家庭教育事业发展，保障未成年人全面健康成长，根据《中华人民共和国家庭教育促进法》等法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_b447e5185fd3_1 : Rule :=
  ⟨"促进家庭教育事业发展", "保障未成年人全面健康成长", [], (some "根据《中华人民共和国家庭教育促进法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b447e5185fd3_1 (e : Evidence) :
    review check_b447e5185fd3_1 e = .allSupported ↔ aligned check_b447e5185fd3_1 e :=
  allSupported_iff check_b447e5185fd3_1 e
example : tests check_b447e5185fd3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第一条（节选）　为加强客运出租汽车管理，维护乘客和经营者的合法权益，促进客运出租汽车行业健康发展，根据有关法律、法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_ab3eb89e0c19_1 : Rule :=
  ⟨"加强客运出租汽车管理", "维护乘客和经营者的合法权益", ["促进客运出租汽车行业健康发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_ab3eb89e0c19_1 (e : Evidence) :
    review check_ab3eb89e0c19_1 e = .allSupported ↔ aligned check_ab3eb89e0c19_1 e :=
  allSupported_iff check_ab3eb89e0c19_1 e
example : tests check_ab3eb89e0c19_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第一条（节选）　为了规范建筑市场管理，维护建筑市场秩序，保证建设工程的质量和安全，保障公民、法人和其他组织的合法权益，促进建筑行业健康发展，根据《中华人民共和国建筑法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3cff60a6dfe5_1 : Rule :=
  ⟨"规范建筑市场管理", "维护建筑市场秩序", ["保证建设工程的质量和安全", "保障公民、法人和其他组织的合法权益", "促进建筑行业健康发展"], (some "根据《中华人民共和国建筑法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3cff60a6dfe5_1 (e : Evidence) :
    review check_3cff60a6dfe5_1 e = .allSupported ↔ aligned check_3cff60a6dfe5_1 e :=
  allSupported_iff check_3cff60a6dfe5_1 e
example : tests check_3cff60a6dfe5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第一条（节选）　为了加强建设工程施工安全管理，保障人民群众生命和财产安全，根据《中华人民共和国建筑法》、《中华人民共和国安全生产法》、国务院《建设工程安全生产管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_679eae8673c3_1 : Rule :=
  ⟨"加强建设工程施工安全管理", "保障人民群众生命和财产安全", [], (some "根据《中华人民共和国建筑法》、《中华人民共和国安全生产法》、国务院《建设工程安全生产管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_679eae8673c3_1 (e : Evidence) :
    review check_679eae8673c3_1 e = .allSupported ↔ aligned check_679eae8673c3_1 e :=
  allSupported_iff check_679eae8673c3_1 e
example : tests check_679eae8673c3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文节选
第一条（节选）　为了规范户外广告和招牌设置，维护市容环境，根据《中华人民共和国广告法》、《中华人民共和国城乡规划法》和国务院《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f317c6cba3f7_1 : Rule :=
  ⟨"规范户外广告和招牌设置", "维护市容环境", [], (some "根据《中华人民共和国广告法》、《中华人民共和国城乡规划法》和国务院《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f317c6cba3f7_1 (e : Evidence) :
    review check_f317c6cba3f7_1 e = .allSupported ↔ aligned check_f317c6cba3f7_1 e :=
  allSupported_iff check_f317c6cba3f7_1 e
example : tests check_f317c6cba3f7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第一条（节选）　为了加强房屋使用安全管理，维护公共安全和公共利益，保护公民、法人和其他组织的人身、财产安全，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_46296775661d_1 : Rule :=
  ⟨"加强房屋使用安全管理", "维护公共安全和公共利益", ["保护公民、法人和其他组织的人身、财产安全"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_46296775661d_1 (e : Evidence) :
    review check_46296775661d_1 e = .allSupported ↔ aligned check_46296775661d_1 e :=
  allSupported_iff check_46296775661d_1 e
example : tests check_46296775661d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6
原文节选
第一条（节选）　为加强对教育工作的监督、指导，保障教育法律、法规的实施和教育目标的实现，根据《中华人民共和国教育法》等有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_e4da6c259e93_1 : Rule :=
  ⟨"加强对教育工作的监督、指导", "保障教育法律、法规的实施和教育目标的实现", [], (some "根据《中华人民共和国教育法》等有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_e4da6c259e93_1 (e : Evidence) :
    review check_e4da6c259e93_1 e = .allSupported ↔ aligned check_e4da6c259e93_1 e :=
  allSupported_iff check_e4da6c259e93_1 e
example : tests check_e4da6c259e93_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第一条（节选）　为规范机动车维修市场秩序，维护机动车托修、承修双方的合法权益，保证机动车维修质量，促进机动车维修行业发展，根据国家有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cb80a7714523_1 : Rule :=
  ⟨"规范机动车维修市场秩序", "维护机动车托修、承修双方的合法权益", ["保证机动车维修质量", "促进机动车维修行业发展"], (some "根据国家有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_cb80a7714523_1 (e : Evidence) :
    review check_cb80a7714523_1 e = .allSupported ↔ aligned check_cb80a7714523_1 e :=
  allSupported_iff check_cb80a7714523_1 e
example : tests check_cb80a7714523_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第一条（节选）　为加强殡葬管理，推动殡葬改革，促进社会主义精神文明建设，根据国务院《殡葬管理条例》和《河南省殡葬管理办法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4793a41b5594_1 : Rule :=
  ⟨"加强殡葬管理", "推动殡葬改革", ["促进社会主义精神文明建设"], (some "根据国务院《殡葬管理条例》和《河南省殡葬管理办法》"), (some "结合本市实际")⟩
theorem rule_4793a41b5594_1 (e : Evidence) :
    review check_4793a41b5594_1 e = .allSupported ↔ aligned check_4793a41b5594_1 e :=
  allSupported_iff check_4793a41b5594_1 e
example : tests check_4793a41b5594_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文节选
第一条（节选）　为了加强消防工作，预防火灾和减少火灾危害，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》《河南省消防条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7c90de807578_1 : Rule :=
  ⟨"加强消防工作", "预防火灾和减少火灾危害", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》《河南省消防条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7c90de807578_1 (e : Evidence) :
    review check_7c90de807578_1 e = .allSupported ↔ aligned check_7c90de807578_1 e :=
  allSupported_iff check_7c90de807578_1 e
example : tests check_7c90de807578_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第一条（节选）　为了加强湿地保护，维护和发挥湿地生态功能，改善生态环境，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2f7b9219ebfa_1 : Rule :=
  ⟨"加强湿地保护", "维护和发挥湿地生态功能", ["改善生态环境"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_2f7b9219ebfa_1 (e : Evidence) :
    review check_2f7b9219ebfa_1 e = .allSupported ↔ aligned check_2f7b9219ebfa_1 e :=
  allSupported_iff check_2f7b9219ebfa_1 e
example : tests check_2f7b9219ebfa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第一条（节选）　为加强燃气管理，维护燃气用户、燃气及燃气器具经营者的合法权益，保障公共安全，促进燃气事业发展，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c436ee3d9097_1 : Rule :=
  ⟨"加强燃气管理", "维护燃气用户、燃气及燃气器具经营者的合法权益", ["保障公共安全", "促进燃气事业发展"], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_c436ee3d9097_1 (e : Evidence) :
    review check_c436ee3d9097_1 e = .allSupported ↔ aligned check_c436ee3d9097_1 e :=
  allSupported_iff check_c436ee3d9097_1 e
example : tests check_c436ee3d9097_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业服务人以及相关主体合法权益，营造安全、和谐、文明、美好的人居环境，构建共建共治共享的社会治理格局，根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b41c2e8766ba_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业服务人以及相关主体合法权益", ["营造安全、和谐、文明、美好的人居环境", "构建共建共治共享的社会治理格局"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b41c2e8766ba_1 (e : Evidence) :
    review check_b41c2e8766ba_1 e = .allSupported ↔ aligned check_b41c2e8766ba_1 e :=
  allSupported_iff check_b41c2e8766ba_1 e
example : tests check_b41c2e8766ba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第一条（节选）　为加强生态林的管理，保护和改善城市生态环境，根据《中华人民共和国森林法》、《中华人民共和国森林法实施条例》等有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ffd240a1b87f_1 : Rule :=
  ⟨"加强生态林的管理", "保护和改善城市生态环境", [], (some "根据《中华人民共和国森林法》、《中华人民共和国森林法实施条例》等有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_ffd240a1b87f_1 (e : Evidence) :
    review check_ffd240a1b87f_1 e = .allSupported ↔ aligned check_ffd240a1b87f_1 e :=
  allSupported_iff check_ffd240a1b87f_1 e
example : tests check_ffd240a1b87f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第一条（节选）　为了合理开发、利用和保护矿产资源，加强对矿产资源的管理，根据《中华人民共和国矿产资源法》、《河南省实施〈矿产资源法〉办法》及其他有关法律、法规，结合我市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_6360480652f7_1 : Rule :=
  ⟨"合理开发、利用和保护矿产资源", "加强对矿产资源的管理", [], (some "根据《中华人民共和国矿产资源法》、《河南省实施〈矿产资源法〉办法》及其他有关法律、法规"), (some "结合我市实际情况")⟩
theorem rule_6360480652f7_1 (e : Evidence) :
    review check_6360480652f7_1 e = .allSupported ↔ aligned check_6360480652f7_1 e :=
  allSupported_iff check_6360480652f7_1 e
example : tests check_6360480652f7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第一条（节选）　为加强科学技术普及工作，提高公民的科技文化素质，促进社会主义物质文明和精神文明建设，根据《中华人民共和国科学技术进步法》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0ed205d25778_1 : Rule :=
  ⟨"加强科学技术普及工作", "提高公民的科技文化素质", ["促进社会主义物质文明和精神文明建设"], (some "根据《中华人民共和国科学技术进步法》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0ed205d25778_1 (e : Evidence) :
    review check_0ed205d25778_1 e = .allSupported ↔ aligned check_0ed205d25778_1 e :=
  allSupported_iff check_0ed205d25778_1 e
example : tests check_0ed205d25778_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第一条（节选）　为加强节约用水管理，保护和合理利用水资源，适应本市经济和社会可持续发展的需要，根据《中华人民共和国水法》、国务院批准发布的《城市节约用水管理规定》及其他有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_93431f97273a_1 : Rule :=
  ⟨"加强节约用水管理", "保护和合理利用水资源", ["适应本市经济和社会可持续发展的需要"], (some "根据《中华人民共和国水法》、国务院批准发布的《城市节约用水管理规定》及其他有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_93431f97273a_1 (e : Evidence) :
    review check_93431f97273a_1 e = .allSupported ↔ aligned check_93431f97273a_1 e :=
  allSupported_iff check_93431f97273a_1 e
example : tests check_93431f97273a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第一条（节选）　为了保障公民依法行使集会、游行、示威的权利，维护省会的社会安定和公共秩序，保证《中华人民共和国集会游行示威法》在本行政区的实施，制定本规定。
并列立法目的分项核对
-/
def check_7acf1d803c0b_1 : Rule :=
  ⟨"保障公民依法行使集会、游行、示威的权利", "维护省会的社会安定和公共秩序", ["保证《中华人民共和国集会游行示威法》在本行政区的实施"], none, none⟩
theorem rule_7acf1d803c0b_1 (e : Evidence) :
    review check_7acf1d803c0b_1 e = .allSupported ↔ aligned check_7acf1d803c0b_1 e :=
  allSupported_iff check_7acf1d803c0b_1 e
example : tests check_7acf1d803c0b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .allSupported, .allSupported] := by rfl

/- 《郑州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944
原文节选
第一条（节选）　为了保障国家工作人员依法、公正、廉洁、忠实履行职务，预防和遏制职务犯罪，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_16219c7d61df_1 : Rule :=
  ⟨"保障国家工作人员依法、公正、廉洁、忠实履行职务", "预防和遏制职务犯罪", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_16219c7d61df_1 (e : Evidence) :
    review check_16219c7d61df_1 e = .allSupported ↔ aligned check_16219c7d61df_1 e :=
  allSupported_iff check_16219c7d61df_1 e
example : tests check_16219c7d61df_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第一条（节选）　为了规范网格化服务管理工作，构建高效能社会治理体系，推进社会治理现代化，推动经济社会高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a143e5bd4fff_1 : Rule :=
  ⟨"规范网格化服务管理工作", "构建高效能社会治理体系", ["推进社会治理现代化", "推动经济社会高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a143e5bd4fff_1 (e : Evidence) :
    review check_a143e5bd4fff_1 e = .allSupported ↔ aligned check_a143e5bd4fff_1 e :=
  allSupported_iff check_a143e5bd4fff_1 e
example : tests check_a143e5bd4fff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
