import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《贵阳市产业工人队伍服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060d399bd0189
原文节选
第一条（节选）　为了提升产业工人素质能力，促进产业工人职业发展，维护产业工人的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4877aba88b40_1 : Rule :=
  ⟨"提升产业工人素质能力", "促进产业工人职业发展", ["维护产业工人的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4877aba88b40_1 (e : Evidence) :
    review check_4877aba88b40_1 e = .allSupported ↔ aligned check_4877aba88b40_1 e :=
  allSupported_iff check_4877aba88b40_1 e
example : tests check_4877aba88b40_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288abb2f4173
原文节选
第一条（节选）　为了规范贵阳市人民代表大会常务委员会讨论、决定重大事项，促进决策民主化、科学化，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_632d27a5ca05_1 : Rule :=
  ⟨"规范贵阳市人民代表大会常务委员会讨论、决定重大事项", "促进决策民主化、科学化", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定"), (some "结合本市实际")⟩
theorem rule_632d27a5ca05_1 (e : Evidence) :
    review check_632d27a5ca05_1 e = .allSupported ↔ aligned check_632d27a5ca05_1 e :=
  allSupported_iff check_632d27a5ca05_1 e
example : tests check_632d27a5ca05_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文节选
第一条（节选）　为了加强停车场建设和管理，规范停车秩序，根据《中华人民共和国道路交通安全法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c803c10c221d_1 : Rule :=
  ⟨"加强停车场建设和管理", "规范停车秩序", [], (some "根据《中华人民共和国道路交通安全法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_c803c10c221d_1 (e : Evidence) :
    review check_c803c10c221d_1 e = .allSupported ↔ aligned check_c803c10c221d_1 e :=
  allSupported_iff check_c803c10c221d_1 e
example : tests check_c803c10c221d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d
原文节选
第一条（节选）　为了加强农村公路的养护管理，保障农村公路安全畅通，推动农村公路高质量发展，服务乡村振兴，根据《中华人民共和国公路法》、《农村公路条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a64842f22181_1 : Rule :=
  ⟨"加强农村公路的养护管理", "保障农村公路安全畅通", ["推动农村公路高质量发展", "服务乡村振兴"], (some "根据《中华人民共和国公路法》、《农村公路条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_a64842f22181_1 (e : Evidence) :
    review check_a64842f22181_1 e = .allSupported ↔ aligned check_a64842f22181_1 e :=
  allSupported_iff check_a64842f22181_1 e
example : tests check_a64842f22181_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文节选
第一条（节选）　为了规范和加强农村村民住宅建设管理，保障农村村民住有所居，根据《中华人民共和国土地管理法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bb6772669a0f_1 : Rule :=
  ⟨"规范和加强农村村民住宅建设管理", "保障农村村民住有所居", [], (some "根据《中华人民共和国土地管理法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_bb6772669a0f_1 (e : Evidence) :
    review check_bb6772669a0f_1 e = .allSupported ↔ aligned check_bb6772669a0f_1 e :=
  allSupported_iff check_bb6772669a0f_1 e
example : tests check_bb6772669a0f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06560c71f0f0d
原文节选
第一条（节选）　为了规范和加强农村生活垃圾治理，改善农村人居环境，根据《中华人民共和国生态环境法典》《贵州省固体废物污染环境防治条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5d5472d2cef0_1 : Rule :=
  ⟨"规范和加强农村生活垃圾治理", "改善农村人居环境", [], (some "根据《中华人民共和国生态环境法典》《贵州省固体废物污染环境防治条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_5d5472d2cef0_1 (e : Evidence) :
    review check_5d5472d2cef0_1 e = .allSupported ↔ aligned check_5d5472d2cef0_1 e :=
  allSupported_iff check_5d5472d2cef0_1 e
example : tests check_5d5472d2cef0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文节选
第一条（节选）　为了贯彻实施劳动和社会保障（以下称劳动保障）法律、法规，规范劳动保障监察工作，维护劳动者和用人单位的合法权益，根据《中华人民共和国劳动法》、《劳动保障监察条例》等有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5978dd261ea6_1 : Rule :=
  ⟨"贯彻实施劳动和社会保障（以下称劳动保障）法律、法规", "规范劳动保障监察工作", ["维护劳动者和用人单位的合法权益"], (some "根据《中华人民共和国劳动法》、《劳动保障监察条例》等有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_5978dd261ea6_1 (e : Evidence) :
    review check_5978dd261ea6_1 e = .allSupported ↔ aligned check_5978dd261ea6_1 e :=
  allSupported_iff check_5978dd261ea6_1 e
example : tests check_5978dd261ea6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市南明河保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a8dd278ae29ee
原文节选
第一条（节选）　为了加强南明河流域保护，促进生态文明建设，根据《中华人民共和国长江保护法》《中华人民共和国河道管理条例》《贵州省乌江保护条例》等法律、法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_2ff558437581_1 : Rule :=
  ⟨"加强南明河流域保护", "促进生态文明建设", [], (some "根据《中华人民共和国长江保护法》《中华人民共和国河道管理条例》《贵州省乌江保护条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_2ff558437581_1 (e : Evidence) :
    review check_2ff558437581_1 e = .allSupported ↔ aligned check_2ff558437581_1 e :=
  allSupported_iff check_2ff558437581_1 e
example : tests check_2ff558437581_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文节选
第一条（节选）　为了规范和促进地下空间开发利用，保护地下空间资源，拓展城市发展空间，提高土地利用效率，实现可持续发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6af9e89ced0c_1 : Rule :=
  ⟨"规范和促进地下空间开发利用", "保护地下空间资源", ["拓展城市发展空间", "提高土地利用效率", "实现可持续发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_6af9e89ced0c_1 (e : Evidence) :
    review check_6af9e89ced0c_1 e = .allSupported ↔ aligned check_6af9e89ced0c_1 e :=
  allSupported_iff check_6af9e89ced0c_1 e
example : tests check_6af9e89ced0c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第一条（节选）　为了规范我市地方立法活动，提高地方立法质量，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《贵州省地方立法条例》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_01f462d4213f_1 : Rule :=
  ⟨"规范我市地方立法活动", "提高地方立法质量", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《贵州省地方立法条例》的有关规定"), (some "结合本市实际")⟩
theorem rule_01f462d4213f_1 (e : Evidence) :
    review check_01f462d4213f_1 e = .allSupported ↔ aligned check_01f462d4213f_1 e :=
  allSupported_iff check_01f462d4213f_1 e
example : tests check_01f462d4213f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市城市供水用水规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166
原文节选
第一条（节选）　为了加强城市供水用水管理，保障城市供水安全，维护用户和供水企业的合法权益，根据国务院《城市供水条例》以及有关法律、法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_22bbf3183a68_1 : Rule :=
  ⟨"加强城市供水用水管理", "保障城市供水安全", ["维护用户和供水企业的合法权益"], (some "根据国务院《城市供水条例》以及有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_22bbf3183a68_1 (e : Evidence) :
    review check_22bbf3183a68_1 e = .allSupported ↔ aligned check_22bbf3183a68_1 e :=
  allSupported_iff check_22bbf3183a68_1 e
example : tests check_22bbf3183a68_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文节选
第一条（节选）　为了加强城市公共客运管理，促进城市公共客运事业发展，根据有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_77ce5fab741e_1 : Rule :=
  ⟨"加强城市公共客运管理", "促进城市公共客运事业发展", [], (some "根据有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_77ce5fab741e_1 (e : Evidence) :
    review check_77ce5fab741e_1 e = .allSupported ↔ aligned check_77ce5fab741e_1 e :=
  allSupported_iff check_77ce5fab741e_1 e
example : tests check_77ce5fab741e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
原文节选
第一条（节选）　为了加强城市节约用水管理，合理利用水资源，努力建设节水型城市，促进经济社会发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_09ed195d39de_1 : Rule :=
  ⟨"加强城市节约用水管理", "合理利用水资源", ["努力建设节水型城市", "促进经济社会发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_09ed195d39de_1 (e : Evidence) :
    review check_09ed195d39de_1 e = .allSupported ↔ aligned check_09ed195d39de_1 e :=
  allSupported_iff check_09ed195d39de_1 e
example : tests check_09ed195d39de_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第一条（节选）　为了促进城市轨道交通建设发展，规范城市轨道交通管理，保障运营秩序和运营安全，根据有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eb030e4753ed_1 : Rule :=
  ⟨"促进城市轨道交通建设发展", "规范城市轨道交通管理", ["保障运营秩序和运营安全"], (some "根据有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_eb030e4753ed_1 (e : Evidence) :
    review check_eb030e4753ed_1 e = .allSupported ↔ aligned check_eb030e4753ed_1 e :=
  allSupported_iff check_eb030e4753ed_1 e
example : tests check_eb030e4753ed_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市城镇居住区配套养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee4db93d90b75
原文节选
第一条（节选）　为了规范和加强城镇居住区配套养老服务设施建设管理，满足养老服务需求，根据《中华人民共和国老年人权益保障法》《贵州省养老服务条例》等法律、法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_f8a46b64dcfa_1 : Rule :=
  ⟨"规范和加强城镇居住区配套养老服务设施建设管理", "满足养老服务需求", [], (some "根据《中华人民共和国老年人权益保障法》《贵州省养老服务条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_f8a46b64dcfa_1 (e : Evidence) :
    review check_f8a46b64dcfa_1 e = .allSupported ↔ aligned check_f8a46b64dcfa_1 e :=
  allSupported_iff check_f8a46b64dcfa_1 e
example : tests check_f8a46b64dcfa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第一条（节选）　为了加强生活垃圾的分类管理，实现生活垃圾减量化、资源化和无害化，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2e9920133357_1 : Rule :=
  ⟨"加强生活垃圾的分类管理", "实现生活垃圾减量化、资源化和无害化", ["促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_2e9920133357_1 (e : Evidence) :
    review check_2e9920133357_1 e = .allSupported ↔ aligned check_2e9920133357_1 e :=
  allSupported_iff check_2e9920133357_1 e
example : tests check_2e9920133357_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文节选
第一条（节选）　为了防治大气污染，保护和改善生态环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律法规的规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_660c78b131a2_1 : Rule :=
  ⟨"防治大气污染", "保护和改善生态环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_660c78b131a2_1 (e : Evidence) :
    review check_660c78b131a2_1 e = .allSupported ↔ aligned check_660c78b131a2_1 e :=
  allSupported_iff check_660c78b131a2_1 e
example : tests check_660c78b131a2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第一条（节选）　为了加强城市市政设施管理，保障市政设施完好，充分发挥市政设施使用功能，促进城市经济和社会发展，根据有关法律、法规的规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_4af20b95db40_1 : Rule :=
  ⟨"加强城市市政设施管理", "保障市政设施完好", ["充分发挥市政设施使用功能", "促进城市经济和社会发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_4af20b95db40_1 (e : Evidence) :
    review check_4af20b95db40_1 e = .allSupported ↔ aligned check_4af20b95db40_1 e :=
  allSupported_iff check_4af20b95db40_1 e
example : tests check_4af20b95db40_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市建设工程安全生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e
原文节选
第一条（节选）　为了加强建设工程安全生产监督管理，防范生产安全事故，保障人民群众生命和财产安全，根据《中华人民共和国安全生产法》、《中华人民共和国建筑法》、《建设工程安全生产管理条例》，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_922c6e07c633_1 : Rule :=
  ⟨"加强建设工程安全生产监督管理", "防范生产安全事故", ["保障人民群众生命和财产安全"], (some "根据《中华人民共和国安全生产法》、《中华人民共和国建筑法》、《建设工程安全生产管理条例》"), (some "结合本市实际")⟩
theorem rule_922c6e07c633_1 (e : Evidence) :
    review check_922c6e07c633_1 e = .allSupported ↔ aligned check_922c6e07c633_1 e :=
  allSupported_iff check_922c6e07c633_1 e
example : tests check_922c6e07c633_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第一条（节选）　为了保障和促进生态文明城市建设，实现经济社会全面协调可持续发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_870b444ca203_1 : Rule :=
  ⟨"保障和促进生态文明城市建设", "实现经济社会全面协调可持续发展", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_870b444ca203_1 (e : Evidence) :
    review check_870b444ca203_1 e = .allSupported ↔ aligned check_870b444ca203_1 e :=
  allSupported_iff check_870b444ca203_1 e
example : tests check_870b444ca203_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市志愿服务保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf2835796cbe
原文节选
第一条（节选）　为了保障志愿者、志愿服务组织、提供志愿服务的其他组织和志愿服务对象的合法权益，鼓励和支持志愿服务活动，培育和践行社会主义核心价值观，促进社会文明进步，根据《志愿服务条例》等法律、法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_ef55b5288561_1 : Rule :=
  ⟨"保障志愿者、志愿服务组织、提供志愿服务的其他组织和志愿服务对象的合法权益", "鼓励和支持志愿服务活动", ["培育和践行社会主义核心价值观", "促进社会文明进步"], (some "根据《志愿服务条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_ef55b5288561_1 (e : Evidence) :
    review check_ef55b5288561_1 e = .allSupported ↔ aligned check_ef55b5288561_1 e :=
  allSupported_iff check_ef55b5288561_1 e
example : tests check_ef55b5288561_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第一条（节选）　为了规范和加强房屋专项维修资金管理，保障房屋共用部位、共用设施设备正常使用，维护业主合法权益，依据《中华人民共和国民法典》《物业管理条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cc57744a5e67_1 : Rule :=
  ⟨"规范和加强房屋专项维修资金管理", "保障房屋共用部位、共用设施设备正常使用", ["维护业主合法权益"], (some "依据《中华人民共和国民法典》《物业管理条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_cc57744a5e67_1 (e : Evidence) :
    review check_cc57744a5e67_1 e = .allSupported ↔ aligned check_cc57744a5e67_1 e :=
  allSupported_iff check_cc57744a5e67_1 e
example : tests check_cc57744a5e67_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市推进全民健身规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d86540f2777
原文节选
第一条（节选）　为了推进全民健身活动开展，满足人民群众健身和健康需求，根据《中华人民共和国体育法》《全民健身条例》等法律、法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_1ff56ce39906_1 : Rule :=
  ⟨"推进全民健身活动开展", "满足人民群众健身和健康需求", [], (some "根据《中华人民共和国体育法》《全民健身条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_1ff56ce39906_1 (e : Evidence) :
    review check_1ff56ce39906_1 e = .allSupported ↔ aligned check_1ff56ce39906_1 e :=
  allSupported_iff check_1ff56ce39906_1 e
example : tests check_1ff56ce39906_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第一条（节选）　为了加强殡葬管理，规范殡葬服务，推进殡葬改革，促进生态文明城市建设，根据国务院《殡葬管理条例》、《贵州省殡葬管理条例》的规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_db227fe0cec8_1 : Rule :=
  ⟨"加强殡葬管理", "规范殡葬服务", ["推进殡葬改革", "促进生态文明城市建设"], (some "根据国务院《殡葬管理条例》、《贵州省殡葬管理条例》的规定"), (some "结合本市实际")⟩
theorem rule_db227fe0cec8_1 (e : Evidence) :
    review check_db227fe0cec8_1 e = .allSupported ↔ aligned check_db227fe0cec8_1 e :=
  allSupported_iff check_db227fe0cec8_1 e
example : tests check_db227fe0cec8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文节选
第一条（节选）　为了预防和减少火灾危害，加强应急救援工作，保护人身和财产安全，维护公共安全，根据《中华人民共和国消防法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cf892b4be120_1 : Rule :=
  ⟨"预防和减少火灾危害", "加强应急救援工作", ["保护人身和财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_cf892b4be120_1 (e : Evidence) :
    review check_cf892b4be120_1 e = .allSupported ↔ aligned check_cf892b4be120_1 e :=
  allSupported_iff check_cf892b4be120_1 e
example : tests check_cf892b4be120_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文节选
第一条（节选）　为了加强燃气管理，维护燃气用户和经营者的合法权益，保障燃气的生产、经营与使用安全，促进燃气事业发展，根据有关法律法规的规定，结合我市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2daf069caf0e_1 : Rule :=
  ⟨"加强燃气管理", "维护燃气用户和经营者的合法权益", ["保障燃气的生产、经营与使用安全", "促进燃气事业发展"], (some "根据有关法律法规的规定"), (some "结合我市实际")⟩
theorem rule_2daf069caf0e_1 (e : Evidence) :
    review check_2daf069caf0e_1 e = .allSupported ↔ aligned check_2daf069caf0e_1 e :=
  allSupported_iff check_2daf069caf0e_1 e
example : tests check_2daf069caf0e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市环城林带建设保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655c2e181d7f
原文节选
第一条（节选）　为了加强环城林带建设，保护森林资源，改善生态环境，提高人民生活质量，根据《中华人民共和国森林法》、《贵州省森林条例》及有关法律、法规的规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_3fda07564dcd_1 : Rule :=
  ⟨"加强环城林带建设", "保护森林资源", ["改善生态环境", "提高人民生活质量"], (some "根据《中华人民共和国森林法》、《贵州省森林条例》及有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_3fda07564dcd_1 (e : Evidence) :
    review check_3fda07564dcd_1 e = .allSupported ↔ aligned check_3fda07564dcd_1 e :=
  allSupported_iff check_3fda07564dcd_1 e
example : tests check_3fda07564dcd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市生态公益林补偿办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d1d6367659
原文节选
第一条（节选）　为了促进生态环境保护，维护生态公益林所有者和经营者的合法权益，根据《中华人民共和国森林法》以及有关法律法规的规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_171765caf3f5_1 : Rule :=
  ⟨"促进生态环境保护", "维护生态公益林所有者和经营者的合法权益", [], (some "根据《中华人民共和国森林法》以及有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_171765caf3f5_1 (e : Evidence) :
    review check_171765caf3f5_1 e = .allSupported ↔ aligned check_171765caf3f5_1 e :=
  allSupported_iff check_171765caf3f5_1 e
example : tests check_171765caf3f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第一条（节选）　为了加强社区建设和治理，改善社区服务和管理，实现社区和谐、规范、可持续发展，根据有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9eca3a134421_1 : Rule :=
  ⟨"加强社区建设和治理", "改善社区服务和管理", ["实现社区和谐、规范、可持续发展"], (some "根据有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_9eca3a134421_1 (e : Evidence) :
    review check_9eca3a134421_1 e = .allSupported ↔ aligned check_9eca3a134421_1 e :=
  allSupported_iff check_9eca3a134421_1 e
example : tests check_9eca3a134421_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163
原文节选
第一条（节选）　为了加强科学技术普及工作，提高公民科学文化素质，推动经济和社会发展，根据《中华人民共和国科学技术普及法》以及有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c61c8de13d92_1 : Rule :=
  ⟨"加强科学技术普及工作", "提高公民科学文化素质", ["推动经济和社会发展"], (some "根据《中华人民共和国科学技术普及法》以及有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_c61c8de13d92_1 (e : Evidence) :
    review check_c61c8de13d92_1 e = .allSupported ↔ aligned check_c61c8de13d92_1 e :=
  allSupported_iff check_c61c8de13d92_1 e
example : tests check_c61c8de13d92_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197b0e612f90208
原文节选
第一条（节选）　为了促进科技创新，建设创新型城市，发展新质生产力，推动经济社会高质量发展，根据《中华人民共和国科学技术进步法》、《贵州省科学技术进步条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8cbb6ac70293_1 : Rule :=
  ⟨"促进科技创新", "建设创新型城市", ["发展新质生产力", "推动经济社会高质量发展"], (some "根据《中华人民共和国科学技术进步法》、《贵州省科学技术进步条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_8cbb6ac70293_1 (e : Evidence) :
    review check_8cbb6ac70293_1 e = .allSupported ↔ aligned check_8cbb6ac70293_1 e :=
  allSupported_iff check_8cbb6ac70293_1 e
example : tests check_8cbb6ac70293_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市统计监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3ae6d7692
原文节选
第一条（节选）　为了加强统计监督管理，保障统计资料的真实、准确、完整和及时，根据《中华人民共和国统计法》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_92c84456dc13_1 : Rule :=
  ⟨"加强统计监督管理", "保障统计资料的真实、准确、完整和及时", [], (some "根据《中华人民共和国统计法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_92c84456dc13_1 (e : Evidence) :
    review check_92c84456dc13_1 e = .allSupported ↔ aligned check_92c84456dc13_1 e :=
  allSupported_iff check_92c84456dc13_1 e
example : tests check_92c84456dc13_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第一条（节选）　为了加强城乡绿化工作，促进绿化事业发展，建设生态文明城市，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_43158a6b936e_1 : Rule :=
  ⟨"加强城乡绿化工作", "促进绿化事业发展", ["建设生态文明城市"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_43158a6b936e_1 (e : Evidence) :
    review check_43158a6b936e_1 e = .allSupported ↔ aligned check_43158a6b936e_1 e :=
  allSupported_iff check_43158a6b936e_1 e
example : tests check_43158a6b936e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第一条（节选）　为了加强街道办事处建设，规范街道办事处工作，提高公共服务、城市管理和社会治理水平，推进基层治理体系和治理能力现代化，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_84d00649208b_1 : Rule :=
  ⟨"加强街道办事处建设", "规范街道办事处工作", ["提高公共服务、城市管理和社会治理水平", "推进基层治理体系和治理能力现代化"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_84d00649208b_1 (e : Evidence) :
    review check_84d00649208b_1 e = .allSupported ↔ aligned check_84d00649208b_1 e :=
  allSupported_iff check_84d00649208b_1 e
example : tests check_84d00649208b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第一条（节选）　为了加强和规范道路交通安全管理，维护交通秩序，保护人身财产安全，提高道路通行效率和治理能力，根据《中华人民共和国道路交通安全法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ff29260a9f8b_1 : Rule :=
  ⟨"加强和规范道路交通安全管理", "维护交通秩序", ["保护人身财产安全", "提高道路通行效率和治理能力"], (some "根据《中华人民共和国道路交通安全法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_ff29260a9f8b_1 (e : Evidence) :
    review check_ff29260a9f8b_1 e = .allSupported ↔ aligned check_ff29260a9f8b_1 e :=
  allSupported_iff check_ff29260a9f8b_1 e
example : tests check_ff29260a9f8b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文节选
第一条（节选）　为了加强对阿哈水库水资源环境保护和管理，防治水污染，促进生态文明建设，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_97601d8be6a2_1 : Rule :=
  ⟨"加强对阿哈水库水资源环境保护和管理", "防治水污染", ["促进生态文明建设"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_97601d8be6a2_1 (e : Evidence) :
    review check_97601d8be6a2_1 e = .allSupported ↔ aligned check_97601d8be6a2_1 e :=
  allSupported_iff check_97601d8be6a2_1 e
example : tests check_97601d8be6a2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第一条（节选）　为了规范和加强青岩古镇的保护，传承优秀历史文化遗产，根据《历史文化名城名镇名村保护条例》和有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d95d3177fdf7_1 : Rule :=
  ⟨"规范和加强青岩古镇的保护", "传承优秀历史文化遗产", [], (some "根据《历史文化名城名镇名村保护条例》和有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_d95d3177fdf7_1 (e : Evidence) :
    review check_d95d3177fdf7_1 e = .allSupported ↔ aligned check_d95d3177fdf7_1 e :=
  allSupported_iff check_d95d3177fdf7_1 e
example : tests check_d95d3177fdf7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳市非公有制经济组织工会规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d4af8f719a
原文节选
第一条（节选）　为了促进非公有制经济发展，维护非公有制经济组织职工的合法权益，根据《中华人民共和国工会法》及有关法律、法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_ff41234132fb_1 : Rule :=
  ⟨"促进非公有制经济发展", "维护非公有制经济组织职工的合法权益", [], (some "根据《中华人民共和国工会法》及有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_ff41234132fb_1 (e : Evidence) :
    review check_ff41234132fb_1 e = .allSupported ↔ aligned check_ff41234132fb_1 e :=
  allSupported_iff check_ff41234132fb_1 e
example : tests check_ff41234132fb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵阳高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d2e1ba767d
原文节选
第一条（节选）　为了促进贵阳国家高新技术产业开发区（以下简称高新区）的建设和发展，规范高新区管理和服务，根据国家有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fbb5fd33cf3d_1 : Rule :=
  ⟨"促进贵阳国家高新技术产业开发区（以下简称高新区）的建设和发展", "规范高新区管理和服务", [], (some "根据国家有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_fbb5fd33cf3d_1 (e : Evidence) :
    review check_fbb5fd33cf3d_1 e = .allSupported ↔ aligned check_fbb5fd33cf3d_1 e :=
  allSupported_iff check_fbb5fd33cf3d_1 e
example : tests check_fbb5fd33cf3d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
