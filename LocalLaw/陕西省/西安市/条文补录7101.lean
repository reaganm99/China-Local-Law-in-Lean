import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第一条（节选）　为了加强西安历史文化名城的保护利用，继承和弘扬优秀历史文化遗产，促进历史文化保护传承与城乡建设融合发展，根据《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》、《陕西省历史文化名城名镇名村保护条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d27836e9ba4b_1 : Rule :=
  ⟨"加强西安历史文化名城的保护利用", "继承和弘扬优秀历史文化遗产", ["促进历史文化保护传承与城乡建设融合发展"], (some "根据《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》、《陕西省历史文化名城名镇名村保护条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_d27836e9ba4b_1 (e : Evidence) :
    review check_d27836e9ba4b_1 e = .allSupported ↔ aligned check_d27836e9ba4b_1 e :=
  allSupported_iff check_d27836e9ba4b_1 e
example : tests check_d27836e9ba4b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第一条（节选）　为促进中等职业教育的发展，提高劳动者素质，适应现代化建设和社会主义市场经济发展的需要，根据《中华人民共和国职业教育法》《陕西省实施〈中华人民共和国职业教育法〉办法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ab9b3469abc2_1 : Rule :=
  ⟨"促进中等职业教育的发展", "提高劳动者素质", ["适应现代化建设和社会主义市场经济发展的需要"], (some "根据《中华人民共和国职业教育法》《陕西省实施〈中华人民共和国职业教育法〉办法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_ab9b3469abc2_1 (e : Evidence) :
    review check_ab9b3469abc2_1 e = .allSupported ↔ aligned check_ab9b3469abc2_1 e :=
  allSupported_iff check_ab9b3469abc2_1 e
example : tests check_ab9b3469abc2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第一条（节选）　为了加强企业民主管理，保障职工依法行使民主权利，构建和谐稳定劳动关系，促进企业科学发展，根据《中华人民共和国劳动法》《中华人民共和国工会法》《中华人民共和国公司法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fbb1087d55a0_1 : Rule :=
  ⟨"加强企业民主管理", "保障职工依法行使民主权利", ["构建和谐稳定劳动关系", "促进企业科学发展"], (some "根据《中华人民共和国劳动法》《中华人民共和国工会法》《中华人民共和国公司法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_fbb1087d55a0_1 (e : Evidence) :
    review check_fbb1087d55a0_1 e = .allSupported ↔ aligned check_fbb1087d55a0_1 e :=
  allSupported_iff check_fbb1087d55a0_1 e
example : tests check_fbb1087d55a0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第一条（节选）　为了加强住房公积金管理，维护住房公积金所有者的合法权益，促进城镇住房建设，提高城镇居民的居住水平，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_aa3fb0c3dd9d_1 : Rule :=
  ⟨"加强住房公积金管理", "维护住房公积金所有者的合法权益", ["促进城镇住房建设", "提高城镇居民的居住水平"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_aa3fb0c3dd9d_1 (e : Evidence) :
    review check_aa3fb0c3dd9d_1 e = .allSupported ↔ aligned check_aa3fb0c3dd9d_1 e :=
  allSupported_iff check_aa3fb0c3dd9d_1 e
example : tests check_aa3fb0c3dd9d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
原文节选
第一条（节选）　为发展体育事业，规范体育经营活动，保护体育活动的经营者、消费者的合法权益，根据《中华人民共和国体育法》、《全民健身条例》及有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_70f79fc066e5_1 : Rule :=
  ⟨"发展体育事业", "规范体育经营活动", ["保护体育活动的经营者、消费者的合法权益"], (some "根据《中华人民共和国体育法》、《全民健身条例》及有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_70f79fc066e5_1 (e : Evidence) :
    review check_70f79fc066e5_1 e = .allSupported ↔ aligned check_70f79fc066e5_1 e :=
  allSupported_iff check_70f79fc066e5_1 e
example : tests check_70f79fc066e5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第一条（节选）　为保护消费者的合法权益，维护社会经济秩序，促进社会主义市场经济发展，根据《中华人民共和国消费者权益保护法》《陕西省消费者权益保护条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7193f0a2cdcc_1 : Rule :=
  ⟨"保护消费者的合法权益", "维护社会经济秩序", ["促进社会主义市场经济发展"], (some "根据《中华人民共和国消费者权益保护法》《陕西省消费者权益保护条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7193f0a2cdcc_1 (e : Evidence) :
    review check_7193f0a2cdcc_1 e = .allSupported ↔ aligned check_7193f0a2cdcc_1 e :=
  allSupported_iff check_7193f0a2cdcc_1 e
example : tests check_7193f0a2cdcc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第一条（节选）　为了促进公共汽车客运事业发展，规范公共汽车客运市场秩序，保障运营安全，提高服务质量，保护当事人合法权益，方便公众日常出行，依据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_deb1de553f84_1 : Rule :=
  ⟨"促进公共汽车客运事业发展", "规范公共汽车客运市场秩序", ["保障运营安全", "提高服务质量", "保护当事人合法权益", "方便公众日常出行"], (some "依据有关法律法规"), (some "结合本市实际")⟩
theorem rule_deb1de553f84_1 (e : Evidence) :
    review check_deb1de553f84_1 e = .allSupported ↔ aligned check_deb1de553f84_1 e :=
  allSupported_iff check_deb1de553f84_1 e
example : tests check_deb1de553f84_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第一条（节选）　为了促进公园事业健康发展，改善城市生态和人居环境，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_429505fb179b_1 : Rule :=
  ⟨"促进公园事业健康发展", "改善城市生态和人居环境", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_429505fb179b_1 (e : Evidence) :
    review check_429505fb179b_1 e = .allSupported ↔ aligned check_429505fb179b_1 e :=
  allSupported_iff check_429505fb179b_1 e
example : tests check_429505fb179b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第一条（节选）　为了应对人口老龄化，满足老年人养老服务需求，完善养老服务体系，促进养老服务事业健康发展，根据《中华人民共和国老年人权益保障法》《陕西省实施〈中华人民共和国老年人权益保障法〉办法》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9d9c457ca49c_1 : Rule :=
  ⟨"应对人口老龄化", "满足老年人养老服务需求", ["完善养老服务体系", "促进养老服务事业健康发展"], (some "根据《中华人民共和国老年人权益保障法》《陕西省实施〈中华人民共和国老年人权益保障法〉办法》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_9d9c457ca49c_1 (e : Evidence) :
    review check_9d9c457ca49c_1 e = .allSupported ↔ aligned check_9d9c457ca49c_1 e :=
  allSupported_iff check_9d9c457ca49c_1 e
example : tests check_9d9c457ca49c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第一条（节选）　为了加强本市出租汽车行业管理，提高出租汽车服务质量，保障乘客、经营者、驾驶员及其从业人员的合法权益，根据有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_64a2967834fa_1 : Rule :=
  ⟨"加强本市出租汽车行业管理", "提高出租汽车服务质量", ["保障乘客、经营者、驾驶员及其从业人员的合法权益"], (some "根据有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_64a2967834fa_1 (e : Evidence) :
    review check_64a2967834fa_1 e = .allSupported ↔ aligned check_64a2967834fa_1 e :=
  allSupported_iff check_64a2967834fa_1 e
example : tests check_64a2967834fa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文节选
第一条（节选）　为了加强古树名木的保护管理，维护西安历史文化名城风貌，促进生态环境和经济社会协调发展，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_61d81efdf0f2_1 : Rule :=
  ⟨"加强古树名木的保护管理", "维护西安历史文化名城风貌", ["促进生态环境和经济社会协调发展"], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_61d81efdf0f2_1 (e : Evidence) :
    review check_61d81efdf0f2_1 e = .allSupported ↔ aligned check_61d81efdf0f2_1 e :=
  allSupported_iff check_61d81efdf0f2_1 e
example : tests check_61d81efdf0f2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
原文节选
第一条（节选）　为了加强对周丰镐、秦阿房宫、汉长安城和唐大明宫遗址（以下称遗址）的保护管理，继承历史文化遗产，发挥文物在社会主义建设中的作用，根据《中华人民共和国文物保护法》及有关法律、法规的规定，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_ae25c5f531da_1 : Rule :=
  ⟨"加强对周丰镐、秦阿房宫、汉长安城和唐大明宫遗址（以下称遗址）的保护管理", "继承历史文化遗产", ["发挥文物在社会主义建设中的作用"], (some "根据《中华人民共和国文物保护法》及有关法律、法规的规定"), (some "结合实际")⟩
theorem rule_ae25c5f531da_1 (e : Evidence) :
    review check_ae25c5f531da_1 e = .allSupported ↔ aligned check_ae25c5f531da_1 e :=
  allSupported_iff check_ae25c5f531da_1 e
example : tests check_ae25c5f531da_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第一条（节选）　为了加强地下水保护和管理，防治地下水超采和污染，保障地下水质量和可持续利用，推进生态文明建设，根据《中华人民共和国水法》、国务院《地下水管理条例》和《陕西省地下水条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c565a1d273ee_1 : Rule :=
  ⟨"加强地下水保护和管理", "防治地下水超采和污染", ["保障地下水质量和可持续利用", "推进生态文明建设"], (some "根据《中华人民共和国水法》、国务院《地下水管理条例》和《陕西省地下水条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_c565a1d273ee_1 (e : Evidence) :
    review check_c565a1d273ee_1 e = .allSupported ↔ aligned check_c565a1d273ee_1 e :=
  allSupported_iff check_c565a1d273ee_1 e
example : tests check_c565a1d273ee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《陕西省地方立法条例》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3c64ec771c33_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《陕西省地方立法条例》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_3c64ec771c33_1 (e : Evidence) :
    review check_3c64ec771c33_1 e = .allSupported ↔ aligned check_3c64ec771c33_1 e :=
  allSupported_iff check_3c64ec771c33_1 e
example : tests check_3c64ec771c33_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第一条（节选）　为了加强城乡建设档案管理，保护和利用城乡建设档案，发挥城乡建设档案在城乡规划、建设和管理中的作用，根据《中华人民共和国档案法》、《建设工程质量管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9c186aef0df5_1 : Rule :=
  ⟨"加强城乡建设档案管理", "保护和利用城乡建设档案", ["发挥城乡建设档案在城乡规划、建设和管理中的作用"], (some "根据《中华人民共和国档案法》、《建设工程质量管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9c186aef0df5_1 (e : Evidence) :
    review check_9c186aef0df5_1 e = .allSupported ↔ aligned check_9c186aef0df5_1 e :=
  allSupported_iff check_9c186aef0df5_1 e
example : tests check_9c186aef0df5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第一条（节选）　为加强城乡规划管理，统筹城乡空间布局，保护生态资源，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》、《陕西省城乡规划条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c9ea1e6622f2_1 : Rule :=
  ⟨"加强城乡规划管理", "统筹城乡空间布局", ["保护生态资源", "改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》、《陕西省城乡规划条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_c9ea1e6622f2_1 (e : Evidence) :
    review check_c9ea1e6622f2_1 e = .allSupported ↔ aligned check_c9ea1e6622f2_1 e :=
  allSupported_iff check_c9ea1e6622f2_1 e
example : tests check_c9ea1e6622f2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第一条（节选）　为了规范城市供水用水活动，保障城市供水用水安全，维护供水企业和用户的合法权益，根据《中华人民共和国水法》《城市供水条例》《陕西省城乡供水用水条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ae05c865e4a8_1 : Rule :=
  ⟨"规范城市供水用水活动", "保障城市供水用水安全", ["维护供水企业和用户的合法权益"], (some "根据《中华人民共和国水法》《城市供水条例》《陕西省城乡供水用水条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_ae05c865e4a8_1 (e : Evidence) :
    review check_ae05c865e4a8_1 e = .allSupported ↔ aligned check_ae05c865e4a8_1 e :=
  allSupported_iff check_ae05c865e4a8_1 e
example : tests check_ae05c865e4a8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第一条（节选）　为了加强本市城市市容和环境卫生管理，创造清洁、优美的城市工作和生活环境，保障人民的身体健康，根据国务院《城市市容和环境卫生管理条例》及有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1ea097c8c981_1 : Rule :=
  ⟨"加强本市城市市容和环境卫生管理", "创造清洁、优美的城市工作和生活环境", ["保障人民的身体健康"], (some "根据国务院《城市市容和环境卫生管理条例》及有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_1ea097c8c981_1 (e : Evidence) :
    review check_1ea097c8c981_1 e = .allSupported ↔ aligned check_1ea097c8c981_1 e :=
  allSupported_iff check_1ea097c8c981_1 e
example : tests check_1ea097c8c981_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第一条（节选）　为了加强房屋使用安全管理，保障人身财产安全，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6308d9e71cf0_1 : Rule :=
  ⟨"加强房屋使用安全管理", "保障人身财产安全", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6308d9e71cf0_1 (e : Evidence) :
    review check_6308d9e71cf0_1 e = .allSupported ↔ aligned check_6308d9e71cf0_1 e :=
  allSupported_iff check_6308d9e71cf0_1 e
example : tests check_6308d9e71cf0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第一条（节选）　为加强城市房屋租赁管理，维护房产市场秩序，保障房屋租赁当事人的合法权益，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_43c3ff0b4ddb_1 : Rule :=
  ⟨"加强城市房屋租赁管理", "维护房产市场秩序", ["保障房屋租赁当事人的合法权益"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_43c3ff0b4ddb_1 (e : Evidence) :
    review check_43c3ff0b4ddb_1 e = .allSupported ↔ aligned check_43c3ff0b4ddb_1 e :=
  allSupported_iff check_43c3ff0b4ddb_1 e
example : tests check_43c3ff0b4ddb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第一条（节选）　为了加强城市污水处理和再生水利用管理，防治水环境污染，改善城市水环境，实现城市水资源可持续利用，依据《中华人民共和国水法》《中华人民共和国水污染防治法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c71cad8116bb_1 : Rule :=
  ⟨"加强城市污水处理和再生水利用管理", "防治水环境污染", ["改善城市水环境", "实现城市水资源可持续利用"], (some "依据《中华人民共和国水法》《中华人民共和国水污染防治法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_c71cad8116bb_1 (e : Evidence) :
    review check_c71cad8116bb_1 e = .allSupported ↔ aligned check_c71cad8116bb_1 e :=
  allSupported_iff check_c71cad8116bb_1 e
example : tests check_c71cad8116bb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第一条（节选）　为了加强城市绿化建设和管理，保护和改善生态环境，推动生态文明建设，根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b6800c02fabb_1 : Rule :=
  ⟨"加强城市绿化建设和管理", "保护和改善生态环境", ["推动生态文明建设"], (some "根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_b6800c02fabb_1 (e : Evidence) :
    review check_b6800c02fabb_1 e = .allSupported ↔ aligned check_b6800c02fabb_1 e :=
  allSupported_iff check_b6800c02fabb_1 e
example : tests check_b6800c02fabb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第一条（节选）　为了保障城市轨道交通建设顺利进行和安全运营，规范城市轨道交通管理，维护乘客的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8b2372de0ece_1 : Rule :=
  ⟨"保障城市轨道交通建设顺利进行和安全运营", "规范城市轨道交通管理", ["维护乘客的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8b2372de0ece_1 (e : Evidence) :
    review check_8b2372de0ece_1 e = .allSupported ↔ aligned check_8b2372de0ece_1 e :=
  allSupported_iff check_8b2372de0ece_1 e
example : tests check_8b2372de0ece_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第一条（节选）　为了防治城市饮用水源污染，保障人民身体健康，促进社会经济与环境协调发展，根据《中华人民共和国水污染防治法》及有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_db0e6432d667_1 : Rule :=
  ⟨"防治城市饮用水源污染", "保障人民身体健康", ["促进社会经济与环境协调发展"], (some "根据《中华人民共和国水污染防治法》及有关法律法规"), (some "结合本市实际")⟩
theorem rule_db0e6432d667_1 (e : Evidence) :
    review check_db0e6432d667_1 e = .allSupported ↔ aligned check_db0e6432d667_1 e :=
  allSupported_iff check_db0e6432d667_1 e
example : tests check_db0e6432d667_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第一条（节选）　为了明确外商投资企业和私人投资企业工会在企业中的法律地位和职责，保障其依法行使权利和履行义务，维护职工的合法权益，协调劳动关系，促进企业发展，根据《中华人民共和国工会法》和《陕西省实施〈中华人民共和国工会法〉办法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8c883f548e4a_1 : Rule :=
  ⟨"明确外商投资企业和私人投资企业工会在企业中的法律地位和职责", "保障其依法行使权利和履行义务", ["维护职工的合法权益", "协调劳动关系", "促进企业发展"], (some "根据《中华人民共和国工会法》和《陕西省实施〈中华人民共和国工会法〉办法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8c883f548e4a_1 (e : Evidence) :
    review check_8c883f548e4a_1 e = .allSupported ↔ aligned check_8c883f548e4a_1 e :=
  allSupported_iff check_8c883f548e4a_1 e
example : tests check_8c883f548e4a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第一条（节选）　为了保护和改善环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国大气污染防治法》《陕西省大气污染防治条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cb6296618fdc_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国大气污染防治法》《陕西省大气污染防治条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_cb6296618fdc_1 (e : Evidence) :
    review check_cb6296618fdc_1 e = .allSupported ↔ aligned check_cb6296618fdc_1 e :=
  allSupported_iff check_cb6296618fdc_1 e
example : tests check_cb6296618fdc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文节选
第一条（节选）　为了预防居民住宅区火灾和减少火灾危害，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》、《陕西省消防条例》等有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_077758eb21d3_1 : Rule :=
  ⟨"预防居民住宅区火灾和减少火灾危害", "保护人身、财产安全", ["维护公共安全"], (some "根据《中华人民共和国消防法》、《陕西省消防条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_077758eb21d3_1 (e : Evidence) :
    review check_077758eb21d3_1 e = .allSupported ↔ aligned check_077758eb21d3_1 e :=
  allSupported_iff check_077758eb21d3_1 e
example : tests check_077758eb21d3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文节选
第一条（节选）　为了加强工业节能管理，提高能源利用效率，推动绿色低碳循环发展，促进生态文明建设，根据《中华人民共和国节约能源法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a705fd01a9b7_1 : Rule :=
  ⟨"加强工业节能管理", "提高能源利用效率", ["推动绿色低碳循环发展", "促进生态文明建设"], (some "根据《中华人民共和国节约能源法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a705fd01a9b7_1 (e : Evidence) :
    review check_a705fd01a9b7_1 e = .allSupported ↔ aligned check_a705fd01a9b7_1 e :=
  allSupported_iff check_a705fd01a9b7_1 e
example : tests check_a705fd01a9b7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第一条（节选）　为加强市政工程设施管理，充分发挥市政工程设施的使用功能，促进经济和社会发展，根据国务院《城市道路管理条例》《城镇排水和污水处理条例》《陕西省城市市政公用设施管理条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_138cc67b1861_1 : Rule :=
  ⟨"加强市政工程设施管理", "充分发挥市政工程设施的使用功能", ["促进经济和社会发展"], (some "根据国务院《城市道路管理条例》《城镇排水和污水处理条例》《陕西省城市市政公用设施管理条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_138cc67b1861_1 (e : Evidence) :
    review check_138cc67b1861_1 e = .allSupported ↔ aligned check_138cc67b1861_1 e :=
  allSupported_iff check_138cc67b1861_1 e
example : tests check_138cc67b1861_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第一条（节选）　为了加强建筑垃圾管理，维护城市市容环境卫生，保护和改善生态环境，促进经济社会可持续发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d115a318d2bd_1 : Rule :=
  ⟨"加强建筑垃圾管理", "维护城市市容环境卫生", ["保护和改善生态环境", "促进经济社会可持续发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_d115a318d2bd_1 (e : Evidence) :
    review check_d115a318d2bd_1 e = .allSupported ↔ aligned check_d115a318d2bd_1 e :=
  allSupported_iff check_d115a318d2bd_1 e
example : tests check_d115a318d2bd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第一条（节选）　为了规范建设工程勘察、设计活动，维护勘察、设计市场秩序，保证建设工程勘察、设计质量，根据《中华人民共和国建筑法》、国务院《建设工程勘察设计管理条例》和有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_09679902a487_1 : Rule :=
  ⟨"规范建设工程勘察、设计活动", "维护勘察、设计市场秩序", ["保证建设工程勘察、设计质量"], (some "根据《中华人民共和国建筑法》、国务院《建设工程勘察设计管理条例》和有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_09679902a487_1 (e : Evidence) :
    review check_09679902a487_1 e = .allSupported ↔ aligned check_09679902a487_1 e :=
  allSupported_iff check_09679902a487_1 e
example : tests check_09679902a487_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
原文节选
第一条（节选）　为了加快开发区的建设，促进开发区的发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_55d766e71e23_1 : Rule :=
  ⟨"加快开发区的建设", "促进开发区的发展", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_55d766e71e23_1 (e : Evidence) :
    review check_55d766e71e23_1 e = .allSupported ↔ aligned check_55d766e71e23_1 e :=
  allSupported_iff check_55d766e71e23_1 e
example : tests check_55d766e71e23_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第一条（节选）　为了规范户外广告设置活动，合理利用城市空间资源，改善城市景观风貌，维护相关权利人合法权益，根据《中华人民共和国广告法》《陕西省城市公共空间管理条例》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_99a294d7202d_1 : Rule :=
  ⟨"规范户外广告设置活动", "合理利用城市空间资源", ["改善城市景观风貌", "维护相关权利人合法权益"], (some "根据《中华人民共和国广告法》《陕西省城市公共空间管理条例》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_99a294d7202d_1 (e : Evidence) :
    review check_99a294d7202d_1 e = .allSupported ↔ aligned check_99a294d7202d_1 e :=
  allSupported_iff check_99a294d7202d_1 e
example : tests check_99a294d7202d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第一条（节选）　为有效防治扬尘污染，改善大气环境质量，保护公众身体健康，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《陕西省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_725e4391ea74_1 : Rule :=
  ⟨"有效防治扬尘污染", "改善大气环境质量", ["保护公众身体健康"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《陕西省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_725e4391ea74_1 (e : Evidence) :
    review check_725e4391ea74_1 e = .allSupported ↔ aligned check_725e4391ea74_1 e :=
  allSupported_iff check_725e4391ea74_1 e
example : tests check_725e4391ea74_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文节选
第一条（节选）　为了全面促进改革创新工作，实现西安率先发展，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9d14d03d1de7_1 : Rule :=
  ⟨"全面促进改革创新工作", "实现西安率先发展", [], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_9d14d03d1de7_1 (e : Evidence) :
    review check_9d14d03d1de7_1 e = .allSupported ↔ aligned check_9d14d03d1de7_1 e :=
  allSupported_iff check_9d14d03d1de7_1 e
example : tests check_9d14d03d1de7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79a12cc1041b
原文节选
第一条（节选）　为加快发展散装水泥，节约资源，保护环境，促进清洁生产，根据《中华人民共和国清洁生产促进法》和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dda4074896c1_1 : Rule :=
  ⟨"加快发展散装水泥", "节约资源", ["保护环境", "促进清洁生产"], (some "根据《中华人民共和国清洁生产促进法》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_dda4074896c1_1 (e : Evidence) :
    review check_dda4074896c1_1 e = .allSupported ↔ aligned check_dda4074896c1_1 e :=
  allSupported_iff check_dda4074896c1_1 e
example : tests check_dda4074896c1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第一条（节选）　为了保障旅游者和旅游经营者的合法权益，规范旅游市场秩序，保护和合理利用旅游资源，促进旅游业持续健康发展，根据《中华人民共和国旅游法》《陕西省旅游条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_14146639e4df_1 : Rule :=
  ⟨"保障旅游者和旅游经营者的合法权益", "规范旅游市场秩序", ["保护和合理利用旅游资源", "促进旅游业持续健康发展"], (some "根据《中华人民共和国旅游法》《陕西省旅游条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_14146639e4df_1 (e : Evidence) :
    review check_14146639e4df_1 e = .allSupported ↔ aligned check_14146639e4df_1 e :=
  allSupported_iff check_14146639e4df_1 e
example : tests check_14146639e4df_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第一条（节选）　为了加强机动车停车管理，促进停车场规划、建设，规范停车秩序，引导绿色出行，改善交通环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e298ba20766e_1 : Rule :=
  ⟨"加强机动车停车管理", "促进停车场规划、建设", ["规范停车秩序", "引导绿色出行", "改善交通环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e298ba20766e_1 (e : Evidence) :
    review check_e298ba20766e_1 e = .allSupported ↔ aligned check_e298ba20766e_1 e :=
  allSupported_iff check_e298ba20766e_1 e
example : tests check_e298ba20766e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第一条（节选）　为了防治机动车和非道路移动机械排气污染，保护和改善大气环境，保障公众健康，推进生态文明建设，根据《中华人民共和国大气污染防治法》《陕西省大气污染防治条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ae33cec9d551_1 : Rule :=
  ⟨"防治机动车和非道路移动机械排气污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国大气污染防治法》《陕西省大气污染防治条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_ae33cec9d551_1 (e : Evidence) :
    review check_ae33cec9d551_1 e = .allSupported ↔ aligned check_ae33cec9d551_1 e :=
  allSupported_iff check_ae33cec9d551_1 e
example : tests check_ae33cec9d551_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第一条（节选）　为加强村镇建设管理，改善村镇生产、生活环境，促进农村经济和社会事业发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d93acc19c5bc_1 : Rule :=
  ⟨"加强村镇建设管理", "改善村镇生产、生活环境", ["促进农村经济和社会事业发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_d93acc19c5bc_1 (e : Evidence) :
    review check_d93acc19c5bc_1 e = .allSupported ↔ aligned check_d93acc19c5bc_1 e :=
  allSupported_iff check_d93acc19c5bc_1 e
example : tests check_d93acc19c5bc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第一条（节选）　为了保护和改善水环境，防治水污染，维护公众健康，推进生态文明建设，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_13c7196527c7_1 : Rule :=
  ⟨"保护和改善水环境", "防治水污染", ["维护公众健康", "推进生态文明建设"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_13c7196527c7_1 (e : Evidence) :
    review check_13c7196527c7_1 e = .allSupported ↔ aligned check_13c7196527c7_1 e :=
  allSupported_iff check_13c7196527c7_1 e
example : tests check_13c7196527c7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e
原文节选
第一条（节选）　为规范涉案物品的价格鉴证，维护国家利益以及公民、法人和其他组织的合法权益，根据国家有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c82fa09f88f7_1 : Rule :=
  ⟨"规范涉案物品的价格鉴证", "维护国家利益以及公民、法人和其他组织的合法权益", [], (some "根据国家有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_c82fa09f88f7_1 (e : Evidence) :
    review check_c82fa09f88f7_1 e = .allSupported ↔ aligned check_c82fa09f88f7_1 e :=
  allSupported_iff check_c82fa09f88f7_1 e
example : tests check_c82fa09f88f7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市灞河重点区域风貌管控条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448dbf4f4086c
原文节选
第一条（节选）　为了加强灞河重点区域风貌管控，提升公共空间品质，营造美丽宜居环境，根据《中华人民共和国城乡规划法》《中华人民共和国河道管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fb8aa0af7602_1 : Rule :=
  ⟨"加强灞河重点区域风貌管控", "提升公共空间品质", ["营造美丽宜居环境"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国河道管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_fb8aa0af7602_1 (e : Evidence) :
    review check_fb8aa0af7602_1 e = .allSupported ↔ aligned check_fb8aa0af7602_1 e :=
  allSupported_iff check_fb8aa0af7602_1 e
example : tests check_fb8aa0af7602_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第一条（节选）　为了规范燃气市场秩序，维护燃气用户和燃气经营者的合法权益，保障公民生命、财产安全和公共安全，促进燃气事业健康发展，根据有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4e370f67cd8c_1 : Rule :=
  ⟨"规范燃气市场秩序", "维护燃气用户和燃气经营者的合法权益", ["保障公民生命、财产安全和公共安全", "促进燃气事业健康发展"], (some "根据有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_4e370f67cd8c_1 (e : Evidence) :
    review check_4e370f67cd8c_1 e = .allSupported ↔ aligned check_4e370f67cd8c_1 e :=
  allSupported_iff check_4e370f67cd8c_1 e
example : tests check_4e370f67cd8c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第一条（节选）　为了规范物业管理活动，维护业主和物业服务企业的合法权益，营造良好的生活和工作环境，根据《中华人民共和国民法典》、国务院《物业管理条例》《陕西省物业服务管理条例》及有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_299bd6a0a564_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主和物业服务企业的合法权益", ["营造良好的生活和工作环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》《陕西省物业服务管理条例》及有关法律法规"), (some "结合本市实际")⟩
theorem rule_299bd6a0a564_1 (e : Evidence) :
    review check_299bd6a0a564_1 e = .allSupported ↔ aligned check_299bd6a0a564_1 e :=
  allSupported_iff check_299bd6a0a564_1 e
example : tests check_299bd6a0a564_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第一条（节选）　为了防治环境噪声污染，保护和改善声环境，保障公众健康，根据《中华人民共和国环境噪声污染防治法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0ca721803c3d_1 : Rule :=
  ⟨"防治环境噪声污染", "保护和改善声环境", ["保障公众健康"], (some "根据《中华人民共和国环境噪声污染防治法》等法律法规"), (some "结合本市实际")⟩
theorem rule_0ca721803c3d_1 (e : Evidence) :
    review check_0ca721803c3d_1 e = .allSupported ↔ aligned check_0ca721803c3d_1 e :=
  allSupported_iff check_0ca721803c3d_1 e
example : tests check_0ca721803c3d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第一条（节选）　为了加强生活垃圾分类管理，推进生活垃圾源头减量、资源化利用和无害化处理，改善人居环境，保障公众健康，促进生态文明建设和经济社会可持续发展，依据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bd90f033091b_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "推进生活垃圾源头减量、资源化利用和无害化处理", ["改善人居环境", "保障公众健康", "促进生态文明建设和经济社会可持续发展"], (some "依据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_bd90f033091b_1 (e : Evidence) :
    review check_bd90f033091b_1 e = .allSupported ↔ aligned check_bd90f033091b_1 e :=
  allSupported_iff check_bd90f033091b_1 e
example : tests check_bd90f033091b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec90118c71ce
原文节选
第一条（节选）　为了全面加强知识产权保护，激发社会创新创造活力，发展新质生产力，推进知识产权强市建设，推动高质量发展，根据《中华人民共和国专利法》、《中华人民共和国商标法》、《中华人民共和国著作权法》和《陕西省知识产权保护和促进条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_37092a90541d_1 : Rule :=
  ⟨"全面加强知识产权保护", "激发社会创新创造活力", ["发展新质生产力", "推进知识产权强市建设", "推动高质量发展"], (some "根据《中华人民共和国专利法》、《中华人民共和国商标法》、《中华人民共和国著作权法》和《陕西省知识产权保护和促进条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_37092a90541d_1 (e : Evidence) :
    review check_37092a90541d_1 e = .allSupported ↔ aligned check_37092a90541d_1 e :=
  allSupported_iff check_37092a90541d_1 e
example : tests check_37092a90541d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第一条（节选）　为了全面促进科技创新，推动科技创新和产业创新深度融合，统筹推进教育科技人才体制机制一体改革，加快建设西安综合性国家科学中心和具有全国影响力的科技创新中心，根据《中华人民共和国科学技术进步法》《陕西省科学技术进步条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_545fe7bb1520_1 : Rule :=
  ⟨"全面促进科技创新", "推动科技创新和产业创新深度融合", ["统筹推进教育科技人才体制机制一体改革", "加快建设西安综合性国家科学中心和具有全国影响力的科技创新中心"], (some "根据《中华人民共和国科学技术进步法》《陕西省科学技术进步条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_545fe7bb1520_1 (e : Evidence) :
    review check_545fe7bb1520_1 e = .allSupported ↔ aligned check_545fe7bb1520_1 e :=
  allSupported_iff check_545fe7bb1520_1 e
example : tests check_545fe7bb1520_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第一条（节选）　为了保护秦岭生态环境，促进人与自然和谐共生，推进生态文明建设，实现经济社会可持续发展，根据《中华人民共和国环境保护法》《陕西省秦岭生态环境保护条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d3c2dd0ec7f5_1 : Rule :=
  ⟨"保护秦岭生态环境", "促进人与自然和谐共生", ["推进生态文明建设", "实现经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《陕西省秦岭生态环境保护条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_d3c2dd0ec7f5_1 (e : Evidence) :
    review check_d3c2dd0ec7f5_1 e = .allSupported ↔ aligned check_d3c2dd0ec7f5_1 e :=
  allSupported_iff check_d3c2dd0ec7f5_1 e
example : tests check_d3c2dd0ec7f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e224572110
原文节选
第一条（节选）　为了加强税收征收管理，保障税收收入，保护纳税人的合法权益，促进经济和社会发展，根据《中华人民共和国税收征收管理法》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a364d2d0eba5_1 : Rule :=
  ⟨"加强税收征收管理", "保障税收收入", ["保护纳税人的合法权益", "促进经济和社会发展"], (some "根据《中华人民共和国税收征收管理法》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a364d2d0eba5_1 (e : Evidence) :
    review check_a364d2d0eba5_1 e = .allSupported ↔ aligned check_a364d2d0eba5_1 e :=
  allSupported_iff check_a364d2d0eba5_1 e
example : tests check_a364d2d0eba5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文节选
第一条（节选）　为促进社会主义市场经济的发展，确立经纪人的法律地位，维护经纪活动秩序，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4aaf1f404228_1 : Rule :=
  ⟨"促进社会主义市场经济的发展", "确立经纪人的法律地位", ["维护经纪活动秩序"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_4aaf1f404228_1 (e : Evidence) :
    review check_4aaf1f404228_1 e = .allSupported ↔ aligned check_4aaf1f404228_1 e :=
  allSupported_iff check_4aaf1f404228_1 e
example : tests check_4aaf1f404228_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第一条（节选）　为了加强统计管理，确保统计资料的准确性、及时性，发挥统计在国民经济和社会发展中的重要作用，根据《中华人民共和国统计法》及有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_96b0e35bfeda_1 : Rule :=
  ⟨"加强统计管理", "确保统计资料的准确性、及时性", ["发挥统计在国民经济和社会发展中的重要作用"], (some "根据《中华人民共和国统计法》及有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_96b0e35bfeda_1 (e : Evidence) :
    review check_96b0e35bfeda_1 e = .allSupported ↔ aligned check_96b0e35bfeda_1 e :=
  allSupported_iff check_96b0e35bfeda_1 e
example : tests check_96b0e35bfeda_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第一条（节选）　为确立股份合作制企业的法律地位，保障企业、股东、职工和债权人的合法权益，规范和促进股份合作制企业的健康发展，依据国家有关法律法规，制定本条例。
并列立法目的与制定依据
-/
def check_76c98eb6d021_1 : Rule :=
  ⟨"确立股份合作制企业的法律地位", "保障企业、股东、职工和债权人的合法权益", ["规范和促进股份合作制企业的健康发展"], (some "依据国家有关法律法规"), none⟩
theorem rule_76c98eb6d021_1 (e : Evidence) :
    review check_76c98eb6d021_1 e = .allSupported ↔ aligned check_76c98eb6d021_1 e :=
  allSupported_iff check_76c98eb6d021_1 e
example : tests check_76c98eb6d021_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第一条（节选）　为了促进节约用水，科学合理利用水资源，保障水安全，推进生态文明建设和经济社会高质量发展，根据《中华人民共和国水法》、国务院《节约用水条例》和《陕西省节约用水条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4cd559c5f47e_1 : Rule :=
  ⟨"促进节约用水", "科学合理利用水资源", ["保障水安全", "推进生态文明建设和经济社会高质量发展"], (some "根据《中华人民共和国水法》、国务院《节约用水条例》和《陕西省节约用水条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_4cd559c5f47e_1 (e : Evidence) :
    review check_4cd559c5f47e_1 e = .allSupported ↔ aligned check_4cd559c5f47e_1 e :=
  allSupported_iff check_4cd559c5f47e_1 e
example : tests check_4cd559c5f47e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900c0c797972cd
原文节选
第一条（节选）　为了规范行政审批中介服务活动，维护中介服务市场秩序，提高行政审批效率，优化营商环境，根据国务院《优化营商环境条例》《陕西省优化营商环境条例》等有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_9e51e4e5653c_1 : Rule :=
  ⟨"规范行政审批中介服务活动", "维护中介服务市场秩序", ["提高行政审批效率", "优化营商环境"], (some "根据国务院《优化营商环境条例》《陕西省优化营商环境条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_9e51e4e5653c_1 (e : Evidence) :
    review check_9e51e4e5653c_1 e = .allSupported ↔ aligned check_9e51e4e5653c_1 e :=
  allSupported_iff check_9e51e4e5653c_1 e
example : tests check_9e51e4e5653c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第一条（节选）　为了维护道路交通秩序，保障道路交通安全，提高道路通行效率，根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》、《陕西省实施〈中国人民共和国道路交通安全法〉办法》等法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7a974c3dd5b4_1 : Rule :=
  ⟨"维护道路交通秩序", "保障道路交通安全", ["提高道路通行效率"], (some "根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》、《陕西省实施〈中国人民共和国道路交通安全法〉办法》等法律、法规规定"), (some "结合本市实际")⟩
theorem rule_7a974c3dd5b4_1 (e : Evidence) :
    review check_7a974c3dd5b4_1 e = .allSupported ↔ aligned check_7a974c3dd5b4_1 e :=
  allSupported_iff check_7a974c3dd5b4_1 e
example : tests check_7a974c3dd5b4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第一条（节选）　为了加强和规范预算的审查和监督工作，促进本市经济和社会各项事业的发展，根据《中华人民共和国预算法》和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e4794d8d1fb3_1 : Rule :=
  ⟨"加强和规范预算的审查和监督工作", "促进本市经济和社会各项事业的发展", [], (some "根据《中华人民共和国预算法》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_e4794d8d1fb3_1 (e : Evidence) :
    review check_e4794d8d1fb3_1 e = .allSupported ↔ aligned check_e4794d8d1fb3_1 e :=
  allSupported_iff check_e4794d8d1fb3_1 e
example : tests check_e4794d8d1fb3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文节选
第一条（节选）　为加强黑河引水系统的保护与管理，确保供水安全，保障人民生活、生产用水需要，促进经济和社会发展，根据《中华人民共和国水法》《中华人民共和国水污染防治法》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f1c3fa3435d7_1 : Rule :=
  ⟨"加强黑河引水系统的保护与管理", "确保供水安全", ["保障人民生活、生产用水需要", "促进经济和社会发展"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_f1c3fa3435d7_1 (e : Evidence) :
    review check_f1c3fa3435d7_1 e = .allSupported ↔ aligned check_f1c3fa3435d7_1 e :=
  allSupported_iff check_f1c3fa3435d7_1 e
example : tests check_f1c3fa3435d7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
