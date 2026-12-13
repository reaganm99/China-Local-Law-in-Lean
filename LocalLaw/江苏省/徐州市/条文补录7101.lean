import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文节选
第一条（节选）　为了加强对云龙湖风景名胜区的管理，有效保护和合理利用风景名胜资源，根据国务院《风景名胜区条例》、《江苏省风景名胜区管理条例》等有关法律、法规，制定本条例。
并列立法目的与制定依据
-/
def check_1cd05361d3a9_1 : Rule :=
  ⟨"加强对云龙湖风景名胜区的管理", "有效保护和合理利用风景名胜资源", [], (some "根据国务院《风景名胜区条例》、《江苏省风景名胜区管理条例》等有关法律、法规"), none⟩
theorem rule_1cd05361d3a9_1 (e : Evidence) :
    review check_1cd05361d3a9_1 e = .allSupported ↔ aligned check_1cd05361d3a9_1 e :=
  allSupported_iff check_1cd05361d3a9_1 e
example : tests check_1cd05361d3a9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《徐州市人大常委会关于办理市人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed7e766f3655
原文节选
第一条（节选）　为了保障市人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利，做好代表建议、批评和意见的办理工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，结合本市实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_521b9a902060_1 : Rule :=
  ⟨"保障市人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利", "做好代表建议、批评和意见的办理工作", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定"), (some "结合本市实际情况")⟩
theorem rule_521b9a902060_1 (e : Evidence) :
    review check_521b9a902060_1 e = .allSupported ↔ aligned check_521b9a902060_1 e :=
  allSupported_iff check_521b9a902060_1 e
example : tests check_521b9a902060_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1
原文节选
第一条（节选）　为了规范和加强市人民代表大会常务委员会（以下简称市人大常委会）的执法检查工作，保证法律法规在本市行政区域内的贯彻实施，根据《中华人民共和国各级人民代表大会常务委员会监督法》和《江苏省人民代表大会常务委员会关于加强对法律法规实施情况检查监督的若干规定》，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_a9f430f5395c_1 : Rule :=
  ⟨"规范和加强市人民代表大会常务委员会（以下简称市人大常委会）的执法检查工作", "保证法律法规在本市行政区域内的贯彻实施", [], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》和《江苏省人民代表大会常务委员会关于加强对法律法规实施情况检查监督的若干规定》"), (some "结合本市实际")⟩
theorem rule_a9f430f5395c_1 (e : Evidence) :
    review check_a9f430f5395c_1 e = .allSupported ↔ aligned check_a9f430f5395c_1 e :=
  allSupported_iff check_a9f430f5395c_1 e
