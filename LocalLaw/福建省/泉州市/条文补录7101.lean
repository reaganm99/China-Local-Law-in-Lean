import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文节选
第一条（节选）　为了加强泉州市中山路骑楼建筑的保护，展示中山路历史文化街区风貌，继承和弘扬优秀历史文化，根据《中华人民共和国城乡规划法》《福建省历史文化名城名镇名村和传统村落保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b690f3e35f83_1 : Rule :=
  ⟨"加强泉州市中山路骑楼建筑的保护", "展示中山路历史文化街区风貌", ["继承和弘扬优秀历史文化"], (some "根据《中华人民共和国城乡规划法》《福建省历史文化名城名镇名村和传统村落保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b690f3e35f83_1 (e : Evidence) :
    review check_b690f3e35f83_1 e = .allSupported ↔ aligned check_b690f3e35f83_1 e :=
  allSupported_iff check_b690f3e35f83_1 e
example : tests check_b690f3e35f83_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第一条（节选）　为了规范地方立法活动，提高地方立法质量，发挥立法的引领和推动作用，全面推进法治泉州建设，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《福建省人民代表大会及其常务委员会立法条例》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b81f696610d8_1 : Rule :=
  ⟨"规范地方立法活动", "提高地方立法质量", ["发挥立法的引领和推动作用", "全面推进法治泉州建设"], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《福建省人民代表大会及其常务委员会立法条例》的有关规定"), (some "结合本市实际")⟩
theorem rule_b81f696610d8_1 (e : Evidence) :
    review check_b81f696610d8_1 e = .allSupported ↔ aligned check_b81f696610d8_1 e :=
  allSupported_iff check_b81f696610d8_1 e
example : tests check_b81f696610d8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第一条（节选）　为了加强历史文化名城保护，传承和弘扬优秀传统文化，改善人居环境，统筹协调历史文化保护利用与城乡建设发展，根据《中华人民共和国城乡规划法》、国务院《历史文化名城名镇名村保护条例》和《福建省历史文化名城名镇名村和传统村落保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5233eeaf1b03_1 : Rule :=
  ⟨"加强历史文化名城保护", "传承和弘扬优秀传统文化", ["改善人居环境", "统筹协调历史文化保护利用与城乡建设发展"], (some "根据《中华人民共和国城乡规划法》、国务院《历史文化名城名镇名村保护条例》和《福建省历史文化名城名镇名村和传统村落保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5233eeaf1b03_1 (e : Evidence) :
    review check_5233eeaf1b03_1 e = .allSupported ↔ aligned check_5233eeaf1b03_1 e :=
  allSupported_iff check_5233eeaf1b03_1 e
example : tests check_5233eeaf1b03_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第一条（节选）　为了完善孤独症儿童关爱服务体系，改善孤独症儿童成长发展环境，保障孤独症儿童合法权益，弘扬社会主义核心价值观，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1cb202aeb7f6_1 : Rule :=
  ⟨"完善孤独症儿童关爱服务体系", "改善孤独症儿童成长发展环境", ["保障孤独症儿童合法权益", "弘扬社会主义核心价值观"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1cb202aeb7f6_1 (e : Evidence) :
    review check_1cb202aeb7f6_1 e = .allSupported ↔ aligned check_1cb202aeb7f6_1 e :=
  allSupported_iff check_1cb202aeb7f6_1 e
example : tests check_1cb202aeb7f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第一条（节选）　为了加强市容和环境卫生管理，创造整洁、有序、优美、宜居的城市环境，促进精神文明和生态文明建设，根据《中华人民共和国生态环境法典》、国务院《城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b6387b71898a_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "创造整洁、有序、优美、宜居的城市环境", ["促进精神文明和生态文明建设"], (some "根据《中华人民共和国生态环境法典》、国务院《城市市容和环境卫生管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b6387b71898a_1 (e : Evidence) :
    review check_b6387b71898a_1 e = .allSupported ↔ aligned check_b6387b71898a_1 e :=
  allSupported_iff check_b6387b71898a_1 e
example : tests check_b6387b71898a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第一条（节选）　为了推动文化与旅游深度融合，促进文旅经济高质量发展，建设文化旅游强市，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_046eb2027b2f_1 : Rule :=
  ⟨"推动文化与旅游深度融合", "促进文旅经济高质量发展", ["建设文化旅游强市"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_046eb2027b2f_1 (e : Evidence) :
    review check_046eb2027b2f_1 e = .allSupported ↔ aligned check_046eb2027b2f_1 e :=
  allSupported_iff check_046eb2027b2f_1 e
example : tests check_046eb2027b2f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泉州市晋江洛阳江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
原文节选
第一条（节选）　为了保护和改善晋江、洛阳江流域水生态环境，防治晋江、洛阳江流域水污染，保障饮用水安全和公众健康，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》《中华人民共和国水法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4a1070bdf27d_1 : Rule :=
  ⟨"保护和改善晋江、洛阳江流域水生态环境", "防治晋江、洛阳江流域水污染", ["保障饮用水安全和公众健康", "促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国水法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4a1070bdf27d_1 (e : Evidence) :
    review check_4a1070bdf27d_1 e = .allSupported ↔ aligned check_4a1070bdf27d_1 e :=
  allSupported_iff check_4a1070bdf27d_1 e
example : tests check_4a1070bdf27d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第一条（节选）　为了加强机动车停车管理，合理引导停车需求，规范停车秩序，促进城市交通可持续发展，根据《中华人民共和国道路交通安全法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e27151783690_1 : Rule :=
  ⟨"加强机动车停车管理", "合理引导停车需求", ["规范停车秩序", "促进城市交通可持续发展"], (some "根据《中华人民共和国道路交通安全法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e27151783690_1 (e : Evidence) :
    review check_e27151783690_1 e = .allSupported ↔ aligned check_e27151783690_1 e :=
  allSupported_iff check_e27151783690_1 e
example : tests check_e27151783690_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泉州市砂石资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966744c925078e
原文节选
第一条（节选）　为了规范全市砂石资源开采活动，合理利用和有效保护砂石资源，加强矿区生态修复，实现可持续发展，根据《中华人民共和国矿产资源法》和其他法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_e959b7525f4b_1 : Rule :=
  ⟨"规范全市砂石资源开采活动", "合理利用和有效保护砂石资源", ["加强矿区生态修复", "实现可持续发展"], (some "根据《中华人民共和国矿产资源法》和其他法律、法规"), (some "结合本市实际")⟩
theorem rule_e959b7525f4b_1 (e : Evidence) :
    review check_e959b7525f4b_1 e = .allSupported ↔ aligned check_e959b7525f4b_1 e :=
  allSupported_iff check_e959b7525f4b_1 e
example : tests check_e959b7525f4b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
