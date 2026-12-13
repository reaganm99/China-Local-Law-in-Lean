import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《淮南市中小学校不动产保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d73586162c
原文节选
第一条（节选）　为了加强对中小学校不动产的保护和管理，保障和改善中小学校办学条件，促进中小学校教育事业健康发展，根据《中华人民共和国教育法》、《中华人民共和国义务教育法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e1c557807f48_1 : Rule :=
  ⟨"加强对中小学校不动产的保护和管理", "保障和改善中小学校办学条件", ["促进中小学校教育事业健康发展"], (some "根据《中华人民共和国教育法》、《中华人民共和国义务教育法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_e1c557807f48_1 (e : Evidence) :
    review check_e1c557807f48_1 e = .allSupported ↔ aligned check_e1c557807f48_1 e :=
  allSupported_iff check_e1c557807f48_1 e
example : tests check_e1c557807f48_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮南市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e96a6d28c9
原文节选
第一条（节选）　为了加强中小学校、幼儿园的规划建设，保证中小学校、幼儿园的规划建设与城乡发展、人口增长相适应，促进教育事业发展，根据《中华人民共和国教育法》、《中华人民共和国义务教育法》和《中华人民共和国城乡规划法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1ac784f9fbd1_1 : Rule :=
  ⟨"加强中小学校、幼儿园的规划建设", "保证中小学校、幼儿园的规划建设与城乡发展、人口增长相适应", ["促进教育事业发展"], (some "根据《中华人民共和国教育法》、《中华人民共和国义务教育法》和《中华人民共和国城乡规划法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1ac784f9fbd1_1 (e : Evidence) :
    review check_1ac784f9fbd1_1 e = .allSupported ↔ aligned check_1ac784f9fbd1_1 e :=
  allSupported_iff check_1ac784f9fbd1_1 e
example : tests check_1ac784f9fbd1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第一条（节选）　为了提升产品质量水平，建设质量强市，推动产业转型升级，促进经济社会高质量发展，根据《中华人民共和国产品质量法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_59c390957df4_1 : Rule :=
  ⟨"提升产品质量水平", "建设质量强市", ["推动产业转型升级", "促进经济社会高质量发展"], (some "根据《中华人民共和国产品质量法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_59c390957df4_1 (e : Evidence) :
    review check_59c390957df4_1 e = .allSupported ↔ aligned check_59c390957df4_1 e :=
  allSupported_iff check_59c390957df4_1 e
example : tests check_59c390957df4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第一条（节选）　为了规范地方立法活动，提高地方立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d12bfe2853d5_1 : Rule :=
  ⟨"规范地方立法活动", "提高地方立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》"), (some "结合本市实际")⟩
theorem rule_d12bfe2853d5_1 (e : Evidence) :
    review check_d12bfe2853d5_1 e = .allSupported ↔ aligned check_d12bfe2853d5_1 e :=
  allSupported_iff check_d12bfe2853d5_1 e
example : tests check_d12bfe2853d5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第一条（节选）　为了规范住宅小区物业管理活动，维护业主、物业使用人和物业服务企业的合法权益，营造安全、文明的人居环境，根据《中华人民共和国民法典》、国务院《物业管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_07db8bafcc31_1 : Rule :=
  ⟨"规范住宅小区物业管理活动", "维护业主、物业使用人和物业服务企业的合法权益", ["营造安全、文明的人居环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_07db8bafcc31_1 (e : Evidence) :
    review check_07db8bafcc31_1 e = .allSupported ↔ aligned check_07db8bafcc31_1 e :=
  allSupported_iff check_07db8bafcc31_1 e
example : tests check_07db8bafcc31_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文节选
第一条（节选）　为了建设统一开放、竞争有序的公共资源交易市场，规范公共资源交易管理，提高资源配置效率和公平性，根据《中华人民共和国招标投标法》、《中华人民共和国政府采购法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ce3e65f7da7d_1 : Rule :=
  ⟨"建设统一开放、竞争有序的公共资源交易市场", "规范公共资源交易管理", ["提高资源配置效率和公平性"], (some "根据《中华人民共和国招标投标法》、《中华人民共和国政府采购法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_ce3e65f7da7d_1 (e : Evidence) :
    review check_ce3e65f7da7d_1 e = .allSupported ↔ aligned check_ce3e65f7da7d_1 e :=
  allSupported_iff check_ce3e65f7da7d_1 e
example : tests check_ce3e65f7da7d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
原文节选
第一条（节选）　为了加强公园规划、建设、保护和管理，改善生态和人居环境，根据《中华人民共和国城乡规划法》和国务院《城市绿化条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_418d09fd4e43_1 : Rule :=
  ⟨"加强公园规划、建设、保护和管理", "改善生态和人居环境", [], (some "根据《中华人民共和国城乡规划法》和国务院《城市绿化条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_418d09fd4e43_1 (e : Evidence) :
    review check_418d09fd4e43_1 e = .allSupported ↔ aligned check_418d09fd4e43_1 e :=
  allSupported_iff check_418d09fd4e43_1 e
example : tests check_418d09fd4e43_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文节选
第一条（节选）　为了加强地名管理，发挥地名公共服务功能，适应城乡建设、社会发展和人民生活需要，根据国务院《地名管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d817c29c4d9b_1 : Rule :=
  ⟨"加强地名管理", "发挥地名公共服务功能", ["适应城乡建设、社会发展和人民生活需要"], (some "根据国务院《地名管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d817c29c4d9b_1 (e : Evidence) :
    review check_d817c29c4d9b_1 e = .allSupported ↔ aligned check_d817c29c4d9b_1 e :=
  allSupported_iff check_d817c29c4d9b_1 e
example : tests check_d817c29c4d9b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文节选
第一条（节选）　为了规范城市供水、用水管理，保障城市生活、生产用水，保证供水安全，维护供水、用水双方的合法权益，根据国务院《城市供水条例》和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_62594e7cd1ca_1 : Rule :=
  ⟨"规范城市供水、用水管理", "保障城市生活、生产用水", ["保证供水安全", "维护供水、用水双方的合法权益"], (some "根据国务院《城市供水条例》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_62594e7cd1ca_1 (e : Evidence) :
    review check_62594e7cd1ca_1 e = .allSupported ↔ aligned check_62594e7cd1ca_1 e :=
  allSupported_iff check_62594e7cd1ca_1 e
example : tests check_62594e7cd1ca_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美、文明、有序的现代化城市，促进社会经济发展和精神文明建设，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8c9f6a70c9f2_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、文明、有序的现代化城市", ["促进社会经济发展和精神文明建设"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_8c9f6a70c9f2_1 (e : Evidence) :
    review check_8c9f6a70c9f2_1 e = .allSupported ↔ aligned check_8c9f6a70c9f2_1 e :=
  allSupported_iff check_8c9f6a70c9f2_1 e
example : tests check_8c9f6a70c9f2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文节选
第一条（节选）　为了规范城市管理行政执法行为,促进依法行政，维护城市管理秩序，保护公民、法人和其他组织的合法权益，根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d5683fd7101c_1 : Rule :=
  ⟨"规范城市管理行政执法行为,促进依法行政", "维护城市管理秩序", ["保护公民、法人和其他组织的合法权益"], (some "根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_d5683fd7101c_1 (e : Evidence) :
    review check_d5683fd7101c_1 e = .allSupported ↔ aligned check_d5683fd7101c_1 e :=
  allSupported_iff check_d5683fd7101c_1 e
example : tests check_d5683fd7101c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文节选
第一条（节选）　为了规范城市集中供热管理，节约能源，减少污染物排放，维护供用热双方的合法权益，促进城市集中供热事业健康发展，根据有关法律、行政法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3915041743a0_1 : Rule :=
  ⟨"规范城市集中供热管理", "节约能源", ["减少污染物排放", "维护供用热双方的合法权益", "促进城市集中供热事业健康发展"], (some "根据有关法律、行政法规的规定"), (some "结合本市实际")⟩
theorem rule_3915041743a0_1 (e : Evidence) :
    review check_3915041743a0_1 e = .allSupported ↔ aligned check_3915041743a0_1 e :=
  allSupported_iff check_3915041743a0_1 e
example : tests check_3915041743a0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第一条（节选）　为了加强学前教育管理，提高学前教育质量，保障和促进学前教育健康发展，根据《中华人民共和国教育法》、《中华人民共和国民办教育促进法》和国务院《幼儿园管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ce006ee71984_1 : Rule :=
  ⟨"加强学前教育管理", "提高学前教育质量", ["保障和促进学前教育健康发展"], (some "根据《中华人民共和国教育法》、《中华人民共和国民办教育促进法》和国务院《幼儿园管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ce006ee71984_1 (e : Evidence) :
    review check_ce006ee71984_1 e = .allSupported ↔ aligned check_ce006ee71984_1 e :=
  allSupported_iff check_ce006ee71984_1 e
example : tests check_ce006ee71984_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
原文节选
第一条（节选）　为了加强寿州古城的保护，弘扬优秀历史文化，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》和国务院《历史文化名城名镇名村保护条例》等法律、行政法规，结合寿州古城实际，制定本条例。
并列立法目的与制定依据
-/
def check_946d9b13395d_1 : Rule :=
  ⟨"加强寿州古城的保护", "弘扬优秀历史文化", [], (some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》和国务院《历史文化名城名镇名村保护条例》等法律、行政法规"), (some "结合寿州古城实际")⟩
theorem rule_946d9b13395d_1 (e : Evidence) :
    review check_946d9b13395d_1 e = .allSupported ↔ aligned check_946d9b13395d_1 e :=
  allSupported_iff check_946d9b13395d_1 e
example : tests check_946d9b13395d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第一条（节选）　为了加强市政设施管理，保障市政设施完好，充分发挥市政设施功能，保护和改善城市生产、生活环境，促进经济和社会发展，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_060a05c4725d_1 : Rule :=
  ⟨"加强市政设施管理", "保障市政设施完好", ["充分发挥市政设施功能", "保护和改善城市生产、生活环境", "促进经济和社会发展"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_060a05c4725d_1 (e : Evidence) :
    review check_060a05c4725d_1 e = .allSupported ↔ aligned check_060a05c4725d_1 e :=
  allSupported_iff check_060a05c4725d_1 e
example : tests check_060a05c4725d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文节选
第一条（节选）　为了加强扬尘污染防治，改善大气环境质量，保障公众健康，推进生态文明建设，根据《中华人民共和国生态环境法典》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a2f3a4273e43_1 : Rule :=
  ⟨"加强扬尘污染防治", "改善大气环境质量", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_a2f3a4273e43_1 (e : Evidence) :
    review check_a2f3a4273e43_1 e = .allSupported ↔ aligned check_a2f3a4273e43_1 e :=
  allSupported_iff check_a2f3a4273e43_1 e
example : tests check_a2f3a4273e43_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第一条（节选）　为了防治机动车和非道路移动机械排放污染，保护和改善大气环境，推动绿色发展，保障公众健康，根据《中华人民共和国大气污染防治法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f7d4b1485ddf_1 : Rule :=
  ⟨"防治机动车和非道路移动机械排放污染", "保护和改善大气环境", ["推动绿色发展", "保障公众健康"], (some "根据《中华人民共和国大气污染防治法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_f7d4b1485ddf_1 (e : Evidence) :
    review check_f7d4b1485ddf_1 e = .allSupported ↔ aligned check_f7d4b1485ddf_1 e :=
  allSupported_iff check_f7d4b1485ddf_1 e
example : tests check_f7d4b1485ddf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文节选
第一条（节选）　为了合理开发、利用、节约和保护水资源，防治水害，实现水资源的可持续利用，根据《中华人民共和国水法》、国务院《节约用水条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7faa80535d7c_1 : Rule :=
  ⟨"合理开发、利用、节约和保护水资源", "防治水害", ["实现水资源的可持续利用"], (some "根据《中华人民共和国水法》、国务院《节约用水条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_7faa80535d7c_1 (e : Evidence) :
    review check_7faa80535d7c_1 e = .allSupported ↔ aligned check_7faa80535d7c_1 e :=
  allSupported_iff check_7faa80535d7c_1 e
example : tests check_7faa80535d7c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮南市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d
原文节选
第一条（节选）　为了加强法治宣传教育，增强全民法治观念，推进法治淮南建设，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ab71613475ed_1 : Rule :=
  ⟨"加强法治宣传教育", "增强全民法治观念", ["推进法治淮南建设"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_ab71613475ed_1 (e : Evidence) :
    review check_ab71613475ed_1 e = .allSupported ↔ aligned check_ab71613475ed_1 e :=
  allSupported_iff check_ab71613475ed_1 e
example : tests check_ab71613475ed_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮南市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e700105d47c38
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强消防安全管理,保护人身、财产安全，根据《中华人民共和国消防法》和有关法律、行政法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_27fbc8545fb0_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强消防安全管理,保护人身、财产安全", [], (some "根据《中华人民共和国消防法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_27fbc8545fb0_1 (e : Evidence) :
    review check_27fbc8545fb0_1 e = .allSupported ↔ aligned check_27fbc8545fb0_1 e :=
  allSupported_iff check_27fbc8545fb0_1 e
example : tests check_27fbc8545fb0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第一条（节选）　为了规范淮南牛肉汤生产经营活动，提升淮南牛肉汤品质和品牌影响力，构建淮南牛肉汤产业体系，促进淮南牛肉汤产业高质量发展，根据《中华人民共和国食品安全法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ee3e9f77467a_1 : Rule :=
  ⟨"规范淮南牛肉汤生产经营活动", "提升淮南牛肉汤品质和品牌影响力", ["构建淮南牛肉汤产业体系", "促进淮南牛肉汤产业高质量发展"], (some "根据《中华人民共和国食品安全法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_ee3e9f77467a_1 (e : Evidence) :
    review check_ee3e9f77467a_1 e = .allSupported ↔ aligned check_ee3e9f77467a_1 e :=
  allSupported_iff check_ee3e9f77467a_1 e
example : tests check_ee3e9f77467a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_36bb9d6bc32e_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_36bb9d6bc32e_1 (e : Evidence) :
    review check_36bb9d6bc32e_1 e = .allSupported ↔ aligned check_36bb9d6bc32e_1 e :=
  allSupported_iff check_36bb9d6bc32e_1 e
example : tests check_36bb9d6bc32e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮南市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e061710066
原文节选
第一条（节选）　为了实施创新驱动发展战略，提高科技创新能力，促进科技成果转化，加快建设国家创新型城市，根据《中华人民共和国科学技术进步法》《中华人民共和国促进科技成果转化法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f6f7d46389e4_1 : Rule :=
  ⟨"实施创新驱动发展战略", "提高科技创新能力", ["促进科技成果转化", "加快建设国家创新型城市"], (some "根据《中华人民共和国科学技术进步法》《中华人民共和国促进科技成果转化法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_f6f7d46389e4_1 (e : Evidence) :
    review check_f6f7d46389e4_1 e = .allSupported ↔ aligned check_f6f7d46389e4_1 e :=
  allSupported_iff check_f6f7d46389e4_1 e
example : tests check_f6f7d46389e4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮南市舜耕山风景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1
原文节选
第一条（节选）　为了保护舜耕山风景区的自然资源、人文资源和生态环境，合理利用其资源，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3b54be59c4c1_1 : Rule :=
  ⟨"保护舜耕山风景区的自然资源、人文资源和生态环境", "合理利用其资源", [], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_3b54be59c4c1_1 (e : Evidence) :
    review check_3b54be59c4c1_1 e = .allSupported ↔ aligned check_3b54be59c4c1_1 e :=
  allSupported_iff check_3b54be59c4c1_1 e
example : tests check_3b54be59c4c1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第一条（节选）　为了维护道路交通秩序，保障道路交通有序、安全、畅通，根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》和《安徽省实施〈中华人民共和国道路交通安全法〉办法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1310f342a142_1 : Rule :=
  ⟨"维护道路交通秩序", "保障道路交通有序、安全、畅通", [], (some "根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》和《安徽省实施〈中华人民共和国道路交通安全法〉办法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1310f342a142_1 (e : Evidence) :
    review check_1310f342a142_1 e = .allSupported ↔ aligned check_1310f342a142_1 e :=
  allSupported_iff check_1310f342a142_1 e
example : tests check_1310f342a142_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
