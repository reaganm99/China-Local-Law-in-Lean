import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第一条（节选）　为了规范和加强专利管理，保护专利权人的合法权益，鼓励发明创造，促进专利运用，增强自主创新能力，根据《中华人民共和国专利法》、《山东省专利条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_c70014a067ec_1 : Rule :=
  ⟨"规范和加强专利管理", "保护专利权人的合法权益", ["鼓励发明创造", "促进专利运用", "增强自主创新能力"], (some "根据《中华人民共和国专利法》、《山东省专利条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c70014a067ec_1 (e : Evidence) :
    review check_c70014a067ec_1 e = .allSupported ↔ aligned check_c70014a067ec_1 e :=
  allSupported_iff check_c70014a067ec_1 e
example : tests check_c70014a067ec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第一条（节选）　为了推进企业民主管理，保障职工依法行使民主权利，维护职工合法权益，构建和谐劳动关系，促进企业科学发展，根据《中华人民共和国工会法》、《中华人民共和国公司法》、《中华人民共和国劳动合同法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_450c1c9ee4cc_1 : Rule :=
  ⟨"推进企业民主管理", "保障职工依法行使民主权利", ["维护职工合法权益", "构建和谐劳动关系", "促进企业科学发展"], (some "根据《中华人民共和国工会法》、《中华人民共和国公司法》、《中华人民共和国劳动合同法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_450c1c9ee4cc_1 (e : Evidence) :
    review check_450c1c9ee4cc_1 e = .allSupported ↔ aligned check_450c1c9ee4cc_1 e :=
  allSupported_iff check_450c1c9ee4cc_1 e
example : tests check_450c1c9ee4cc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第一条（节选）　为了加强信息化建设，提高信息化水平，促进经济发展和社会进步，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a29dac7b1305_1 : Rule :=
  ⟨"加强信息化建设", "提高信息化水平", ["促进经济发展和社会进步"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a29dac7b1305_1 (e : Evidence) :
    review check_a29dac7b1305_1 e = .allSupported ↔ aligned check_a29dac7b1305_1 e :=
  allSupported_iff check_a29dac7b1305_1 e
example : tests check_a29dac7b1305_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第一条（节选）　为了促进和保障全域公园城市建设管理，提升城市品质和能级，推动经济社会高质量发展，满足人民群众美好生活的需要，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4e77e667146b_1 : Rule :=
  ⟨"促进和保障全域公园城市建设管理", "提升城市品质和能级", ["推动经济社会高质量发展", "满足人民群众美好生活的需要"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_4e77e667146b_1 (e : Evidence) :
    review check_4e77e667146b_1 e = .allSupported ↔ aligned check_4e77e667146b_1 e :=
  allSupported_iff check_4e77e667146b_1 e
example : tests check_4e77e667146b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市农业综合开发项目管护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d18195111f
原文节选
第一条（节选）　为了加强农业综合开发项目的管护，提高农业综合生产能力，促进农业可持续发展，根据有关法律法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_214e34e24580_1 : Rule :=
  ⟨"加强农业综合开发项目的管护", "提高农业综合生产能力", ["促进农业可持续发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_214e34e24580_1 (e : Evidence) :
    review check_214e34e24580_1 e = .allSupported ↔ aligned check_214e34e24580_1 e :=
  allSupported_iff check_214e34e24580_1 e
example : tests check_214e34e24580_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第一条（节选）　为了加强地下管线管理，合理利用地下空间资源，保障地下管线有序建设和安全运行，根据《中华人民共和国城乡规划法》、《中华人民共和国建筑法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c7fd25d443ef_1 : Rule :=
  ⟨"加强地下管线管理", "合理利用地下空间资源", ["保障地下管线有序建设和安全运行"], (some "根据《中华人民共和国城乡规划法》、《中华人民共和国建筑法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c7fd25d443ef_1 (e : Evidence) :
    review check_c7fd25d443ef_1 e = .allSupported ↔ aligned check_c7fd25d443ef_1 e :=
  allSupported_iff check_c7fd25d443ef_1 e
example : tests check_c7fd25d443ef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文节选
第一条（节选）　为了科学合理地制定城乡规划，加强城乡规划管理，保障城乡规划实施，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》、《山东省城乡规划条例》等法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_06f1855bafa6_1 : Rule :=
  ⟨"科学合理地制定城乡规划", "加强城乡规划管理", ["保障城乡规划实施", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》、《山东省城乡规划条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_06f1855bafa6_1 (e : Evidence) :
    review check_06f1855bafa6_1 e = .allSupported ↔ aligned check_06f1855bafa6_1 e :=
  allSupported_iff check_06f1855bafa6_1 e
example : tests check_06f1855bafa6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第一条（节选）　为加强城市绿化工作，保护和改善城市生态环境，根据《中华人民共和国城市规划法》、《中华人民共和国森林法》和《城市绿化条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_367c357a3d58_1 : Rule :=
  ⟨"加强城市绿化工作", "保护和改善城市生态环境", [], (some "根据《中华人民共和国城市规划法》、《中华人民共和国森林法》和《城市绿化条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_367c357a3d58_1 (e : Evidence) :
    review check_367c357a3d58_1 e = .allSupported ↔ aligned check_367c357a3d58_1 e :=
  allSupported_iff check_367c357a3d58_1 e
example : tests check_367c357a3d58_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文节选
第一条（节选）　为加强对基本农田的保护，促进农业生产和国民经济的发展，根据国家有关法律、法规的规定，结合我市实际，制定本办法。
并列立法目的与制定依据
-/
def check_ec16154cc421_1 : Rule :=
  ⟨"加强对基本农田的保护", "促进农业生产和国民经济的发展", [], (some "根据国家有关法律、法规的规定"), (some "结合我市实际")⟩
theorem rule_ec16154cc421_1 (e : Evidence) :
    review check_ec16154cc421_1 e = .allSupported ↔ aligned check_ec16154cc421_1 e :=
  allSupported_iff check_ec16154cc421_1 e
example : tests check_ec16154cc421_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市太河水库饮用水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2
原文节选
第一条（节选）　为了加强太河水库饮用水源地的保护管理，发挥水库防洪、供水功能，防止水污染，保障饮用水安全，根据《中华人民共和国生态环境法典》《中华人民共和国水法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9e3a5f471a41_1 : Rule :=
  ⟨"加强太河水库饮用水源地的保护管理", "发挥水库防洪、供水功能", ["防止水污染", "保障饮用水安全"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国水法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9e3a5f471a41_1 (e : Evidence) :
    review check_9e3a5f471a41_1 e = .allSupported ↔ aligned check_9e3a5f471a41_1 e :=
  allSupported_iff check_9e3a5f471a41_1 e
example : tests check_9e3a5f471a41_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第一条（节选）　为了规范居家养老服务，满足老年人的居家养老服务需求，促进居家养老服务高质量发展，根据《中华人民共和国老年人权益保障法》、《山东省养老服务条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_027ede070cb1_1 : Rule :=
  ⟨"规范居家养老服务", "满足老年人的居家养老服务需求", ["促进居家养老服务高质量发展"], (some "根据《中华人民共和国老年人权益保障法》、《山东省养老服务条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_027ede070cb1_1 (e : Evidence) :
    review check_027ede070cb1_1 e = .allSupported ↔ aligned check_027ede070cb1_1 e :=
  allSupported_iff check_027ede070cb1_1 e
example : tests check_027ede070cb1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第一条（节选）　为了加强市政基础设施管理，保障市政基础设施安全、高效运行，充分发挥市政基础设施功能，促进经济社会高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a706f4520460_1 : Rule :=
  ⟨"加强市政基础设施管理", "保障市政基础设施安全、高效运行", ["充分发挥市政基础设施功能", "促进经济社会高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a706f4520460_1 (e : Evidence) :
    review check_a706f4520460_1 e = .allSupported ↔ aligned check_a706f4520460_1 e :=
  allSupported_iff check_a706f4520460_1 e
example : tests check_a706f4520460_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文节选
第一条（节选）　为了倡导奉献、友爱、互助、进步的志愿服务精神，规范志愿服务活动，保障志愿服务组织、志愿者和志愿服务对象的合法权益，促进志愿服务事业发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f9c9473f78d8_1 : Rule :=
  ⟨"倡导奉献、友爱、互助、进步的志愿服务精神", "规范志愿服务活动", ["保障志愿服务组织、志愿者和志愿服务对象的合法权益", "促进志愿服务事业发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_f9c9473f78d8_1 (e : Evidence) :
    review check_f9c9473f78d8_1 e = .allSupported ↔ aligned check_f9c9473f78d8_1 e :=
  allSupported_iff check_f9c9473f78d8_1 e
example : tests check_f9c9473f78d8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第一条（节选）　为了规范招标投标活动，提高资金使用效益，保证工程建设项目质量，保护国家利益、社会公共利益、招标投标活动当事人的合法权益，根据《中华人民共和国招标投标法》、《中华人民共和国招标投标法实施条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c4f65ec0abb4_1 : Rule :=
  ⟨"规范招标投标活动", "提高资金使用效益", ["保证工程建设项目质量", "保护国家利益、社会公共利益、招标投标活动当事人的合法权益"], (some "根据《中华人民共和国招标投标法》、《中华人民共和国招标投标法实施条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c4f65ec0abb4_1 (e : Evidence) :
    review check_c4f65ec0abb4_1 e = .allSupported ↔ aligned check_c4f65ec0abb4_1 e :=
  allSupported_iff check_c4f65ec0abb4_1 e
example : tests check_c4f65ec0abb4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第一条（节选）　为了加强文物保护和管理，继承历史文化遗产，根据《中华人民共和国文物保护法》《山东省文物保护条例》等法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_da961abc1585_1 : Rule :=
  ⟨"加强文物保护和管理", "继承历史文化遗产", [], (some "根据《中华人民共和国文物保护法》《山东省文物保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_da961abc1585_1 (e : Evidence) :
    review check_da961abc1585_1 e = .allSupported ↔ aligned check_da961abc1585_1 e :=
  allSupported_iff check_da961abc1585_1 e
example : tests check_da961abc1585_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文节选
第一条（节选）　为了保护林木资源，改善生态环境，根据《中华人民共和国森林法》等有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_bba5986f57b5_1 : Rule :=
  ⟨"保护林木资源", "改善生态环境", [], (some "根据《中华人民共和国森林法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_bba5986f57b5_1 (e : Evidence) :
    review check_bba5986f57b5_1 e = .allSupported ↔ aligned check_bba5986f57b5_1 e :=
  allSupported_iff check_bba5986f57b5_1 e
example : tests check_bba5986f57b5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第一条（节选）　为了加强水资源的保护与管理，合理开发利用水资源，发挥水资源的综合效益，实现水资源可持续利用，根据《中华人民共和国水法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dc53312064fc_1 : Rule :=
  ⟨"加强水资源的保护与管理", "合理开发利用水资源", ["发挥水资源的综合效益", "实现水资源可持续利用"], (some "根据《中华人民共和国水法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_dc53312064fc_1 (e : Evidence) :
    review check_dc53312064fc_1 e = .allSupported ↔ aligned check_dc53312064fc_1 e :=
  allSupported_iff check_dc53312064fc_1 e
example : tests check_dc53312064fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市油区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d1637095669
原文节选
第一条（节选）　为加强油区管理，保障国家石油、天然气资源的勘探、开采，维护油区生产、生活秩序，促进油区经济发展，根据国家有关规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_cf3ea7570375_1 : Rule :=
  ⟨"加强油区管理", "保障国家石油、天然气资源的勘探、开采", ["维护油区生产、生活秩序", "促进油区经济发展"], (some "根据国家有关规定"), (some "结合本市实际")⟩
theorem rule_cf3ea7570375_1 (e : Evidence) :
    review check_cf3ea7570375_1 e = .allSupported ↔ aligned check_cf3ea7570375_1 e :=
  allSupported_iff check_cf3ea7570375_1 e
example : tests check_cf3ea7570375_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第一条（节选）　为了预防和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》、《山东省消防条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7e20130375a1_1 : Rule :=
  ⟨"预防和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《山东省消防条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_7e20130375a1_1 (e : Evidence) :
    review check_7e20130375a1_1 e = .allSupported ↔ aligned check_7e20130375a1_1 e :=
  allSupported_iff check_7e20130375a1_1 e
example : tests check_7e20130375a1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第一条（节选）　为了加强燃气管理，保障公民生命财产安全和公共安全，维护燃气用户和燃气经营企业的合法权益，促进燃气事业健康发展，根据《城镇燃气管理条例》《山东省燃气管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_01e3bef050d1_1 : Rule :=
  ⟨"加强燃气管理", "保障公民生命财产安全和公共安全", ["维护燃气用户和燃气经营企业的合法权益", "促进燃气事业健康发展"], (some "根据《城镇燃气管理条例》《山东省燃气管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_01e3bef050d1_1 (e : Evidence) :
    review check_01e3bef050d1_1 e = .allSupported ↔ aligned check_01e3bef050d1_1 e :=
  allSupported_iff check_01e3bef050d1_1 e
example : tests check_01e3bef050d1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理相关主体的合法权益，保障物业的依法、安全、合理使用，营造良好的生活、工作环境，促进美丽和谐社区建设，根据相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a19fcb1ab656_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理相关主体的合法权益", ["保障物业的依法、安全、合理使用", "营造良好的生活、工作环境", "促进美丽和谐社区建设"], (some "根据相关法律、法规"), (some "结合本市实际")⟩
theorem rule_a19fcb1ab656_1 (e : Evidence) :
    review check_a19fcb1ab656_1 e = .allSupported ↔ aligned check_a19fcb1ab656_1 e :=
  allSupported_iff check_a19fcb1ab656_1 e
example : tests check_a19fcb1ab656_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
原文节选
第一条（节选）　为加强生猪屠宰管理，提高生猪产品质量，保障城乡居民身体健康，根据国家法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_6c90f1998add_1 : Rule :=
  ⟨"加强生猪屠宰管理", "提高生猪产品质量", ["保障城乡居民身体健康"], (some "根据国家法律、法规"), (some "结合本市实际")⟩
theorem rule_6c90f1998add_1 (e : Evidence) :
    review check_6c90f1998add_1 e = .allSupported ↔ aligned check_6c90f1998add_1 e :=
  allSupported_iff check_6c90f1998add_1 e
example : tests check_6c90f1998add_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市田庄水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236e7fce59c7
原文节选
第一条（节选）　为了加强田庄水库和沂河沂源源头水保护区的保护管理，发挥水库防洪、供水功能，防止水体污染，保障用水安全，根据《中华人民共和国生态环境法典》《中华人民共和国水法》《水库大坝安全管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4acb9d271eeb_1 : Rule :=
  ⟨"加强田庄水库和沂河沂源源头水保护区的保护管理", "发挥水库防洪、供水功能", ["防止水体污染", "保障用水安全"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国水法》《水库大坝安全管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_4acb9d271eeb_1 (e : Evidence) :
    review check_4acb9d271eeb_1 e = .allSupported ↔ aligned check_4acb9d271eeb_1 e :=
  allSupported_iff check_4acb9d271eeb_1 e
example : tests check_4acb9d271eeb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第一条（节选）　为了规范和促进矛盾纠纷预防化解工作，保障人民群众合法权益，维护社会和谐稳定，推动更高水平平安淄博建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_20d9fd2edc59_1 : Rule :=
  ⟨"规范和促进矛盾纠纷预防化解工作", "保障人民群众合法权益", ["维护社会和谐稳定", "推动更高水平平安淄博建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_20d9fd2edc59_1 (e : Evidence) :
    review check_20d9fd2edc59_1 e = .allSupported ↔ aligned check_20d9fd2edc59_1 e :=
  allSupported_iff check_20d9fd2edc59_1 e
example : tests check_20d9fd2edc59_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市萌山水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d
原文节选
第一条（节选）　为了加强萌山水库保护管理，防止水体污染，发挥水库防洪、供水和生态功能，根据《中华人民共和国生态环境法典》《中华人民共和国水法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8036a5a74981_1 : Rule :=
  ⟨"加强萌山水库保护管理", "防止水体污染", ["发挥水库防洪、供水和生态功能"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国水法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_8036a5a74981_1 (e : Evidence) :
    review check_8036a5a74981_1 e = .allSupported ↔ aligned check_8036a5a74981_1 e :=
  allSupported_iff check_8036a5a74981_1 e
example : tests check_8036a5a74981_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
原文节选
第一条（节选）　为了保护、传承和弘扬陶瓷琉璃文化，促进本市陶瓷琉璃产业高质量发展，提升城市影响力和知名度，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d51f1da6bd51_1 : Rule :=
  ⟨"保护、传承和弘扬陶瓷琉璃文化", "促进本市陶瓷琉璃产业高质量发展", ["提升城市影响力和知名度"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d51f1da6bd51_1 (e : Evidence) :
    review check_d51f1da6bd51_1 e = .allSupported ↔ aligned check_d51f1da6bd51_1 e :=
  allSupported_iff check_d51f1da6bd51_1 e
example : tests check_d51f1da6bd51_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淄博市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1263921759f
原文节选
第一条（节选）　为了加强黄河水资源节约集约利用，提高用水效率，保护和改善生态环境，促进经济社会高质量发展，根据《中华人民共和国水法》《中华人民共和国黄河保护法》等法律法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_1dbdd09f77f2_1 : Rule :=
  ⟨"加强黄河水资源节约集约利用", "提高用水效率", ["保护和改善生态环境", "促进经济社会高质量发展"], (some "根据《中华人民共和国水法》《中华人民共和国黄河保护法》等法律法规"), (some "结合本市实际")⟩
theorem rule_1dbdd09f77f2_1 (e : Evidence) :
    review check_1dbdd09f77f2_1 e = .allSupported ↔ aligned check_1dbdd09f77f2_1 e :=
  allSupported_iff check_1dbdd09f77f2_1 e
example : tests check_1dbdd09f77f2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
