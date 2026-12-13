import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《福州市专利保护与促进若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812a1115328
原文节选
第一条（节选）　为鼓励和保护发明创造及其推广应用，促进科技进步和自主创新，培育自主专利技术，根据《中华人民共和国专利法》、《福建省专利保护条例》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_d30c9db2523d_1 : Rule :=
  ⟨"鼓励和保护发明创造及其推广应用", "促进科技进步和自主创新", ["培育自主专利技术"], (some "根据《中华人民共和国专利法》、《福建省专利保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_d30c9db2523d_1 (e : Evidence) :
    review check_d30c9db2523d_1 e = .allSupported ↔ aligned check_d30c9db2523d_1 e :=
  allSupported_iff check_d30c9db2523d_1 e
example : tests check_d30c9db2523d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
原文节选
第一条（节选）　为了保障福州市人民代表大会代表(以下简称代表)依法行使提出建议、批评和意见的权利，做好代表建议、批评和意见的处理工作，发挥代表作用，根据有关法律法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_a35e949f4005_1 : Rule :=
  ⟨"保障福州市人民代表大会代表(以下简称代表)依法行使提出建议、批评和意见的权利", "做好代表建议、批评和意见的处理工作", ["发挥代表作用"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_a35e949f4005_1 (e : Evidence) :
    review check_a35e949f4005_1 e = .allSupported ↔ aligned check_a35e949f4005_1 e :=
  allSupported_iff check_a35e949f4005_1 e
example : tests check_a35e949f4005_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第一条（节选）　为了规范本市地方立法活动，提高地方立法质量和效率，发挥立法的引领和推动作用，根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《福建省人民代表大会及其常务委员会立法条例》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9a18f0e06cd7_1 : Rule :=
  ⟨"规范本市地方立法活动", "提高地方立法质量和效率", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《福建省人民代表大会及其常务委员会立法条例》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_9a18f0e06cd7_1 (e : Evidence) :
    review check_9a18f0e06cd7_1 e = .allSupported ↔ aligned check_9a18f0e06cd7_1 e :=
  allSupported_iff check_9a18f0e06cd7_1 e
example : tests check_9a18f0e06cd7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671
原文节选
第一条（节选）　为规范立法听证活动，促进立法民主化、科学化，提高立法质量，根据《中华人民共和国立法法》等法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_71a1000ee845_1 : Rule :=
  ⟨"规范立法听证活动", "促进立法民主化、科学化", ["提高立法质量"], (some "根据《中华人民共和国立法法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_71a1000ee845_1 (e : Evidence) :
    review check_71a1000ee845_1 e = .allSupported ↔ aligned check_71a1000ee845_1 e :=
  allSupported_iff check_71a1000ee845_1 e
example : tests check_71a1000ee845_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第一条（节选）　为了规范和保障市人民代表大会依法行使职权，提高议事质量和效率，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律，结合本市实际，制定本规则。
并列立法目的与制定依据
-/
def check_89354d4785b3_1 : Rule :=
  ⟨"规范和保障市人民代表大会依法行使职权", "提高议事质量和效率", [], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律"), (some "结合本市实际")⟩
theorem rule_89354d4785b3_1 (e : Evidence) :
    review check_89354d4785b3_1 e = .allSupported ↔ aligned check_89354d4785b3_1 e :=
  allSupported_iff check_89354d4785b3_1 e
example : tests check_89354d4785b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第一条（节选）　为了规范住宅专项维修资金管理，维护住宅共用部位、共用设施设备正常使用，保障业主合法权益，根据《中华人民共和国民法典》、《物业管理条例》和《福建省物业管理条例》等法律、法规规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_a7b399073dfb_1 : Rule :=
  ⟨"规范住宅专项维修资金管理", "维护住宅共用部位、共用设施设备正常使用", ["保障业主合法权益"], (some "根据《中华人民共和国民法典》、《物业管理条例》和《福建省物业管理条例》等法律、法规规定"), (some "结合本市实际")⟩
theorem rule_a7b399073dfb_1 (e : Evidence) :
    review check_a7b399073dfb_1 e = .allSupported ↔ aligned check_a7b399073dfb_1 e :=
  allSupported_iff check_a7b399073dfb_1 e
example : tests check_a7b399073dfb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市保护城市中学小学幼儿园建设用地若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859c6041927
原文节选
第一条（节选）　为了合理规划和保护城市中学、小学、幼儿园建设用地，促进教育事业发展，根据《中华人民共和国义务教育法》、《中华人民共和国城乡规划法》等有关法律、法规，结合本市实际情况，制定本规定。
并列立法目的与制定依据
-/
def check_1979440c2432_1 : Rule :=
  ⟨"合理规划和保护城市中学、小学、幼儿园建设用地", "促进教育事业发展", [], (some "根据《中华人民共和国义务教育法》、《中华人民共和国城乡规划法》等有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_1979440c2432_1 (e : Evidence) :
    review check_1979440c2432_1 e = .allSupported ↔ aligned check_1979440c2432_1 e :=
  allSupported_iff check_1979440c2432_1 e
example : tests check_1979440c2432_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市保障台湾同胞投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c3b34663
原文节选
第一条（节选）　为了保障台湾同胞投资者的合法权益，鼓励台湾同胞在福州市投资，根据《中华人民共和国台湾同胞投资保护法》和《福建省实施〈中华人民共和国台湾同胞投资保护法〉办法》等有关法律、法规，结合本市实际情况，制定本规定。
并列立法目的与制定依据
-/
def check_5c8eb3e0c3f6_1 : Rule :=
  ⟨"保障台湾同胞投资者的合法权益", "鼓励台湾同胞在福州市投资", [], (some "根据《中华人民共和国台湾同胞投资保护法》和《福建省实施〈中华人民共和国台湾同胞投资保护法〉办法》等有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_5c8eb3e0c3f6_1 (e : Evidence) :
    review check_5c8eb3e0c3f6_1 e = .allSupported ↔ aligned check_5c8eb3e0c3f6_1 e :=
  allSupported_iff check_5c8eb3e0c3f6_1 e
example : tests check_5c8eb3e0c3f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第一条（节选）　为了进一步规范全域治水，保障水安全，保护水生态环境，促进水资源可持续利用，全面提升生态文明建设水平，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7b43cc60864e_1 : Rule :=
  ⟨"进一步规范全域治水", "保障水安全", ["保护水生态环境", "促进水资源可持续利用", "全面提升生态文明建设水平"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_7b43cc60864e_1 (e : Evidence) :
    review check_7b43cc60864e_1 e = .allSupported ↔ aligned check_7b43cc60864e_1 e :=
  allSupported_iff check_7b43cc60864e_1 e
example : tests check_7b43cc60864e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第一条（节选）　为促进民办教育事业的健康发展，维护民办学校和受教育者的合法权益，根据《中华人民共和国民办教育促进法》、《中华人民共和国民办教育促进法实施条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_03b79c1e8901_1 : Rule :=
  ⟨"促进民办教育事业的健康发展", "维护民办学校和受教育者的合法权益", [], (some "根据《中华人民共和国民办教育促进法》、《中华人民共和国民办教育促进法实施条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_03b79c1e8901_1 (e : Evidence) :
    review check_03b79c1e8901_1 e = .allSupported ↔ aligned check_03b79c1e8901_1 e :=
  allSupported_iff check_03b79c1e8901_1 e
example : tests check_03b79c1e8901_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb4123fe5
原文节选
第一条（节选）　为了减少烟草烟雾的危害，保障公众身体健康，创造良好公共环境，提升城市文明水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c628b85c2c8b_1 : Rule :=
  ⟨"减少烟草烟雾的危害", "保障公众身体健康", ["创造良好公共环境", "提升城市文明水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c628b85c2c8b_1 (e : Evidence) :
    review check_c628b85c2c8b_1 e = .allSupported ↔ aligned check_c628b85c2c8b_1 e :=
  allSupported_iff check_c628b85c2c8b_1 e
example : tests check_c628b85c2c8b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第一条（节选）　为了加强古树名木的保护管理，传承历史文化，促进生态文明建设，根据《中华人民共和国森林法》《城市绿化条例》等有关法律、法规的规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_b3096f3b2d62_1 : Rule :=
  ⟨"加强古树名木的保护管理", "传承历史文化", ["促进生态文明建设"], (some "根据《中华人民共和国森林法》《城市绿化条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_b3096f3b2d62_1 (e : Evidence) :
    review check_b3096f3b2d62_1 e = .allSupported ↔ aligned check_b3096f3b2d62_1 e :=
  allSupported_iff check_b3096f3b2d62_1 e
example : tests check_b3096f3b2d62_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第一条（节选）　为了加强园林绿化的建设和管理，保护和改善生态环境，促进人居环境的自然和谐，根据国务院《城市绿化条例》、《福建省城市园林绿化管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_29311054c9b5_1 : Rule :=
  ⟨"加强园林绿化的建设和管理", "保护和改善生态环境", ["促进人居环境的自然和谐"], (some "根据国务院《城市绿化条例》、《福建省城市园林绿化管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_29311054c9b5_1 (e : Evidence) :
    review check_29311054c9b5_1 e = .allSupported ↔ aligned check_29311054c9b5_1 e :=
  allSupported_iff check_29311054c9b5_1 e
example : tests check_29311054c9b5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第一条（节选）　为了加强城市供水管理，发展城市供水事业，保障城市正常供、用水，根据《中华人民共和国水法》、《城市供水条例》等法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_d57f67a8d2c5_1 : Rule :=
  ⟨"加强城市供水管理", "发展城市供水事业", ["保障城市正常供、用水"], (some "根据《中华人民共和国水法》、《城市供水条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d57f67a8d2c5_1 (e : Evidence) :
    review check_d57f67a8d2c5_1 e = .allSupported ↔ aligned check_d57f67a8d2c5_1 e :=
  allSupported_iff check_d57f67a8d2c5_1 e
example : tests check_d57f67a8d2c5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市城市部分社会事业设施建设和保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128637403227d
原文节选
第一条（节选）　为促进城市社会事业设施的完善，加快社会事业发展，推动社会全面进步，根据《中华人民共和国城市规划法》等法律、法规，结合本市的实际情况，制定本规定。
并列立法目的与制定依据
-/
def check_e974e3eb899a_1 : Rule :=
  ⟨"促进城市社会事业设施的完善", "加快社会事业发展", ["推动社会全面进步"], (some "根据《中华人民共和国城市规划法》等法律、法规"), (some "结合本市的实际情况")⟩
theorem rule_e974e3eb899a_1 (e : Evidence) :
    review check_e974e3eb899a_1 e = .allSupported ↔ aligned check_e974e3eb899a_1 e :=
  allSupported_iff check_e974e3eb899a_1 e
example : tests check_e974e3eb899a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第一条（节选）　为了防治大气污染，保护和改善大气环境，保障公众健康，促进生态文明建设，根据《中华人民共和国生态环境法典》、《福建省大气污染防治条例》等有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_d6b2df6b6a33_1 : Rule :=
  ⟨"防治大气污染", "保护和改善大气环境", ["保障公众健康", "促进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《福建省大气污染防治条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d6b2df6b6a33_1 (e : Evidence) :
    review check_d6b2df6b6a33_1 e = .allSupported ↔ aligned check_d6b2df6b6a33_1 e :=
  allSupported_iff check_d6b2df6b6a33_1 e
example : tests check_d6b2df6b6a33_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市寿山石雕刻技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08b162961bd3
原文节选
第一条（节选）　为了加强对国家级非物质文化遗产寿山石雕的保护，继承和弘扬闽都优秀传统文化，根据《中华人民共和国非物质文化遗产法》《传统工艺美术保护条例》《福建省非物质文化遗产条例》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_23bec4089733_1 : Rule :=
  ⟨"加强对国家级非物质文化遗产寿山石雕的保护", "继承和弘扬闽都优秀传统文化", [], (some "根据《中华人民共和国非物质文化遗产法》《传统工艺美术保护条例》《福建省非物质文化遗产条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_23bec4089733_1 (e : Evidence) :
    review check_23bec4089733_1 e = .allSupported ↔ aligned check_23bec4089733_1 e :=
  allSupported_iff check_23bec4089733_1 e
example : tests check_23bec4089733_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第一条（节选）　为了加强市容和环境卫生管理，建设环境优美、文明整洁的城市，保障人体健康，促进经济发展和社会主义精神文明建设，根据有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_37220ab34002_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "建设环境优美、文明整洁的城市", ["保障人体健康", "促进经济发展和社会主义精神文明建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_37220ab34002_1 (e : Evidence) :
    review check_37220ab34002_1 e = .allSupported ↔ aligned check_37220ab34002_1 e :=
  allSupported_iff check_37220ab34002_1 e
example : tests check_37220ab34002_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市广播电视设施建设与管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279
原文节选
第一条（节选）　为了加强广播电视设施的建设和管理，确保广播电视信号的安全传输和接收，保障用户的合法权益，根据有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_30e244866e2f_1 : Rule :=
  ⟨"加强广播电视设施的建设和管理", "确保广播电视信号的安全传输和接收", ["保障用户的合法权益"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_30e244866e2f_1 (e : Evidence) :
    review check_30e244866e2f_1 e = .allSupported ↔ aligned check_30e244866e2f_1 e :=
  allSupported_iff check_30e244866e2f_1 e
example : tests check_30e244866e2f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文节选
第一条（节选）　为了加强建筑垃圾管理，维护城市市容环境卫生，保护和改善生态环境，根据《中华人民共和国生态环境法典》等有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_f4ed72f05a64_1 : Rule :=
  ⟨"加强建筑垃圾管理", "维护城市市容环境卫生", ["保护和改善生态环境"], (some "根据《中华人民共和国生态环境法典》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_f4ed72f05a64_1 (e : Evidence) :
    review check_f4ed72f05a64_1 e = .allSupported ↔ aligned check_f4ed72f05a64_1 e :=
  allSupported_iff check_f4ed72f05a64_1 e
example : tests check_f4ed72f05a64_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文节选
第一条（节选）　为了鼓励和规范志愿服务活动，倡导奉献、友爱、互助、进步的志愿服务精神，保障志愿者及志愿服务组织的合法权益，促进志愿服务事业发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7493a0f21be0_1 : Rule :=
  ⟨"鼓励和规范志愿服务活动", "倡导奉献、友爱、互助、进步的志愿服务精神", ["保障志愿者及志愿服务组织的合法权益", "促进志愿服务事业发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_7493a0f21be0_1 (e : Evidence) :
    review check_7493a0f21be0_1 e = .allSupported ↔ aligned check_7493a0f21be0_1 e :=
  allSupported_iff check_7493a0f21be0_1 e
example : tests check_7493a0f21be0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第一条（节选）　为了加强摩崖石刻保护利用，传承和弘扬闽都历史文化，根据《中华人民共和国文物保护法》、《福建省文物保护管理条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_f727615c6232_1 : Rule :=
  ⟨"加强摩崖石刻保护利用", "传承和弘扬闽都历史文化", [], (some "根据《中华人民共和国文物保护法》、《福建省文物保护管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f727615c6232_1 (e : Evidence) :
    review check_f727615c6232_1 e = .allSupported ↔ aligned check_f727615c6232_1 e :=
  allSupported_iff check_f727615c6232_1 e
example : tests check_f727615c6232_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86
原文节选
第一条（节选）　为加强殡葬管理，深化殡葬改革，促进社会主义精神文明建设，根据有关法律、法规，结合本市实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_76ae26ece708_1 : Rule :=
  ⟨"加强殡葬管理", "深化殡葬改革", ["促进社会主义精神文明建设"], (some "根据有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_76ae26ece708_1 (e : Evidence) :
    review check_76ae26ece708_1 e = .allSupported ↔ aligned check_76ae26ece708_1 e :=
  allSupported_iff check_76ae26ece708_1 e
example : tests check_76ae26ece708_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市河道防洪岸线管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265
原文节选
第一条（节选）　为加强河道防洪岸线管理，加快防洪工程建设，保障国家和人民生命财产安全，根据《中华人民共和国水法》、《中华人民共和国河道管理条例》及《福建省水法实施办法》等法律、法规，结合本市实际情况，制定本规定。
并列立法目的与制定依据
-/
def check_934be0f954a0_1 : Rule :=
  ⟨"加强河道防洪岸线管理", "加快防洪工程建设", ["保障国家和人民生命财产安全"], (some "根据《中华人民共和国水法》、《中华人民共和国河道管理条例》及《福建省水法实施办法》等法律、法规"), (some "结合本市实际情况")⟩
theorem rule_934be0f954a0_1 (e : Evidence) :
    review check_934be0f954a0_1 e = .allSupported ↔ aligned check_934be0f954a0_1 e :=
  allSupported_iff check_934be0f954a0_1 e
example : tests check_934be0f954a0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第一条（节选）　为了加强海上交通安全管理，维护海上交通秩序安全、有序、畅通，保障人身和财产安全，促进经济社会高质量发展，根据《中华人民共和国海上交通安全法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_229fb5a4feb6_1 : Rule :=
  ⟨"加强海上交通安全管理", "维护海上交通秩序安全、有序、畅通", ["保障人身和财产安全", "促进经济社会高质量发展"], (some "根据《中华人民共和国海上交通安全法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_229fb5a4feb6_1 (e : Evidence) :
    review check_229fb5a4feb6_1 e = .allSupported ↔ aligned check_229fb5a4feb6_1 e :=
  allSupported_iff check_229fb5a4feb6_1 e
example : tests check_229fb5a4feb6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第一条（节选）　为了加强消防工作，预防火灾和减少火灾危害，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》、《福建省消防条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_31bbeea1599a_1 : Rule :=
  ⟨"加强消防工作", "预防火灾和减少火灾危害", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《福建省消防条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_31bbeea1599a_1 (e : Evidence) :
    review check_31bbeea1599a_1 e = .allSupported ↔ aligned check_31bbeea1599a_1 e :=
  allSupported_iff check_31bbeea1599a_1 e
example : tests check_31bbeea1599a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第一条（节选）　为了规范物业管理活动，维护业主和物业服务企业的合法权益，根据《中华人民共和国民法典》、国务院《物业管理条例》、《福建省物业管理条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_e2cc5eec283e_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主和物业服务企业的合法权益", [], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》、《福建省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e2cc5eec283e_1 (e : Evidence) :
    review check_e2cc5eec283e_1 e = .allSupported ↔ aligned check_e2cc5eec283e_1 e :=
  allSupported_iff check_e2cc5eec283e_1 e
example : tests check_e2cc5eec283e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市环境噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffbf4f846f7
原文节选
第一条（节选）　为了防治环境噪声污染，创造安静适宜的人居环境，根据《中华人民共和国生态环境法典》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_64e94754a8af_1 : Rule :=
  ⟨"防治环境噪声污染", "创造安静适宜的人居环境", [], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合本市实际")⟩
theorem rule_64e94754a8af_1 (e : Evidence) :
    review check_64e94754a8af_1 e = .allSupported ↔ aligned check_64e94754a8af_1 e :=
  allSupported_iff check_64e94754a8af_1 e
example : tests check_64e94754a8af_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第一条（节选）　为了加强生活垃圾分类管理，提高生活垃圾减量化、资源化、无害化水平，促进城乡精细化管理，改善城乡生态环境，推进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》、《福建省城乡生活垃圾管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f7489d76a3d3_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "提高生活垃圾减量化、资源化、无害化水平", ["促进城乡精细化管理", "改善城乡生态环境", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》、《福建省城乡生活垃圾管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f7489d76a3d3_1 (e : Evidence) :
    review check_f7489d76a3d3_1 e = .allSupported ↔ aligned check_f7489d76a3d3_1 e :=
  allSupported_iff check_f7489d76a3d3_1 e
example : tests check_f7489d76a3d3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce
原文节选
第一条（节选）　为了保障私营企业工会依法行使权利和履行义务，维护职工的合法权益，促进私营经济发展，根据《中华人民共和国工会法》以及《福建省私营企业工会若干规定》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_5fb2c26f7de6_1 : Rule :=
  ⟨"保障私营企业工会依法行使权利和履行义务", "维护职工的合法权益", ["促进私营经济发展"], (some "根据《中华人民共和国工会法》以及《福建省私营企业工会若干规定》等法律法规"), (some "结合本市实际")⟩
theorem rule_5fb2c26f7de6_1 (e : Evidence) :
    review check_5fb2c26f7de6_1 e = .allSupported ↔ aligned check_5fb2c26f7de6_1 e :=
  allSupported_iff check_5fb2c26f7de6_1 e
example : tests check_5fb2c26f7de6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第一条（节选）　为维护私营企业的合法权益，促进私营企业健康发展，根据《中华人民共和国宪法》、《中华人民共和国公司法》、《中华人民共和国合伙企业法》和《中华人民共和国个人独资企业法》及其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_25865606be1a_1 : Rule :=
  ⟨"维护私营企业的合法权益", "促进私营企业健康发展", [], (some "根据《中华人民共和国宪法》、《中华人民共和国公司法》、《中华人民共和国合伙企业法》和《中华人民共和国个人独资企业法》及其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_25865606be1a_1 (e : Evidence) :
    review check_25865606be1a_1 e = .allSupported ↔ aligned check_25865606be1a_1 e :=
  allSupported_iff check_25865606be1a_1 e
example : tests check_25865606be1a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8
原文节选
第一条（节选）　为了促进科学技术进步，充分发挥科学技术第一生产力的作用，推进本市经济建设和社会发展，根据《中华人民共和国科学技术进步法》、《中华人民共和国促进科技成果转化法》和《福建省科学技术进步条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_22c06a0b0122_1 : Rule :=
  ⟨"促进科学技术进步", "充分发挥科学技术第一生产力的作用", ["推进本市经济建设和社会发展"], (some "根据《中华人民共和国科学技术进步法》、《中华人民共和国促进科技成果转化法》和《福建省科学技术进步条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_22c06a0b0122_1 (e : Evidence) :
    review check_22c06a0b0122_1 e = .allSupported ↔ aligned check_22c06a0b0122_1 e :=
  allSupported_iff check_22c06a0b0122_1 e
example : tests check_22c06a0b0122_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市统计工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e
原文节选
第一条（节选）　为了加强统计工作管理，保障统计资料的准确性、及时性，根据《中华人民共和国统计法》和《中华人民共和国统计法实施细则》等法律、法规，结合我市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_92a800910462_1 : Rule :=
  ⟨"加强统计工作管理", "保障统计资料的准确性、及时性", [], (some "根据《中华人民共和国统计法》和《中华人民共和国统计法实施细则》等法律、法规"), (some "结合我市实际情况")⟩
theorem rule_92a800910462_1 (e : Evidence) :
    review check_92a800910462_1 e = .allSupported ↔ aligned check_92a800910462_1 e :=
  allSupported_iff check_92a800910462_1 e
example : tests check_92a800910462_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市老年教育促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4
原文节选
第一条（节选）　为了应对人口老龄化，保障老年人继续受教育的权利，促进老年教育高质量发展，根据《中华人民共和国教育法》、《中华人民共和国老年人权益保障法》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_d7bf4fdee09a_1 : Rule :=
  ⟨"应对人口老龄化", "保障老年人继续受教育的权利", ["促进老年教育高质量发展"], (some "根据《中华人民共和国教育法》、《中华人民共和国老年人权益保障法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d7bf4fdee09a_1 (e : Evidence) :
    review check_d7bf4fdee09a_1 e = .allSupported ↔ aligned check_d7bf4fdee09a_1 e :=
  allSupported_iff check_d7bf4fdee09a_1 e
example : tests check_d7bf4fdee09a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市脱胎漆器技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d36ff92fb3f38
原文节选
第一条（节选）　为了继承和弘扬闽都优秀传统文化，加强对脱胎漆器技艺的保护，根据《中华人民共和国非物质文化遗产法》《传统工艺美术保护条例》《福建省非物质文化遗产条例》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_2ad1c08051fc_1 : Rule :=
  ⟨"继承和弘扬闽都优秀传统文化", "加强对脱胎漆器技艺的保护", [], (some "根据《中华人民共和国非物质文化遗产法》《传统工艺美术保护条例》《福建省非物质文化遗产条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_2ad1c08051fc_1 (e : Evidence) :
    review check_2ad1c08051fc_1 e = .allSupported ↔ aligned check_2ad1c08051fc_1 e :=
  allSupported_iff check_2ad1c08051fc_1 e
example : tests check_2ad1c08051fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第一条（节选）　为了加强轨道交通管理，促进轨道交通建设，保障轨道交通安全运营，维护各方合法权益，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c1c8ed7b74ac_1 : Rule :=
  ⟨"加强轨道交通管理", "促进轨道交通建设", ["保障轨道交通安全运营", "维护各方合法权益"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_c1c8ed7b74ac_1 (e : Evidence) :
    review check_c1c8ed7b74ac_1 e = .allSupported ↔ aligned check_c1c8ed7b74ac_1 e :=
  allSupported_iff check_c1c8ed7b74ac_1 e
example : tests check_c1c8ed7b74ac_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市软木画技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b61232bb601c1
原文节选
第一条（节选）　为了加强对国家级非物质文化遗产软木画技艺的保护，继承和弘扬闽都优秀传统文化，根据《中华人民共和国非物质文化遗产法》《传统工艺美术保护条例》《福建省非物质文化遗产条例》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_458bcebead27_1 : Rule :=
  ⟨"加强对国家级非物质文化遗产软木画技艺的保护", "继承和弘扬闽都优秀传统文化", [], (some "根据《中华人民共和国非物质文化遗产法》《传统工艺美术保护条例》《福建省非物质文化遗产条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_458bcebead27_1 (e : Evidence) :
    review check_458bcebead27_1 e = .allSupported ↔ aligned check_458bcebead27_1 e :=
  allSupported_iff check_458bcebead27_1 e
example : tests check_458bcebead27_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市闽剧保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd
原文节选
第一条（节选）　为了加强对国家级非物质文化遗产闽剧的保护与传承，弘扬闽都优秀传统文化，根据《中华人民共和国非物质文化遗产法》《福建省非物质文化遗产条例》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_1087593c9d7e_1 : Rule :=
  ⟨"加强对国家级非物质文化遗产闽剧的保护与传承", "弘扬闽都优秀传统文化", [], (some "根据《中华人民共和国非物质文化遗产法》《福建省非物质文化遗产条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_1087593c9d7e_1 (e : Evidence) :
    review check_1087593c9d7e_1 e = .allSupported ↔ aligned check_1087593c9d7e_1 e :=
  allSupported_iff check_1087593c9d7e_1 e
example : tests check_1087593c9d7e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市闽菜技艺文化保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e864a5fe0
原文节选
第一条（节选）　为了加强闽菜技艺文化的保护，弘扬优秀传统饮食文化，促进闽菜产业健康发展，根据有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_00618cc66b09_1 : Rule :=
  ⟨"加强闽菜技艺文化的保护", "弘扬优秀传统饮食文化", ["促进闽菜产业健康发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_00618cc66b09_1 (e : Evidence) :
    review check_00618cc66b09_1 e = .allSupported ↔ aligned check_00618cc66b09_1 e :=
  allSupported_iff check_00618cc66b09_1 e
example : tests check_00618cc66b09_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文节选
第一条（节选）　为了加强本市非物质文化遗产的保护，传承闽都历史文脉，弘扬中华优秀传统文化，根据《中华人民共和国非物质文化遗产法》《福建省非物质文化遗产条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_f3a21e21da68_1 : Rule :=
  ⟨"加强本市非物质文化遗产的保护", "传承闽都历史文脉", ["弘扬中华优秀传统文化"], (some "根据《中华人民共和国非物质文化遗产法》《福建省非物质文化遗产条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f3a21e21da68_1 (e : Evidence) :
    review check_f3a21e21da68_1 e = .allSupported ↔ aligned check_f3a21e21da68_1 e :=
  allSupported_iff check_f3a21e21da68_1 e
example : tests check_f3a21e21da68_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文节选
第一条（节选）　为了加强风景名胜区管理，有效保护和合理利用风景名胜资源，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f0449ff03fe0_1 : Rule :=
  ⟨"加强风景名胜区管理", "有效保护和合理利用风景名胜资源", [], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_f0449ff03fe0_1 (e : Evidence) :
    review check_f0449ff03fe0_1 e = .allSupported ↔ aligned check_f0449ff03fe0_1 e :=
  allSupported_iff check_f0449ff03fe0_1 e
example : tests check_f0449ff03fe0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州市食用农产品质量安全管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2
原文节选
第一条（节选）　为了提高食用农产品质量，保障人体健康和生命安全，促进农业经济可持续发展，根据有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_f6bc89bb9f93_1 : Rule :=
  ⟨"提高食用农产品质量", "保障人体健康和生命安全", ["促进农业经济可持续发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f6bc89bb9f93_1 (e : Evidence) :
    review check_f6bc89bb9f93_1 e = .allSupported ↔ aligned check_f6bc89bb9f93_1 e :=
  allSupported_iff check_f6bc89bb9f93_1 e
example : tests check_f6bc89bb9f93_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第一条（节选）　为加强福州长乐国际机场的保护，保障民用航空活动安全，根据《中华人民共和国民用航空法》、《中华人民共和国城市规划法》等法律、法规，结合我市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e74110da441e_1 : Rule :=
  ⟨"加强福州长乐国际机场的保护", "保障民用航空活动安全", [], (some "根据《中华人民共和国民用航空法》、《中华人民共和国城市规划法》等法律、法规"), (some "结合我市实际")⟩
theorem rule_e74110da441e_1 (e : Evidence) :
    review check_e74110da441e_1 e = .allSupported ↔ aligned check_e74110da441e_1 e :=
  allSupported_iff check_e74110da441e_1 e
example : tests check_e74110da441e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第一条（节选）　为了促进福清融侨经济技术开发区建设和发展，加强对外经济合作与交流，加快引进国内外资金、先进技术和管理经验，根据国家有关法律、法规，结合福清市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_30687452a989_1 : Rule :=
  ⟨"促进福清融侨经济技术开发区建设和发展", "加强对外经济合作与交流", ["加快引进国内外资金、先进技术和管理经验"], (some "根据国家有关法律、法规"), (some "结合福清市实际情况")⟩
theorem rule_30687452a989_1 (e : Evidence) :
    review check_30687452a989_1 e = .allSupported ↔ aligned check_30687452a989_1 e :=
  allSupported_iff check_30687452a989_1 e
example : tests check_30687452a989_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
