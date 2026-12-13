import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第一条（节选）　为了激发非公有制经济活力和创造力，优化营商环境，构建亲清政商关系，促进非公有制经济健康发展和非公有制经济人士健康成长，推动高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9fe79acee7f5_1 : Rule :=
  ⟨"激发非公有制经济活力和创造力", "优化营商环境", ["构建亲清政商关系", "促进非公有制经济健康发展和非公有制经济人士健康成长", "推动高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9fe79acee7f5_1 (e : Evidence) :
    review check_9fe79acee7f5_1 e = .allSupported ↔ aligned check_9fe79acee7f5_1 e :=
  allSupported_iff check_9fe79acee7f5_1 e
example : tests check_9fe79acee7f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《温州市企业商业秘密保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a7ad2b109cc
原文节选
第一条（节选）　为了加强企业商业秘密保护，维护公平竞争，激发创新活力，促进经济社会高质量发展，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_6d815f93018e_1 : Rule :=
  ⟨"加强企业商业秘密保护", "维护公平竞争", ["激发创新活力", "促进经济社会高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6d815f93018e_1 (e : Evidence) :
    review check_6d815f93018e_1 e = .allSupported ↔ aligned check_6d815f93018e_1 e :=
  allSupported_iff check_6d815f93018e_1 e
example : tests check_6d815f93018e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
原文节选
第一条（节选）　为了推进儿童友好城市建设，推动全社会践行儿童友好理念，促进儿童更好成长，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_004aaa24975e_1 : Rule :=
  ⟨"推进儿童友好城市建设", "推动全社会践行儿童友好理念", ["促进儿童更好成长"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_004aaa24975e_1 (e : Evidence) :
    review check_004aaa24975e_1 e = .allSupported ↔ aligned check_004aaa24975e_1 e :=
  allSupported_iff check_004aaa24975e_1 e
example : tests check_004aaa24975e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第一条（节选）　为了贯彻实施全民健身国家战略，构建更高水平全民健身公共服务体系，增强公民体质，根据《中华人民共和国体育法》《全民健身条例》《浙江省全民健身条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3a8e44e9d056_1 : Rule :=
  ⟨"贯彻实施全民健身国家战略", "构建更高水平全民健身公共服务体系", ["增强公民体质"], (some "根据《中华人民共和国体育法》《全民健身条例》《浙江省全民健身条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3a8e44e9d056_1 (e : Evidence) :
    review check_3a8e44e9d056_1 e = .allSupported ↔ aligned check_3a8e44e9d056_1 e :=
  allSupported_iff check_3a8e44e9d056_1 e
example : tests check_3a8e44e9d056_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第一条（节选）　为了规范地方立法活动，完善地方立法程序，提高地方立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《浙江省地方立法条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e2036c93dbaf_1 : Rule :=
  ⟨"规范地方立法活动", "完善地方立法程序", ["提高地方立法质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《浙江省地方立法条例》"), (some "结合本市实际")⟩
theorem rule_e2036c93dbaf_1 (e : Evidence) :
    review check_e2036c93dbaf_1 e = .allSupported ↔ aligned check_e2036c93dbaf_1 e :=
  allSupported_iff check_e2036c93dbaf_1 e
example : tests check_e2036c93dbaf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文节选
第一条（节选）　为了规范家政服务活动，维护家政服务各方的合法权益，推动家政服务业提质扩容，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a77f55251856_1 : Rule :=
  ⟨"规范家政服务活动", "维护家政服务各方的合法权益", ["推动家政服务业提质扩容"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a77f55251856_1 (e : Evidence) :
    review check_a77f55251856_1 e = .allSupported ↔ aligned check_a77f55251856_1 e :=
  allSupported_iff check_a77f55251856_1 e
example : tests check_a77f55251856_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第一条（节选）　为了规范居家养老服务工作，健全居家养老服务体系，满足老年人居家养老服务需求，促进居家养老服务发展，根据《中华人民共和国老年人权益保障法》《浙江省社会养老服务促进条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bbae76bc49ab_1 : Rule :=
  ⟨"规范居家养老服务工作", "健全居家养老服务体系", ["满足老年人居家养老服务需求", "促进居家养老服务发展"], (some "根据《中华人民共和国老年人权益保障法》《浙江省社会养老服务促进条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_bbae76bc49ab_1 (e : Evidence) :
    review check_bbae76bc49ab_1 e = .allSupported ↔ aligned check_bbae76bc49ab_1 e :=
  allSupported_iff check_bbae76bc49ab_1 e
example : tests check_bbae76bc49ab_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第一条（节选）　为了加强和规范市容环境卫生管理，创造整洁、优美、文明的城市环境，根据国务院《城市市容和环境卫生管理条例》《浙江省城市市容和环境卫生管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_82ed56df4de1_1 : Rule :=
  ⟨"加强和规范市容环境卫生管理", "创造整洁、优美、文明的城市环境", [], (some "根据国务院《城市市容和环境卫生管理条例》《浙江省城市市容和环境卫生管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_82ed56df4de1_1 (e : Evidence) :
    review check_82ed56df4de1_1 e = .allSupported ↔ aligned check_82ed56df4de1_1 e :=
  allSupported_iff check_82ed56df4de1_1 e
example : tests check_82ed56df4de1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第一条（节选）　为了加强市政设施管理，保障市政设施安全、有序、高效运行，服务高质量发展、高品质生活，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dc034aa30139_1 : Rule :=
  ⟨"加强市政设施管理", "保障市政设施安全、有序、高效运行", ["服务高质量发展、高品质生活"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_dc034aa30139_1 (e : Evidence) :
    review check_dc034aa30139_1 e = .allSupported ↔ aligned check_dc034aa30139_1 e :=
  allSupported_iff check_dc034aa30139_1 e
example : tests check_dc034aa30139_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《温州市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709
原文节选
第一条（节选）　为了加强教育设施规划建设管理，保障教育设施规划建设与人口状况、经济社会发展相适应，促进教育事业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3a601538e98a_1 : Rule :=
  ⟨"加强教育设施规划建设管理", "保障教育设施规划建设与人口状况、经济社会发展相适应", ["促进教育事业高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3a601538e98a_1 (e : Evidence) :
    review check_3a601538e98a_1 e = .allSupported ↔ aligned check_3a601538e98a_1 e :=
  allSupported_iff check_3a601538e98a_1 e
example : tests check_3a601538e98a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《温州市楠溪江保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a800b310a27
原文节选
第一条（节选）　为了保护和改善楠溪江流域生态环境，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_081b90d7483a_1 : Rule :=
  ⟨"保护和改善楠溪江流域生态环境", "推进生态文明建设", ["促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_081b90d7483a_1 (e : Evidence) :
    review check_081b90d7483a_1 e = .allSupported ↔ aligned check_081b90d7483a_1 e :=
  allSupported_iff check_081b90d7483a_1 e
example : tests check_081b90d7483a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《温州市气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba
原文节选
第一条（节选）　为了有效保护和合理利用气候资源，科学应对气候风险，推进生态文明建设，促进经济社会全面、协调、可持续发展，根据《中华人民共和国气象法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a4f1dc7cdb2e_1 : Rule :=
  ⟨"有效保护和合理利用气候资源", "科学应对气候风险", ["推进生态文明建设", "促进经济社会全面、协调、可持续发展"], (some "根据《中华人民共和国气象法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a4f1dc7cdb2e_1 (e : Evidence) :
    review check_a4f1dc7cdb2e_1 e = .allSupported ↔ aligned check_a4f1dc7cdb2e_1 e :=
  allSupported_iff check_a4f1dc7cdb2e_1 e
example : tests check_a4f1dc7cdb2e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《温州市泰顺廊桥保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f7a622b94331
原文节选
第一条（节选）　为了加强对泰顺廊桥的保护，继承优秀历史文化遗产，根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b8aa228f2dde_1 : Rule :=
  ⟨"加强对泰顺廊桥的保护", "继承优秀历史文化遗产", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b8aa228f2dde_1 (e : Evidence) :
    review check_b8aa228f2dde_1 e = .allSupported ↔ aligned check_b8aa228f2dde_1 e :=
  allSupported_iff check_b8aa228f2dde_1 e
example : tests check_b8aa228f2dde_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理各方的合法权益，根据《中华人民共和国民法典》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a02c5e47175c_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理各方的合法权益", [], (some "根据《中华人民共和国民法典》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a02c5e47175c_1 (e : Evidence) :
    review check_a02c5e47175c_1 e = .allSupported ↔ aligned check_a02c5e47175c_1 e :=
  allSupported_iff check_a02c5e47175c_1 e
example : tests check_a02c5e47175c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第一条（节选）　为了加强瓯柑保护，促进瓯柑产业高质量发展，传承和弘扬瓯柑文化，根据《中华人民共和国种子法》《中华人民共和国农产品质量安全法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0c1985eb45d7_1 : Rule :=
  ⟨"加强瓯柑保护", "促进瓯柑产业高质量发展", ["传承和弘扬瓯柑文化"], (some "根据《中华人民共和国种子法》《中华人民共和国农产品质量安全法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0c1985eb45d7_1 (e : Evidence) :
    review check_0c1985eb45d7_1 e = .allSupported ↔ aligned check_0c1985eb45d7_1 e :=
  allSupported_iff check_0c1985eb45d7_1 e
example : tests check_0c1985eb45d7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《温州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》《浙江省特种设备安全管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_66a98cf0ce13_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》《浙江省特种设备安全管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_66a98cf0ce13_1 (e : Evidence) :
    review check_66a98cf0ce13_1 e = .allSupported ↔ aligned check_66a98cf0ce13_1 e :=
  allSupported_iff check_66a98cf0ce13_1 e
example : tests check_66a98cf0ce13_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第一条（节选）　为了保障轨道交通建设和运营安全，规范轨道交通管理，促进轨道交通健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c206b574bfef_1 : Rule :=
  ⟨"保障轨道交通建设和运营安全", "规范轨道交通管理", ["促进轨道交通健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c206b574bfef_1 (e : Evidence) :
    review check_c206b574bfef_1 e = .allSupported ↔ aligned check_c206b574bfef_1 e :=
  allSupported_iff check_c206b574bfef_1 e
example : tests check_c206b574bfef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《温州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
原文节选
第一条（节选）　为了优化青年成长环境，服务青年发展需求，维护青年发展权益，促进青年全面发展，发挥青年在推动经济社会高质量发展中的积极作用，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6ea74613f973_1 : Rule :=
  ⟨"优化青年成长环境", "服务青年发展需求", ["维护青年发展权益", "促进青年全面发展", "发挥青年在推动经济社会高质量发展中的积极作用"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6ea74613f973_1 (e : Evidence) :
    review check_6ea74613f973_1 e = .allSupported ↔ aligned check_6ea74613f973_1 e :=
  allSupported_iff check_6ea74613f973_1 e
example : tests check_6ea74613f973_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
