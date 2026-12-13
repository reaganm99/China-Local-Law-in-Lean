import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《杭州之江国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cb59e1bf1
原文节选
第一条（节选）　为合理开发、利用和保护旅游资源，加快旅游设施建设，促进杭州观光度假型旅游业的发展，根据国家法律、法规和有关规定，结合杭州的实际，制定本条例。
并列立法目的与制定依据
-/
def check_c878bac02b72_1 : Rule :=
  ⟨"合理开发、利用和保护旅游资源", "加快旅游设施建设", ["促进杭州观光度假型旅游业的发展"], (some "根据国家法律、法规和有关规定"), (some "结合杭州的实际")⟩
theorem rule_c878bac02b72_1 (e : Evidence) :
    review check_c878bac02b72_1 e = .allSupported ↔ aligned check_c878bac02b72_1 e :=
  allSupported_iff check_c878bac02b72_1 e
example : tests check_c878bac02b72_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州城市大脑赋能城市治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937e0e2b16b7
原文节选
第一条（节选）　为了促进与规范城市大脑赋能城市治理工作，保护公民、法人和其他组织的合法权益，推动治理手段、治理模式和治理理念创新，推进城市治理体系和治理能力现代化，建设新型智慧城市，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_83e7f351f0e9_1 : Rule :=
  ⟨"促进与规范城市大脑赋能城市治理工作", "保护公民、法人和其他组织的合法权益", ["推动治理手段、治理模式和治理理念创新", "推进城市治理体系和治理能力现代化", "建设新型智慧城市"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_83e7f351f0e9_1 (e : Evidence) :
    review check_83e7f351f0e9_1 e = .allSupported ↔ aligned check_83e7f351f0e9_1 e :=
  allSupported_iff check_83e7f351f0e9_1 e
example : tests check_83e7f351f0e9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第一条（节选）　为了推进杭州城西科创大走廊（以下简称大走廊）高质量融合发展，深入实施创新驱动发展战略，加快形成新质生产力，根据有关法律、法规，制定本条例。
并列立法目的与制定依据
-/
def check_22c08332ab1d_1 : Rule :=
  ⟨"推进杭州城西科创大走廊（以下简称大走廊）高质量融合发展", "深入实施创新驱动发展战略", ["加快形成新质生产力"], (some "根据有关法律、法规"), none⟩
theorem rule_22c08332ab1d_1 (e : Evidence) :
    review check_22c08332ab1d_1 e = .allSupported ↔ aligned check_22c08332ab1d_1 e :=
  allSupported_iff check_22c08332ab1d_1 e
example : tests check_22c08332ab1d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《杭州市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecdeb22c9a
原文节选
第一条（节选）　为了加强专利管理，鼓励发明创造，推动专利实施，维护专利权人和有关公民、法人以及其他组织的合法权益，促进科学技术进步和经济社会全面发展，根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》和《浙江省专利保护条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_515045575a24_1 : Rule :=
  ⟨"加强专利管理", "鼓励发明创造", ["推动专利实施", "维护专利权人和有关公民、法人以及其他组织的合法权益", "促进科学技术进步和经济社会全面发展"], (some "根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》和《浙江省专利保护条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_515045575a24_1 (e : Evidence) :
    review check_515045575a24_1 e = .allSupported ↔ aligned check_515045575a24_1 e :=
  allSupported_iff check_515045575a24_1 e
example : tests check_515045575a24_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第一条（节选）　为了建设宜居宜业和美乡村，全面推进乡村振兴，根据《中华人民共和国乡村振兴促进法》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b5495c42a799_1 : Rule :=
  ⟨"建设宜居宜业和美乡村", "全面推进乡村振兴", [], (some "根据《中华人民共和国乡村振兴促进法》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b5495c42a799_1 (e : Evidence) :
    review check_b5495c42a799_1 e = .allSupported ↔ aligned check_b5495c42a799_1 e :=
  allSupported_iff check_b5495c42a799_1 e
example : tests check_b5495c42a799_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文节选
第一条（节选）　为了加强交通建设工程的监督管理，保证工程建设质量和施工安全，维护交通建设市场秩序，根据《中华人民共和国公路法》、《中华人民共和国港口法》、《中华人民共和国建筑法》、国务院《建设工程质量管理条例》和《建设工程安全生产管理条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_80fadcb6927e_1 : Rule :=
  ⟨"加强交通建设工程的监督管理", "保证工程建设质量和施工安全", ["维护交通建设市场秩序"], (some "根据《中华人民共和国公路法》、《中华人民共和国港口法》、《中华人民共和国建筑法》、国务院《建设工程质量管理条例》和《建设工程安全生产管理条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_80fadcb6927e_1 (e : Evidence) :
    review check_80fadcb6927e_1 e = .allSupported ↔ aligned check_80fadcb6927e_1 e :=
  allSupported_iff check_80fadcb6927e_1 e
example : tests check_80fadcb6927e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第一条（节选）　为了规范人民调解工作，加强人民调解组织建设，提高人民调解质量，维护社会稳定，促进社会和谐发展，根据国务院《人民调解委员会组织条例》等有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dffff1f9936f_1 : Rule :=
  ⟨"规范人民调解工作", "加强人民调解组织建设", ["提高人民调解质量", "维护社会稳定", "促进社会和谐发展"], (some "根据国务院《人民调解委员会组织条例》等有关规定"), (some "结合本市实际")⟩
theorem rule_dffff1f9936f_1 (e : Evidence) :
    review check_dffff1f9936f_1 e = .allSupported ↔ aligned check_dffff1f9936f_1 e :=
  allSupported_iff check_dffff1f9936f_1 e
example : tests check_dffff1f9936f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d981670de
原文节选
第一条（节选）　为了促进会展业发展，规范会展活动，建设国际会议目的地城市,打造国际会展之都、赛事之城，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4334ea68a10f_1 : Rule :=
  ⟨"促进会展业发展", "规范会展活动", ["建设国际会议目的地城市,打造国际会展之都、赛事之城"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4334ea68a10f_1 (e : Evidence) :
    review check_4334ea68a10f_1 e = .allSupported ↔ aligned check_4334ea68a10f_1 e :=
  allSupported_iff check_4334ea68a10f_1 e
example : tests check_4334ea68a10f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文节选
第一条（节选）　为了促进全民健身活动的开展，保障市民参加健身活动的权益，增强市民体质，根据《中华人民共和国体育法》、《全民健身条例》、《浙江省实施〈中华人民共和国体育法〉办法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_30e8f663053d_1 : Rule :=
  ⟨"促进全民健身活动的开展", "保障市民参加健身活动的权益", ["增强市民体质"], (some "根据《中华人民共和国体育法》、《全民健身条例》、《浙江省实施〈中华人民共和国体育法〉办法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_30e8f663053d_1 (e : Evidence) :
    review check_30e8f663053d_1 e = .allSupported ↔ aligned check_30e8f663053d_1 e :=
  allSupported_iff check_30e8f663053d_1 e
example : tests check_30e8f663053d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文节选
第一条（节选）　为了减少吸烟造成的危害，保障公民健康，维护公共场所卫生环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7fbaf7880c02_1 : Rule :=
  ⟨"减少吸烟造成的危害", "保障公民健康", ["维护公共场所卫生环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7fbaf7880c02_1 (e : Evidence) :
    review check_7fbaf7880c02_1 e = .allSupported ↔ aligned check_7fbaf7880c02_1 e :=
  allSupported_iff check_7fbaf7880c02_1 e
example : tests check_7fbaf7880c02_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第一条（节选）　为了加强公共汽车客运管理，规范公共客运市场秩序，维护乘客和经营者的合法权益，促进公共汽车客运事业的健康发展，根据《浙江省道路运输条例》和其他有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_817154cf3755_1 : Rule :=
  ⟨"加强公共汽车客运管理", "规范公共客运市场秩序", ["维护乘客和经营者的合法权益", "促进公共汽车客运事业的健康发展"], (some "根据《浙江省道路运输条例》和其他有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_817154cf3755_1 (e : Evidence) :
    review check_817154cf3755_1 e = .allSupported ↔ aligned check_817154cf3755_1 e :=
  allSupported_iff check_817154cf3755_1 e
example : tests check_817154cf3755_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第一条（节选）　为了加强公路的建设和管理，保障公路的完好、安全和畅通，适应经济社会发展和人民生活需要，根据《中华人民共和国公路法》、国务院《公路安全保护条例》《收费公路管理条例》和《浙江省公路路政管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a731c7e7d414_1 : Rule :=
  ⟨"加强公路的建设和管理", "保障公路的完好、安全和畅通", ["适应经济社会发展和人民生活需要"], (some "根据《中华人民共和国公路法》、国务院《公路安全保护条例》《收费公路管理条例》和《浙江省公路路政管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a731c7e7d414_1 (e : Evidence) :
    review check_a731c7e7d414_1 e = .allSupported ↔ aligned check_a731c7e7d414_1 e :=
  allSupported_iff check_a731c7e7d414_1 e
example : tests check_a731c7e7d414_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市农村集体经济组织财务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd0d21d4750fe
原文节选
第一条（节选）　为了规范农村集体经济组织财务管理活动，保护集体资产的安全，维护农村集体经济组织及其成员的合法权益，促进农村集体经济高质量发展，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_e52333f8db5c_1 : Rule :=
  ⟨"规范农村集体经济组织财务管理活动", "保护集体资产的安全", ["维护农村集体经济组织及其成员的合法权益", "促进农村集体经济高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e52333f8db5c_1 (e : Evidence) :
    review check_e52333f8db5c_1 e = .allSupported ↔ aligned check_e52333f8db5c_1 e :=
  allSupported_iff check_e52333f8db5c_1 e
example : tests check_e52333f8db5c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第一条（节选）　为了规范国有土地上房屋征收与补偿活动，维护公共利益，保障被征收房屋所有权人（以下简称被征收人）的合法权益，根据《国有土地上房屋征收与补偿条例》《浙江省国有土地上房屋征收与补偿条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_054605e2efb7_1 : Rule :=
  ⟨"规范国有土地上房屋征收与补偿活动", "维护公共利益", ["保障被征收房屋所有权人（以下简称被征收人）的合法权益"], (some "根据《国有土地上房屋征收与补偿条例》《浙江省国有土地上房屋征收与补偿条例》"), (some "结合本市实际")⟩
theorem rule_054605e2efb7_1 (e : Evidence) :
    review check_054605e2efb7_1 e = .allSupported ↔ aligned check_054605e2efb7_1 e :=
  allSupported_iff check_054605e2efb7_1 e
example : tests check_054605e2efb7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第一条（节选）　为了加强土地管理，保护、开发和合理利用土地资源，促进全市经济和社会可持续发展，根据《中华人民共和国土地管理法》、《中华人民共和国城市房地产管理法》、《基本农田保护条例》和《浙江省实施〈中华人民共和国土地管理法〉办法》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_05bb26118c4f_1 : Rule :=
  ⟨"加强土地管理", "保护、开发和合理利用土地资源", ["促进全市经济和社会可持续发展"], (some "根据《中华人民共和国土地管理法》、《中华人民共和国城市房地产管理法》、《基本农田保护条例》和《浙江省实施〈中华人民共和国土地管理法〉办法》等法律法规"), (some "结合本市实际")⟩
theorem rule_05bb26118c4f_1 (e : Evidence) :
    review check_05bb26118c4f_1 e = .allSupported ↔ aligned check_05bb26118c4f_1 e :=
  allSupported_iff check_05bb26118c4f_1 e
example : tests check_05bb26118c4f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第一条（节选）　为加强本市的地名管理，实现地名的标准化、规范化，适应城市建设、社会发展和人民生活的需要，根据国务院《地名管理条例》，结合本市实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_de0b118bafec_1 : Rule :=
  ⟨"加强本市的地名管理", "实现地名的标准化、规范化", ["适应城市建设、社会发展和人民生活的需要"], (some "根据国务院《地名管理条例》"), (some "结合本市实际情况")⟩
theorem rule_de0b118bafec_1 (e : Evidence) :
    review check_de0b118bafec_1 e = .allSupported ↔ aligned check_de0b118bafec_1 e :=
  allSupported_iff check_de0b118bafec_1 e
example : tests check_de0b118bafec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第一条（节选）　为了加强城乡规划管理，协调城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》、《浙江省城乡规划条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6e1d1f706004_1 : Rule :=
  ⟨"加强城乡规划管理", "协调城乡空间布局", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》、《浙江省城乡规划条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_6e1d1f706004_1 (e : Evidence) :
    review check_6e1d1f706004_1 e = .allSupported ↔ aligned check_6e1d1f706004_1 e :=
  allSupported_iff check_6e1d1f706004_1 e
example : tests check_6e1d1f706004_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第一条（节选）　为了加强城市供水管理，发展城市供水事业，维护用户和供水企业的合法权益，保障城市生活、生产用水和其他建设用水，根据国务院《城市供水条例》和有关法律法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_0d59ff57251f_1 : Rule :=
  ⟨"加强城市供水管理", "发展城市供水事业", ["维护用户和供水企业的合法权益", "保障城市生活、生产用水和其他建设用水"], (some "根据国务院《城市供水条例》和有关法律法规"), (some "结合本市实际情况")⟩
theorem rule_0d59ff57251f_1 (e : Evidence) :
    review check_0d59ff57251f_1 e = .allSupported ↔ aligned check_0d59ff57251f_1 e :=
  allSupported_iff check_0d59ff57251f_1 e
example : tests check_0d59ff57251f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第一条（节选）　为了促进城市国际化，增强城市竞争力和影响力，建设独特韵味别样精彩的世界名城，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b7fbb9fe4361_1 : Rule :=
  ⟨"促进城市国际化", "增强城市竞争力和影响力", ["建设独特韵味别样精彩的世界名城"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b7fbb9fe4361_1 (e : Evidence) :
    review check_b7fbb9fe4361_1 e = .allSupported ↔ aligned check_b7fbb9fe4361_1 e :=
  allSupported_iff check_b7fbb9fe4361_1 e
example : tests check_b7fbb9fe4361_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第一条（节选）　为了加强城市地下管线建设管理，合理利用地下空间，保障城市地下管线安全运行，根据《中华人民共和国建筑法》、《建设工程质量管理条例》、《建设工程安全生产管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1173fc86e5ae_1 : Rule :=
  ⟨"加强城市地下管线建设管理", "合理利用地下空间", ["保障城市地下管线安全运行"], (some "根据《中华人民共和国建筑法》、《建设工程质量管理条例》、《建设工程安全生产管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1173fc86e5ae_1 (e : Evidence) :
    review check_1173fc86e5ae_1 e = .allSupported ↔ aligned check_1173fc86e5ae_1 e :=
  allSupported_iff check_1173fc86e5ae_1 e
example : tests check_1173fc86e5ae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第一条（节选）　为了促进城市绿化事业发展，改善城市生态环境，适应国际风景旅游城市发展需要，根据国务院《城市绿化条例》、《建设工程质量管理条例》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1b4dd39acc1e_1 : Rule :=
  ⟨"促进城市绿化事业发展", "改善城市生态环境", ["适应国际风景旅游城市发展需要"], (some "根据国务院《城市绿化条例》、《建设工程质量管理条例》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_1b4dd39acc1e_1 (e : Evidence) :
    review check_1b4dd39acc1e_1 e = .allSupported ↔ aligned check_1b4dd39acc1e_1 e :=
  allSupported_iff check_1b4dd39acc1e_1 e
example : tests check_1b4dd39acc1e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第一条（节选）　为了加强中国大运河世界文化遗产保护，促进中国大运河世界文化遗产突出价值的保存、研究与展示，发挥文化遗产在城市发展中的作用，根据《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等法律、法规，制定本条例。
并列立法目的与制定依据
-/
def check_51c721a75d5f_1 : Rule :=
  ⟨"加强中国大运河世界文化遗产保护", "促进中国大运河世界文化遗产突出价值的保存、研究与展示", ["发挥文化遗产在城市发展中的作用"], (some "根据《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等法律、法规"), none⟩
theorem rule_51c721a75d5f_1 (e : Evidence) :
    review check_51c721a75d5f_1 e = .allSupported ↔ aligned check_51c721a75d5f_1 e :=
  allSupported_iff check_51c721a75d5f_1 e
example : tests check_51c721a75d5f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第一条（节选）　为了加强安全生产监督管理，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济发展和社会和谐，根据《中华人民共和国安全生产法》、《浙江省安全生产条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_818fff0eb814_1 : Rule :=
  ⟨"加强安全生产监督管理", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济发展和社会和谐"], (some "根据《中华人民共和国安全生产法》、《浙江省安全生产条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_818fff0eb814_1 (e : Evidence) :
    review check_818fff0eb814_1 e = .allSupported ↔ aligned check_818fff0eb814_1 e :=
  allSupported_iff check_818fff0eb814_1 e
example : tests check_818fff0eb814_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第一条（节选）　为加强城市居民委员会的建设，充分发挥城市基层群众性自治组织的作用，促进社会主义民主和社会主义物质文明、精神文明建设的发展，根据《中华人民共和国城市居民委员会组织法》，结合本市实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_ce621314ae84_1 : Rule :=
  ⟨"加强城市居民委员会的建设", "充分发挥城市基层群众性自治组织的作用", ["促进社会主义民主和社会主义物质文明、精神文明建设的发展"], (some "根据《中华人民共和国城市居民委员会组织法》"), (some "结合本市实际情况")⟩
theorem rule_ce621314ae84_1 (e : Evidence) :
    review check_ce621314ae84_1 e = .allSupported ↔ aligned check_ce621314ae84_1 e :=
  allSupported_iff check_ce621314ae84_1 e
example : tests check_ce621314ae84_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市居住区配套设施建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
原文节选
第一条（节选）　为规范居住区配套设施建设管理，维护业主和开发建设单位的合法权益，改善居住环境，根据《中华人民共和国城市规划法》、《中华人民共和国城市房地产管理法》和国务院《城市房地产开发经营管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_19a52761a995_1 : Rule :=
  ⟨"规范居住区配套设施建设管理", "维护业主和开发建设单位的合法权益", ["改善居住环境"], (some "根据《中华人民共和国城市规划法》、《中华人民共和国城市房地产管理法》和国务院《城市房地产开发经营管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_19a52761a995_1 (e : Evidence) :
    review check_19a52761a995_1 e = .allSupported ↔ aligned check_19a52761a995_1 e :=
  allSupported_iff check_19a52761a995_1 e
example : tests check_19a52761a995_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第一条（节选）　为了促进和规范居家养老服务的发展，满足居住在家老年人（以下简称居家老年人）的养老服务需求，提高老年人生活质量，弘扬中华民族养老、孝老、敬老的美德，根据《中华人民共和国老年人权益保障法》《浙江省社会养老服务促进条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c8036594617d_1 : Rule :=
  ⟨"促进和规范居家养老服务的发展", "满足居住在家老年人（以下简称居家老年人）的养老服务需求", ["提高老年人生活质量", "弘扬中华民族养老、孝老、敬老的美德"], (some "根据《中华人民共和国老年人权益保障法》《浙江省社会养老服务促进条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c8036594617d_1 (e : Evidence) :
    review check_c8036594617d_1 e = .allSupported ↔ aligned check_c8036594617d_1 e :=
  allSupported_iff check_c8036594617d_1 e
example : tests check_c8036594617d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec94422c4d
原文节选
第一条（节选）　为保障和规范工会对用人单位执行劳动法律、法规、规章的情况进行监督，维护劳动者的合法权益，建立和谐劳动关系，根据《中华人民共和国劳动法》、《中华人民共和国工会法》和《浙江省实施〈中华人民共和国工会法〉办法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b19ab68d1b0c_1 : Rule :=
  ⟨"保障和规范工会对用人单位执行劳动法律、法规、规章的情况进行监督", "维护劳动者的合法权益", ["建立和谐劳动关系"], (some "根据《中华人民共和国劳动法》、《中华人民共和国工会法》和《浙江省实施〈中华人民共和国工会法〉办法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b19ab68d1b0c_1 (e : Evidence) :
    review check_b19ab68d1b0c_1 e = .allSupported ↔ aligned check_b19ab68d1b0c_1 e :=
  allSupported_iff check_b19ab68d1b0c_1 e
example : tests check_b19ab68d1b0c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第一条（节选）　为规范市政公用事业特许经营活动，保障社会公共利益、公共安全和特许经营者的合法权益，促进市政公用事业健康发展，根据《中华人民共和国行政许可法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e7856c8760e3_1 : Rule :=
  ⟨"规范市政公用事业特许经营活动", "保障社会公共利益、公共安全和特许经营者的合法权益", ["促进市政公用事业健康发展"], (some "根据《中华人民共和国行政许可法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_e7856c8760e3_1 (e : Evidence) :
    review check_e7856c8760e3_1 e = .allSupported ↔ aligned check_e7856c8760e3_1 e :=
  allSupported_iff check_e7856c8760e3_1 e
example : tests check_e7856c8760e3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文节选
第一条（节选）　为了加强建筑垃圾管理，促进源头减量和综合利用，保护和改善生态环境，根据《中华人民共和国固体废物污染环境防治法》、《浙江省固体废物污染环境防治条例》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e93747391600_1 : Rule :=
  ⟨"加强建筑垃圾管理", "促进源头减量和综合利用", ["保护和改善生态环境"], (some "根据《中华人民共和国固体废物污染环境防治法》、《浙江省固体废物污染环境防治条例》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e93747391600_1 (e : Evidence) :
    review check_e93747391600_1 e = .allSupported ↔ aligned check_e93747391600_1 e :=
  allSupported_iff check_e93747391600_1 e
example : tests check_e93747391600_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第一条（节选）　为了加强建设工程施工安全管理，保障人民群众生命和财产安全，根据《中华人民共和国建筑法》、《中华人民共和国安全生产法》、《建设工程安全生产管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9068ab1e158f_1 : Rule :=
  ⟨"加强建设工程施工安全管理", "保障人民群众生命和财产安全", [], (some "根据《中华人民共和国建筑法》、《中华人民共和国安全生产法》、《建设工程安全生产管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9068ab1e158f_1 (e : Evidence) :
    review check_9068ab1e158f_1 e = .allSupported ↔ aligned check_9068ab1e158f_1 e :=
  allSupported_iff check_9068ab1e158f_1 e
example : tests check_9068ab1e158f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市建设工程消防管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a91d50c1632
原文节选
第一条（节选）　为了加强建设工程消防管理，落实消防设计、施工质量和安全责任，预防、减少建设工程火灾及其危害，根据《中华人民共和国消防法》和《浙江省消防条例》等有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_6c3ca6275f7b_1 : Rule :=
  ⟨"加强建设工程消防管理", "落实消防设计、施工质量和安全责任", ["预防、减少建设工程火灾及其危害"], (some "根据《中华人民共和国消防法》和《浙江省消防条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6c3ca6275f7b_1 (e : Evidence) :
    review check_6c3ca6275f7b_1 e = .allSupported ↔ aligned check_6c3ca6275f7b_1 e :=
  allSupported_iff check_6c3ca6275f7b_1 e
example : tests check_6c3ca6275f7b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第一条（节选）　为了规范征收集体所有土地房屋补偿的管理，保障城市建设的顺利进行，保护房屋所有权人的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ba0a3112b7a6_1 : Rule :=
  ⟨"规范征收集体所有土地房屋补偿的管理", "保障城市建设的顺利进行", ["保护房屋所有权人的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ba0a3112b7a6_1 (e : Evidence) :
    review check_ba0a3112b7a6_1 e = .allSupported ↔ aligned check_ba0a3112b7a6_1 e :=
  allSupported_iff check_ba0a3112b7a6_1 e
example : tests check_ba0a3112b7a6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf
原文节选
第一条（节选）　为了规范和促进志愿服务活动，保障志愿服务组织和志愿者的合法权益，根据有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1798c800d825_1 : Rule :=
  ⟨"规范和促进志愿服务活动", "保障志愿服务组织和志愿者的合法权益", [], (some "根据有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_1798c800d825_1 (e : Evidence) :
    review check_1798c800d825_1 e = .allSupported ↔ aligned check_1798c800d825_1 e :=
  allSupported_iff check_1798c800d825_1 e
example : tests check_1798c800d825_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ce59ef84453f
原文节选
第一条（节选）　为了发展慈善事业，弘扬慈善文化，规范慈善活动，推动实现共同富裕，根据《中华人民共和国慈善法》、《浙江省实施〈中华人民共和国慈善法〉办法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c8125479719f_1 : Rule :=
  ⟨"发展慈善事业", "弘扬慈善文化", ["规范慈善活动", "推动实现共同富裕"], (some "根据《中华人民共和国慈善法》、《浙江省实施〈中华人民共和国慈善法〉办法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c8125479719f_1 (e : Evidence) :
    review check_c8125479719f_1 e = .allSupported ↔ aligned check_c8125479719f_1 e :=
  allSupported_iff check_c8125479719f_1 e
example : tests check_c8125479719f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文节选
第一条（节选）　为了规范户外广告设施和招牌、指示牌设置，维护户外广告经营者及相关主体的合法权益，合理开发利用城市空间资源，根据《中华人民共和国城乡规划法》、《中华人民共和国广告法》、《城市市容和环境卫生管理条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_614877fca674_1 : Rule :=
  ⟨"规范户外广告设施和招牌、指示牌设置", "维护户外广告经营者及相关主体的合法权益", ["合理开发利用城市空间资源"], (some "根据《中华人民共和国城乡规划法》、《中华人民共和国广告法》、《城市市容和环境卫生管理条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_614877fca674_1 (e : Evidence) :
    review check_614877fca674_1 e = .allSupported ↔ aligned check_614877fca674_1 e :=
  allSupported_iff check_614877fca674_1 e
example : tests check_614877fca674_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第一条（节选）　为了加强城乡房屋使用安全管理，保护人身安全，保障公民、法人和其他组织的财产安全及其他合法权益，维护公共安全和社会秩序，根据《中华人民共和国建筑法》、《建设工程质量管理条例》、《浙江省房屋使用安全管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f55caa1537d5_1 : Rule :=
  ⟨"加强城乡房屋使用安全管理", "保护人身安全", ["保障公民、法人和其他组织的财产安全及其他合法权益", "维护公共安全和社会秩序"], (some "根据《中华人民共和国建筑法》、《建设工程质量管理条例》、《浙江省房屋使用安全管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f55caa1537d5_1 (e : Evidence) :
    review check_f55caa1537d5_1 e = .allSupported ↔ aligned check_f55caa1537d5_1 e :=
  allSupported_iff check_f55caa1537d5_1 e
example : tests check_f55caa1537d5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第一条（节选）　为了促进数字贸易发展，优化数字贸易市场环境，促进经济高质量发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eb661f87f076_1 : Rule :=
  ⟨"促进数字贸易发展", "优化数字贸易市场环境", ["促进经济高质量发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_eb661f87f076_1 (e : Evidence) :
    review check_eb661f87f076_1 e = .allSupported ↔ aligned check_eb661f87f076_1 e :=
  allSupported_iff check_eb661f87f076_1 e
example : tests check_eb661f87f076_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第一条（节选）　为了促进数据要素市场化配置，优化数据流通交易市场环境，促进数据产业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_920313a43a78_1 : Rule :=
  ⟨"促进数据要素市场化配置", "优化数据流通交易市场环境", ["促进数据产业高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_920313a43a78_1 (e : Evidence) :
    review check_920313a43a78_1 e = .allSupported ↔ aligned check_920313a43a78_1 e :=
  allSupported_iff check_920313a43a78_1 e
example : tests check_920313a43a78_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第一条（节选）　为了有效保护和合理开发、利用旅游资源，促进旅游业持续健康发展，根据《中华人民共和国旅游法》《浙江省旅游条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_03816d55ea45_1 : Rule :=
  ⟨"有效保护和合理开发、利用旅游资源", "促进旅游业持续健康发展", [], (some "根据《中华人民共和国旅游法》《浙江省旅游条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_03816d55ea45_1 (e : Evidence) :
    review check_03816d55ea45_1 e = .allSupported ↔ aligned check_03816d55ea45_1 e :=
  allSupported_iff check_03816d55ea45_1 e
example : tests check_03816d55ea45_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文节选
第一条（节选）　为了规范和促进智能网联车辆道路测试、创新应用活动，维护道路交通安全，支持技术创新，推动产业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c16ee67cd9bd_1 : Rule :=
  ⟨"规范和促进智能网联车辆道路测试、创新应用活动", "维护道路交通安全", ["支持技术创新", "推动产业高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c16ee67cd9bd_1 (e : Evidence) :
    review check_c16ee67cd9bd_1 e = .allSupported ↔ aligned check_c16ee67cd9bd_1 e :=
  allSupported_iff check_c16ee67cd9bd_1 e
example : tests check_c16ee67cd9bd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市机关运行资产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a6f348a2e85
原文节选
第一条（节选）　为了规范和加强机关运行资产管理，推进机关厉行节约反对浪费，保障机关高效运行，服务经济社会高质量发展，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_12d462e179fe_1 : Rule :=
  ⟨"规范和加强机关运行资产管理", "推进机关厉行节约反对浪费", ["保障机关高效运行", "服务经济社会高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_12d462e179fe_1 (e : Evidence) :
    review check_12d462e179fe_1 e = .allSupported ↔ aligned check_12d462e179fe_1 e :=
  allSupported_iff check_12d462e179fe_1 e
example : tests check_12d462e179fe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1
原文节选
第一条（节选）　为了规范机动车驾驶员培训经营活动，维护机动车驾驶员培训市场秩序，保障机动车驾驶员培训各方当事人的合法权益，预防和减少道路交通事故，促进机动车驾驶员培训行业的健康发展，根据《中华人民共和国道路交通安全法》、《中华人民共和国道路运输条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fd259e612740_1 : Rule :=
  ⟨"规范机动车驾驶员培训经营活动", "维护机动车驾驶员培训市场秩序", ["保障机动车驾驶员培训各方当事人的合法权益", "预防和减少道路交通事故", "促进机动车驾驶员培训行业的健康发展"], (some "根据《中华人民共和国道路交通安全法》、《中华人民共和国道路运输条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_fd259e612740_1 (e : Evidence) :
    review check_fd259e612740_1 e = .allSupported ↔ aligned check_fd259e612740_1 e :=
  allSupported_iff check_fd259e612740_1 e
example : tests check_fd259e612740_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第一条（节选）　为了加强水上交通活动管理，维护水上交通秩序，保障人民群众生命、财产安全，促进水上交通高质量发展，根据《中华人民共和国港口法》、《中华人民共和国航道法》、《国内水路运输管理条例》、《中华人民共和国内河交通安全管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c5fc6d525c75_1 : Rule :=
  ⟨"加强水上交通活动管理", "维护水上交通秩序", ["保障人民群众生命、财产安全", "促进水上交通高质量发展"], (some "根据《中华人民共和国港口法》、《中华人民共和国航道法》、《国内水路运输管理条例》、《中华人民共和国内河交通安全管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c5fc6d525c75_1 (e : Evidence) :
    review check_c5fc6d525c75_1 e = .allSupported ↔ aligned check_c5fc6d525c75_1 e :=
  allSupported_iff check_c5fc6d525c75_1 e
example : tests check_c5fc6d525c75_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第一条（节选）　为了保障公民平等享受法律保护，规范法律援助工作，根据《中华人民共和国刑事诉讼法》《中华人民共和国律师法》、国务院《法律援助条例》和《浙江省法律援助条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d8f27f9cc890_1 : Rule :=
  ⟨"保障公民平等享受法律保护", "规范法律援助工作", [], (some "根据《中华人民共和国刑事诉讼法》《中华人民共和国律师法》、国务院《法律援助条例》和《浙江省法律援助条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d8f27f9cc890_1 (e : Evidence) :
    review check_d8f27f9cc890_1 e = .allSupported ↔ aligned check_d8f27f9cc890_1 e :=
  allSupported_iff check_d8f27f9cc890_1 e
example : tests check_d8f27f9cc890_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文节选
第一条（节选）　为了加强流动人口服务管理，推进基本公共服务和便利覆盖全部常住人口，保障流动人口合法权益，促进经济社会协调发展，根据《居住证暂行条例》《浙江省流动人口居住登记条例》和有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_d2bfdacd0b66_1 : Rule :=
  ⟨"加强流动人口服务管理", "推进基本公共服务和便利覆盖全部常住人口", ["保障流动人口合法权益", "促进经济社会协调发展"], (some "根据《居住证暂行条例》《浙江省流动人口居住登记条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d2bfdacd0b66_1 (e : Evidence) :
    review check_d2bfdacd0b66_1 e = .allSupported ↔ aligned check_d2bfdacd0b66_1 e :=
  allSupported_iff check_d2bfdacd0b66_1 e
example : tests check_d2bfdacd0b66_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，保护人民群众生命财产安全和社会公共安全，维护燃气用户和燃气经营者的合法权益，根据国务院《城镇燃气管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3538b5e4481e_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应", ["保护人民群众生命财产安全和社会公共安全", "维护燃气用户和燃气经营者的合法权益"], (some "根据国务院《城镇燃气管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3538b5e4481e_1 (e : Evidence) :
    review check_3538b5e4481e_1 e = .allSupported ↔ aligned check_3538b5e4481e_1 e :=
  allSupported_iff check_3538b5e4481e_1 e
example : tests check_3538b5e4481e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf
原文节选
第一条（节选）　为加强爱国卫生工作，保障人民身心健康，提高社会卫生水平，促进社会主义物质文明和精神文明建设，根据国家有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e7f66d2f8b24_1 : Rule :=
  ⟨"加强爱国卫生工作", "保障人民身心健康", ["提高社会卫生水平", "促进社会主义物质文明和精神文明建设"], (some "根据国家有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_e7f66d2f8b24_1 (e : Evidence) :
    review check_e7f66d2f8b24_1 e = .allSupported ↔ aligned check_e7f66d2f8b24_1 e :=
  allSupported_iff check_e7f66d2f8b24_1 e
example : tests check_e7f66d2f8b24_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第一条（节选）　为了规范物业管理活动，维护业主和物业服务人的合法权益，保障物业的合理使用，根据《中华人民共和国民法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2b7f3803d975_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主和物业服务人的合法权益", ["保障物业的合理使用"], (some "根据《中华人民共和国民法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_2b7f3803d975_1 (e : Evidence) :
    review check_2b7f3803d975_1 e = .allSupported ↔ aligned check_2b7f3803d975_1 e :=
  allSupported_iff check_2b7f3803d975_1 e
example : tests check_2b7f3803d975_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第一条（节选）　为了防治噪声污染，保护和改善生态环境，保障公众健康和生态环境权益，促进经济和社会发展，根据《中华人民共和国生态环境法典》等有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3c3f403e91cb_1 : Rule :=
  ⟨"防治噪声污染", "保护和改善生态环境", ["保障公众健康和生态环境权益", "促进经济和社会发展"], (some "根据《中华人民共和国生态环境法典》等有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_3c3f403e91cb_1 (e : Evidence) :
    review check_3c3f403e91cb_1 e = .allSupported ↔ aligned check_3c3f403e91cb_1 e :=
  allSupported_iff check_3c3f403e91cb_1 e
example : tests check_3c3f403e91cb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第一条（节选）　为了加强生活垃圾管理，改善城乡环境，保障公众健康，推动经济社会发展全面绿色转型，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_29d522835563_1 : Rule :=
  ⟨"加强生活垃圾管理", "改善城乡环境", ["保障公众健康", "推动经济社会发展全面绿色转型"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_29d522835563_1 (e : Evidence) :
    review check_29d522835563_1 e = .allSupported ↔ aligned check_29d522835563_1 e :=
  allSupported_iff check_29d522835563_1 e
example : tests check_29d522835563_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市生活饮用水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7dfdade2e53
原文节选
第一条（节选）　为了保护和改善生活饮用水水源的水质，防治水污染，保障人体健康，促进经济和社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《浙江省水污染防治条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_12a0eb08ee46_1 : Rule :=
  ⟨"保护和改善生活饮用水水源的水质", "防治水污染", ["保障人体健康", "促进经济和社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《浙江省水污染防治条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_12a0eb08ee46_1 (e : Evidence) :
    review check_12a0eb08ee46_1 e = .allSupported ↔ aligned check_12a0eb08ee46_1 e :=
  allSupported_iff check_12a0eb08ee46_1 e
example : tests check_12a0eb08ee46_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第一条（节选）　为了加强电梯安全管理，预防电梯安全事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_def53be66664_1 : Rule :=
  ⟨"加强电梯安全管理", "预防电梯安全事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_def53be66664_1 (e : Evidence) :
    review check_def53be66664_1 e = .allSupported ↔ aligned check_def53be66664_1 e :=
  allSupported_iff check_def53be66664_1 e
example : tests check_def53be66664_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第一条（节选）　为了加强知识产权保护，加快发展新质生产力，建设创新活力之城，促进经济社会高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4b9eec68d12d_1 : Rule :=
  ⟨"加强知识产权保护", "加快发展新质生产力", ["建设创新活力之城", "促进经济社会高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4b9eec68d12d_1 (e : Evidence) :
    review check_4b9eec68d12d_1 e = .allSupported ↔ aligned check_4b9eec68d12d_1 e :=
  allSupported_iff check_4b9eec68d12d_1 e
example : tests check_4b9eec68d12d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第一条（节选）　为了加强社会信用体系建设，规范社会信用管理，保护信用主体合法权益，营造诚实守信的社会环境，优化营商环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0c87d3256e78_1 : Rule :=
  ⟨"加强社会信用体系建设", "规范社会信用管理", ["保护信用主体合法权益", "营造诚实守信的社会环境", "优化营商环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0c87d3256e78_1 (e : Evidence) :
    review check_0c87d3256e78_1 e = .allSupported ↔ aligned check_0c87d3256e78_1 e :=
  allSupported_iff check_0c87d3256e78_1 e
example : tests check_0c87d3256e78_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第一条（节选）　为了加强科学技术普及工作，提高公民科学文化素质，推动经济发展和社会进步，根据《中华人民共和国科学技术普及法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_beb278225c00_1 : Rule :=
  ⟨"加强科学技术普及工作", "提高公民科学文化素质", ["推动经济发展和社会进步"], (some "根据《中华人民共和国科学技术普及法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_beb278225c00_1 (e : Evidence) :
    review check_beb278225c00_1 e = .allSupported ↔ aligned check_beb278225c00_1 e :=
  allSupported_iff check_beb278225c00_1 e
example : tests check_beb278225c00_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第一条（节选）　为了促进科学技术进步，推动科学技术创新为经济建设和社会发展服务，根据《中华人民共和国科学技术进步法》、《浙江省科学技术进步条例》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_36a13ff6c870_1 : Rule :=
  ⟨"促进科学技术进步", "推动科学技术创新为经济建设和社会发展服务", [], (some "根据《中华人民共和国科学技术进步法》、《浙江省科学技术进步条例》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_36a13ff6c870_1 (e : Evidence) :
    review check_36a13ff6c870_1 e = .allSupported ↔ aligned check_36a13ff6c870_1 e :=
  allSupported_iff check_36a13ff6c870_1 e
example : tests check_36a13ff6c870_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第一条（节选）　为了规范本市的地方立法活动，完善地方立法程序，提高地方立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《浙江省地方立法条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5a09125f22fb_1 : Rule :=
  ⟨"规范本市的地方立法活动", "完善地方立法程序", ["提高地方立法质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《浙江省地方立法条例》"), (some "结合本市实际")⟩
theorem rule_5a09125f22fb_1 (e : Evidence) :
    review check_5a09125f22fb_1 e = .allSupported ↔ aligned check_5a09125f22fb_1 e :=
  allSupported_iff check_5a09125f22fb_1 e
example : tests check_5a09125f22fb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市第二水源千岛湖配水供水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba
原文节选
第一条（节选）　为了推进第二水源千岛湖配水供水工程（以下简称千岛湖配水供水工程）建设，保护工程设施安全，保障工程设施正常运行，形成多水源供水体系，保障城市供水安全，根据《中华人民共和国水法》《中华人民共和国水污染防治法》、国务院《城市供水条例》和《浙江省水利工程安全管理条例》等法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_85b8c9d86de7_1 : Rule :=
  ⟨"推进第二水源千岛湖配水供水工程（以下简称千岛湖配水供水工程）建设", "保护工程设施安全", ["保障工程设施正常运行", "形成多水源供水体系", "保障城市供水安全"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》、国务院《城市供水条例》和《浙江省水利工程安全管理条例》等法律、法规"), (some "结合实际")⟩
theorem rule_85b8c9d86de7_1 (e : Evidence) :
    review check_85b8c9d86de7_1 e = .allSupported ↔ aligned check_85b8c9d86de7_1 e :=
  allSupported_iff check_85b8c9d86de7_1 e
example : tests check_85b8c9d86de7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第一条（节选）　为了发展精神卫生事业，规范精神卫生服务，维护精神障碍患者的合法权益，根据《中华人民共和国精神卫生法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_75bf4d77c42c_1 : Rule :=
  ⟨"发展精神卫生事业", "规范精神卫生服务", ["维护精神障碍患者的合法权益"], (some "根据《中华人民共和国精神卫生法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_75bf4d77c42c_1 (e : Evidence) :
    review check_75bf4d77c42c_1 e = .allSupported ↔ aligned check_75bf4d77c42c_1 e :=
  allSupported_iff check_75bf4d77c42c_1 e
example : tests check_75bf4d77c42c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff
原文节选
第一条（节选）　为了改进公共管理，提高公共服务水平，推进治理现代化，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1fa10459c64f_1 : Rule :=
  ⟨"改进公共管理", "提高公共服务水平", ["推进治理现代化"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1fa10459c64f_1 (e : Evidence) :
    review check_1fa10459c64f_1 e = .allSupported ↔ aligned check_1fa10459c64f_1 e :=
  allSupported_iff check_1fa10459c64f_1 e
example : tests check_1fa10459c64f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ee32a41d08
原文节选
第一条（节选）　为了加强和规范街道居民议事工作，推动街道居民参与街道公共事务，发展全过程人民民主，根据《浙江省街道人大工作条例》，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_5cd558f4c739_1 : Rule :=
  ⟨"加强和规范街道居民议事工作", "推动街道居民参与街道公共事务", ["发展全过程人民民主"], (some "根据《浙江省街道人大工作条例》"), (some "结合本市实际")⟩
theorem rule_5cd558f4c739_1 (e : Evidence) :
    review check_5cd558f4c739_1 e = .allSupported ↔ aligned check_5cd558f4c739_1 e :=
  allSupported_iff check_5cd558f4c739_1 e
example : tests check_5cd558f4c739_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文节选
第一条（节选）　为了传承西湖龙井茶文化，保护和提升西湖龙井茶品质，加强西湖龙井茶品牌保护，促进西湖龙井茶产业持续健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_102a912afffd_1 : Rule :=
  ⟨"传承西湖龙井茶文化", "保护和提升西湖龙井茶品质", ["加强西湖龙井茶品牌保护", "促进西湖龙井茶产业持续健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_102a912afffd_1 (e : Evidence) :
    review check_102a912afffd_1 e = .allSupported ↔ aligned check_102a912afffd_1 e :=
  allSupported_iff check_102a912afffd_1 e
example : tests check_102a912afffd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市钱塘江综合保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce4854b709e3
原文节选
第一条（节选）　为了保护钱塘江及两岸区域自然资源、人文资源，全面提升杭州市经济社会发展质量和生态环境质量，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_151e28daca59_1 : Rule :=
  ⟨"保护钱塘江及两岸区域自然资源、人文资源", "全面提升杭州市经济社会发展质量和生态环境质量", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_151e28daca59_1 (e : Evidence) :
    review check_151e28daca59_1 e = .allSupported ↔ aligned check_151e28daca59_1 e :=
  allSupported_iff check_151e28daca59_1 e
example : tests check_151e28daca59_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9
原文节选
第一条（节选）　为了加强城市市容环境卫生管理，保障公民的人身健康和安全，维护社会公共秩序，根据国家有关法律、法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_f08faaa45063_1 : Rule :=
  ⟨"加强城市市容环境卫生管理", "保障公民的人身健康和安全", ["维护社会公共秩序"], (some "根据国家有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_f08faaa45063_1 (e : Evidence) :
    review check_f08faaa45063_1 e = .allSupported ↔ aligned check_f08faaa45063_1 e :=
  allSupported_iff check_f08faaa45063_1 e
example : tests check_f08faaa45063_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州市非道路移动机械排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7ddf9243004
原文节选
第一条（节选）　为了加强非道路移动机械排气污染防治，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_3e7d1a287ad5_1 : Rule :=
  ⟨"加强非道路移动机械排气污染防治", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_3e7d1a287ad5_1 (e : Evidence) :
    review check_3e7d1a287ad5_1 e = .allSupported ↔ aligned check_3e7d1a287ad5_1 e :=
  allSupported_iff check_3e7d1a287ad5_1 e
example : tests check_3e7d1a287ad5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文节选
第一条（节选）　为了传承与发展杭州老字号，提升杭州老字号品牌价值，弘扬优秀传统文化，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c161619ed6b6_1 : Rule :=
  ⟨"传承与发展杭州老字号", "提升杭州老字号品牌价值", ["弘扬优秀传统文化"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c161619ed6b6_1 (e : Evidence) :
    review check_c161619ed6b6_1 e = .allSupported ↔ aligned check_c161619ed6b6_1 e :=
  allSupported_iff check_c161619ed6b6_1 e
example : tests check_c161619ed6b6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第一条（节选）　为加强西湖风景名胜区管理，严格保护和合理利用西湖风景名胜资源，根据国务院《风景名胜区管理暂行条例》、《浙江省风景名胜区管理条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c7039608f55f_1 : Rule :=
  ⟨"加强西湖风景名胜区管理", "严格保护和合理利用西湖风景名胜资源", [], (some "根据国务院《风景名胜区管理暂行条例》、《浙江省风景名胜区管理条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_c7039608f55f_1 (e : Evidence) :
    review check_c7039608f55f_1 e = .allSupported ↔ aligned check_c7039608f55f_1 e :=
  allSupported_iff check_c7039608f55f_1 e
example : tests check_c7039608f55f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州钱塘新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900a7869238de
原文节选
第一条（节选）　为了保障和促进杭州钱塘新区（以下简称钱塘新区）高质量发展，建设现代化国际化产业新城，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_00a0a3d1088b_1 : Rule :=
  ⟨"保障和促进杭州钱塘新区（以下简称钱塘新区）高质量发展", "建设现代化国际化产业新城", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_00a0a3d1088b_1 (e : Evidence) :
    review check_00a0a3d1088b_1 e = .allSupported ↔ aligned check_00a0a3d1088b_1 e :=
  allSupported_iff check_00a0a3d1088b_1 e
example : tests check_00a0a3d1088b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第一条（节选）　为了保障和促进杭州高新技术产业开发区高质量发展，推动建成世界领先科技园区，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d85438399aa2_1 : Rule :=
  ⟨"保障和促进杭州高新技术产业开发区高质量发展", "推动建成世界领先科技园区", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d85438399aa2_1 (e : Evidence) :
    review check_d85438399aa2_1 e = .allSupported ↔ aligned check_d85438399aa2_1 e :=
  allSupported_iff check_d85438399aa2_1 e
example : tests check_d85438399aa2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
