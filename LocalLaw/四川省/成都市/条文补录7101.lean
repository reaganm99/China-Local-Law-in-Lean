import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第一条（节选）　为了保护、增殖、开发和合理利用渔业资源，促进渔业生产的发展，维护公民、法人和其他组织的合法权益，根据《中华人民共和国渔业法》和《四川省〈中华人民共和国渔业法〉实施办法》，结合成都市实际，制定本实施办法。
并列立法目的与制定依据
-/
def check_10943c2a2fd2_1 : Rule :=
  ⟨"保护、增殖、开发和合理利用渔业资源", "促进渔业生产的发展", ["维护公民、法人和其他组织的合法权益"], (some "根据《中华人民共和国渔业法》和《四川省〈中华人民共和国渔业法〉实施办法》"), (some "结合成都市实际")⟩
theorem rule_10943c2a2fd2_1 (e : Evidence) :
    review check_10943c2a2fd2_1 e = .allSupported ↔ aligned check_10943c2a2fd2_1 e :=
  allSupported_iff check_10943c2a2fd2_1 e
example : tests check_10943c2a2fd2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第一条（节选）　为了保护三岔湖区域水环境、水资源和水生态，防治水污染，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《四川省水利工程管理条例》、《四川省都江堰水利工程管理条例》等相关法律法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fd93cda3a578_1 : Rule :=
  ⟨"保护三岔湖区域水环境、水资源和水生态", "防治水污染", ["促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《四川省水利工程管理条例》、《四川省都江堰水利工程管理条例》等相关法律法规"), (some "结合成都市实际")⟩
theorem rule_fd93cda3a578_1 (e : Evidence) :
    review check_fd93cda3a578_1 e = .allSupported ↔ aligned check_fd93cda3a578_1 e :=
  allSupported_iff check_fd93cda3a578_1 e
example : tests check_fd93cda3a578_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文节选
第一条（节选）　为了加强专利保护与促进，发展新质生产力，优化营商环境，推动经济社会高质量发展，根据《中华人民共和国专利法》《中华人民共和国专利法实施细则》和《四川省专利保护条例》等法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_44591fc634ca_1 : Rule :=
  ⟨"加强专利保护与促进", "发展新质生产力", ["优化营商环境", "推动经济社会高质量发展"], (some "根据《中华人民共和国专利法》《中华人民共和国专利法实施细则》和《四川省专利保护条例》等法律、法规"), (some "结合成都市实际")⟩
theorem rule_44591fc634ca_1 (e : Evidence) :
    review check_44591fc634ca_1 e = .allSupported ↔ aligned check_44591fc634ca_1 e :=
  allSupported_iff check_44591fc634ca_1 e
example : tests check_44591fc634ca_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第一条（节选）　为了加强对产品质量的监督，提高产品质量水平，保护消费者的合法权益，根据《中华人民共和国产品质量法》等法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6c9af649edd1_1 : Rule :=
  ⟨"加强对产品质量的监督", "提高产品质量水平", ["保护消费者的合法权益"], (some "根据《中华人民共和国产品质量法》等法律、法规"), (some "结合成都市实际")⟩
theorem rule_6c9af649edd1_1 (e : Evidence) :
    review check_6c9af649edd1_1 e = .allSupported ↔ aligned check_6c9af649edd1_1 e :=
  allSupported_iff check_6c9af649edd1_1 e
example : tests check_6c9af649edd1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第一条（节选）　为了持续优化营商环境，激发市场主体活力，高质量建设践行新发展理念的公园城市示范区，服务成渝地区双城经济圈建设，根据《优化营商环境条例》《四川省优化营商环境条例》等法律、法规规定，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_aafa900937ca_1 : Rule :=
  ⟨"持续优化营商环境", "激发市场主体活力", ["高质量建设践行新发展理念的公园城市示范区", "服务成渝地区双城经济圈建设"], (some "根据《优化营商环境条例》《四川省优化营商环境条例》等法律、法规规定"), (some "结合成都市实际")⟩
theorem rule_aafa900937ca_1 (e : Evidence) :
    review check_aafa900937ca_1 e = .allSupported ↔ aligned check_aafa900937ca_1 e :=
  allSupported_iff check_aafa900937ca_1 e
example : tests check_aafa900937ca_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a759437f90898
原文节选
第一条（节选）　为了规范会展活动，培育本市会展品牌，促进会展业高质量发展，建设具有全球影响力的国际会展之都，根据有关法律法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4043a63a668d_1 : Rule :=
  ⟨"规范会展活动", "培育本市会展品牌", ["促进会展业高质量发展", "建设具有全球影响力的国际会展之都"], (some "根据有关法律法规"), (some "结合成都市实际")⟩
theorem rule_4043a63a668d_1 (e : Evidence) :
    review check_4043a63a668d_1 e = .allSupported ↔ aligned check_4043a63a668d_1 e :=
  allSupported_iff check_4043a63a668d_1 e
example : tests check_4043a63a668d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文节选
第一条（节选）　为了规范住房租赁活动，维护住房租赁活动当事人合法权益，促进住房租赁市场高质量发展，根据《中华人民共和国城市房地产管理法》、国务院《住房租赁条例》等法律、法规规定，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5fd4f1b8ea7f_1 : Rule :=
  ⟨"规范住房租赁活动", "维护住房租赁活动当事人合法权益", ["促进住房租赁市场高质量发展"], (some "根据《中华人民共和国城市房地产管理法》、国务院《住房租赁条例》等法律、法规规定"), (some "结合成都市实际")⟩
theorem rule_5fd4f1b8ea7f_1 (e : Evidence) :
    review check_5fd4f1b8ea7f_1 e = .allSupported ↔ aligned check_5fd4f1b8ea7f_1 e :=
  allSupported_iff check_5fd4f1b8ea7f_1 e
example : tests check_5fd4f1b8ea7f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第一条（节选）　为了发展体育运动，增强人民体质，促进体育事业和体育产业发展，根据《中华人民共和国体育法》、国务院《全民健身条例》等法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_96e70077625b_1 : Rule :=
  ⟨"发展体育运动", "增强人民体质", ["促进体育事业和体育产业发展"], (some "根据《中华人民共和国体育法》、国务院《全民健身条例》等法律、法规"), (some "结合成都市实际")⟩
