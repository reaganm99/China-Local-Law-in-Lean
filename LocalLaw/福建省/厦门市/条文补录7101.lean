import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第一条（节选）　为了保障市人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利，提高代表建议、批评和意见办理工作质量，更好发挥代表作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和《福建省实施〈中华人民共和国全国人民代表大会和地方各级人民代表大会代表法〉办法》等法律法规规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_f8b6c7fc22d6_1 : Rule :=
  ⟨"保障市人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利", "提高代表建议、批评和意见办理工作质量", ["更好发挥代表作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和《福建省实施〈中华人民共和国全国人民代表大会和地方各级人民代表大会代表法〉办法》等法律法规规定"), (some "结合本市实际")⟩
theorem rule_f8b6c7fc22d6_1 (e : Evidence) :
    review check_f8b6c7fc22d6_1 e = .allSupported ↔ aligned check_f8b6c7fc22d6_1 e :=
  allSupported_iff check_f8b6c7fc22d6_1 e
example : tests check_f8b6c7fc22d6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第一条（节选）　为了规范立法活动，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》、《全国人民代表大会关于授权厦门市人民代表大会及其常务委员会和厦门市人民政府分别制定法规和规章在厦门经济特区实施的决定》和《福建省人民代表大会及其常务委员会立法条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1da5582e4105_1 : Rule :=
  ⟨"规范立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》、《全国人民代表大会关于授权厦门市人民代表大会及其常务委员会和厦门市人民政府分别制定法规和规章在厦门经济特区实施的决定》和《福建省人民代表大会及其常务委员会立法条例》"), (some "结合本市实际")⟩
theorem rule_1da5582e4105_1 (e : Evidence) :
    review check_1da5582e4105_1 e = .allSupported ↔ aligned check_1da5582e4105_1 e :=
  allSupported_iff check_1da5582e4105_1 e
example : tests check_1da5582e4105_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
原文节选
第一条（节选）　为加强农村集体财务审计监督，巩固和发展农村集体经济，保护农民合法权益，根据有关法律、行政法规和《福建省村集体财务管理条例》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3e68379f5f17_1 : Rule :=
  ⟨"加强农村集体财务审计监督", "巩固和发展农村集体经济", ["保护农民合法权益"], (some "根据有关法律、行政法规和《福建省村集体财务管理条例》的有关规定"), (some "结合本市实际")⟩
theorem rule_3e68379f5f17_1 (e : Evidence) :
    review check_3e68379f5f17_1 e = .allSupported ↔ aligned check_3e68379f5f17_1 e :=
  allSupported_iff check_3e68379f5f17_1 e
example : tests check_3e68379f5f17_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第一条（节选）　为保护华侨捐赠兴办公益事业的正当权益，加强受赠管理，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0d49b7259674_1 : Rule :=
  ⟨"保护华侨捐赠兴办公益事业的正当权益", "加强受赠管理", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_0d49b7259674_1 (e : Evidence) :
    review check_0d49b7259674_1 e = .allSupported ↔ aligned check_0d49b7259674_1 e :=
  allSupported_iff check_0d49b7259674_1 e
