import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文节选
第一条（节选）　为了加强本市中小学校校园周边环境管理，创造良好的育人环境，保护学生合法权益，促进学生健康成长、全面发展，根据《中华人民共和国未成年人保护法》《黑龙江省学校安全条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3b7ebb80b7b3_1 : Rule :=
  ⟨"加强本市中小学校校园周边环境管理", "创造良好的育人环境", ["保护学生合法权益", "促进学生健康成长、全面发展"], (some "根据《中华人民共和国未成年人保护法》《黑龙江省学校安全条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_3b7ebb80b7b3_1 (e : Evidence) :
    review check_3b7ebb80b7b3_1 e = .allSupported ↔ aligned check_3b7ebb80b7b3_1 e :=
  allSupported_iff check_3b7ebb80b7b3_1 e
example : tests check_3b7ebb80b7b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第一条（节选）　为了规范地方立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》和《黑龙江省人民代表大会及其常务委员会立法条例》的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6afa2c987780_1 : Rule :=
  ⟨"规范地方立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》和《黑龙江省人民代表大会及其常务委员会立法条例》的规定"), (some "结合本市实际")⟩
theorem rule_6afa2c987780_1 (e : Evidence) :
    review check_6afa2c987780_1 e = .allSupported ↔ aligned check_6afa2c987780_1 e :=
  allSupported_iff check_6afa2c987780_1 e
example : tests check_6afa2c987780_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绥化市保护松花江新发饮用水水源规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a72e57a56e2
原文节选
第一条（节选）　为了加强松花江新发饮用水水源保护，保障哈尔滨市饮用水安全，维护公众健康，根据《中华人民共和国水污染防治法》、《黑龙江省水污染防治条例》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_bd0653492104_1 : Rule :=
  ⟨"加强松花江新发饮用水水源保护", "保障哈尔滨市饮用水安全", ["维护公众健康"], (some "根据《中华人民共和国水污染防治法》、《黑龙江省水污染防治条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_bd0653492104_1 (e : Evidence) :
    review check_bd0653492104_1 e = .allSupported ↔ aligned check_bd0653492104_1 e :=
  allSupported_iff check_bd0653492104_1 e
example : tests check_bd0653492104_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第一条（节选）　为了规范城市供水用水活动，保障城市生活、生产及公共服务供水用水安全，促进城市供水高质量发展，根据《中华人民共和国水法》、《城市供水条例》等法律法规，制定本条例。
并列立法目的与制定依据
-/
def check_d8e0969f6ada_1 : Rule :=
  ⟨"规范城市供水用水活动", "保障城市生活、生产及公共服务供水用水安全", ["促进城市供水高质量发展"], (some "根据《中华人民共和国水法》、《城市供水条例》等法律法规"), none⟩
theorem rule_d8e0969f6ada_1 (e : Evidence) :
    review check_d8e0969f6ada_1 e = .allSupported ↔ aligned check_d8e0969f6ada_1 e :=
  allSupported_iff check_d8e0969f6ada_1 e
example : tests check_d8e0969f6ada_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《绥化市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e
原文节选
第一条（节选）　为了保护和改善安肇新河流域水环境，防治水污染，保护水生态，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3807ba8aef1f_1 : Rule :=
  ⟨"保护和改善安肇新河流域水环境", "防治水污染", ["保护水生态", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_3807ba8aef1f_1 (e : Evidence) :
    review check_3807ba8aef1f_1 e = .allSupported ↔ aligned check_3807ba8aef1f_1 e :=
  allSupported_iff check_3807ba8aef1f_1 e
example : tests check_3807ba8aef1f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绥化市小型农田水利设施建设与管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9d148ef4e6f
原文节选
第一条（节选）　为了加强小型农田水利设施建设与管护工作，实现水资源的节约集约利用，提高农业抵御自然灾害能力，巩固提升农业生产质效，保障粮食安全，根据《中华人民共和国水法》、《黑龙江省农田水利条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eb61a839c594_1 : Rule :=
  ⟨"加强小型农田水利设施建设与管护工作", "实现水资源的节约集约利用", ["提高农业抵御自然灾害能力", "巩固提升农业生产质效", "保障粮食安全"], (some "根据《中华人民共和国水法》、《黑龙江省农田水利条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_eb61a839c594_1 (e : Evidence) :
    review check_eb61a839c594_1 e = .allSupported ↔ aligned check_eb61a839c594_1 e :=
  allSupported_iff check_eb61a839c594_1 e
example : tests check_eb61a839c594_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绥化市规模以下畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019467bb0e5e6014
原文节选
第一条（节选）　为了防治规模以下畜禽养殖污染，推进畜禽养殖废弃物的综合利用和无害化处理，保护和改善生态环境，促进畜禽养殖业转型升级和持续健康发展，根据《中华人民共和国环境保护法》、《黑龙江省水污染防治条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7b4c070c6a9b_1 : Rule :=
  ⟨"防治规模以下畜禽养殖污染", "推进畜禽养殖废弃物的综合利用和无害化处理", ["保护和改善生态环境", "促进畜禽养殖业转型升级和持续健康发展"], (some "根据《中华人民共和国环境保护法》、《黑龙江省水污染防治条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7b4c070c6a9b_1 (e : Evidence) :
    review check_7b4c070c6a9b_1 e = .allSupported ↔ aligned check_7b4c070c6a9b_1 e :=
  allSupported_iff check_7b4c070c6a9b_1 e
example : tests check_7b4c070c6a9b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文节选
第一条（节选）　为了加强餐厨废弃物的管理，保障饮食安全，促进资源循环利用，根据《中华人民共和国固体废物污染环境防治法》《黑龙江省食品安全条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_da97ba154304_1 : Rule :=
  ⟨"加强餐厨废弃物的管理", "保障饮食安全", ["促进资源循环利用"], (some "根据《中华人民共和国固体废物污染环境防治法》《黑龙江省食品安全条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_da97ba154304_1 (e : Evidence) :
    review check_da97ba154304_1 e = .allSupported ↔ aligned check_da97ba154304_1 e :=
  allSupported_iff check_da97ba154304_1 e
example : tests check_da97ba154304_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