theorem rule_96e70077625b_1 (e : Evidence) :
    review check_96e70077625b_1 e = .allSupported ↔ aligned check_96e70077625b_1 e :=
  allSupported_iff check_96e70077625b_1 e
example : tests check_96e70077625b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市促进律师业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15303fa5f2e91
原文节选
第一条（节选）　为了促进律师业高质量发展，发挥律师在服务经济社会发展、保障人民群众合法权益、维护社会公平正义、推进社会主义民主法治建设中的作用，推进城市治理体系和治理能力现代化，根据《中华人民共和国律师法》等法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ec88b77a0d40_1 : Rule :=
  ⟨"促进律师业高质量发展", "发挥律师在服务经济社会发展、保障人民群众合法权益、维护社会公平正义、推进社会主义民主法治建设中的作用", ["推进城市治理体系和治理能力现代化"], (some "根据《中华人民共和国律师法》等法律、法规"), (some "结合成都市实际")⟩
theorem rule_ec88b77a0d40_1 (e : Evidence) :
    review check_ec88b77a0d40_1 e = .allSupported ↔ aligned check_ec88b77a0d40_1 e :=
  allSupported_iff check_ec88b77a0d40_1 e
example : tests check_ec88b77a0d40_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文节选
第一条（节选）　为了加强本市公共厕所管理，方便社会公众使用，提高公共服务水平，营造良好城市形象，根据《城市市容和环境卫生管理条例》《四川省城乡环境综合治理条例》等有关法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a88d2e34a41d_1 : Rule :=
  ⟨"加强本市公共厕所管理", "方便社会公众使用", ["提高公共服务水平", "营造良好城市形象"], (some "根据《城市市容和环境卫生管理条例》《四川省城乡环境综合治理条例》等有关法律、法规"), (some "结合成都市实际")⟩
theorem rule_a88d2e34a41d_1 (e : Evidence) :
    review check_a88d2e34a41d_1 e = .allSupported ↔ aligned check_a88d2e34a41d_1 e :=
  allSupported_iff check_a88d2e34a41d_1 e
example : tests check_a88d2e34a41d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文节选
第一条（节选）　为了规范兴隆湖区域规划、建设和管理，加强兴隆湖区域生态保护，促进兴隆湖区域生态环境保护与经济社会协调发展，根据《中华人民共和国生态环境法典》、《中华人民共和国城乡规划法》、《中华人民共和国土地管理法》、《中华人民共和国水法》等法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4c9598dcd48e_1 : Rule :=
  ⟨"规范兴隆湖区域规划、建设和管理", "加强兴隆湖区域生态保护", ["促进兴隆湖区域生态环境保护与经济社会协调发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国城乡规划法》、《中华人民共和国土地管理法》、《中华人民共和国水法》等法律、法规"), (some "结合成都市实际")⟩
theorem rule_4c9598dcd48e_1 (e : Evidence) :
    review check_4c9598dcd48e_1 e = .allSupported ↔ aligned check_4c9598dcd48e_1 e :=
  allSupported_iff check_4c9598dcd48e_1 e
example : tests check_4c9598dcd48e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第一条（节选）　为了满足老年人的养老服务需求，促进养老服务健康发展，保障老年人合法权益，根据《中华人民共和国老年人权益保障法》等有关法律法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f429f881d0e9_1 : Rule :=
  ⟨"满足老年人的养老服务需求", "促进养老服务健康发展", ["保障老年人合法权益"], (some "根据《中华人民共和国老年人权益保障法》等有关法律法规"), (some "结合成都市实际")⟩
theorem rule_f429f881d0e9_1 (e : Evidence) :
    review check_f429f881d0e9_1 e = .allSupported ↔ aligned check_f429f881d0e9_1 e :=
  allSupported_iff check_f429f881d0e9_1 e
example : tests check_f429f881d0e9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第一条（节选）　为了加强对历史建筑和历史文化街区的保护，继承和弘扬优秀历史文化，促进城乡建设与社会文化协调发展，根据《中华人民共和国城乡规划法》、国务院《历史文化名城名镇名村保护条例》等相关法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_25e98c4a04dc_1 : Rule :=
  ⟨"加强对历史建筑和历史文化街区的保护", "继承和弘扬优秀历史文化", ["促进城乡建设与社会文化协调发展"], (some "根据《中华人民共和国城乡规划法》、国务院《历史文化名城名镇名村保护条例》等相关法律、法规"), (some "结合成都市实际")⟩
theorem rule_25e98c4a04dc_1 (e : Evidence) :
    review check_25e98c4a04dc_1 e = .allSupported ↔ aligned check_25e98c4a04dc_1 e :=
  allSupported_iff check_25e98c4a04dc_1 e
example : tests check_25e98c4a04dc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文节选
第一条（节选）　为了加强历史文化名镇、名村和传统村落的保护、利用和管理，推进乡村振兴，传承发展优秀历史文化，根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》《四川省传统村落保护条例》等法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9df9ff1376d5_1 : Rule :=
  ⟨"加强历史文化名镇、名村和传统村落的保护、利用和管理", "推进乡村振兴", ["传承发展优秀历史文化"], (some "根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》《四川省传统村落保护条例》等法律、法规"), (some "结合成都市实际")⟩
theorem rule_9df9ff1376d5_1 (e : Evidence) :
    review check_9df9ff1376d5_1 e = .allSupported ↔ aligned check_9df9ff1376d5_1 e :=
  allSupported_iff check_9df9ff1376d5_1 e
example : tests check_9df9ff1376d5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文节选
第一条（节选）　为了加强古树名木保护，建设美丽宜居公园城市，促进生态文明建设和经济社会协调发展，根据《中华人民共和国森林法》《城市绿化条例》《四川省古树名木保护条例》等法律法规，结合成都市实际，制定本规定。
并列立法目的与制定依据
-/
def check_986f4c53a5f9_1 : Rule :=
  ⟨"加强古树名木保护", "建设美丽宜居公园城市", ["促进生态文明建设和经济社会协调发展"], (some "根据《中华人民共和国森林法》《城市绿化条例》《四川省古树名木保护条例》等法律法规"), (some "结合成都市实际")⟩