example : tests check_a9f430f5395c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第一条（节选）　为了规范住宅物业管理活动，维护物业管理各方的合法权益，营造良好居住环境，促进和谐文明社区建设，根据《中华人民共和国民法典》、国务院《物业管理条例》和《江苏省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_80715d826da0_1 : Rule :=
  ⟨"规范住宅物业管理活动", "维护物业管理各方的合法权益", ["营造良好居住环境", "促进和谐文明社区建设"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和《江苏省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_80715d826da0_1 (e : Evidence) :
    review check_80715d826da0_1 e = .allSupported ↔ aligned check_80715d826da0_1 e :=
  allSupported_iff check_80715d826da0_1 e
example : tests check_80715d826da0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第一条（节选）　为了加强停车场的规划、建设，规范停车场的使用和管理，改善市容和交通环境，根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_afc6089e8fc8_1 : Rule :=
  ⟨"加强停车场的规划、建设", "规范停车场的使用和管理", ["改善市容和交通环境"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_afc6089e8fc8_1 (e : Evidence) :
    review check_afc6089e8fc8_1 e = .allSupported ↔ aligned check_afc6089e8fc8_1 e :=
  allSupported_iff check_afc6089e8fc8_1 e
example : tests check_afc6089e8fc8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc4f380c9f
原文节选
第一条（节选）　为了加强公共体育设施管理，提高使用效能，满足公众健身需要，根据《中华人民共和国体育法》、国务院《公共文化体育设施条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_92fbde378dae_1 : Rule :=
  ⟨"加强公共体育设施管理", "提高使用效能", ["满足公众健身需要"], (some "根据《中华人民共和国体育法》、国务院《公共文化体育设施条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_92fbde378dae_1 (e : Evidence) :
    review check_92fbde378dae_1 e = .allSupported ↔ aligned check_92fbde378dae_1 e :=
  allSupported_iff check_92fbde378dae_1 e
example : tests check_92fbde378dae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b
原文节选
第一条（节选）　为了加强农业机械安全监督管理工作，预防和减少农业机械事故，保障人民生命财产安全，根据《中华人民共和国农业机械化促进法》、国务院《农业机械安全监督管理条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_98023ace6ed6_1 : Rule :=
  ⟨"加强农业机械安全监督管理工作", "预防和减少农业机械事故", ["保障人民生命财产安全"], (some "根据《中华人民共和国农业机械化促进法》、国务院《农业机械安全监督管理条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_98023ace6ed6_1 (e : Evidence) :
    review check_98023ace6ed6_1 e = .allSupported ↔ aligned check_98023ace6ed6_1 e :=
  allSupported_iff check_98023ace6ed6_1 e
example : tests check_98023ace6ed6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第一条（节选）　为了加强出租汽车客运管理，提高服务质量，维护正常运营秩序，保障乘客、经营者及从业人员的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c6581baf50d3_1 : Rule :=
  ⟨"加强出租汽车客运管理", "提高服务质量", ["维护正常运营秩序", "保障乘客、经营者及从业人员的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c6581baf50d3_1 (e : Evidence) :
    review check_c6581baf50d3_1 e = .allSupported ↔ aligned check_c6581baf50d3_1 e :=
  allSupported_iff check_c6581baf50d3_1 e
example : tests check_c6581baf50d3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第一条（节选）　为了规范制定地方性法规活动，健全立法制度，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《江苏省制定和批准地方性法规条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c2deb917b3d7_1 : Rule :=
  ⟨"规范制定地方性法规活动", "健全立法制度", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《江苏省制定和批准地方性法规条例》"), (some "结合本市实际")⟩
theorem rule_c2deb917b3d7_1 (e : Evidence) :
    review check_c2deb917b3d7_1 e = .allSupported ↔ aligned check_c2deb917b3d7_1 e :=
  allSupported_iff check_c2deb917b3d7_1 e
example : tests check_c2deb917b3d7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第一条（节选）　为了加强历史文化名城保护，传承城市历史文脉，弘扬优秀传统文化，根据《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》、《江苏省历史文化名城名镇保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ce53811ab09c_1 : Rule :=
  ⟨"加强历史文化名城保护", "传承城市历史文脉", ["弘扬优秀传统文化"], (some "根据《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》、《江苏省历史文化名城名镇保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ce53811ab09c_1 (e : Evidence) :
    review check_ce53811ab09c_1 e = .allSupported ↔ aligned check_ce53811ab09c_1 e :=
  allSupported_iff check_ce53811ab09c_1 e
example : tests check_ce53811ab09c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074594d0f96
原文节选
第一条（节选）　为实现地下水资源的可持续利用，防止水质污染和地质灾害，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、国务院《地下水管理条例》和《江苏省水资源管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_72edbd6f5322_1 : Rule :=
  ⟨"实现地下水资源的可持续利用", "防止水质污染和地质灾害", [], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、国务院《地下水管理条例》和《江苏省水资源管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_72edbd6f5322_1 (e : Evidence) :
    review check_72edbd6f5322_1 e = .allSupported ↔ aligned check_72edbd6f5322_1 e :=
  allSupported_iff check_72edbd6f5322_1 e
example : tests check_72edbd6f5322_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文节选
第一条（节选）　为加强和规范地名管理，适应经济社会发展、人民生活和对外交往的需要，根据国务院《地名管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9d4a8e95732d_1 : Rule :=
  ⟨"加强和规范地名管理", "适应经济社会发展、人民生活和对外交往的需要", [], (some "根据国务院《地名管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9d4a8e95732d_1 (e : Evidence) :
    review check_9d4a8e95732d_1 e = .allSupported ↔ aligned check_9d4a8e95732d_1 e :=
  allSupported_iff check_9d4a8e95732d_1 e
example : tests check_9d4a8e95732d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第一条（节选）　为了保障城乡供水安全，满足城乡生活、生产用水，维护供水单位和用户的合法权益，根据《中华人民共和国水法》、《江苏省城乡供水管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_150bbff7aa16_1 : Rule :=
  ⟨"保障城乡供水安全", "满足城乡生活、生产用水", ["维护供水单位和用户的合法权益"], (some "根据《中华人民共和国水法》、《江苏省城乡供水管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_150bbff7aa16_1 (e : Evidence) :
    review check_150bbff7aa16_1 e = .allSupported ↔ aligned check_150bbff7aa16_1 e :=
  allSupported_iff check_150bbff7aa16_1 e
example : tests check_150bbff7aa16_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第一条（节选）　为了加强城乡规划管理，统筹城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》、《江苏省城乡规划条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_759c76a728db_1 : Rule :=
  ⟨"加强城乡规划管理", "统筹城乡空间布局", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》、《江苏省城乡规划条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_759c76a728db_1 (e : Evidence) :
    review check_759c76a728db_1 e = .allSupported ↔ aligned check_759c76a728db_1 e :=
  allSupported_iff check_759c76a728db_1 e
example : tests check_759c76a728db_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第一条（节选）　为了规范城市地下空间开发利用管理，科学合理开发利用城市地下空间资源，保障权利人合法权益，适应城市现代化和可持续发展需要，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_54790fd5b64a_1 : Rule :=
  ⟨"规范城市地下空间开发利用管理", "科学合理开发利用城市地下空间资源", ["保障权利人合法权益", "适应城市现代化和可持续发展需要"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_54790fd5b64a_1 (e : Evidence) :
    review check_54790fd5b64a_1 e = .allSupported ↔ aligned check_54790fd5b64a_1 e :=
  allSupported_iff check_54790fd5b64a_1 e
example : tests check_54790fd5b64a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，建设现代文明城市，促进社会经济发展，根据国家有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_17f102269b67_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "建设现代文明城市", ["促进社会经济发展"], (some "根据国家有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_17f102269b67_1 (e : Evidence) :
    review check_17f102269b67_1 e = .allSupported ↔ aligned check_17f102269b67_1 e :=
  allSupported_iff check_17f102269b67_1 e
example : tests check_17f102269b67_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a8ab70e7344
原文节选
第一条（节选）　为了加强城市建筑外立面管理，塑造良好的城市外观形象，提升城市品位，根据《中华人民共和国城乡规划法》、《江苏省城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c7341430f932_1 : Rule :=
  ⟨"加强城市建筑外立面管理", "塑造良好的城市外观形象", ["提升城市品位"], (some "根据《中华人民共和国城乡规划法》、《江苏省城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c7341430f932_1 (e : Evidence) :
    review check_c7341430f932_1 e = .allSupported ↔ aligned check_c7341430f932_1 e :=
  allSupported_iff check_c7341430f932_1 e
example : tests check_c7341430f932_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第一条（节选）　为了加强城市绿化建设和管理，保护和改善城市生态环境，根据国务院《城市绿化条例》《江苏省城市绿化管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8d4a2f4ec2d1_1 : Rule :=
  ⟨"加强城市绿化建设和管理", "保护和改善城市生态环境", [], (some "根据国务院《城市绿化条例》《江苏省城市绿化管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8d4a2f4ec2d1_1 (e : Evidence) :
    review check_8d4a2f4ec2d1_1 e = .allSupported ↔ aligned check_8d4a2f4ec2d1_1 e :=
  allSupported_iff check_8d4a2f4ec2d1_1 e
example : tests check_8d4a2f4ec2d1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市城市重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efa160e0ef1
原文节选
第一条（节选）　为了保护城市重点绿地，改善城市生态环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5cc5a206a9e2_1 : Rule :=
  ⟨"保护城市重点绿地", "改善城市生态环境", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5cc5a206a9e2_1 (e : Evidence) :
    review check_5cc5a206a9e2_1 e = .allSupported ↔ aligned check_5cc5a206a9e2_1 e :=
  allSupported_iff check_5cc5a206a9e2_1 e
example : tests check_5cc5a206a9e2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第一条（节选）　为了保障和促进基础教育高质量发展，提升育人水平，根据《中华人民共和国教育法》《中华人民共和国义务教育法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_66676db82969_1 : Rule :=
  ⟨"保障和促进基础教育高质量发展", "提升育人水平", [], (some "根据《中华人民共和国教育法》《中华人民共和国义务教育法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_66676db82969_1 (e : Evidence) :
    review check_66676db82969_1 e = .allSupported ↔ aligned check_66676db82969_1 e :=
  allSupported_iff check_66676db82969_1 e
example : tests check_66676db82969_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
原文节选
第一条（节选）　为了加强学前教育管理，促进学前教育事业发展，保障学龄前儿童在体、智、德、美等方面健康成长，根据《中华人民共和国教育法》、《中华人民共和国民办教育促进法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1c57a82d2139_1 : Rule :=
  ⟨"加强学前教育管理", "促进学前教育事业发展", ["保障学龄前儿童在体、智、德、美等方面健康成长"], (some "根据《中华人民共和国教育法》、《中华人民共和国民办教育促进法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1c57a82d2139_1 (e : Evidence) :
    review check_1c57a82d2139_1 e = .allSupported ↔ aligned check_1c57a82d2139_1 e :=
  allSupported_iff check_1c57a82d2139_1 e
example : tests check_1c57a82d2139_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会持续健康发展，根据《中华人民共和国安全生产法》、《江苏省安全生产条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5de143724a26_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会持续健康发展"], (some "根据《中华人民共和国安全生产法》、《江苏省安全生产条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5de143724a26_1 (e : Evidence) :
    review check_5de143724a26_1 e = .allSupported ↔ aligned check_5de143724a26_1 e :=
  allSupported_iff check_5de143724a26_1 e
example : tests check_5de143724a26_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市山林资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c
原文节选
第一条（节选）　为了培育和保护山林资源，改善生态环境，根据《中华人民共和国森林法》、《中华人民共和国森林法实施条例》、《江苏省实施〈中华人民共和国森林法〉办法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3c4888a1fbf9_1 : Rule :=
  ⟨"培育和保护山林资源", "改善生态环境", [], (some "根据《中华人民共和国森林法》、《中华人民共和国森林法实施条例》、《江苏省实施〈中华人民共和国森林法〉办法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_3c4888a1fbf9_1 (e : Evidence) :
    review check_3c4888a1fbf9_1 e = .allSupported ↔ aligned check_3c4888a1fbf9_1 e :=
  allSupported_iff check_3c4888a1fbf9_1 e
example : tests check_3c4888a1fbf9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a
原文节选
第一条（节选）　为了保障和规范工会劳动法律监督工作，协调劳动关系，维护劳动者的合法权益，促进用人单位依法用工，根据《中华人民共和国工会法》《中华人民共和国劳动法》《江苏省工会劳动法律监督条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_48f8df0f15a1_1 : Rule :=
  ⟨"保障和规范工会劳动法律监督工作", "协调劳动关系", ["维护劳动者的合法权益", "促进用人单位依法用工"], (some "根据《中华人民共和国工会法》《中华人民共和国劳动法》《江苏省工会劳动法律监督条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_48f8df0f15a1_1 (e : Evidence) :
    review check_48f8df0f15a1_1 e = .allSupported ↔ aligned check_48f8df0f15a1_1 e :=
  allSupported_iff check_48f8df0f15a1_1 e
example : tests check_48f8df0f15a1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
原文节选
第一条（节选）　为了加强农贸市场建设和管理，规范农贸市场经营秩序，保护消费者和经营者的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_43566d1db24d_1 : Rule :=
  ⟨"加强农贸市场建设和管理", "规范农贸市场经营秩序", ["保护消费者和经营者的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_43566d1db24d_1 (e : Evidence) :
    review check_43566d1db24d_1 e = .allSupported ↔ aligned check_43566d1db24d_1 e :=
  allSupported_iff check_43566d1db24d_1 e
example : tests check_43566d1db24d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文节选
第一条（节选）　为了加强市容和环境卫生管理，营造整洁、优美、文明的宜居环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8f2932b79cb1_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "营造整洁、优美、文明的宜居环境", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8f2932b79cb1_1 (e : Evidence) :
    review check_8f2932b79cb1_1 e = .allSupported ↔ aligned check_8f2932b79cb1_1 e :=
  allSupported_iff check_8f2932b79cb1_1 e
example : tests check_8f2932b79cb1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b
原文节选
第一条（节选）　为了加强建筑垃圾管理，推进无废城市建设，保护和改善生态环境，根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》、《江苏省城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9489090903e0_1 : Rule :=
  ⟨"加强建筑垃圾管理", "推进无废城市建设", ["保护和改善生态环境"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》、《江苏省城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9489090903e0_1 (e : Evidence) :
    review check_9489090903e0_1 e = .allSupported ↔ aligned check_9489090903e0_1 e :=
  allSupported_iff check_9489090903e0_1 e
example : tests check_9489090903e0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文节选
第一条（节选）　为了规范建筑装饰装修市场秩序，保障建筑装饰装修的工程质量和安全，维护当事人的合法权益，根据《中华人民共和国建筑法》、国务院《建设工程质量管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b363c780c26b_1 : Rule :=
  ⟨"规范建筑装饰装修市场秩序", "保障建筑装饰装修的工程质量和安全", ["维护当事人的合法权益"], (some "根据《中华人民共和国建筑法》、国务院《建设工程质量管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b363c780c26b_1 (e : Evidence) :
    review check_b363c780c26b_1 e = .allSupported ↔ aligned check_b363c780c26b_1 e :=
  allSupported_iff check_b363c780c26b_1 e
example : tests check_b363c780c26b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第一条（节选）　为了规范快递业务经营，保障快递安全，保护快递用户、从业人员和经营快递业务的企业等各方主体合法权益，加强对快递业的监督管理，促进快递业高质量发展，根据《中华人民共和国邮政法》、国务院《快递暂行条例》和《江苏省邮政条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6d93102ff9e3_1 : Rule :=
  ⟨"规范快递业务经营", "保障快递安全", ["保护快递用户、从业人员和经营快递业务的企业等各方主体合法权益", "加强对快递业的监督管理", "促进快递业高质量发展"], (some "根据《中华人民共和国邮政法》、国务院《快递暂行条例》和《江苏省邮政条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_6d93102ff9e3_1 (e : Evidence) :
    review check_6d93102ff9e3_1 e = .allSupported ↔ aligned check_6d93102ff9e3_1 e :=
  allSupported_iff check_6d93102ff9e3_1 e
example : tests check_6d93102ff9e3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第一条（节选）　为了加强房屋安全管理，保障房屋使用安全，维护公共安全和公众利益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_63d14417e4a3_1 : Rule :=
  ⟨"加强房屋安全管理", "保障房屋使用安全", ["维护公共安全和公众利益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_63d14417e4a3_1 (e : Evidence) :
    review check_63d14417e4a3_1 e = .allSupported ↔ aligned check_63d14417e4a3_1 e :=
  allSupported_iff check_63d14417e4a3_1 e
example : tests check_63d14417e4a3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第一条（节选）　为了有效防治扬尘污染，保护和改善大气环境，保障公众健康，推进生态文明和美丽徐州建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_daf7360b461e_1 : Rule :=
  ⟨"有效防治扬尘污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明和美丽徐州建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_daf7360b461e_1 (e : Evidence) :
    review check_daf7360b461e_1 e = .allSupported ↔ aligned check_daf7360b461e_1 e :=
  allSupported_iff check_daf7360b461e_1 e
example : tests check_daf7360b461e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第一条（节选）　为了规范排水与污水处理，保障排水与污水处理设施正常运行，防治水污染和内涝灾害，保障公民生命、财产安全，根据《中华人民共和国生态环境法典》、国务院《城镇排水与污水处理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a5a38bfea25f_1 : Rule :=
  ⟨"规范排水与污水处理", "保障排水与污水处理设施正常运行", ["防治水污染和内涝灾害", "保障公民生命、财产安全"], (some "根据《中华人民共和国生态环境法典》、国务院《城镇排水与污水处理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a5a38bfea25f_1 (e : Evidence) :
    review check_a5a38bfea25f_1 e = .allSupported ↔ aligned check_a5a38bfea25f_1 e :=
  allSupported_iff check_a5a38bfea25f_1 e
example : tests check_a5a38bfea25f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第一条（节选）　为了保护数据权益，保障数据安全，加强数据资源管理，推进数据要素市场化配置，促进数据依法有序流通和应用，推动数据要素赋能新质生产力，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bbd1aecc70a7_1 : Rule :=
  ⟨"保护数据权益", "保障数据安全", ["加强数据资源管理", "推进数据要素市场化配置", "促进数据依法有序流通和应用", "推动数据要素赋能新质生产力"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_bbd1aecc70a7_1 (e : Evidence) :
    review check_bbd1aecc70a7_1 e = .allSupported ↔ aligned check_bbd1aecc70a7_1 e :=
  allSupported_iff check_bbd1aecc70a7_1 e
example : tests check_bbd1aecc70a7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第一条（节选）　为了保护和合理开发利用旅游资源，规范旅游市场秩序，维护旅游者、旅游经营者和旅游从业人员的合法权益，促进旅游业持续健康发展，根据《中华人民共和国旅游法》《江苏省旅游条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fd78f67ece92_1 : Rule :=
  ⟨"保护和合理开发利用旅游资源", "规范旅游市场秩序", ["维护旅游者、旅游经营者和旅游从业人员的合法权益", "促进旅游业持续健康发展"], (some "根据《中华人民共和国旅游法》《江苏省旅游条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_fd78f67ece92_1 (e : Evidence) :
    review check_fd78f67ece92_1 e = .allSupported ↔ aligned check_fd78f67ece92_1 e :=
  allSupported_iff check_fd78f67ece92_1 e
example : tests check_fd78f67ece92_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市景区土地和建筑物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6668f1564
原文节选
第一条（节选）　为了规范景区土地和建筑物的使用与管理，保护景区生态人文环境，保证景区公共资源的公益性，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_60a15d8de365_1 : Rule :=
  ⟨"规范景区土地和建筑物的使用与管理", "保护景区生态人文环境", ["保证景区公共资源的公益性"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_60a15d8de365_1 (e : Evidence) :
    review check_60a15d8de365_1 e = .allSupported ↔ aligned check_60a15d8de365_1 e :=
  allSupported_iff check_60a15d8de365_1 e
example : tests check_60a15d8de365_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第一条（节选）　为了加强村集体经济组织财务管理，保障村集体经济组织的合法权益，促进农村经济发展和乡村振兴，根据《中华人民共和国农业法》《中华人民共和国会计法》《江苏省农村集体资产管理条例》等法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_430f518651dd_1 : Rule :=
  ⟨"加强村集体经济组织财务管理", "保障村集体经济组织的合法权益", ["促进农村经济发展和乡村振兴"], (some "根据《中华人民共和国农业法》《中华人民共和国会计法》《江苏省农村集体资产管理条例》等法律、法规规定"), (some "结合本市实际")⟩
theorem rule_430f518651dd_1 (e : Evidence) :
    review check_430f518651dd_1 e = .allSupported ↔ aligned check_430f518651dd_1 e :=
  allSupported_iff check_430f518651dd_1 e
example : tests check_430f518651dd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b731fce8104ad
原文节选
第一条（节选）　为了加强档案管理，规范档案收集、整理工作，有效保护和利用档案，促进档案事业的发展，根据《中华人民共和国档案法》、《中华人民共和国档案法实施条例》、《江苏省档案管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e55ba3290d47_1 : Rule :=
  ⟨"加强档案管理", "规范档案收集、整理工作", ["有效保护和利用档案", "促进档案事业的发展"], (some "根据《中华人民共和国档案法》、《中华人民共和国档案法实施条例》、《江苏省档案管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e55ba3290d47_1 (e : Evidence) :
    review check_e55ba3290d47_1 e = .allSupported ↔ aligned check_e55ba3290d47_1 e :=
  allSupported_iff check_e55ba3290d47_1 e
example : tests check_e55ba3290d47_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第一条（节选）　为了保护和合理开发利用水运资源，维护水路交通运输秩序，保障水路交通运输安全，促进水路交通运输事业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ce61188afabf_1 : Rule :=
  ⟨"保护和合理开发利用水运资源", "维护水路交通运输秩序", ["保障水路交通运输安全", "促进水路交通运输事业高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ce61188afabf_1 (e : Evidence) :
    review check_ce61188afabf_1 e = .allSupported ↔ aligned check_ce61188afabf_1 e :=
  allSupported_iff check_ce61188afabf_1 e
example : tests check_ce61188afabf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第一条（节选）　为了加强河湖管理和保护，规范开发利用，保障水安全，改善水环境，修复水生态，保护水资源，发挥综合效益，根据《中华人民共和国水法》《江苏省河道管理条例》《江苏省湖泊保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1e49854159e3_1 : Rule :=
  ⟨"加强河湖管理和保护", "规范开发利用", ["保障水安全", "改善水环境", "修复水生态", "保护水资源", "发挥综合效益"], (some "根据《中华人民共和国水法》《江苏省河道管理条例》《江苏省湖泊保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1e49854159e3_1 (e : Evidence) :
    review check_1e49854159e3_1 e = .allSupported ↔ aligned check_1e49854159e3_1 e :=
  allSupported_iff check_1e49854159e3_1 e
example : tests check_1e49854159e3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身与财产安全，维护公共安全，根据《中华人民共和国消防法》、《江苏省消防条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_87418de26d2b_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身与财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《江苏省消防条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_87418de26d2b_1 (e : Evidence) :
    review check_87418de26d2b_1 e = .allSupported ↔ aligned check_87418de26d2b_1 e :=
  allSupported_iff check_87418de26d2b_1 e
example : tests check_87418de26d2b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第一条（节选）　为了加强淮海战役红色资源保护，传承红色基因，弘扬淮海战役革命精神，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》、《中华人民共和国英雄烈士保护法》、《江苏省红色资源保护利用条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_735915ceab09_1 : Rule :=
  ⟨"加强淮海战役红色资源保护", "传承红色基因", ["弘扬淮海战役革命精神", "培育和践行社会主义核心价值观"], (some "根据《中华人民共和国文物保护法》、《中华人民共和国英雄烈士保护法》、《江苏省红色资源保护利用条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_735915ceab09_1 (e : Evidence) :
    review check_735915ceab09_1 e = .allSupported ↔ aligned check_735915ceab09_1 e :=
  allSupported_iff check_735915ceab09_1 e
example : tests check_735915ceab09_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
原文节选
第一条（节选）　为加强爱国卫生管理，提高社会卫生水平，保护人民身体健康，根据国家有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_e049e6c4dd10_1 : Rule :=
  ⟨"加强爱国卫生管理", "提高社会卫生水平", ["保护人民身体健康"], (some "根据国家有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_e049e6c4dd10_1 (e : Evidence) :
    review check_e049e6c4dd10_1 e = .allSupported ↔ aligned check_e049e6c4dd10_1 e :=
  allSupported_iff check_e049e6c4dd10_1 e
example : tests check_e049e6c4dd10_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第一条（节选）　为了加强生活垃圾管理，改善人居环境，保障公众健康，促进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》和国务院《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ccf36245318f_1 : Rule :=
  ⟨"加强生活垃圾管理", "改善人居环境", ["保障公众健康", "促进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》和国务院《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ccf36245318f_1 (e : Evidence) :
    review check_ccf36245318f_1 e = .allSupported ↔ aligned check_ccf36245318f_1 e :=
  allSupported_iff check_ccf36245318f_1 e
example : tests check_ccf36245318f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第一条（节选）　为了加强电梯安全工作，预防和减少电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》、《江苏省特种设备安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5df0436db855_1 : Rule :=
  ⟨"加强电梯安全工作", "预防和减少电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》、《江苏省特种设备安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5df0436db855_1 (e : Evidence) :
    review check_5df0436db855_1 e = .allSupported ↔ aligned check_5df0436db855_1 e :=
  allSupported_iff check_5df0436db855_1 e
example : tests check_5df0436db855_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第一条（节选）　为了促进和规范矛盾纠纷预防化解工作，依法保障人民群众合法权益，维护社会和谐稳定，推进社会治理体系和治理能力现代化，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a94ebaa7eec6_1 : Rule :=
  ⟨"促进和规范矛盾纠纷预防化解工作", "依法保障人民群众合法权益", ["维护社会和谐稳定", "推进社会治理体系和治理能力现代化"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a94ebaa7eec6_1 (e : Evidence) :
    review check_a94ebaa7eec6_1 e = .allSupported ↔ aligned check_a94ebaa7eec6_1 e :=
  allSupported_iff check_a94ebaa7eec6_1 e
example : tests check_a94ebaa7eec6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市老年教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd75711c3f
原文节选
第一条（节选）　为了保障老年人受教育的权利，建立和完善终身教育体系，促进老年教育事业的发展，根据《中华人民共和国教育法》、《中华人民共和国老年人权益保障法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b254fc823888_1 : Rule :=
  ⟨"保障老年人受教育的权利", "建立和完善终身教育体系", ["促进老年教育事业的发展"], (some "根据《中华人民共和国教育法》、《中华人民共和国老年人权益保障法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b254fc823888_1 (e : Evidence) :
    review check_b254fc823888_1 e = .allSupported ↔ aligned check_b254fc823888_1 e :=
  allSupported_iff check_b254fc823888_1 e
example : tests check_b254fc823888_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第一条（节选）　为了节约用水，提高水资源利用效率，促进经济、社会可持续发展，根据《中华人民共和国水法》《江苏省水资源管理条例》《江苏省节约用水条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0ff0dd7d5023_1 : Rule :=
  ⟨"节约用水", "提高水资源利用效率", ["促进经济、社会可持续发展"], (some "根据《中华人民共和国水法》《江苏省水资源管理条例》《江苏省节约用水条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0ff0dd7d5023_1 (e : Evidence) :
    review check_0ff0dd7d5023_1 e = .allSupported ↔ aligned check_0ff0dd7d5023_1 e :=
  allSupported_iff check_0ff0dd7d5023_1 e
example : tests check_0ff0dd7d5023_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332
原文节选
第一条（节选）　为了加强行政执法监督，促进依法行政，保护公民、法人和其他组织合法权益，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e3947e19bafc_1 : Rule :=
  ⟨"加强行政执法监督", "促进依法行政", ["保护公民、法人和其他组织合法权益"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e3947e19bafc_1 (e : Evidence) :
    review check_e3947e19bafc_1 e = .allSupported ↔ aligned check_e3947e19bafc_1 e :=
  allSupported_iff check_e3947e19bafc_1 e
example : tests check_e3947e19bafc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
原文节选
第一条（节选）　为了促进高质量发展，提高质量总体水平，建设质量强市，提升人民生活品质，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_aa4c9ac8c224_1 : Rule :=
  ⟨"促进高质量发展", "提高质量总体水平", ["建设质量强市", "提升人民生活品质"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_aa4c9ac8c224_1 (e : Evidence) :
    review check_aa4c9ac8c224_1 e = .allSupported ↔ aligned check_aa4c9ac8c224_1 e :=
  allSupported_iff check_aa4c9ac8c224_1 e
example : tests check_aa4c9ac8c224_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第一条（节选）　为了规范轨道交通管理，保障轨道交通建设和安全运营，维护乘客合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9394495c249c_1 : Rule :=
  ⟨"规范轨道交通管理", "保障轨道交通建设和安全运营", ["维护乘客合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9394495c249c_1 (e : Evidence) :
    review check_9394495c249c_1 e = .allSupported ↔ aligned check_9394495c249c_1 e :=
  allSupported_iff check_9394495c249c_1 e
example : tests check_9394495c249c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第一条（节选）　为了优化青年成长环境，服务青年发展需求，维护青年发展权益，促进青年全面发展，推动建设青年发展型城市，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2dc5c7b23265_1 : Rule :=
  ⟨"优化青年成长环境", "服务青年发展需求", ["维护青年发展权益", "促进青年全面发展", "推动建设青年发展型城市"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2dc5c7b23265_1 (e : Evidence) :
    review check_2dc5c7b23265_1 e = .allSupported ↔ aligned check_2dc5c7b23265_1 e :=
  allSupported_iff check_2dc5c7b23265_1 e
example : tests check_2dc5c7b23265_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第一条（节选）　为了保护和改善骆马湖水环境，防治骆马湖水环境污染，保障饮用水水源安全，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》、《江苏省湖泊保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1933e621584d_1 : Rule :=
  ⟨"保护和改善骆马湖水环境", "防治骆马湖水环境污染", ["保障饮用水水源安全", "促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《江苏省湖泊保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1933e621584d_1 (e : Evidence) :
    review check_1933e621584d_1 e = .allSupported ↔ aligned check_1933e621584d_1 e :=
  allSupported_iff check_1933e621584d_1 e
example : tests check_1933e621584d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《徐州观音国际机场净空和电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca40eb6c26bcf
原文节选
第一条（节选）　为了保护徐州观音国际机场（以下简称观音机场）净空和电磁环境，保障机场安全和有序运营，根据《中华人民共和国民用航空法》、国务院《民用机场管理条例》《江苏省民用航空条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7d45c635e10f_1 : Rule :=
  ⟨"保护徐州观音国际机场（以下简称观音机场）净空和电磁环境", "保障机场安全和有序运营", [], (some "根据《中华人民共和国民用航空法》、国务院《民用机场管理条例》《江苏省民用航空条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_7d45c635e10f_1 (e : Evidence) :
    review check_7d45c635e10f_1 e = .allSupported ↔ aligned check_7d45c635e10f_1 e :=
  allSupported_iff check_7d45c635e10f_1 e
example : tests check_7d45c635e10f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
