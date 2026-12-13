import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第一条（节选）　为了优化中小企业发展环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，支持中小企业创业创新，促进中小企业高质量发展，根据《中华人民共和国中小企业促进法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a7b60cb15b17_1 : Rule :=
  ⟨"优化中小企业发展环境", "保障中小企业公平参与市场竞争", ["维护中小企业合法权益", "支持中小企业创业创新", "促进中小企业高质量发展"], (some "根据《中华人民共和国中小企业促进法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a7b60cb15b17_1 (e : Evidence) :
    review check_a7b60cb15b17_1 e = .allSupported ↔ aligned check_a7b60cb15b17_1 e :=
  allSupported_iff check_a7b60cb15b17_1 e
example : tests check_a7b60cb15b17_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第一条（节选）　为了加强中小学校规划建设和校舍场地管理，促进教育事业发展，根据有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_ac34d7313b31_1 : Rule :=
  ⟨"加强中小学校规划建设和校舍场地管理", "促进教育事业发展", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ac34d7313b31_1 (e : Evidence) :
    review check_ac34d7313b31_1 e = .allSupported ↔ aligned check_ac34d7313b31_1 e :=
  allSupported_iff check_ac34d7313b31_1 e
example : tests check_ac34d7313b31_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第一条（节选）　为了保障市人民代表大会代表(以下简称代表)依法行使提出建议、批评和意见的权利，提高代表建议、批评和意见的提出和办理工作质量，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7c242b95790f_1 : Rule :=
  ⟨"保障市人民代表大会代表(以下简称代表)依法行使提出建议、批评和意见的权利", "提高代表建议、批评和意见的提出和办理工作质量", [], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_7c242b95790f_1 (e : Evidence) :
    review check_7c242b95790f_1 e = .allSupported ↔ aligned check_7c242b95790f_1 e :=
  allSupported_iff check_7c242b95790f_1 e
example : tests check_7c242b95790f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文节选
第一条（节选）　为了规范价格监测工作，保障价格监测数据的真实性、准确性和及时性，发挥价格监测在宏观经济调控、维护社会稳定和价格管理中的重要作用，根据《中华人民共和国价格法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_daec50664faf_1 : Rule :=
  ⟨"规范价格监测工作", "保障价格监测数据的真实性、准确性和及时性", ["发挥价格监测在宏观经济调控、维护社会稳定和价格管理中的重要作用"], (some "根据《中华人民共和国价格法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_daec50664faf_1 (e : Evidence) :
    review check_daec50664faf_1 e = .allSupported ↔ aligned check_daec50664faf_1 e :=
  allSupported_iff check_daec50664faf_1 e
example : tests check_daec50664faf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第一条（节选）　为了持续优化营商环境，推动高质量发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b9ee649dd88f_1 : Rule :=
  ⟨"持续优化营商环境", "推动高质量发展", [], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_b9ee649dd88f_1 (e : Evidence) :
    review check_b9ee649dd88f_1 e = .allSupported ↔ aligned check_b9ee649dd88f_1 e :=
  allSupported_iff check_b9ee649dd88f_1 e
example : tests check_b9ee649dd88f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第一条（节选）　为了加强供热管理，提高供热质量，维护用户和供热单位的合法权益，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9ebeece0cf03_1 : Rule :=
  ⟨"加强供热管理", "提高供热质量", ["维护用户和供热单位的合法权益"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_9ebeece0cf03_1 (e : Evidence) :
    review check_9ebeece0cf03_1 e = .allSupported ↔ aligned check_9ebeece0cf03_1 e :=
  allSupported_iff check_9ebeece0cf03_1 e
example : tests check_9ebeece0cf03_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第一条（节选）　为了优化停车供给，规范停车秩序，促进城市协调发展，根据《中华人民共和国道路交通安全法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_709e18a77cb9_1 : Rule :=
  ⟨"优化停车供给", "规范停车秩序", ["促进城市协调发展"], (some "根据《中华人民共和国道路交通安全法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_709e18a77cb9_1 (e : Evidence) :
    review check_709e18a77cb9_1 e = .allSupported ↔ aligned check_709e18a77cb9_1 e :=
  allSupported_iff check_709e18a77cb9_1 e
example : tests check_709e18a77cb9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第一条（节选）　为了促进全民健身活动开展，保障公民在全民健身活动中的合法权益，提高公民身体素质和健康水平，推进健康青岛建设，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ee8c890a4a03_1 : Rule :=
  ⟨"促进全民健身活动开展", "保障公民在全民健身活动中的合法权益", ["提高公民身体素质和健康水平", "推进健康青岛建设"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_ee8c890a4a03_1 (e : Evidence) :
    review check_ee8c890a4a03_1 e = .allSupported ↔ aligned check_ee8c890a4a03_1 e :=
  allSupported_iff check_ee8c890a4a03_1 e
example : tests check_ee8c890a4a03_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第一条（节选）　为了促进养老服务健康发展，保障老年人、养老服务组织及其从业人员的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ad080f2d3d6f_1 : Rule :=
  ⟨"促进养老服务健康发展", "保障老年人、养老服务组织及其从业人员的合法权益", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ad080f2d3d6f_1 (e : Evidence) :
    review check_ad080f2d3d6f_1 e = .allSupported ↔ aligned check_ad080f2d3d6f_1 e :=
  allSupported_iff check_ad080f2d3d6f_1 e
example : tests check_ad080f2d3d6f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第一条（节选）　为了规范制定地方性法规活动，提高地方性法规的质量，根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_031b63057dbd_1 : Rule :=
  ⟨"规范制定地方性法规活动", "提高地方性法规的质量", [], (some "根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》"), (some "结合本市实际")⟩
theorem rule_031b63057dbd_1 (e : Evidence) :
    review check_031b63057dbd_1 e = .allSupported ↔ aligned check_031b63057dbd_1 e :=
  allSupported_iff check_031b63057dbd_1 e
example : tests check_031b63057dbd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第一条（节选）　为了加强历史建筑和传统风貌建筑的保护，促进历史文化保护传承与城乡建设融合发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_be1e75f810e4_1 : Rule :=
  ⟨"加强历史建筑和传统风貌建筑的保护", "促进历史文化保护传承与城乡建设融合发展", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_be1e75f810e4_1 (e : Evidence) :
    review check_be1e75f810e4_1 e = .allSupported ↔ aligned check_be1e75f810e4_1 e :=
  allSupported_iff check_be1e75f810e4_1 e
example : tests check_be1e75f810e4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第一条（节选）　为了加强商品流通市场建设与管理，促进商品流通发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6334d38d8d0a_1 : Rule :=
  ⟨"加强商品流通市场建设与管理", "促进商品流通发展", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6334d38d8d0a_1 (e : Evidence) :
    review check_6334d38d8d0a_1 e = .allSupported ↔ aligned check_6334d38d8d0a_1 e :=
  allSupported_iff check_6334d38d8d0a_1 e
example : tests check_6334d38d8d0a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第一条（节选）　为了规范国有土地上房屋征收与补偿活动，维护公共利益，保障被征收人以及其他利害关系人的合法权益，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a5073362bb07_1 : Rule :=
  ⟨"规范国有土地上房屋征收与补偿活动", "维护公共利益", ["保障被征收人以及其他利害关系人的合法权益"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_a5073362bb07_1 (e : Evidence) :
    review check_a5073362bb07_1 e = .allSupported ↔ aligned check_a5073362bb07_1 e :=
  allSupported_iff check_a5073362bb07_1 e
example : tests check_a5073362bb07_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第一条（节选）　为了加强地下空间管理，促进地下空间资源合理开发和节约集约利用，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6ec6308781b3_1 : Rule :=
  ⟨"加强地下空间管理", "促进地下空间资源合理开发和节约集约利用", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6ec6308781b3_1 (e : Evidence) :
    review check_6ec6308781b3_1 e = .allSupported ↔ aligned check_6ec6308781b3_1 e :=
  allSupported_iff check_6ec6308781b3_1 e
example : tests check_6ec6308781b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文节选
第一条（节选）　为加强地名管理，实现地名的标准化、规范化，根据有关法律法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_757790bf5f3e_1 : Rule :=
  ⟨"加强地名管理", "实现地名的标准化、规范化", [], (some "根据有关法律法规规定"), (some "结合本市实际")⟩
theorem rule_757790bf5f3e_1 (e : Evidence) :
    review check_757790bf5f3e_1 e = .allSupported ↔ aligned check_757790bf5f3e_1 e :=
  allSupported_iff check_757790bf5f3e_1 e
example : tests check_757790bf5f3e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第一条（节选）　为了加强城乡规划管理，统筹协调城乡空间布局，改善人居环境，保护历史文化和生态资源，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_01de1bcc0d36_1 : Rule :=
  ⟨"加强城乡规划管理", "统筹协调城乡空间布局", ["改善人居环境", "保护历史文化和生态资源", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_01de1bcc0d36_1 (e : Evidence) :
    review check_01de1bcc0d36_1 e = .allSupported ↔ aligned check_01de1bcc0d36_1 e :=
  allSupported_iff check_01de1bcc0d36_1 e
example : tests check_01de1bcc0d36_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第一条（节选）　为了加强地下管线管理，合理利用地下空间，保障地下管线有序建设和安全运行，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_73108cbece54_1 : Rule :=
  ⟨"加强地下管线管理", "合理利用地下空间", ["保障地下管线有序建设和安全运行"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_73108cbece54_1 (e : Evidence) :
    review check_73108cbece54_1 e = .allSupported ↔ aligned check_73108cbece54_1 e :=
  allSupported_iff check_73108cbece54_1 e
example : tests check_73108cbece54_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第一条（节选）　为了规范城市管理综合行政执法工作，提高执法效率和水平，保护公民、法人和其他组织的合法权益，根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_606dcbaa7d03_1 : Rule :=
  ⟨"规范城市管理综合行政执法工作", "提高执法效率和水平", ["保护公民、法人和其他组织的合法权益"], (some "根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_606dcbaa7d03_1 (e : Evidence) :
    review check_606dcbaa7d03_1 e = .allSupported ↔ aligned check_606dcbaa7d03_1 e :=
  allSupported_iff check_606dcbaa7d03_1 e
example : tests check_606dcbaa7d03_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第一条（节选）　为了促进城市绿化事业的发展，保护和改善生态环境，建设宜居城市和生态园林城市，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_12abdb80a507_1 : Rule :=
  ⟨"促进城市绿化事业的发展", "保护和改善生态环境", ["建设宜居城市和生态园林城市"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_12abdb80a507_1 (e : Evidence) :
    review check_12abdb80a507_1 e = .allSupported ↔ aligned check_12abdb80a507_1 e :=
  allSupported_iff check_12abdb80a507_1 e
example : tests check_12abdb80a507_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第一条（节选）　为了加强城镇排水管理，保障城镇排水设施正常运行，防治水污染和内涝灾害，保障公民生命、财产安全和公共安全，根据《中华人民共和国水污染防治法》、《城镇排水与污水处理条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4b3429cc2146_1 : Rule :=
  ⟨"加强城镇排水管理", "保障城镇排水设施正常运行", ["防治水污染和内涝灾害", "保障公民生命、财产安全和公共安全"], (some "根据《中华人民共和国水污染防治法》、《城镇排水与污水处理条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_4b3429cc2146_1 (e : Evidence) :
    review check_4b3429cc2146_1 e = .allSupported ↔ aligned check_4b3429cc2146_1 e :=
  allSupported_iff check_4b3429cc2146_1 e
example : tests check_4b3429cc2146_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第一条（节选）　为了防治大气污染，保护和改善环境，保障人体健康，促进经济和社会的可持续发展，根据《中华人民共和国生态环境法典》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1f8d1c09cb9c_1 : Rule :=
  ⟨"防治大气污染", "保护和改善环境", ["保障人体健康", "促进经济和社会的可持续发展"], (some "根据《中华人民共和国生态环境法典》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_1f8d1c09cb9c_1 (e : Evidence) :
    review check_1f8d1c09cb9c_1 e = .allSupported ↔ aligned check_1f8d1c09cb9c_1 e :=
  allSupported_iff check_1f8d1c09cb9c_1 e
example : tests check_1f8d1c09cb9c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第一条（节选）　为了促进学前教育事业发展，规范学前教育工作，根据《中华人民共和国教育法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a2ace94286c2_1 : Rule :=
  ⟨"促进学前教育事业发展", "规范学前教育工作", [], (some "根据《中华人民共和国教育法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a2ace94286c2_1 (e : Evidence) :
    review check_a2ace94286c2_1 e = .allSupported ↔ aligned check_a2ace94286c2_1 e :=
  allSupported_iff check_a2ace94286c2_1 e
example : tests check_a2ace94286c2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会持续健康发展，根据《中华人民共和国安全生产法》《山东省安全生产条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_95956739203e_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会持续健康发展"], (some "根据《中华人民共和国安全生产法》《山东省安全生产条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_95956739203e_1 (e : Evidence) :
    review check_95956739203e_1 e = .allSupported ↔ aligned check_95956739203e_1 e :=
  allSupported_iff check_95956739203e_1 e
example : tests check_95956739203e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第一条（节选）　为了保障妇女的合法权益，促进男女平等，根据《中华人民共和国妇女权益保障法》和《山东省实施〈中华人民共和国妇女权益保障法〉办法》等法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_aecad8dee743_1 : Rule :=
  ⟨"保障妇女的合法权益", "促进男女平等", [], (some "根据《中华人民共和国妇女权益保障法》和《山东省实施〈中华人民共和国妇女权益保障法〉办法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_aecad8dee743_1 (e : Evidence) :
    review check_aecad8dee743_1 e = .allSupported ↔ aligned check_aecad8dee743_1 e :=
  allSupported_iff check_aecad8dee743_1 e
example : tests check_aecad8dee743_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第一条（节选）　为了加强审计监督，维护财政经济秩序，提高财政资金使用效益，促进廉政建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f4da8b1917eb_1 : Rule :=
  ⟨"加强审计监督", "维护财政经济秩序", ["提高财政资金使用效益", "促进廉政建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f4da8b1917eb_1 (e : Evidence) :
    review check_f4da8b1917eb_1 e = .allSupported ↔ aligned check_f4da8b1917eb_1 e :=
  allSupported_iff check_f4da8b1917eb_1 e
example : tests check_f4da8b1917eb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第一条（节选）　为了加强对崂山风景区的保护和管理，合理利用风景名胜资源，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2825c2053589_1 : Rule :=
  ⟨"加强对崂山风景区的保护和管理", "合理利用风景名胜资源", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_2825c2053589_1 (e : Evidence) :
    review check_2825c2053589_1 e = .allSupported ↔ aligned check_2825c2053589_1 e :=
  allSupported_iff check_2825c2053589_1 e
example : tests check_2825c2053589_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第一条（节选）　为了加强市容和环境卫生管理，创造和维护整洁、优美、文明的环境，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eabe4aa2086b_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "创造和维护整洁、优美、文明的环境", [], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_eabe4aa2086b_1 (e : Evidence) :
    review check_eabe4aa2086b_1 e = .allSupported ↔ aligned check_eabe4aa2086b_1 e :=
  allSupported_iff check_eabe4aa2086b_1 e
example : tests check_eabe4aa2086b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市建筑废弃物资源化利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023539c5f56fe
原文节选
第一条（节选）　为了推进本市建筑废弃物资源化利用，提高资源利用效率，促进循环经济发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_47a0a6bebe7d_1 : Rule :=
  ⟨"推进本市建筑废弃物资源化利用", "提高资源利用效率", ["促进循环经济发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_47a0a6bebe7d_1 (e : Evidence) :
    review check_47a0a6bebe7d_1 e = .allSupported ↔ aligned check_47a0a6bebe7d_1 e :=
  allSupported_iff check_47a0a6bebe7d_1 e
example : tests check_47a0a6bebe7d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市执法责任制工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837102a7693
原文节选
第一条（节选）　为了规范执法责任制工作，保证法律、法规的贯彻实施，根据有关法律、法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_10df6be815cc_1 : Rule :=
  ⟨"规范执法责任制工作", "保证法律、法规的贯彻实施", [], (some "根据有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_10df6be815cc_1 (e : Evidence) :
    review check_10df6be815cc_1 e = .allSupported ↔ aligned check_10df6be815cc_1 e :=
  allSupported_iff check_10df6be815cc_1 e
example : tests check_10df6be815cc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebe5092b95
原文节选
第一条（节选）　为了减少吸烟造成的危害，保障公众健康，创造良好的公共环境，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_21266bedeb7d_1 : Rule :=
  ⟨"减少吸烟造成的危害", "保障公众健康", ["创造良好的公共环境"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_21266bedeb7d_1 (e : Evidence) :
    review check_21266bedeb7d_1 e = .allSupported ↔ aligned check_21266bedeb7d_1 e :=
  allSupported_iff check_21266bedeb7d_1 e
example : tests check_21266bedeb7d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第一条（节选）　为了保障旅游者和旅游经营者的合法权益，规范旅游市场秩序，保护和合理利用旅游资源，促进旅游业高质量发展，加快建设旅游强市，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bf7935d78eee_1 : Rule :=
  ⟨"保障旅游者和旅游经营者的合法权益", "规范旅游市场秩序", ["保护和合理利用旅游资源", "促进旅游业高质量发展", "加快建设旅游强市"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_bf7935d78eee_1 (e : Evidence) :
    review check_bf7935d78eee_1 e = .allSupported ↔ aligned check_bf7935d78eee_1 e :=
  allSupported_iff check_bf7935d78eee_1 e
example : tests check_bf7935d78eee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文节选
第一条（节选）　为了加强无规定动物疫病区（以下简称无疫区）的建设和管理，有效预防、控制和扑灭动物疫病，促进畜牧业发展，保障人体健康，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_628777519e11_1 : Rule :=
  ⟨"加强无规定动物疫病区（以下简称无疫区）的建设和管理", "有效预防、控制和扑灭动物疫病", ["促进畜牧业发展", "保障人体健康"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_628777519e11_1 (e : Evidence) :
    review check_628777519e11_1 e = .allSupported ↔ aligned check_628777519e11_1 e :=
  allSupported_iff check_628777519e11_1 e
example : tests check_628777519e11_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文节选
第一条（节选）　为了加强机动车驾驶员培训管理，规范机动车驾驶员培训经营活动，维护有关各方当事人的合法权益，根据《中华人民共和国道路交通安全法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9b9ed1827e16_1 : Rule :=
  ⟨"加强机动车驾驶员培训管理", "规范机动车驾驶员培训经营活动", ["维护有关各方当事人的合法权益"], (some "根据《中华人民共和国道路交通安全法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9b9ed1827e16_1 (e : Evidence) :
    review check_9b9ed1827e16_1 e = .allSupported ↔ aligned check_9b9ed1827e16_1 e :=
  allSupported_iff check_9b9ed1827e16_1 e
example : tests check_9b9ed1827e16_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第一条（节选）　为了有效预防和扑救森林火灾，保护森林资源，根据《中华人民共和国森林法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2dab0be2905e_1 : Rule :=
  ⟨"有效预防和扑救森林火灾", "保护森林资源", [], (some "根据《中华人民共和国森林法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_2dab0be2905e_1 (e : Evidence) :
    review check_2dab0be2905e_1 e = .allSupported ↔ aligned check_2dab0be2905e_1 e :=
  allSupported_iff check_2dab0be2905e_1 e
example : tests check_2dab0be2905e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第一条（节选）　为了加强河道管理，维护河道功能，保障防洪和供水安全，保护和改善河道生态环境，发挥河道的综合效益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a4849ce809c9_1 : Rule :=
  ⟨"加强河道管理", "维护河道功能", ["保障防洪和供水安全", "保护和改善河道生态环境", "发挥河道的综合效益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a4849ce809c9_1 (e : Evidence) :
    review check_a4849ce809c9_1 e = .allSupported ↔ aligned check_a4849ce809c9_1 e :=
  allSupported_iff check_a4849ce809c9_1 e
example : tests check_a4849ce809c9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第一条（节选）　为了加强浮山森林公园和太平山中央公园的保护管理，合理利用自然资源，促进生态文明建设，根据《中华人民共和国森林法》《城市绿化条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a10912f5ae98_1 : Rule :=
  ⟨"加强浮山森林公园和太平山中央公园的保护管理", "合理利用自然资源", ["促进生态文明建设"], (some "根据《中华人民共和国森林法》《城市绿化条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a10912f5ae98_1 (e : Evidence) :
    review check_a10912f5ae98_1 e = .allSupported ↔ aligned check_a10912f5ae98_1 e :=
  allSupported_iff check_a10912f5ae98_1 e
example : tests check_a10912f5ae98_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第一条（节选）　为了保护海岸带生态环境，合理利用海岸带资源，促进生态文明建设和经济社会可持续发展，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c4af96de9cfd_1 : Rule :=
  ⟨"保护海岸带生态环境", "合理利用海岸带资源", ["促进生态文明建设和经济社会可持续发展"], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_c4af96de9cfd_1 (e : Evidence) :
    review check_c4af96de9cfd_1 e = .allSupported ↔ aligned check_c4af96de9cfd_1 e :=
  allSupported_iff check_c4af96de9cfd_1 e
example : tests check_c4af96de9cfd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第一条（节选）　为了规范海洋牧场管理，保护海洋生态环境，推动海洋经济高质量发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_639bd327ba7c_1 : Rule :=
  ⟨"规范海洋牧场管理", "保护海洋生态环境", ["推动海洋经济高质量发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_639bd327ba7c_1 (e : Evidence) :
    review check_639bd327ba7c_1 e = .allSupported ↔ aligned check_639bd327ba7c_1 e :=
  allSupported_iff check_639bd327ba7c_1 e
example : tests check_639bd327ba7c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第一条（节选）　为了保护和改善海洋环境，保护海洋资源，防治污染损害，维护生态平衡，促进经济和社会可持续发展，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_aaa49c3aa5b6_1 : Rule :=
  ⟨"保护和改善海洋环境", "保护海洋资源", ["防治污染损害", "维护生态平衡", "促进经济和社会可持续发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_aaa49c3aa5b6_1 (e : Evidence) :
    review check_aaa49c3aa5b6_1 e = .allSupported ↔ aligned check_aaa49c3aa5b6_1 e :=
  allSupported_iff check_aaa49c3aa5b6_1 e
example : tests check_aaa49c3aa5b6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第一条（节选）　为了贯彻海洋强国战略，促进海洋经济高质量发展，加快建设现代海洋中心城市，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_911482436ee2_1 : Rule :=
  ⟨"贯彻海洋强国战略", "促进海洋经济高质量发展", ["加快建设现代海洋中心城市"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_911482436ee2_1 (e : Evidence) :
    review check_911482436ee2_1 e = .allSupported ↔ aligned check_911482436ee2_1 e :=
  allSupported_iff check_911482436ee2_1 e
example : tests check_911482436ee2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，预防和减少燃气安全事故，保障公众生命、财产安全和公共安全，维护燃气经营者和燃气用户的合法权益，促进燃气事业健康发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_802428894222_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应", ["预防和减少燃气安全事故", "保障公众生命、财产安全和公共安全", "维护燃气经营者和燃气用户的合法权益", "促进燃气事业健康发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_802428894222_1 (e : Evidence) :
    review check_802428894222_1 e = .allSupported ↔ aligned check_802428894222_1 e :=
  allSupported_iff check_802428894222_1 e
example : tests check_802428894222_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业使用人、物业服务人的合法权益，改善生活和工作环境，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8eaa158c8689_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业使用人、物业服务人的合法权益", ["改善生活和工作环境"], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_8eaa158c8689_1 (e : Evidence) :
    review check_8eaa158c8689_1 e = .allSupported ↔ aligned check_8eaa158c8689_1 e :=
  allSupported_iff check_8eaa158c8689_1 e
example : tests check_8eaa158c8689_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e
原文节选
第一条（节选）　为了加强畜禽屠宰和畜禽产品流通管理，保证畜禽产品质量，保障人体健康，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9e90c60df0fb_1 : Rule :=
  ⟨"加强畜禽屠宰和畜禽产品流通管理", "保证畜禽产品质量", ["保障人体健康"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9e90c60df0fb_1 (e : Evidence) :
    review check_9e90c60df0fb_1 e = .allSupported ↔ aligned check_9e90c60df0fb_1 e :=
  allSupported_iff check_9e90c60df0fb_1 e
example : tests check_9e90c60df0fb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市禁止焚烧抛撒丧葬祭奠物品规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017617003a1b4059
原文节选
第一条（节选）　为了加强城市管理，防止火灾和环境污染，推进殡葬移风易俗，促进精神文明和生态文明建设，结合本市实际，制定本规定。
并列立法目的及地方背景
-/
def check_c6e3c9b6baa3_1 : Rule :=
  ⟨"加强城市管理", "防止火灾和环境污染", ["推进殡葬移风易俗", "促进精神文明和生态文明建设"], none, (some "结合本市实际")⟩
theorem rule_c6e3c9b6baa3_1 (e : Evidence) :
    review check_c6e3c9b6baa3_1 e = .allSupported ↔ aligned check_c6e3c9b6baa3_1 e :=
  allSupported_iff check_c6e3c9b6baa3_1 e
example : tests check_c6e3c9b6baa3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《青岛市税收征收协助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03a562ffc
原文节选
第一条（节选）　为了加强税收征收协助工作，提高税收征收效率，保障税收收入，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d320533aa587_1 : Rule :=
  ⟨"加强税收征收协助工作", "提高税收征收效率", ["保障税收收入"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d320533aa587_1 (e : Evidence) :
    review check_d320533aa587_1 e = .allSupported ↔ aligned check_d320533aa587_1 e :=
  allSupported_iff check_d320533aa587_1 e
example : tests check_d320533aa587_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第一条（节选）　为了保护人的生命和健康，维护人的尊严，弘扬红十字精神，培育和践行社会主义核心价值观，保障和规范红十字会依法履行职责，促进红十字事业发展，根据《中华人民共和国红十字会法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f178e0000861_1 : Rule :=
  ⟨"保护人的生命和健康", "维护人的尊严", ["弘扬红十字精神", "培育和践行社会主义核心价值观", "保障和规范红十字会依法履行职责", "促进红十字事业发展"], (some "根据《中华人民共和国红十字会法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f178e0000861_1 (e : Evidence) :
    review check_f178e0000861_1 e = .allSupported ↔ aligned check_f178e0000861_1 e :=
  allSupported_iff check_f178e0000861_1 e
example : tests check_f178e0000861_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第一条（节选）　为了促进职业教育发展，提高劳动者素质，服务经济社会发展，根据《中华人民共和国职业教育法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7b4a8b7eb0a5_1 : Rule :=
  ⟨"促进职业教育发展", "提高劳动者素质", ["服务经济社会发展"], (some "根据《中华人民共和国职业教育法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7b4a8b7eb0a5_1 (e : Evidence) :
    review check_7b4a8b7eb0a5_1 e = .allSupported ↔ aligned check_7b4a8b7eb0a5_1 e :=
  allSupported_iff check_7b4a8b7eb0a5_1 e
example : tests check_7b4a8b7eb0a5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第一条（节选）　为了加强轨道交通管理，保障轨道交通建设和正常运营，维护乘客和经营单位的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b80a31a8a63a_1 : Rule :=
  ⟨"加强轨道交通管理", "保障轨道交通建设和正常运营", ["维护乘客和经营单位的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b80a31a8a63a_1 (e : Evidence) :
    review check_b80a31a8a63a_1 e = .allSupported ↔ aligned check_b80a31a8a63a_1 e :=
  allSupported_iff check_b80a31a8a63a_1 e
example : tests check_b80a31a8a63a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第一条（节选）　为了加强违法建设治理，保障城乡规划实施，改善城乡容貌和人居环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c24146af72c0_1 : Rule :=
  ⟨"加强违法建设治理", "保障城乡规划实施", ["改善城乡容貌和人居环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c24146af72c0_1 (e : Evidence) :
    review check_c24146af72c0_1 e = .allSupported ↔ aligned check_c24146af72c0_1 e :=
  allSupported_iff check_c24146af72c0_1 e
example : tests check_c24146af72c0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第一条（节选）　为了优化金融发展环境，推动金融业健康发展，发挥金融服务经济社会的作用，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c7aa265ed432_1 : Rule :=
  ⟨"优化金融发展环境", "推动金融业健康发展", ["发挥金融服务经济社会的作用"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c7aa265ed432_1 (e : Evidence) :
    review check_c7aa265ed432_1 e = .allSupported ↔ aligned check_c7aa265ed432_1 e :=
  allSupported_iff check_c7aa265ed432_1 e
example : tests check_c7aa265ed432_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127
原文节选
第一条（节选）　为了保障公民依法行使集会、游行、示威的权利，维护社会安定和公共秩序，依照《中华人民共和国集会游行示威法》和《山东省实施〈中华人民共和国集会游行示威法〉办法》，结合本市的实际情况，制定本规定。
并列立法目的与制定依据
-/
def check_17611a428358_1 : Rule :=
  ⟨"保障公民依法行使集会、游行、示威的权利", "维护社会安定和公共秩序", [], (some "依照《中华人民共和国集会游行示威法》和《山东省实施〈中华人民共和国集会游行示威法〉办法》"), (some "结合本市的实际情况")⟩
theorem rule_17611a428358_1 (e : Evidence) :
    review check_17611a428358_1 e = .allSupported ↔ aligned check_17611a428358_1 e :=
  allSupported_iff check_17611a428358_1 e
example : tests check_17611a428358_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第一条（节选）　为了规范预算绩效管理，优化财政资源配置，提高财政资金使用效益，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a4cb8e30f921_1 : Rule :=
  ⟨"规范预算绩效管理", "优化财政资源配置", ["提高财政资金使用效益"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_a4cb8e30f921_1 (e : Evidence) :
    review check_a4cb8e30f921_1 e = .allSupported ↔ aligned check_a4cb8e30f921_1 e :=
  allSupported_iff check_a4cb8e30f921_1 e
example : tests check_a4cb8e30f921_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水安全，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_018cd44129b4_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_018cd44129b4_1 (e : Evidence) :
    review check_018cd44129b4_1 e = .allSupported ↔ aligned check_018cd44129b4_1 e :=
  allSupported_iff check_018cd44129b4_1 e
example : tests check_018cd44129b4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
