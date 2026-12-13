import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《宁波东钱湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280900154ae6
原文节选
第一条（节选）　为加强宁波东钱湖旅游度假区的管理，推进旅游资源保护性开发利用和区域经济社会全面协调发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_12f93dcd5b03_1 : Rule :=
  ⟨"加强宁波东钱湖旅游度假区的管理", "推进旅游资源保护性开发利用和区域经济社会全面协调发展", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_12f93dcd5b03_1 (e : Evidence) :
    review check_12f93dcd5b03_1 e = .allSupported ↔ aligned check_12f93dcd5b03_1 e :=
  allSupported_iff check_12f93dcd5b03_1 e
example : tests check_12f93dcd5b03_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第一条（节选）　为了规范宁波国家高新技术产业开发区（以下简称高新区）的管理，保障和促进高新区的建设和发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_97021d2cfcef_1 : Rule :=
  ⟨"规范宁波国家高新技术产业开发区（以下简称高新区）的管理", "保障和促进高新区的建设和发展", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_97021d2cfcef_1 (e : Evidence) :
    review check_97021d2cfcef_1 e = .allSupported ↔ aligned check_97021d2cfcef_1 e :=
  allSupported_iff check_97021d2cfcef_1 e
example : tests check_97021d2cfcef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
原文节选
第一条（节选）　为了加强专利管理，保障专利权人和公众的合法权益，鼓励发明创造，促进科技进步和技术创新，根据《中华人民共和国专利法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_459260f1d5f9_1 : Rule :=
  ⟨"加强专利管理", "保障专利权人和公众的合法权益", ["鼓励发明创造", "促进科技进步和技术创新"], (some "根据《中华人民共和国专利法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_459260f1d5f9_1 (e : Evidence) :
    review check_459260f1d5f9_1 e = .allSupported ↔ aligned check_459260f1d5f9_1 e :=
  allSupported_iff check_459260f1d5f9_1 e
example : tests check_459260f1d5f9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第一条（节选）　为促进中等职业教育发展，适应社会主义市场经济和现代化建设的需要，依据《中华人民共和国教育法》和有关法律、法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_a89cd1c9031c_1 : Rule :=
  ⟨"促进中等职业教育发展", "适应社会主义市场经济和现代化建设的需要", [], (some "依据《中华人民共和国教育法》和有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_a89cd1c9031c_1 (e : Evidence) :
    review check_a89cd1c9031c_1 e = .allSupported ↔ aligned check_a89cd1c9031c_1 e :=
  allSupported_iff check_a89cd1c9031c_1 e
example : tests check_a89cd1c9031c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文节选
第一条（节选）　为了保障市人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利，做好代表建议、批评和意见的办理工作，发挥代表作用，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_254a9fbecb2d_1 : Rule :=
  ⟨"保障市人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利", "做好代表建议、批评和意见的办理工作", ["发挥代表作用"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_254a9fbecb2d_1 (e : Evidence) :
    review check_254a9fbecb2d_1 e = .allSupported ↔ aligned check_254a9fbecb2d_1 e :=
  allSupported_iff check_254a9fbecb2d_1 e
example : tests check_254a9fbecb2d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第一条（节选）　为了推动和规范企业工资集体协商，维护企业与职工双方合法权益，构建和谐劳动关系，促进企业健康发展，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》、《浙江省集体合同条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_724d51797d69_1 : Rule :=
  ⟨"推动和规范企业工资集体协商", "维护企业与职工双方合法权益", ["构建和谐劳动关系", "促进企业健康发展"], (some "根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》、《浙江省集体合同条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_724d51797d69_1 (e : Evidence) :
    review check_724d51797d69_1 e = .allSupported ↔ aligned check_724d51797d69_1 e :=
  allSupported_iff check_724d51797d69_1 e
example : tests check_724d51797d69_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市企业技术秘密保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e59d7ad64f79
原文节选
第一条（节选）　为了加强企业技术秘密保护，维护公平竞争的市场秩序，促进创业创新，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5bdcca577067_1 : Rule :=
  ⟨"加强企业技术秘密保护", "维护公平竞争的市场秩序", ["促进创业创新"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5bdcca577067_1 (e : Evidence) :
    review check_5bdcca577067_1 e = .allSupported ↔ aligned check_5bdcca577067_1 e :=
  allSupported_iff check_5bdcca577067_1 e
example : tests check_5bdcca577067_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第一条（节选）　为了加强和规范住宅小区物业管理活动，维护物业管理各方主体合法权益，构建物业管理与基层治理共建共治共享格局，建设和谐宜居小区，根据国家和省相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b4d71d310d83_1 : Rule :=
  ⟨"加强和规范住宅小区物业管理活动", "维护物业管理各方主体合法权益", ["构建物业管理与基层治理共建共治共享格局", "建设和谐宜居小区"], (some "根据国家和省相关法律、法规"), (some "结合本市实际")⟩
theorem rule_b4d71d310d83_1 (e : Evidence) :
    review check_b4d71d310d83_1 e = .allSupported ↔ aligned check_b4d71d310d83_1 e :=
  allSupported_iff check_b4d71d310d83_1 e
example : tests check_b4d71d310d83_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文节选
第一条（节选）　为了防治余姚江（俗称姚江）水污染，维护公众健康，合理开发和利用水资源，促进经济和社会发展，根据《中华人民共和国水污染防治法》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9ffaadf3ac04_1 : Rule :=
  ⟨"防治余姚江（俗称姚江）水污染", "维护公众健康", ["合理开发和利用水资源", "促进经济和社会发展"], (some "根据《中华人民共和国水污染防治法》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9ffaadf3ac04_1 (e : Evidence) :
    review check_9ffaadf3ac04_1 e = .allSupported ↔ aligned check_9ffaadf3ac04_1 e :=
  allSupported_iff check_9ffaadf3ac04_1 e
example : tests check_9ffaadf3ac04_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第一条（节选）　为了加强城乡供水和节约用水管理，保障供水用水安全和质量，推进全社会节约用水，推动城乡共同富裕，根据《中华人民共和国水法》《城市供水条例》《浙江省水资源条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6a34b440c0dd_1 : Rule :=
  ⟨"加强城乡供水和节约用水管理", "保障供水用水安全和质量", ["推进全社会节约用水", "推动城乡共同富裕"], (some "根据《中华人民共和国水法》《城市供水条例》《浙江省水资源条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6a34b440c0dd_1 (e : Evidence) :
    review check_6a34b440c0dd_1 e = .allSupported ↔ aligned check_6a34b440c0dd_1 e :=
  allSupported_iff check_6a34b440c0dd_1 e
example : tests check_6a34b440c0dd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第一条（节选）　为推进信息化建设，加强信息化的规划与管理，促进经济社会全面协调可持续发展，根据国家有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ee8ab006d478_1 : Rule :=
  ⟨"推进信息化建设", "加强信息化的规划与管理", ["促进经济社会全面协调可持续发展"], (some "根据国家有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ee8ab006d478_1 (e : Evidence) :
    review check_ee8ab006d478_1 e = .allSupported ↔ aligned check_ee8ab006d478_1 e :=
  allSupported_iff check_ee8ab006d478_1 e
example : tests check_ee8ab006d478_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第一条（节选）　为了加强停车场的规划、建设和管理，改善停车状况，保障交通有序、安全和畅通，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_26dac7a75827_1 : Rule :=
  ⟨"加强停车场的规划、建设和管理", "改善停车状况", ["保障交通有序、安全和畅通"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_26dac7a75827_1 (e : Evidence) :
    review check_26dac7a75827_1 e = .allSupported ↔ aligned check_26dac7a75827_1 e :=
  allSupported_iff check_26dac7a75827_1 e
example : tests check_26dac7a75827_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第一条（节选）　为了促进全民健身活动的开展，保障公民参加健身活动的权利，提高公民身体素质和健康水平，推进健康城市建设，根据《中华人民共和国体育法》《全民健身条例》《浙江省全民健身条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9278970dc434_1 : Rule :=
  ⟨"促进全民健身活动的开展", "保障公民参加健身活动的权利", ["提高公民身体素质和健康水平", "推进健康城市建设"], (some "根据《中华人民共和国体育法》《全民健身条例》《浙江省全民健身条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9278970dc434_1 (e : Evidence) :
    review check_9278970dc434_1 e = .allSupported ↔ aligned check_9278970dc434_1 e :=
  allSupported_iff check_9278970dc434_1 e
example : tests check_9278970dc434_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18
原文节选
第一条（节选）　为了加强全民阅读服务工作，保障市民阅读权利，提高市民文化素养和社会文明程度，促进书香宁波建设，根据《中华人民共和国公共文化服务保障法》《中华人民共和国公共图书馆法》《浙江省公共文化服务保障条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5d7c07634606_1 : Rule :=
  ⟨"加强全民阅读服务工作", "保障市民阅读权利", ["提高市民文化素养和社会文明程度", "促进书香宁波建设"], (some "根据《中华人民共和国公共文化服务保障法》《中华人民共和国公共图书馆法》《浙江省公共文化服务保障条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5d7c07634606_1 (e : Evidence) :
    review check_5d7c07634606_1 e = .allSupported ↔ aligned check_5d7c07634606_1 e :=
  allSupported_iff check_5d7c07634606_1 e
example : tests check_5d7c07634606_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5
原文节选
第一条（节选）　为了规范和促进再生资源回收利用，节约资源、保护环境，推动经济社会绿色低碳循环发展，根据《中华人民共和国循环经济促进法》《中华人民共和国固体废物污染环境防治法》和其他法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d560f8826a40_1 : Rule :=
  ⟨"规范和促进再生资源回收利用", "节约资源、保护环境", ["推动经济社会绿色低碳循环发展"], (some "根据《中华人民共和国循环经济促进法》《中华人民共和国固体废物污染环境防治法》和其他法律、法规"), (some "结合本市实际")⟩
theorem rule_d560f8826a40_1 (e : Evidence) :
    review check_d560f8826a40_1 e = .allSupported ↔ aligned check_d560f8826a40_1 e :=
  allSupported_iff check_d560f8826a40_1 e
example : tests check_d560f8826a40_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017312aa614c2a86
原文节选
第一条（节选）　为了规范农业机械管理，维护农业机械生产者、经营者和使用者的合法权益，促进农业机械化发展，根据《中华人民共和国农业机械化促进法》《中华人民共和国道路交通安全法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4c123555cc00_1 : Rule :=
  ⟨"规范农业机械管理", "维护农业机械生产者、经营者和使用者的合法权益", ["促进农业机械化发展"], (some "根据《中华人民共和国农业机械化促进法》《中华人民共和国道路交通安全法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_4c123555cc00_1 (e : Evidence) :
    review check_4c123555cc00_1 e = .allSupported ↔ aligned check_4c123555cc00_1 e :=
  allSupported_iff check_4c123555cc00_1 e
example : tests check_4c123555cc00_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第一条（节选）　为了规范地方性法规立法活动，完善地方性法规立法程序，提高地方性法规立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《浙江省地方立法条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ff1c158752a9_1 : Rule :=
  ⟨"规范地方性法规立法活动", "完善地方性法规立法程序", ["提高地方性法规立法质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《浙江省地方立法条例》"), (some "结合本市实际")⟩
theorem rule_ff1c158752a9_1 (e : Evidence) :
    review check_ff1c158752a9_1 e = .allSupported ↔ aligned check_ff1c158752a9_1 e :=
  allSupported_iff check_ff1c158752a9_1 e
example : tests check_ff1c158752a9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a75e5313874
原文节选
第一条（节选）　为了加强古树名木保护，传承历史文化，促进生态文明建设，根据《中华人民共和国森林法》《城市绿化条例》等有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_e3bf2e6c2ac3_1 : Rule :=
  ⟨"加强古树名木保护", "传承历史文化", ["促进生态文明建设"], (some "根据《中华人民共和国森林法》《城市绿化条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e3bf2e6c2ac3_1 (e : Evidence) :
    review check_e3bf2e6c2ac3_1 e = .allSupported ↔ aligned check_e3bf2e6c2ac3_1 e :=
  allSupported_iff check_e3bf2e6c2ac3_1 e
example : tests check_e3bf2e6c2ac3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第一条（节选）　为了科学合理编制国土空间规划，建立国土空间保护开发制度，加强国土空间规划管理，有效保护资源环境，促进经济社会可持续发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b3a1bd18e58b_1 : Rule :=
  ⟨"科学合理编制国土空间规划", "建立国土空间保护开发制度", ["加强国土空间规划管理", "有效保护资源环境", "促进经济社会可持续发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b3a1bd18e58b_1 (e : Evidence) :
    review check_b3a1bd18e58b_1 e = .allSupported ↔ aligned check_b3a1bd18e58b_1 e :=
  allSupported_iff check_b3a1bd18e58b_1 e
example : tests check_b3a1bd18e58b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文节选
第一条（节选）　为了加强和规范地名管理，传承和保护地名文化遗产，提高地名公共服务水平，根据《地名管理条例》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f0863ea7d5ca_1 : Rule :=
  ⟨"加强和规范地名管理", "传承和保护地名文化遗产", ["提高地名公共服务水平"], (some "根据《地名管理条例》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f0863ea7d5ca_1 (e : Evidence) :
    review check_f0863ea7d5ca_1 e = .allSupported ↔ aligned check_f0863ea7d5ca_1 e :=
  allSupported_iff check_f0863ea7d5ca_1 e
example : tests check_f0863ea7d5ca_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市地理信息资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301653220fc92014a
原文节选
第一条（节选）　为了加强地理信息资源管理，促进地理信息资源开发利用，提高地理信息公共服务水平，加快地理信息产业发展，根据《中华人民共和国测绘法》《浙江省测绘管理条例》《浙江省信息化促进条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e85c6ecd56fb_1 : Rule :=
  ⟨"加强地理信息资源管理", "促进地理信息资源开发利用", ["提高地理信息公共服务水平", "加快地理信息产业发展"], (some "根据《中华人民共和国测绘法》《浙江省测绘管理条例》《浙江省信息化促进条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e85c6ecd56fb_1 (e : Evidence) :
    review check_e85c6ecd56fb_1 e = .allSupported ↔ aligned check_e85c6ecd56fb_1 e :=
  allSupported_iff check_e85c6ecd56fb_1 e
example : tests check_e85c6ecd56fb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
原文节选
第一条（节选）　为了加强和规范城乡网格化服务管理工作，完善基层治理机制，推进基层治理体系和治理能力现代化，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_17b46ae77474_1 : Rule :=
  ⟨"加强和规范城乡网格化服务管理工作", "完善基层治理机制", ["推进基层治理体系和治理能力现代化"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_17b46ae77474_1 (e : Evidence) :
    review check_17b46ae77474_1 e = .allSupported ↔ aligned check_17b46ae77474_1 e :=
  allSupported_iff check_17b46ae77474_1 e
example : tests check_17b46ae77474_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第一条（节选）　为了加强城市房屋使用安全管理，保障公民、法人和其他组织的人身、财产安全，维护公共安全和社会秩序，根据《中华人民共和国物权法》《中华人民共和国建筑法》和国务院《建设工程质量管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2106932b6914_1 : Rule :=
  ⟨"加强城市房屋使用安全管理", "保障公民、法人和其他组织的人身、财产安全", ["维护公共安全和社会秩序"], (some "根据《中华人民共和国物权法》《中华人民共和国建筑法》和国务院《建设工程质量管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_2106932b6914_1 (e : Evidence) :
    review check_2106932b6914_1 e = .allSupported ↔ aligned check_2106932b6914_1 e :=
  allSupported_iff check_2106932b6914_1 e
example : tests check_2106932b6914_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文节选
第一条（节选）　为了规范城市排水和再生水利用管理，保障城市排水和再生水利用设施安全运行，防治城市水污染和内涝灾害，实现城市水资源可持续利用，根据《中华人民共和国水污染防治法》《城镇排水与污水处理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6ce645655e0c_1 : Rule :=
  ⟨"规范城市排水和再生水利用管理", "保障城市排水和再生水利用设施安全运行", ["防治城市水污染和内涝灾害", "实现城市水资源可持续利用"], (some "根据《中华人民共和国水污染防治法》《城镇排水与污水处理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6ce645655e0c_1 (e : Evidence) :
    review check_6ce645655e0c_1 e = .allSupported ↔ aligned check_6ce645655e0c_1 e :=
  allSupported_iff check_6ce645655e0c_1 e
example : tests check_6ce645655e0c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第一条（节选）　为了规范城市更新活动，优化城市结构，提升城市品质，建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f29068d5e79f_1 : Rule :=
  ⟨"规范城市更新活动", "优化城市结构", ["提升城市品质", "建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f29068d5e79f_1 (e : Evidence) :
    review check_f29068d5e79f_1 e = .allSupported ↔ aligned check_f29068d5e79f_1 e :=
  allSupported_iff check_f29068d5e79f_1 e
example : tests check_f29068d5e79f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第一条（节选）　为了促进城市绿化事业的发展，保护和改善城市生态环境，建设生态园林城市，根据国务院《城市绿化条例》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ff74d3ef57ae_1 : Rule :=
  ⟨"促进城市绿化事业的发展", "保护和改善城市生态环境", ["建设生态园林城市"], (some "根据国务院《城市绿化条例》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ff74d3ef57ae_1 (e : Evidence) :
    review check_ff74d3ef57ae_1 e = .allSupported ↔ aligned check_ff74d3ef57ae_1 e :=
  allSupported_iff check_ff74d3ef57ae_1 e
example : tests check_ff74d3ef57ae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第一条（节选）　为了保护和改善大气环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国大气污染防治法》、《浙江省大气污染防治条例》等相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_32273f68a95a_1 : Rule :=
  ⟨"保护和改善大气环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国大气污染防治法》、《浙江省大气污染防治条例》等相关法律、法规"), (some "结合本市实际")⟩
theorem rule_32273f68a95a_1 (e : Evidence) :
    review check_32273f68a95a_1 e = .allSupported ↔ aligned check_32273f68a95a_1 e :=
  allSupported_iff check_32273f68a95a_1 e
example : tests check_32273f68a95a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文节选
第一条（节选）　为了满足市民对学前教育的需求，提高保育教育质量，促进学前教育事业发展，根据《中华人民共和国教育法》、《中华人民共和国民办教育促进法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7fec29b3729d_1 : Rule :=
  ⟨"满足市民对学前教育的需求", "提高保育教育质量", ["促进学前教育事业发展"], (some "根据《中华人民共和国教育法》、《中华人民共和国民办教育促进法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7fec29b3729d_1 (e : Evidence) :
    review check_7fec29b3729d_1 e = .allSupported ↔ aligned check_7fec29b3729d_1 e :=
  allSupported_iff check_7fec29b3729d_1 e
example : tests check_7fec29b3729d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第一条（节选）　为保障学校安全,维护正常的教育教学秩序，保护学生、教职员工、学校的合法权益，积极预防、妥善处理学校安全事故，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d0bbd11e06a9_1 : Rule :=
  ⟨"保障学校安全,维护正常的教育教学秩序", "保护学生、教职员工、学校的合法权益", ["积极预防、妥善处理学校安全事故"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d0bbd11e06a9_1 (e : Evidence) :
    review check_d0bbd11e06a9_1 e = .allSupported ↔ aligned check_d0bbd11e06a9_1 e :=
  allSupported_iff check_d0bbd11e06a9_1 e
example : tests check_d0bbd11e06a9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市宗教活动场所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
原文节选
第一条（节选）　为了保护正常的宗教活动，维护宗教活动场所的合法权益，规范宗教活动场所的管理，根据《宗教事务条例》《浙江省宗教事务条例》和其他有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_674c77bc9eb8_1 : Rule :=
  ⟨"保护正常的宗教活动", "维护宗教活动场所的合法权益", ["规范宗教活动场所的管理"], (some "根据《宗教事务条例》《浙江省宗教事务条例》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_674c77bc9eb8_1 (e : Evidence) :
    review check_674c77bc9eb8_1 e = .allSupported ↔ aligned check_674c77bc9eb8_1 e :=
  allSupported_iff check_674c77bc9eb8_1 e
example : tests check_674c77bc9eb8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文节选
第一条（节选）　为了促进居家养老服务社会化发展，满足居住在家的老年人养老服务需求，提高老年人生活质量，根据《中华人民共和国老年人权益保障法》《浙江省社会养老服务促进条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ee6df81f37b6_1 : Rule :=
  ⟨"促进居家养老服务社会化发展", "满足居住在家的老年人养老服务需求", ["提高老年人生活质量"], (some "根据《中华人民共和国老年人权益保障法》《浙江省社会养老服务促进条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ee6df81f37b6_1 (e : Evidence) :
    review check_ee6df81f37b6_1 e = .allSupported ↔ aligned check_ee6df81f37b6_1 e :=
  allSupported_iff check_ee6df81f37b6_1 e
example : tests check_ee6df81f37b6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文节选
第一条（节选）　为规范和促进工会劳动保障法律监督工作，维护劳动者的合法权益，促进经济发展和社会和谐稳定，根据《中华人民共和国劳动法》、《中华人民共和国工会法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_832f856add25_1 : Rule :=
  ⟨"规范和促进工会劳动保障法律监督工作", "维护劳动者的合法权益", ["促进经济发展和社会和谐稳定"], (some "根据《中华人民共和国劳动法》、《中华人民共和国工会法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_832f856add25_1 (e : Evidence) :
    review check_832f856add25_1 e = .allSupported ↔ aligned check_832f856add25_1 e :=
  allSupported_iff check_832f856add25_1 e
example : tests check_832f856add25_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第一条（节选）　为了加强市容和环境卫生管理，创造整洁、优美、文明的城市环境，保障人民身体健康，根据国务院《城市市容和环境卫生管理条例》、《浙江省城市市容和环境卫生管理条例》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_df9634484fae_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "创造整洁、优美、文明的城市环境", ["保障人民身体健康"], (some "根据国务院《城市市容和环境卫生管理条例》、《浙江省城市市容和环境卫生管理条例》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_df9634484fae_1 (e : Evidence) :
    review check_df9634484fae_1 e = .allSupported ↔ aligned check_df9634484fae_1 e :=
  allSupported_iff check_df9634484fae_1 e
example : tests check_df9634484fae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第一条（节选）　为了加强市政设施管理，充分发挥市政设施功能，促进城市经济和社会发展，根据国务院《城市道路管理条例》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d9814042bbfa_1 : Rule :=
  ⟨"加强市政设施管理", "充分发挥市政设施功能", ["促进城市经济和社会发展"], (some "根据国务院《城市道路管理条例》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d9814042bbfa_1 (e : Evidence) :
    review check_d9814042bbfa_1 e = .allSupported ↔ aligned check_d9814042bbfa_1 e :=
  allSupported_iff check_d9814042bbfa_1 e
example : tests check_d9814042bbfa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
原文节选
第一条（节选）　为了加强广播电视管理，保障广播电视设施安全，促进广播电视事业发展，维护广播电视用户合法权益，根据国务院《广播电视管理条例》、《浙江省广播电视管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_645e77e2a964_1 : Rule :=
  ⟨"加强广播电视管理", "保障广播电视设施安全", ["促进广播电视事业发展", "维护广播电视用户合法权益"], (some "根据国务院《广播电视管理条例》、《浙江省广播电视管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_645e77e2a964_1 (e : Evidence) :
    review check_645e77e2a964_1 e = .allSupported ↔ aligned check_645e77e2a964_1 e :=
  allSupported_iff check_645e77e2a964_1 e
example : tests check_645e77e2a964_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文节选
第一条（节选）　为了加强建筑垃圾管理，促进源头减量和资源化利用，推进无废城市建设，保护和改善生态环境，根据《中华人民共和国固体废物污染环境防治法》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4308aac2db1e_1 : Rule :=
  ⟨"加强建筑垃圾管理", "促进源头减量和资源化利用", ["推进无废城市建设", "保护和改善生态环境"], (some "根据《中华人民共和国固体废物污染环境防治法》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4308aac2db1e_1 (e : Evidence) :
    review check_4308aac2db1e_1 e = .allSupported ↔ aligned check_4308aac2db1e_1 e :=
  allSupported_iff check_4308aac2db1e_1 e
example : tests check_4308aac2db1e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第一条（节选）　为了鼓励和规范志愿服务，发展志愿服务事业，弘扬志愿服务精神，培育和践行社会主义核心价值观，建设文明典范城市，根据国务院《志愿服务条例》和其他相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_47fe2886eb36_1 : Rule :=
  ⟨"鼓励和规范志愿服务", "发展志愿服务事业", ["弘扬志愿服务精神", "培育和践行社会主义核心价值观", "建设文明典范城市"], (some "根据国务院《志愿服务条例》和其他相关法律、法规"), (some "结合本市实际")⟩
theorem rule_47fe2886eb36_1 (e : Evidence) :
    review check_47fe2886eb36_1 e = .allSupported ↔ aligned check_47fe2886eb36_1 e :=
  allSupported_iff check_47fe2886eb36_1 e
example : tests check_47fe2886eb36_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第一条（节选）　为了弘扬慈善文化，规范慈善活动，保护慈善活动参与者的合法权益，促进慈善事业发展，根据《中华人民共和国慈善法》《浙江省实施〈中华人民共和国慈善法〉办法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f432637d663b_1 : Rule :=
  ⟨"弘扬慈善文化", "规范慈善活动", ["保护慈善活动参与者的合法权益", "促进慈善事业发展"], (some "根据《中华人民共和国慈善法》《浙江省实施〈中华人民共和国慈善法〉办法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f432637d663b_1 (e : Evidence) :
    review check_f432637d663b_1 e = .allSupported ↔ aligned check_f432637d663b_1 e :=
  allSupported_iff check_f432637d663b_1 e
example : tests check_f432637d663b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市房地产中介服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c0d2c2a7c
原文节选
第一条（节选）　为了加强房地产中介服务管理，维护房地产市场秩序，促进房地产市场发展，保障房地产中介服务活动当事人的合法权益，根据《中华人民共和国城市房地产管理法》及其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_985123821291_1 : Rule :=
  ⟨"加强房地产中介服务管理", "维护房地产市场秩序", ["促进房地产市场发展", "保障房地产中介服务活动当事人的合法权益"], (some "根据《中华人民共和国城市房地产管理法》及其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_985123821291_1 (e : Evidence) :
    review check_985123821291_1 e = .allSupported ↔ aligned check_985123821291_1 e :=
  allSupported_iff check_985123821291_1 e
example : tests check_985123821291_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de170062d0f0d
原文节选
第一条（节选）　为了加强教育督导工作，提高教育质量，促进教育公平，推动教育事业科学发展，根据国务院《教育督导条例》和其他相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d3bba3643b31_1 : Rule :=
  ⟨"加强教育督导工作", "提高教育质量", ["促进教育公平", "推动教育事业科学发展"], (some "根据国务院《教育督导条例》和其他相关法律、法规"), (some "结合本市实际")⟩
theorem rule_d3bba3643b31_1 (e : Evidence) :
    review check_d3bba3643b31_1 e = .allSupported ↔ aligned check_d3bba3643b31_1 e :=
  allSupported_iff check_d3bba3643b31_1 e
example : tests check_d3bba3643b31_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第一条（节选）　为了加强数据资源管理，培育数据要素市场，促进数据合法高效应用，推动数字经济高质量发展，加快推进数字宁波建设，根据《中华人民共和国数据安全法》、《浙江省公共数据条例》、《浙江省数字经济促进条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_17a0f069791d_1 : Rule :=
  ⟨"加强数据资源管理", "培育数据要素市场", ["促进数据合法高效应用", "推动数字经济高质量发展", "加快推进数字宁波建设"], (some "根据《中华人民共和国数据安全法》、《浙江省公共数据条例》、《浙江省数字经济促进条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_17a0f069791d_1 (e : Evidence) :
    review check_17a0f069791d_1 e = .allSupported ↔ aligned check_17a0f069791d_1 e :=
  allSupported_iff check_17a0f069791d_1 e
example : tests check_17a0f069791d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文节选
第一条（节选）　为了加强对文物保护点的保护，继承优秀历史文化遗产，维护历史文化名城风貌，根据《中华人民共和国文物保护法》、《浙江省文物保护管理条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d78dbc6c625a_1 : Rule :=
  ⟨"加强对文物保护点的保护", "继承优秀历史文化遗产", ["维护历史文化名城风貌"], (some "根据《中华人民共和国文物保护法》、《浙江省文物保护管理条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_d78dbc6c625a_1 (e : Evidence) :
    review check_d78dbc6c625a_1 e = .allSupported ↔ aligned check_d78dbc6c625a_1 e :=
  allSupported_iff check_d78dbc6c625a_1 e
example : tests check_d78dbc6c625a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市施工噪声污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13e1f7f63999
原文节选
第一条（节选）　为了防治施工噪声污染，保障公众健康，保护和改善生活环境，维护社会和谐，根据《中华人民共和国噪声污染防治法》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_ded307e0fa1f_1 : Rule :=
  ⟨"防治施工噪声污染", "保障公众健康", ["保护和改善生活环境", "维护社会和谐"], (some "根据《中华人民共和国噪声污染防治法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ded307e0fa1f_1 (e : Evidence) :
    review check_ded307e0fa1f_1 e = .allSupported ↔ aligned check_ded307e0fa1f_1 e :=
  allSupported_iff check_ded307e0fa1f_1 e
example : tests check_ded307e0fa1f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文节选
第一条（节选）　为规范旅游景区建设与管理，提升旅游景区品质和服务质量，维护旅游者和经营者的合法权益，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3973bc4a6843_1 : Rule :=
  ⟨"规范旅游景区建设与管理", "提升旅游景区品质和服务质量", ["维护旅游者和经营者的合法权益"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_3973bc4a6843_1 (e : Evidence) :
    review check_3973bc4a6843_1 e = .allSupported ↔ aligned check_3973bc4a6843_1 e :=
  allSupported_iff check_3973bc4a6843_1 e
example : tests check_3973bc4a6843_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文节选
第一条（节选）　为了加强殡葬管理，深化殡葬改革，保护土地资源和生态环境，促进社会主义精神文明建设，根据国务院《殡葬管理条例》和《浙江省殡葬管理条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_75aea8d96bfc_1 : Rule :=
  ⟨"加强殡葬管理", "深化殡葬改革", ["保护土地资源和生态环境", "促进社会主义精神文明建设"], (some "根据国务院《殡葬管理条例》和《浙江省殡葬管理条例》"), (some "结合本市实际")⟩
theorem rule_75aea8d96bfc_1 (e : Evidence) :
    review check_75aea8d96bfc_1 e = .allSupported ↔ aligned check_75aea8d96bfc_1 e :=
  allSupported_iff check_75aea8d96bfc_1 e
example : tests check_75aea8d96bfc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第一条（节选）　为了促进民办教育事业的健康发展，维护民办学校及其举办者、教职工和受教育者的合法权益，根据《中华人民共和国民办教育促进法》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3ee3c60b51c1_1 : Rule :=
  ⟨"促进民办教育事业的健康发展", "维护民办学校及其举办者、教职工和受教育者的合法权益", [], (some "根据《中华人民共和国民办教育促进法》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3ee3c60b51c1_1 (e : Evidence) :
    review check_3ee3c60b51c1_1 e = .allSupported ↔ aligned check_3ee3c60b51c1_1 e :=
  allSupported_iff check_3ee3c60b51c1_1 e
example : tests check_3ee3c60b51c1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1
原文节选
第一条（节选）　为了合理开发利用和保护气候资源，科学应对气候变化，有效推进生态文明建设，根据《中华人民共和国气象法》《中华人民共和国可再生能源法》《浙江省气象条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ef22c24a3374_1 : Rule :=
  ⟨"合理开发利用和保护气候资源", "科学应对气候变化", ["有效推进生态文明建设"], (some "根据《中华人民共和国气象法》《中华人民共和国可再生能源法》《浙江省气象条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ef22c24a3374_1 (e : Evidence) :
    review check_ef22c24a3374_1 e = .allSupported ↔ aligned check_ef22c24a3374_1 e :=
  allSupported_iff check_ef22c24a3374_1 e
example : tests check_ef22c24a3374_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebadb4ce56dba
原文节选
第一条（节选）　为了防御气象灾害，保障人民生命和财产安全，促进经济社会可持续发展，根据《中华人民共和国气象法》《气象灾害防御条例》《浙江省气象条例》《浙江省气象灾害防御条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8699ace607c4_1 : Rule :=
  ⟨"防御气象灾害", "保障人民生命和财产安全", ["促进经济社会可持续发展"], (some "根据《中华人民共和国气象法》《气象灾害防御条例》《浙江省气象条例》《浙江省气象灾害防御条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_8699ace607c4_1 (e : Evidence) :
    review check_8699ace607c4_1 e = .allSupported ↔ aligned check_8699ace607c4_1 e :=
  allSupported_iff check_8699ace607c4_1 e
example : tests check_8699ace607c4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第一条（节选）　为加强水资源统一管理，合理开发利用和保护水资源，充分发挥水资源的综合效益，根据《中华人民共和国水法》等有关法律、法规规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_684860845023_1 : Rule :=
  ⟨"加强水资源统一管理", "合理开发利用和保护水资源", ["充分发挥水资源的综合效益"], (some "根据《中华人民共和国水法》等有关法律、法规规定"), (some "结合本市实际情况")⟩
theorem rule_684860845023_1 (e : Evidence) :
    review check_684860845023_1 e = .allSupported ↔ aligned check_684860845023_1 e :=
  allSupported_iff check_684860845023_1 e
example : tests check_684860845023_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文节选
第一条（节选）　为了加强河道管理，保障防洪安全和排涝通畅，保护水生态环境，发挥河道的综合功能和效益，根据《中华人民共和国水法》《中华人民共和国河道管理条例》《浙江省河道管理条例》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4b613b7f200e_1 : Rule :=
  ⟨"加强河道管理", "保障防洪安全和排涝通畅", ["保护水生态环境", "发挥河道的综合功能和效益"], (some "根据《中华人民共和国水法》《中华人民共和国河道管理条例》《浙江省河道管理条例》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4b613b7f200e_1 (e : Evidence) :
    review check_4b613b7f200e_1 e = .allSupported ↔ aligned check_4b613b7f200e_1 e :=
  allSupported_iff check_4b613b7f200e_1 e
example : tests check_4b613b7f200e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26
原文节选
第一条（节选）　为了贯彻依法治国方略，加强法制宣传教育工作，提高公民法律素质和社会法治化管理水平，推进依法治市，保障公民合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ad434c1bc0a2_1 : Rule :=
  ⟨"贯彻依法治国方略", "加强法制宣传教育工作", ["提高公民法律素质和社会法治化管理水平", "推进依法治市", "保障公民合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ad434c1bc0a2_1 (e : Evidence) :
    review check_ad434c1bc0a2_1 e = .allSupported ↔ aligned check_ad434c1bc0a2_1 e :=
  allSupported_iff check_ad434c1bc0a2_1 e
example : tests check_ad434c1bc0a2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc96f456499a
原文节选
第一条（节选）　为了促进法治乡村建设，推动乡村治理体系和治理能力现代化，服务和保障乡村振兴战略的实施，根据相关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_baaeaea0ec70_1 : Rule :=
  ⟨"促进法治乡村建设", "推动乡村治理体系和治理能力现代化", ["服务和保障乡村振兴战略的实施"], (some "根据相关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_baaeaea0ec70_1 (e : Evidence) :
    review check_baaeaea0ec70_1 e = .allSupported ↔ aligned check_baaeaea0ec70_1 e :=
  allSupported_iff check_baaeaea0ec70_1 e
example : tests check_baaeaea0ec70_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应与使用安全，规范燃气市场经营秩序，维护燃气经营者和燃气用户的合法权益，促进燃气事业健康发展，根据国务院《城镇燃气管理条例》、《浙江省燃气管理条例》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_96e9ff15fea7_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应与使用安全", ["规范燃气市场经营秩序", "维护燃气经营者和燃气用户的合法权益", "促进燃气事业健康发展"], (some "根据国务院《城镇燃气管理条例》、《浙江省燃气管理条例》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_96e9ff15fea7_1 (e : Evidence) :
    review check_96e9ff15fea7_1 e = .allSupported ↔ aligned check_96e9ff15fea7_1 e :=
  allSupported_iff check_96e9ff15fea7_1 e
example : tests check_96e9ff15fea7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
原文节选
第一条（节选）　为了加强爱国卫生工作，提高社会卫生水平，保障公民身体健康，根据国家有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6189c2d16e07_1 : Rule :=
  ⟨"加强爱国卫生工作", "提高社会卫生水平", ["保障公民身体健康"], (some "根据国家有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6189c2d16e07_1 (e : Evidence) :
    review check_6189c2d16e07_1 e = .allSupported ↔ aligned check_6189c2d16e07_1 e :=
  allSupported_iff check_6189c2d16e07_1 e
example : tests check_6189c2d16e07_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文节选
第一条（节选）　为了保护和改善环境，防治污染，保障环境安全与公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》和其他有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_2acdb610d04e_1 : Rule :=
  ⟨"保护和改善环境", "防治污染", ["保障环境安全与公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2acdb610d04e_1 (e : Evidence) :
    review check_2acdb610d04e_1 e = .allSupported ↔ aligned check_2acdb610d04e_1 e :=
  allSupported_iff check_2acdb610d04e_1 e
example : tests check_2acdb610d04e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市生产经营单位安全生产主体责任规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98
原文节选
第一条（节选）　为了落实生产经营单位安全生产主体责任，防范生产安全事故，保障人民群众生命财产安全，促进经济社会持续健康发展，根据《中华人民共和国安全生产法》《浙江省安全生产条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_5502998de470_1 : Rule :=
  ⟨"落实生产经营单位安全生产主体责任", "防范生产安全事故", ["保障人民群众生命财产安全", "促进经济社会持续健康发展"], (some "根据《中华人民共和国安全生产法》《浙江省安全生产条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5502998de470_1 (e : Evidence) :
    review check_5502998de470_1 e = .allSupported ↔ aligned check_5502998de470_1 e :=
  allSupported_iff check_5502998de470_1 e
example : tests check_5502998de470_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善城乡环境，推进生态文明建设，根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1532cc55f251_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善城乡环境", ["推进生态文明建设"], (some "根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1532cc55f251_1 (e : Evidence) :
    review check_1532cc55f251_1 e = .allSupported ↔ aligned check_1532cc55f251_1 e :=
  allSupported_iff check_1532cc55f251_1 e
example : tests check_1532cc55f251_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市电动自行车充电安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e0264032f3
原文节选
第一条（节选）　为了加强电动自行车充电安全管理，预防和减少火灾等事故，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》《浙江省消防条例》《浙江省电动自行车管理条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_4f342117b5fa_1 : Rule :=
  ⟨"加强电动自行车充电安全管理", "预防和减少火灾等事故", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》《浙江省消防条例》《浙江省电动自行车管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_4f342117b5fa_1 (e : Evidence) :
    review check_4f342117b5fa_1 e = .allSupported ↔ aligned check_4f342117b5fa_1 e :=
  allSupported_iff check_4f342117b5fa_1 e
example : tests check_4f342117b5fa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文节选
第一条（节选）　为了加强电梯安全监督管理，消除电梯安全隐患和故障，预防和处置电梯安全事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《浙江省特种设备安全管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9d4dc449bf19_1 : Rule :=
  ⟨"加强电梯安全监督管理", "消除电梯安全隐患和故障", ["预防和处置电梯安全事故", "保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》《浙江省特种设备安全管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9d4dc449bf19_1 (e : Evidence) :
    review check_9d4dc449bf19_1 e = .allSupported ↔ aligned check_9d4dc449bf19_1 e :=
  allSupported_iff check_9d4dc449bf19_1 e
example : tests check_9d4dc449bf19_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第一条（节选）　为了规范社会信用管理，保护信用主体合法权益，加强社会信用体系建设，提高全社会诚信意识和信用水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ad1ef6f1b9bd_1 : Rule :=
  ⟨"规范社会信用管理", "保护信用主体合法权益", ["加强社会信用体系建设", "提高全社会诚信意识和信用水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ad1ef6f1b9bd_1 (e : Evidence) :
    review check_ad1ef6f1b9bd_1 e = .allSupported ↔ aligned check_ad1ef6f1b9bd_1 e :=
  allSupported_iff check_ad1ef6f1b9bd_1 e
example : tests check_ad1ef6f1b9bd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第一条（节选）　为了加强和规范科学技术普及工作，提高公民科学文化素质，促进创新型城市建设，推动经济发展和社会进步，根据《中华人民共和国科学技术普及法》《中华人民共和国科学技术进步法》《浙江省公共文化服务保障条例》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_60c958db5407_1 : Rule :=
  ⟨"加强和规范科学技术普及工作", "提高公民科学文化素质", ["促进创新型城市建设", "推动经济发展和社会进步"], (some "根据《中华人民共和国科学技术普及法》《中华人民共和国科学技术进步法》《浙江省公共文化服务保障条例》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_60c958db5407_1 (e : Evidence) :
    review check_60c958db5407_1 e = .allSupported ↔ aligned check_60c958db5407_1 e :=
  allSupported_iff check_60c958db5407_1 e
example : tests check_60c958db5407_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第一条（节选）　为了深入实施创新驱动发展战略，全面提升自主创新和科技成果转化应用能力，加快建设高水平创新型城市，根据《中华人民共和国科学技术进步法》《浙江省科学技术进步条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_934c12544aa9_1 : Rule :=
  ⟨"深入实施创新驱动发展战略", "全面提升自主创新和科技成果转化应用能力", ["加快建设高水平创新型城市"], (some "根据《中华人民共和国科学技术进步法》《浙江省科学技术进步条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_934c12544aa9_1 (e : Evidence) :
    review check_934c12544aa9_1 e = .allSupported ↔ aligned check_934c12544aa9_1 e :=
  allSupported_iff check_934c12544aa9_1 e
example : tests check_934c12544aa9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第一条（节选）　为了加强精神卫生工作，提高市民的精神健康水平，保护精神障碍者的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_37398e1d1bef_1 : Rule :=
  ⟨"加强精神卫生工作", "提高市民的精神健康水平", ["保护精神障碍者的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_37398e1d1bef_1 (e : Evidence) :
    review check_37398e1d1bef_1 e = .allSupported ↔ aligned check_37398e1d1bef_1 e :=
  allSupported_iff check_37398e1d1bef_1 e
example : tests check_37398e1d1bef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第一条（节选）　为了满足市民终身学习需求，促进终身教育发展，推进学习型社会建设，根据《中华人民共和国教育法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c6d7483ef278_1 : Rule :=
  ⟨"满足市民终身学习需求", "促进终身教育发展", ["推进学习型社会建设"], (some "根据《中华人民共和国教育法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c6d7483ef278_1 (e : Evidence) :
    review check_c6d7483ef278_1 e = .allSupported ↔ aligned check_c6d7483ef278_1 e :=
  allSupported_iff check_c6d7483ef278_1 e
example : tests check_c6d7483ef278_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文节选
第一条（节选）　为了引导和规范职业技能培训活动，提高劳动者职业素质和就业创业能力，服务经济社会高质量发展，根据《中华人民共和国职业教育法》、《中华人民共和国就业促进法》、《浙江省就业促进条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f6abd23a9fe9_1 : Rule :=
  ⟨"引导和规范职业技能培训活动", "提高劳动者职业素质和就业创业能力", ["服务经济社会高质量发展"], (some "根据《中华人民共和国职业教育法》、《中华人民共和国就业促进法》、《浙江省就业促进条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f6abd23a9fe9_1 (e : Evidence) :
    review check_f6abd23a9fe9_1 e = .allSupported ↔ aligned check_f6abd23a9fe9_1 e :=
  allSupported_iff check_f6abd23a9fe9_1 e
example : tests check_f6abd23a9fe9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第一条（节选）　为推动全社会节约能源，提高能源利用效率，保护和改善环境，建设资源节约型、环境友好型社会，促进经济社会全面协调可持续发展，根据《中华人民共和国节约能源法》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1787aa1f89ec_1 : Rule :=
  ⟨"推动全社会节约能源", "提高能源利用效率", ["保护和改善环境", "建设资源节约型、环境友好型社会", "促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国节约能源法》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1787aa1f89ec_1 (e : Evidence) :
    review check_1787aa1f89ec_1 e = .allSupported ↔ aligned check_1787aa1f89ec_1 e :=
  allSupported_iff check_1787aa1f89ec_1 e
example : tests check_1787aa1f89ec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文节选
第一条（节选）　为了加强菜市场建设和管理，规范菜市场经营秩序，提升菜市场服务水平，保障菜市场举办者、经营者和消费者合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e4bc445c2a98_1 : Rule :=
  ⟨"加强菜市场建设和管理", "规范菜市场经营秩序", ["提升菜市场服务水平", "保障菜市场举办者、经营者和消费者合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e4bc445c2a98_1 (e : Evidence) :
    review check_e4bc445c2a98_1 e = .allSupported ↔ aligned check_e4bc445c2a98_1 e :=
  allSupported_iff check_e4bc445c2a98_1 e
example : tests check_e4bc445c2a98_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第一条（节选）　为保护和合理利用象山港海洋和渔业资源，促进港域经济和社会的可持续发展，根据《中华人民共和国海洋环境保护法》、《中华人民共和国渔业法》、《浙江省海洋环境保护条例》等有关法律、法规，结合象山港实际，制定本条例。
并列立法目的与制定依据
-/
def check_28c97f0a803d_1 : Rule :=
  ⟨"保护和合理利用象山港海洋和渔业资源", "促进港域经济和社会的可持续发展", [], (some "根据《中华人民共和国海洋环境保护法》、《中华人民共和国渔业法》、《浙江省海洋环境保护条例》等有关法律、法规"), (some "结合象山港实际")⟩
theorem rule_28c97f0a803d_1 (e : Evidence) :
    review check_28c97f0a803d_1 e = .allSupported ↔ aligned check_28c97f0a803d_1 e :=
  allSupported_iff check_28c97f0a803d_1 e
example : tests check_28c97f0a803d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文节选
第一条（节选）　为了加强非机动车管理，保障道路交通有序、安全、畅通，保护公民、法人和其他组织的合法权益，根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_019cb12078a6_1 : Rule :=
  ⟨"加强非机动车管理", "保障道路交通有序、安全、畅通", ["保护公民、法人和其他组织的合法权益"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_019cb12078a6_1 (e : Evidence) :
    review check_019cb12078a6_1 e = .allSupported ↔ aligned check_019cb12078a6_1 e :=
  allSupported_iff check_019cb12078a6_1 e
example : tests check_019cb12078a6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804ae93097625b
原文节选
第一条（节选）　为了加强对非物质文化遗产的保护，继承和弘扬中华优秀传统文化，根据《中华人民共和国非物质文化遗产法》和其他法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_518174251823_1 : Rule :=
  ⟨"加强对非物质文化遗产的保护", "继承和弘扬中华优秀传统文化", [], (some "根据《中华人民共和国非物质文化遗产法》和其他法律、法规"), (some "结合本市实际")⟩
theorem rule_518174251823_1 (e : Evidence) :
    review check_518174251823_1 e = .allSupported ↔ aligned check_518174251823_1 e :=
  allSupported_iff check_518174251823_1 e
example : tests check_518174251823_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁波市韭山列岛海洋生态自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96164177a0161653ac67c138e
原文节选
第一条（节选）　为了保护韭山列岛海洋生态自然保护区的生态环境，促进海洋科学研究和海洋经济的可持续发展，根据《中华人民共和国海洋环境保护法》、《中华人民共和国自然保护区条例》等有关法律、法规，结合韭山列岛海洋生态自然保护区实际，制定本条例。
并列立法目的与制定依据
-/
def check_a390109c28f6_1 : Rule :=
  ⟨"保护韭山列岛海洋生态自然保护区的生态环境", "促进海洋科学研究和海洋经济的可持续发展", [], (some "根据《中华人民共和国海洋环境保护法》、《中华人民共和国自然保护区条例》等有关法律、法规"), (some "结合韭山列岛海洋生态自然保护区实际")⟩
theorem rule_a390109c28f6_1 (e : Evidence) :
    review check_a390109c28f6_1 e = .allSupported ↔ aligned check_a390109c28f6_1 e :=
  allSupported_iff check_a390109c28f6_1 e
example : tests check_a390109c28f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