theorem rule_986f4c53a5f9_1 (e : Evidence) :
    review check_986f4c53a5f9_1 e = .allSupported ↔ aligned check_986f4c53a5f9_1 e :=
  allSupported_iff check_986f4c53a5f9_1 e
example : tests check_986f4c53a5f9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第一条（节选）　为了促进园林绿化事业发展，保护和改善生态环境，建设美丽宜居公园城市，根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》《建设工程质量管理条例》和《四川省城市园林绿化条例》等法律法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_09c8087cfe6e_1 : Rule :=
  ⟨"促进园林绿化事业发展", "保护和改善生态环境", ["建设美丽宜居公园城市"], (some "根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》《建设工程质量管理条例》和《四川省城市园林绿化条例》等法律法规"), (some "结合成都市实际")⟩
theorem rule_09c8087cfe6e_1 (e : Evidence) :
    review check_09c8087cfe6e_1 e = .allSupported ↔ aligned check_09c8087cfe6e_1 e :=
  allSupported_iff check_09c8087cfe6e_1 e
example : tests check_09c8087cfe6e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第一条（节选）　为了加强地下空间的开发管理，保障相关权利人合法权益，促进资源集约利用，提升城市综合承载能力，根据《中华人民共和国民法典》《中华人民共和国城乡规划法》《中华人民共和国土地管理法》等法律法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0b453f2f8185_1 : Rule :=
  ⟨"加强地下空间的开发管理", "保障相关权利人合法权益", ["促进资源集约利用", "提升城市综合承载能力"], (some "根据《中华人民共和国民法典》《中华人民共和国城乡规划法》《中华人民共和国土地管理法》等法律法规"), (some "结合成都市实际")⟩
theorem rule_0b453f2f8185_1 (e : Evidence) :
    review check_0b453f2f8185_1 e = .allSupported ↔ aligned check_0b453f2f8185_1 e :=
  allSupported_iff check_0b453f2f8185_1 e
example : tests check_0b453f2f8185_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文节选
第一条（节选）　为了加强地名管理，实现地名管理规范化、标准化，方便城乡居民生产生活，适应经济社会发展和对外交往的需要，根据国务院《地名管理条例》和相关法律法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9d4a7a2729ee_1 : Rule :=
  ⟨"加强地名管理", "实现地名管理规范化、标准化", ["方便城乡居民生产生活", "适应经济社会发展和对外交往的需要"], (some "根据国务院《地名管理条例》和相关法律法规"), (some "结合成都市实际")⟩
theorem rule_9d4a7a2729ee_1 (e : Evidence) :
    review check_9d4a7a2729ee_1 e = .allSupported ↔ aligned check_9d4a7a2729ee_1 e :=
  allSupported_iff check_9d4a7a2729ee_1 e
example : tests check_9d4a7a2729ee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第一条（节选）　为了规范地方立法活动，提高地方立法的质量和效率，发挥地方立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关规定，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_13842227fe27_1 : Rule :=
  ⟨"规范地方立法活动", "提高地方立法的质量和效率", ["发挥地方立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关规定"), (some "结合成都市实际")⟩
theorem rule_13842227fe27_1 (e : Evidence) :
    review check_13842227fe27_1 e = .allSupported ↔ aligned check_13842227fe27_1 e :=
  allSupported_iff check_13842227fe27_1 e