example : tests check_0d49b7259674_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第一条（节选）　为加强市政工程设施的管理，发挥市政工程设施的功能，促进城市经济和社会发展，根据有关法律、法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_18b1a9e58074_1 : Rule :=
  ⟨"加强市政工程设施的管理", "发挥市政工程设施的功能", ["促进城市经济和社会发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_18b1a9e58074_1 (e : Evidence) :
    review check_18b1a9e58074_1 e = .allSupported ↔ aligned check_18b1a9e58074_1 e :=
  allSupported_iff check_18b1a9e58074_1 e
example : tests check_18b1a9e58074_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《厦门市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44e313465
原文节选
第一条（节选）　为加强对教育工作的行政监督，推动素质教育的实施，促进教育事业的发展，根据《中华人民共和国教育法》及有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1a50c49f72fd_1 : Rule :=
  ⟨"加强对教育工作的行政监督", "推动素质教育的实施", ["促进教育事业的发展"], (some "根据《中华人民共和国教育法》及有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_1a50c49f72fd_1 (e : Evidence) :
    review check_1a50c49f72fd_1 e = .allSupported ↔ aligned check_1a50c49f72fd_1 e :=
  allSupported_iff check_1a50c49f72fd_1 e
example : tests check_1a50c49f72fd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第一条（节选）　为了加强厦门海上交通安全管理，维护海上交通秩序，提升海上交通安全服务水平，保障人身和财产安全，促进港口经济可持续发展，根据《中华人民共和国海上交通安全法》、《中华人民共和国港口法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_476dde04e2fc_1 : Rule :=
  ⟨"加强厦门海上交通安全管理", "维护海上交通秩序", ["提升海上交通安全服务水平", "保障人身和财产安全", "促进港口经济可持续发展"], (some "根据《中华人民共和国海上交通安全法》、《中华人民共和国港口法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_476dde04e2fc_1 (e : Evidence) :
    review check_476dde04e2fc_1 e = .allSupported ↔ aligned check_476dde04e2fc_1 e :=
  allSupported_iff check_476dde04e2fc_1 e
example : tests check_476dde04e2fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文节选
第一条（节选）　为加强海域使用管理，保护海域生态环境，实施海洋功能区划，实现海洋资源的可持续开发利用，提高海域使用的经济、社会效益，根据有关法律、法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_f2cb1e6fbf80_1 : Rule :=
  ⟨"加强海域使用管理", "保护海域生态环境", ["实施海洋功能区划", "实现海洋资源的可持续开发利用", "提高海域使用的经济、社会效益"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_f2cb1e6fbf80_1 (e : Evidence) :
    review check_f2cb1e6fbf80_1 e = .allSupported ↔ aligned check_f2cb1e6fbf80_1 e :=
  allSupported_iff check_f2cb1e6fbf80_1 e
example : tests check_f2cb1e6fbf80_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第一条（节选）　为了保护和改善海洋生态环境，防治污染和其他公害，保障公众健康和生态环境权益，维护生态安全，建设生态文明，促进人海和谐，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_e3ad5a99602b_1 : Rule :=
  ⟨"保护和改善海洋生态环境", "防治污染和其他公害", ["保障公众健康和生态环境权益", "维护生态安全", "建设生态文明", "促进人海和谐"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e3ad5a99602b_1 (e : Evidence) :
    review check_e3ad5a99602b_1 e = .allSupported ↔ aligned check_e3ad5a99602b_1 e :=
  allSupported_iff check_e3ad5a99602b_1 e
example : tests check_e3ad5a99602b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第一条（节选）　为了规范物业管理活动，维护业主和物业服务企业的合法权益，根据《中华人民共和国民法典》、国务院《物业管理条例》和《福建省物业管理条例》等有关法律、法规，结合本市实际情况，制定本规定。
并列立法目的与制定依据
-/
def check_19c266686d9d_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主和物业服务企业的合法权益", [], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和《福建省物业管理条例》等有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_19c266686d9d_1 (e : Evidence) :
    review check_19c266686d9d_1 e = .allSupported ↔ aligned check_19c266686d9d_1 e :=
  allSupported_iff check_19c266686d9d_1 e
example : tests check_19c266686d9d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第一条（节选）　为了保护生态环境，防治污染和其他公害，保障公众健康和生态环境权益，维护生态安全，推动绿色低碳发展，建设生态文明，建设高颜值的生态花园之城，根据《中华人民共和国生态环境法典》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_993539fdd7ec_1 : Rule :=
  ⟨"保护生态环境", "防治污染和其他公害", ["保障公众健康和生态环境权益", "维护生态安全", "推动绿色低碳发展", "建设生态文明", "建设高颜值的生态花园之城"], (some "根据《中华人民共和国生态环境法典》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_993539fdd7ec_1 (e : Evidence) :
    review check_993539fdd7ec_1 e = .allSupported ↔ aligned check_993539fdd7ec_1 e :=
  allSupported_iff check_993539fdd7ec_1 e
example : tests check_993539fdd7ec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第一条（节选）　为推动全社会节约能源，提高能源利用效率，保护和改善环境，促进本市产业结构优化升级和经济社会全面协调可持续发展，根据《中华人民共和国节约能源法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ea9fad361c4a_1 : Rule :=
  ⟨"推动全社会节约能源", "提高能源利用效率", ["保护和改善环境", "促进本市产业结构优化升级和经济社会全面协调可持续发展"], (some "根据《中华人民共和国节约能源法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ea9fad361c4a_1 (e : Evidence) :
    review check_ea9fad361c4a_1 e = .allSupported ↔ aligned check_ea9fad361c4a_1 e :=
  allSupported_iff check_ea9fad361c4a_1 e
example : tests check_ea9fad361c4a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第一条（节选）　为加强风景名胜资源管理，有效保护和合理利用风景名胜资源，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7f80dd1bf002_1 : Rule :=
  ⟨"加强风景名胜资源管理", "有效保护和合理利用风景名胜资源", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_7f80dd1bf002_1 (e : Evidence) :
    review check_7f80dd1bf002_1 e = .allSupported ↔ aligned check_7f80dd1bf002_1 e :=
  allSupported_iff check_7f80dd1bf002_1 e
example : tests check_7f80dd1bf002_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文节选
第一条（节选）　为了保护厦门老字号，提升厦门老字号整体形象和发展水平，传承和弘扬民族传统文化和技艺，根据《中华人民共和国商标法》以及有关法律的规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_43d34c56fa59_1 : Rule :=
  ⟨"保护厦门老字号", "提升厦门老字号整体形象和发展水平", ["传承和弘扬民族传统文化和技艺"], (some "根据《中华人民共和国商标法》以及有关法律的规定"), (some "结合本市实际")⟩
theorem rule_43d34c56fa59_1 (e : Evidence) :
    review check_43d34c56fa59_1 e = .allSupported ↔ aligned check_43d34c56fa59_1 e :=
  allSupported_iff check_43d34c56fa59_1 e
example : tests check_43d34c56fa59_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