example : tests check_13842227fe27_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第一条（节选）　为了促进城乡规划的科学民主制定和严格实施、监督，完善规划治理，优化和拓展城市发展空间，保护生态资源，改善人居环境，加快建设全面体现新发展理念的城市，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》《四川省城乡规划条例》等法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e8fa2328d344_1 : Rule :=
  ⟨"促进城乡规划的科学民主制定和严格实施、监督", "完善规划治理", ["优化和拓展城市发展空间", "保护生态资源", "改善人居环境", "加快建设全面体现新发展理念的城市", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》《四川省城乡规划条例》等法律、法规"), (some "结合成都市实际")⟩
theorem rule_e8fa2328d344_1 (e : Evidence) :
    review check_e8fa2328d344_1 e = .allSupported ↔ aligned check_e8fa2328d344_1 e :=
  allSupported_iff check_e8fa2328d344_1 e
example : tests check_e8fa2328d344_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文节选
第一条（节选）　为了规范城市公共汽车客运活动，提高服务质量，保障运营安全，维护乘客、运营企业的合法权益，促进城市公共汽车客运事业高质量发展，根据有关法律法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dcffcea8d02f_1 : Rule :=
  ⟨"规范城市公共汽车客运活动", "提高服务质量", ["保障运营安全", "维护乘客、运营企业的合法权益", "促进城市公共汽车客运事业高质量发展"], (some "根据有关法律法规"), (some "结合成都市实际")⟩
theorem rule_dcffcea8d02f_1 (e : Evidence) :
    review check_dcffcea8d02f_1 e = .allSupported ↔ aligned check_dcffcea8d02f_1 e :=
  allSupported_iff check_dcffcea8d02f_1 e
example : tests check_dcffcea8d02f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第一条（节选）　为了促进城市结构优化、功能完善、文脉赓续、品质提升，推动城市高质量发展、不断满足人民美好生活需要，根据有关法律、法规规定，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8b551e7085db_1 : Rule :=
  ⟨"促进城市结构优化、功能完善、文脉赓续、品质提升", "推动城市高质量发展、不断满足人民美好生活需要", [], (some "根据有关法律、法规规定"), (some "结合成都市实际")⟩
theorem rule_8b551e7085db_1 (e : Evidence) :
    review check_8b551e7085db_1 e = .allSupported ↔ aligned check_8b551e7085db_1 e :=
  allSupported_iff check_8b551e7085db_1 e
example : tests check_8b551e7085db_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第一条（节选）　为了加强城镇排水与污水处理管理，保障城镇排水与污水处理设施安全运行，防治城镇水污染和内涝灾害，改善水环境质量，保护生态环境，保障城市安全，根据《中华人民共和国生态环境法典》、《城镇排水与污水处理条例》、《四川省城镇排水与污水处理条例》等法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c61c57343173_1 : Rule :=
  ⟨"加强城镇排水与污水处理管理", "保障城镇排水与污水处理设施安全运行", ["防治城镇水污染和内涝灾害", "改善水环境质量", "保护生态环境", "保障城市安全"], (some "根据《中华人民共和国生态环境法典》、《城镇排水与污水处理条例》、《四川省城镇排水与污水处理条例》等法律、法规"), (some "结合成都市实际")⟩
theorem rule_c61c57343173_1 (e : Evidence) :
    review check_c61c57343173_1 e = .allSupported ↔ aligned check_c61c57343173_1 e :=
  allSupported_iff check_c61c57343173_1 e
example : tests check_c61c57343173_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第一条（节选）　为了保护和改善环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e5d34c41c2db_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合成都市实际")⟩
theorem rule_e5d34c41c2db_1 (e : Evidence) :
    review check_e5d34c41c2db_1 e = .allSupported ↔ aligned check_e5d34c41c2db_1 e :=
  allSupported_iff check_e5d34c41c2db_1 e
example : tests check_e5d34c41c2db_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c
原文节选
第一条（节选）　为了加强大遗址的保护，传承弘扬优秀传统文化，推进世界文化名城建设，根据《中华人民共和国文物保护法》《四川省〈中华人民共和国文物保护法〉实施办法》等法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0dc2fec6ae05_1 : Rule :=
  ⟨"加强大遗址的保护", "传承弘扬优秀传统文化", ["推进世界文化名城建设"], (some "根据《中华人民共和国文物保护法》《四川省〈中华人民共和国文物保护法〉实施办法》等法律、法规"), (some "结合成都市实际")⟩
theorem rule_0dc2fec6ae05_1 (e : Evidence) :
    review check_0dc2fec6ae05_1 e = .allSupported ↔ aligned check_0dc2fec6ae05_1 e :=
  allSupported_iff check_0dc2fec6ae05_1 e
example : tests check_0dc2fec6ae05_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第一条（节选）　为了保护宗教活动场所的合法权益，维护正常的宗教活动秩序，根据有关法律、法规，结合成都市实际，制定本规定。
并列立法目的与制定依据
-/
def check_6703b884312d_1 : Rule :=
  ⟨"保护宗教活动场所的合法权益", "维护正常的宗教活动秩序", [], (some "根据有关法律、法规"), (some "结合成都市实际")⟩
theorem rule_6703b884312d_1 (e : Evidence) :
    review check_6703b884312d_1 e = .allSupported ↔ aligned check_6703b884312d_1 e :=
  allSupported_iff check_6703b884312d_1 e
example : tests check_6703b884312d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第一条（节选）　为了促进城乡劳动者充分就业，实现经济发展与扩大就业相协调，促进社会和谐稳定，根据《中华人民共和国就业促进法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b038cac912cf_1 : Rule :=
  ⟨"促进城乡劳动者充分就业", "实现经济发展与扩大就业相协调", ["促进社会和谐稳定"], (some "根据《中华人民共和国就业促进法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b038cac912cf_1 (e : Evidence) :
    review check_b038cac912cf_1 e = .allSupported ↔ aligned check_b038cac912cf_1 e :=
  allSupported_iff check_b038cac912cf_1 e
example : tests check_b038cac912cf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第一条（节选）　为了加强市容和环境卫生管理，创造整洁、优美、文明、宜居的生活、工作环境，保障城乡居民身体健康，根据国务院《城市市容和环境卫生管理条例》《四川省城乡环境综合治理条例》等有关法律、法规的规定，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_20990d653258_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "创造整洁、优美、文明、宜居的生活、工作环境", ["保障城乡居民身体健康"], (some "根据国务院《城市市容和环境卫生管理条例》《四川省城乡环境综合治理条例》等有关法律、法规的规定"), (some "结合成都市实际")⟩
theorem rule_20990d653258_1 (e : Evidence) :
    review check_20990d653258_1 e = .allSupported ↔ aligned check_20990d653258_1 e :=
  allSupported_iff check_20990d653258_1 e
example : tests check_20990d653258_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第一条（节选）　为了加强市政工程设施管理，保障设施完好、安全运行，提升城市品质，促进美丽宜居公园城市建设，根据相关法律法规的规定，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9d62371b0773_1 : Rule :=
  ⟨"加强市政工程设施管理", "保障设施完好、安全运行", ["提升城市品质", "促进美丽宜居公园城市建设"], (some "根据相关法律法规的规定"), (some "结合成都市实际")⟩
theorem rule_9d62371b0773_1 (e : Evidence) :
    review check_9d62371b0773_1 e = .allSupported ↔ aligned check_9d62371b0773_1 e :=
  allSupported_iff check_9d62371b0773_1 e
example : tests check_9d62371b0773_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第一条（节选）　为了加强建筑垃圾处置管理，保护和改善城乡环境，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《四川省（中华人民共和国道路交通安全法）实施办法》和《四川省城乡环境综合治理条例》等法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_56daf865b7ca_1 : Rule :=
  ⟨"加强建筑垃圾处置管理", "保护和改善城乡环境", ["促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《四川省（中华人民共和国道路交通安全法）实施办法》和《四川省城乡环境综合治理条例》等法律、法规"), (some "结合成都市实际")⟩
theorem rule_56daf865b7ca_1 (e : Evidence) :
    review check_56daf865b7ca_1 e = .allSupported ↔ aligned check_56daf865b7ca_1 e :=
  allSupported_iff check_56daf865b7ca_1 e
example : tests check_56daf865b7ca_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第一条（节选）　为了规范建设施工现场管理，提高文明施工水平，确保工程质量和施工安全，减少对周边环境的不利影响，根据《中华人民共和国建筑法》、《四川省建筑管理条例》和《四川省城乡环境综合治理条例》等相关法律法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d299359a93b4_1 : Rule :=
  ⟨"规范建设施工现场管理", "提高文明施工水平", ["确保工程质量和施工安全", "减少对周边环境的不利影响"], (some "根据《中华人民共和国建筑法》、《四川省建筑管理条例》和《四川省城乡环境综合治理条例》等相关法律法规"), (some "结合成都市实际")⟩
theorem rule_d299359a93b4_1 (e : Evidence) :
    review check_d299359a93b4_1 e = .allSupported ↔ aligned check_d299359a93b4_1 e :=
  allSupported_iff check_d299359a93b4_1 e
example : tests check_d299359a93b4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490
原文节选
第一条（节选）　为了促进和规范志愿服务活动，维护志愿者组织和志愿者的合法权益，根据宪法和有关法律的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f8cb3d6c8e7b_1 : Rule :=
  ⟨"促进和规范志愿服务活动", "维护志愿者组织和志愿者的合法权益", [], (some "根据宪法和有关法律的规定"), (some "结合本市实际")⟩
theorem rule_f8cb3d6c8e7b_1 (e : Evidence) :
    review check_f8cb3d6c8e7b_1 e = .allSupported ↔ aligned check_f8cb3d6c8e7b_1 e :=
  allSupported_iff check_f8cb3d6c8e7b_1 e
example : tests check_f8cb3d6c8e7b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第一条（节选）　为了保障城乡房屋使用安全，维护自然人、法人和其他组织的人身、财产安全，根据《中华人民共和国民法典》《中华人民共和国建筑法》等法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fdf4e9e1e583_1 : Rule :=
  ⟨"保障城乡房屋使用安全", "维护自然人、法人和其他组织的人身、财产安全", [], (some "根据《中华人民共和国民法典》《中华人民共和国建筑法》等法律、法规"), (some "结合成都市实际")⟩
theorem rule_fdf4e9e1e583_1 (e : Evidence) :
    review check_fdf4e9e1e583_1 e = .allSupported ↔ aligned check_fdf4e9e1e583_1 e :=
  allSupported_iff check_fdf4e9e1e583_1 e
example : tests check_fdf4e9e1e583_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2762394002
原文节选
第一条（节选）　为了加强对摩托车的管理，维护道路交通秩序，保障道路交通安全与畅通，保护公民人身和财产安全，根据《中华人民共和国道路交通安全法》和有关法律、法规，结合成都市实际，制定本规定。
并列立法目的与制定依据
-/
def check_e4e65d7c4a9f_1 : Rule :=
  ⟨"加强对摩托车的管理", "维护道路交通秩序", ["保障道路交通安全与畅通", "保护公民人身和财产安全"], (some "根据《中华人民共和国道路交通安全法》和有关法律、法规"), (some "结合成都市实际")⟩
theorem rule_e4e65d7c4a9f_1 (e : Evidence) :
    review check_e4e65d7c4a9f_1 e = .allSupported ↔ aligned check_e4e65d7c4a9f_1 e :=
  allSupported_iff check_e4e65d7c4a9f_1 e
example : tests check_e4e65d7c4a9f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文节选
第一条（节选）　为了加强数据保护、管理和开发利用，发挥数据要素作用，推动智慧蓉城建设，促进高质量发展，根据《中华人民共和国数据安全法》《中华人民共和国个人信息保护法》《四川省数据条例》等法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d102e837a934_1 : Rule :=
  ⟨"加强数据保护、管理和开发利用", "发挥数据要素作用", ["推动智慧蓉城建设", "促进高质量发展"], (some "根据《中华人民共和国数据安全法》《中华人民共和国个人信息保护法》《四川省数据条例》等法律、法规"), (some "结合成都市实际")⟩
theorem rule_d102e837a934_1 (e : Evidence) :
    review check_d102e837a934_1 e = .allSupported ↔ aligned check_d102e837a934_1 e :=
  allSupported_iff check_d102e837a934_1 e
example : tests check_d102e837a934_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文节选
第一条（节选）　为了加强文物的保护管理，促进世界文化名城建设，发展天府文化，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《四川省〈中华人民共和国文物保护法〉实施办法》等法律法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_188a14e6b874_1 : Rule :=
  ⟨"加强文物的保护管理", "促进世界文化名城建设", ["发展天府文化"], (some "根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《四川省〈中华人民共和国文物保护法〉实施办法》等法律法规"), (some "结合成都市实际")⟩
theorem rule_188a14e6b874_1 (e : Evidence) :
    review check_188a14e6b874_1 e = .allSupported ↔ aligned check_188a14e6b874_1 e :=
  allSupported_iff check_188a14e6b874_1 e
example : tests check_188a14e6b874_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市智慧蓉城促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245e68197454
原文节选
第一条（节选）　为了落实数字中国战略，推进城市数字化转型、智慧化发展，更好服务城市高质量发展、高效能治理、高品质生活，根据有关法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ebf144c54044_1 : Rule :=
  ⟨"落实数字中国战略", "推进城市数字化转型、智慧化发展", ["更好服务城市高质量发展、高效能治理、高品质生活"], (some "根据有关法律、法规"), (some "结合成都市实际")⟩
theorem rule_ebf144c54044_1 (e : Evidence) :
    review check_ebf144c54044_1 e = .allSupported ↔ aligned check_ebf144c54044_1 e :=
  allSupported_iff check_ebf144c54044_1 e
example : tests check_ebf144c54044_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第一条（节选）　为了防止和避免发生导致未成年人伤亡的人身安全事故或事件，保护未成年人的人身安全，根据《中华人民共和国未成年人保护法》等法律法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_999769ae7558_1 : Rule :=
  ⟨"防止和避免发生导致未成年人伤亡的人身安全事故或事件", "保护未成年人的人身安全", [], (some "根据《中华人民共和国未成年人保护法》等法律法规"), (some "结合成都市实际")⟩
theorem rule_999769ae7558_1 (e : Evidence) :
    review check_999769ae7558_1 e = .allSupported ↔ aligned check_999769ae7558_1 e :=
  allSupported_iff check_999769ae7558_1 e
example : tests check_999769ae7558_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文节选
第一条（节选）　为了防治水污染，保护和改善水生态环境，维护公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》等法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_709a0cf85ff7_1 : Rule :=
  ⟨"防治水污染", "保护和改善水生态环境", ["维护公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》等法律、法规"), (some "结合成都市实际")⟩
theorem rule_709a0cf85ff7_1 (e : Evidence) :
    review check_709a0cf85ff7_1 e = .allSupported ↔ aligned check_709a0cf85ff7_1 e :=
  allSupported_iff check_709a0cf85ff7_1 e
example : tests check_709a0cf85ff7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142c2e0a86
原文节选
第一条（节选）　为了加强水资源管理，合理开发、利用、节约和保护水资源，实现水资源可持续利用，适应经济社会发展和生态建设的需要，根据《中华人民共和国水法》等有关法律、法规的规定，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a0564e1806c3_1 : Rule :=
  ⟨"加强水资源管理", "合理开发、利用、节约和保护水资源", ["实现水资源可持续利用", "适应经济社会发展和生态建设的需要"], (some "根据《中华人民共和国水法》等有关法律、法规的规定"), (some "结合成都市实际")⟩
theorem rule_a0564e1806c3_1 (e : Evidence) :
    review check_a0564e1806c3_1 e = .allSupported ↔ aligned check_a0564e1806c3_1 e :=
  allSupported_iff check_a0564e1806c3_1 e
example : tests check_a0564e1806c3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d798569f
原文节选
第一条（节选）　为了加强法制宣传教育工作，提高公民的法律素质，提高全社会的法治化水平，加快依法治市进程，根据有关法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f7b7ac4345d5_1 : Rule :=
  ⟨"加强法制宣传教育工作", "提高公民的法律素质", ["提高全社会的法治化水平", "加快依法治市进程"], (some "根据有关法律、法规"), (some "结合成都市实际")⟩
theorem rule_f7b7ac4345d5_1 (e : Evidence) :
    review check_f7b7ac4345d5_1 e = .allSupported ↔ aligned check_f7b7ac4345d5_1 e :=
  allSupported_iff check_f7b7ac4345d5_1 e
example : tests check_f7b7ac4345d5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第一条（节选）　为了保障经济困难公民和其他符合法定条件的当事人获得必要的法律服务，规范和促进法律援助工作，根据国务院《法律援助条例》《四川省法律援助条例》等规定，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_05f22fa19209_1 : Rule :=
  ⟨"保障经济困难公民和其他符合法定条件的当事人获得必要的法律服务", "规范和促进法律援助工作", [], (some "根据国务院《法律援助条例》《四川省法律援助条例》等规定"), (some "结合成都市实际")⟩
theorem rule_05f22fa19209_1 (e : Evidence) :
    review check_05f22fa19209_1 e = .allSupported ↔ aligned check_05f22fa19209_1 e :=
  allSupported_iff check_05f22fa19209_1 e
example : tests check_05f22fa19209_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》、《四川省消防条例》等法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1fe73089caaf_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《四川省消防条例》等法律、法规"), (some "结合成都市实际")⟩
theorem rule_1fe73089caaf_1 (e : Evidence) :
    review check_1fe73089caaf_1 e = .allSupported ↔ aligned check_1fe73089caaf_1 e :=
  allSupported_iff check_1fe73089caaf_1 e
example : tests check_1fe73089caaf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文节选
第一条（节选）　为加强烟草专卖管理，维护消费者和经营者合法权益，根据《中华人民共和国烟草专卖法》、《中华人民共和国烟草专卖法实施条例》和《四川省烟草专卖管理条例》等法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ccabcc784b16_1 : Rule :=
  ⟨"加强烟草专卖管理", "维护消费者和经营者合法权益", [], (some "根据《中华人民共和国烟草专卖法》、《中华人民共和国烟草专卖法实施条例》和《四川省烟草专卖管理条例》等法律、法规"), (some "结合成都市实际")⟩
theorem rule_ccabcc784b16_1 (e : Evidence) :
    review check_ccabcc784b16_1 e = .allSupported ↔ aligned check_ccabcc784b16_1 e :=
  allSupported_iff check_ccabcc784b16_1 e
example : tests check_ccabcc784b16_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，规范燃气市场经营秩序，维护燃气用户和燃气经营者的合法权益，促进燃气事业的发展，保障公民人身、财产安全和公共安全，根据《城镇燃气管理条例》以及有关法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4188d2d5268c_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应", ["规范燃气市场经营秩序", "维护燃气用户和燃气经营者的合法权益", "促进燃气事业的发展", "保障公民人身、财产安全和公共安全"], (some "根据《城镇燃气管理条例》以及有关法律、法规"), (some "结合成都市实际")⟩
theorem rule_4188d2d5268c_1 (e : Evidence) :
    review check_4188d2d5268c_1 e = .allSupported ↔ aligned check_4188d2d5268c_1 e :=
  allSupported_iff check_4188d2d5268c_1 e
example : tests check_4188d2d5268c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第一条（节选）　为了规范物业管理活动，保障物业依法、安全、文明、有序使用，维护业主、物业服务人等物业管理各方的合法权益，建设和谐宜居的高品质生活和工作环境，根据《中华人民共和国民法典》《物业管理条例》《四川省物业管理条例》等法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_82d30cd49249_1 : Rule :=
  ⟨"规范物业管理活动", "保障物业依法、安全、文明、有序使用", ["维护业主、物业服务人等物业管理各方的合法权益", "建设和谐宜居的高品质生活和工作环境"], (some "根据《中华人民共和国民法典》《物业管理条例》《四川省物业管理条例》等法律、法规"), (some "结合成都市实际")⟩
theorem rule_82d30cd49249_1 (e : Evidence) :
    review check_82d30cd49249_1 e = .allSupported ↔ aligned check_82d30cd49249_1 e :=
  allSupported_iff check_82d30cd49249_1 e
example : tests check_82d30cd49249_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第一条（节选）　为了加强环城生态区保护，规范环城生态区规划、建设和管理，推进世界生态田园城市建设，根据《中华人民共和国生态环境法典》、《中华人民共和国城乡规划法》和《中华人民共和国土地管理法》等法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ab30fc61aa5b_1 : Rule :=
  ⟨"加强环城生态区保护", "规范环城生态区规划、建设和管理", ["推进世界生态田园城市建设"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国城乡规划法》和《中华人民共和国土地管理法》等法律、法规"), (some "结合成都市实际")⟩
theorem rule_ab30fc61aa5b_1 (e : Evidence) :
    review check_ab30fc61aa5b_1 e = .allSupported ↔ aligned check_ab30fc61aa5b_1 e :=
  allSupported_iff check_ab30fc61aa5b_1 e
example : tests check_ab30fc61aa5b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第一条（节选）　为了加强生活垃圾管理，实行生活垃圾分类制度，改善人居环境，保障公众健康，维护生态安全，建设践行新发展理念的公园城市示范区，根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》、《城市市容和环境卫生管理条例》等法律法规的规定，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2a90d6335968_1 : Rule :=
  ⟨"加强生活垃圾管理", "实行生活垃圾分类制度", ["改善人居环境", "保障公众健康", "维护生态安全", "建设践行新发展理念的公园城市示范区"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》、《城市市容和环境卫生管理条例》等法律法规的规定"), (some "结合成都市实际")⟩
theorem rule_2a90d6335968_1 (e : Evidence) :
    review check_2a90d6335968_1 e = .allSupported ↔ aligned check_2a90d6335968_1 e :=
  allSupported_iff check_2a90d6335968_1 e
example : tests check_2a90d6335968_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第一条（节选）　为了推动社区发展治理，促进城市治理体系和治理能力现代化，建设践行新发展理念的公园城市示范区，根据《中华人民共和国城市居民委员会组织法》《中华人民共和国村民委员会组织法》等有关法律法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_67152250d4cb_1 : Rule :=
  ⟨"推动社区发展治理", "促进城市治理体系和治理能力现代化", ["建设践行新发展理念的公园城市示范区"], (some "根据《中华人民共和国城市居民委员会组织法》《中华人民共和国村民委员会组织法》等有关法律法规"), (some "结合成都市实际")⟩
theorem rule_67152250d4cb_1 (e : Evidence) :
    review check_67152250d4cb_1 e = .allSupported ↔ aligned check_67152250d4cb_1 e :=
  allSupported_iff check_67152250d4cb_1 e
example : tests check_67152250d4cb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第一条（节选）　为了促进社区教育发展，满足社区居民终身学习需求，促进人的全面发展，推进城乡社区建设和治理，根据《中华人民共和国教育法》等有关法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_946588ca726c_1 : Rule :=
  ⟨"促进社区教育发展", "满足社区居民终身学习需求", ["促进人的全面发展", "推进城乡社区建设和治理"], (some "根据《中华人民共和国教育法》等有关法律、法规"), (some "结合成都市实际")⟩
theorem rule_946588ca726c_1 (e : Evidence) :
    review check_946588ca726c_1 e = .allSupported ↔ aligned check_946588ca726c_1 e :=
  allSupported_iff check_946588ca726c_1 e
example : tests check_946588ca726c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第一条（节选）　为了加快实施创新驱动发展战略，建设国家创新型城市，推动经济社会发展，根据《中华人民共和国科学技术进步法》《四川省科学技术进步条例》等法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dc9e860d555c_1 : Rule :=
  ⟨"加快实施创新驱动发展战略", "建设国家创新型城市", ["推动经济社会发展"], (some "根据《中华人民共和国科学技术进步法》《四川省科学技术进步条例》等法律、法规"), (some "结合成都市实际")⟩
theorem rule_dc9e860d555c_1 (e : Evidence) :
    review check_dc9e860d555c_1 e = .allSupported ↔ aligned check_dc9e860d555c_1 e :=
  allSupported_iff check_dc9e860d555c_1 e
example : tests check_dc9e860d555c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第一条（节选）　为了深入实施创新驱动发展战略，建设具有全国影响力的科技创新中心，根据《中华人民共和国科学技术进步法》等法律法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_74e310a9e7a9_1 : Rule :=
  ⟨"深入实施创新驱动发展战略", "建设具有全国影响力的科技创新中心", [], (some "根据《中华人民共和国科学技术进步法》等法律法规"), (some "结合成都市实际")⟩
theorem rule_74e310a9e7a9_1 (e : Evidence) :
    review check_74e310a9e7a9_1 e = .allSupported ↔ aligned check_74e310a9e7a9_1 e :=
  allSupported_iff check_74e310a9e7a9_1 e
example : tests check_74e310a9e7a9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文节选
第一条（节选）　为了建设践行新发展理念的公园城市示范区，推动城市高质量发展，满足人民日益增长的美好生活需要，根据《中华人民共和国生态环境法典》、《中华人民共和国城乡规划法》、《中华人民共和国森林法》、《城市绿化条例》、《四川省城乡规划条例》等法律法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_959632bbfd68_1 : Rule :=
  ⟨"建设践行新发展理念的公园城市示范区", "推动城市高质量发展", ["满足人民日益增长的美好生活需要"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国城乡规划法》、《中华人民共和国森林法》、《城市绿化条例》、《四川省城乡规划条例》等法律法规"), (some "结合成都市实际")⟩
theorem rule_959632bbfd68_1 (e : Evidence) :
    review check_959632bbfd68_1 e = .allSupported ↔ aligned check_959632bbfd68_1 e :=
  allSupported_iff check_959632bbfd68_1 e
example : tests check_959632bbfd68_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文节选
第一条（节选）　为了合理利用、节约和保护水资源，建设节水型社会，保障经济社会的可持续发展，根据《中华人民共和国水法》等有关法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_62f076ed3d17_1 : Rule :=
  ⟨"合理利用、节约和保护水资源", "建设节水型社会", ["保障经济社会的可持续发展"], (some "根据《中华人民共和国水法》等有关法律、法规"), (some "结合成都市实际")⟩
theorem rule_62f076ed3d17_1 (e : Evidence) :
    review check_62f076ed3d17_1 e = .allSupported ↔ aligned check_62f076ed3d17_1 e :=
  allSupported_iff check_62f076ed3d17_1 e
example : tests check_62f076ed3d17_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文节选
第一条（节选）　为了加强计量监督管理，保障国家计量单位制的统一和量值的准确可靠，维护经济秩序，保障公民、法人和其他组织的合法权益，根据《中华人民共和国计量法》等法律、法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0cf9e7f12707_1 : Rule :=
  ⟨"加强计量监督管理", "保障国家计量单位制的统一和量值的准确可靠", ["维护经济秩序", "保障公民、法人和其他组织的合法权益"], (some "根据《中华人民共和国计量法》等法律、法规"), (some "结合成都市实际")⟩
theorem rule_0cf9e7f12707_1 (e : Evidence) :
    review check_0cf9e7f12707_1 e = .allSupported ↔ aligned check_0cf9e7f12707_1 e :=
  allSupported_iff check_0cf9e7f12707_1 e
example : tests check_0cf9e7f12707_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31
原文节选
第一条（节选）　为了保障邮政普遍服务，提高快递服务质量，保护用户合法权益，促进邮政快递业高质量发展，根据《中华人民共和国邮政法》《快递暂行条例》《四川省邮政条例》等法律法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a05e978f9e4b_1 : Rule :=
  ⟨"保障邮政普遍服务", "提高快递服务质量", ["保护用户合法权益", "促进邮政快递业高质量发展"], (some "根据《中华人民共和国邮政法》《快递暂行条例》《四川省邮政条例》等法律法规"), (some "结合成都市实际")⟩
theorem rule_a05e978f9e4b_1 (e : Evidence) :
    review check_a05e978f9e4b_1 e = .allSupported ↔ aligned check_a05e978f9e4b_1 e :=
  allSupported_iff check_a05e978f9e4b_1 e
example : tests check_a05e978f9e4b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第一条（节选）　为了加强本市都江堰灌区保护，促进都江堰灌区经济与社会绿色、生态、可持续发展，建设全面体现新发展理念的城市和美丽宜居公园城市，根据《中华人民共和国生态环境法典》、《四川省都江堰水利工程管理条例》等法律法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_54ccddac04ca_1 : Rule :=
  ⟨"加强本市都江堰灌区保护", "促进都江堰灌区经济与社会绿色、生态、可持续发展", ["建设全面体现新发展理念的城市和美丽宜居公园城市"], (some "根据《中华人民共和国生态环境法典》、《四川省都江堰水利工程管理条例》等法律法规"), (some "结合成都市实际")⟩
theorem rule_54ccddac04ca_1 (e : Evidence) :
    review check_54ccddac04ca_1 e = .allSupported ↔ aligned check_54ccddac04ca_1 e :=
  allSupported_iff check_54ccddac04ca_1 e
example : tests check_54ccddac04ca_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第一条（节选）　为了加强非机动车管理，预防和减少安全事故，保障城乡居民生命财产安全，提高超大城市治理能力和公园城市示范区品质，根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》《中华人民共和国消防法》《中华人民共和国道路交通安全法实施条例》等法律法规的规定，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_096caa27ca8f_1 : Rule :=
  ⟨"加强非机动车管理", "预防和减少安全事故", ["保障城乡居民生命财产安全", "提高超大城市治理能力和公园城市示范区品质"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》《中华人民共和国消防法》《中华人民共和国道路交通安全法实施条例》等法律法规的规定"), (some "结合成都市实际")⟩
theorem rule_096caa27ca8f_1 (e : Evidence) :
    review check_096caa27ca8f_1 e = .allSupported ↔ aligned check_096caa27ca8f_1 e :=
  allSupported_iff check_096caa27ca8f_1 e
example : tests check_096caa27ca8f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文节选
第一条（节选）　为保障食用农产品的质量安全，维护公众身体健康，促进农业和农村经济发展，根据《中华人民共和国农产品质量安全法》等有关法律、法规的规定，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1c42001855f0_1 : Rule :=
  ⟨"保障食用农产品的质量安全", "维护公众身体健康", ["促进农业和农村经济发展"], (some "根据《中华人民共和国农产品质量安全法》等有关法律、法规的规定"), (some "结合成都市实际")⟩
theorem rule_1c42001855f0_1 (e : Evidence) :
    review check_1c42001855f0_1 e = .allSupported ↔ aligned check_1c42001855f0_1 e :=
  allSupported_iff check_1c42001855f0_1 e
example : tests check_1c42001855f0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水安全和城乡居民身体健康，促进经济和社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《四川省饮用水水源保护管理条例》等法律、法规的规定，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_316db6803b46_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全和城乡居民身体健康", ["促进经济和社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《四川省饮用水水源保护管理条例》等法律、法规的规定"), (some "结合成都市实际")⟩
theorem rule_316db6803b46_1 (e : Evidence) :
    review check_316db6803b46_1 e = .allSupported ↔ aligned check_316db6803b46_1 e :=
  allSupported_iff check_316db6803b46_1 e
example : tests check_316db6803b46_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文节选
第一条（节选）　为了加强成都市龙泉山城市森林公园（以下简称城市森林公园）生态保护，实现自然资源持久保育和合理利用，高质量建设全面体现新发展理念的城市，根据《中华人民共和国生态环境法典》、《中华人民共和国森林法》、《中华人民共和国城乡规划法》等法律法规，结合成都市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e581c3678186_1 : Rule :=
  ⟨"加强成都市龙泉山城市森林公园（以下简称城市森林公园）生态保护", "实现自然资源持久保育和合理利用", ["高质量建设全面体现新发展理念的城市"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国森林法》、《中华人民共和国城乡规划法》等法律法规"), (some "结合成都市实际")⟩
theorem rule_e581c3678186_1 (e : Evidence) :
    review check_e581c3678186_1 e = .allSupported ↔ aligned check_e581c3678186_1 e :=
  allSupported_iff check_e581c3678186_1 e
example : tests check_e581c3678186_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
