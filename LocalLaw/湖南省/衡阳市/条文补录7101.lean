import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《衡阳市三江六岸滨水区域规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172b6ee853b010b
原文节选
第一条（节选）　为了加强和规范本市三江六岸滨水区域规划管理，保护生态环境，提升城市品位，根据《中华人民共和国城乡规划法》《湖南省实施〈中华人民共和国城乡规划法〉办法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0208da6facf8_1 : Rule :=
  ⟨"加强和规范本市三江六岸滨水区域规划管理", "保护生态环境", ["提升城市品位"], (some "根据《中华人民共和国城乡规划法》《湖南省实施〈中华人民共和国城乡规划法〉办法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_0208da6facf8_1 (e : Evidence) :
    review check_0208da6facf8_1 e = .allSupported ↔ aligned check_0208da6facf8_1 e :=
  allSupported_iff check_0208da6facf8_1 e
example : tests check_0208da6facf8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，维护社会主义法制的统一，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《湖南省地方立法条例》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1085f4ddfce7_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["维护社会主义法制的统一", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《湖南省地方立法条例》的有关规定"), (some "结合本市实际")⟩
theorem rule_1085f4ddfce7_1 (e : Evidence) :
    review check_1085f4ddfce7_1 e = .allSupported ↔ aligned check_1085f4ddfce7_1 e :=
  allSupported_iff check_1085f4ddfce7_1 e
example : tests check_1085f4ddfce7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
原文节选
第一条（节选）　为了加强农作物秸秆露天禁烧和综合利用工作，防治大气污染，保护生态环境，提高资源利用效率，根据《中华人民共和国大气污染防治法》《中华人民共和国农业法》和其他法律法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d9b303518fd9_1 : Rule :=
  ⟨"加强农作物秸秆露天禁烧和综合利用工作", "防治大气污染", ["保护生态环境", "提高资源利用效率"], (some "根据《中华人民共和国大气污染防治法》《中华人民共和国农业法》和其他法律法规的有关规定"), (some "结合本市实际")⟩
theorem rule_d9b303518fd9_1 (e : Evidence) :
    review check_d9b303518fd9_1 e = .allSupported ↔ aligned check_d9b303518fd9_1 e :=
  allSupported_iff check_d9b303518fd9_1 e
example : tests check_d9b303518fd9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衡阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
原文节选
第一条（节选）　为了加强农村村民住房建设管理，切实保护耕地，改善农村人居环境，建设美丽乡村，根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_200235256754_1 : Rule :=
  ⟨"加强农村村民住房建设管理", "切实保护耕地", ["改善农村人居环境", "建设美丽乡村"], (some "根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》等法律法规"), (some "结合本市实际")⟩
theorem rule_200235256754_1 (e : Evidence) :
    review check_200235256754_1 e = .allSupported ↔ aligned check_200235256754_1 e :=
  allSupported_iff check_200235256754_1 e
example : tests check_200235256754_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文节选
第一条（节选）　为了加强和规范衡阳市南岳区（以下简称南岳区）综合管理工作，提高管理水平，根据相关法律、法规，结合南岳区实际，制定本条例。
并列立法目的与制定依据
-/
def check_9713ae27cae4_1 : Rule :=
  ⟨"加强和规范衡阳市南岳区（以下简称南岳区）综合管理工作", "提高管理水平", [], (some "根据相关法律、法规"), (some "结合南岳区实际")⟩
theorem rule_9713ae27cae4_1 (e : Evidence) :
    review check_9713ae27cae4_1 e = .allSupported ↔ aligned check_9713ae27cae4_1 e :=
  allSupported_iff check_9713ae27cae4_1 e
example : tests check_9713ae27cae4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衡阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495
原文节选
第一条（节选）　为了加强衡阳历史文化名城保护和管理，传承和弘扬优秀历史文化，促进城乡建设与历史文化协调发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_691de0cbc7a1_1 : Rule :=
  ⟨"加强衡阳历史文化名城保护和管理", "传承和弘扬优秀历史文化", ["促进城乡建设与历史文化协调发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_691de0cbc7a1_1 (e : Evidence) :
    review check_691de0cbc7a1_1 e = .allSupported ↔ aligned check_691de0cbc7a1_1 e :=
  allSupported_iff check_691de0cbc7a1_1 e
example : tests check_691de0cbc7a1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衡阳市平安村社区建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df2dd5e2f3fee
原文节选
第一条（节选）　为了加强平安村、平安社区建设，推进城乡标准化治理，提升基层社会治理能力，防范和化解社会风险，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_59f11169e48f_1 : Rule :=
  ⟨"加强平安村、平安社区建设", "推进城乡标准化治理", ["提升基层社会治理能力", "防范和化解社会风险"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_59f11169e48f_1 (e : Evidence) :
    review check_59f11169e48f_1 e = .allSupported ↔ aligned check_59f11169e48f_1 e :=
  allSupported_iff check_59f11169e48f_1 e
example : tests check_59f11169e48f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衡阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
原文节选
第一条（节选）　为了有效防治扬尘污染，改善生态环境，保障公众健康，建设美丽衡阳，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《湖南省大气污染防治条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0fa6217eeb6c_1 : Rule :=
  ⟨"有效防治扬尘污染", "改善生态环境", ["保障公众健康", "建设美丽衡阳"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《湖南省大气污染防治条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_0fa6217eeb6c_1 (e : Evidence) :
    review check_0fa6217eeb6c_1 e = .allSupported ↔ aligned check_0fa6217eeb6c_1 e :=
  allSupported_iff check_0fa6217eeb6c_1 e
example : tests check_0fa6217eeb6c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第一条（节选）　为了加强机动车停车管理，规范停车秩序，改善交通环境，方便市民出行，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6354d1eb0403_1 : Rule :=
  ⟨"加强机动车停车管理", "规范停车秩序", ["改善交通环境", "方便市民出行"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6354d1eb0403_1 (e : Evidence) :
    review check_6354d1eb0403_1 e = .allSupported ↔ aligned check_6354d1eb0403_1 e :=
  allSupported_iff check_6354d1eb0403_1 e
example : tests check_6354d1eb0403_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衡阳市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df
原文节选
第一条（节选）　为了加强爱国卫生工作，倡导健康文明生活方式，保障公民身心健康，改善城乡卫生环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5f325bef89f7_1 : Rule :=
  ⟨"加强爱国卫生工作", "倡导健康文明生活方式", ["保障公民身心健康", "改善城乡卫生环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5f325bef89f7_1 (e : Evidence) :
    review check_5f325bef89f7_1 e = .allSupported ↔ aligned check_5f325bef89f7_1 e :=
  allSupported_iff check_5f325bef89f7_1 e
example : tests check_5f325bef89f7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衡阳市违法建设防控与查处条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e
原文节选
第一条（节选）　为了规范违法建设的防控与查处工作，保障城乡规划有效实施，营造良好人居环境，根据《中华人民共和国城乡规划法》《湖南省实施〈中华人民共和国城乡规划法〉办法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bb257f50462f_1 : Rule :=
  ⟨"规范违法建设的防控与查处工作", "保障城乡规划有效实施", ["营造良好人居环境"], (some "根据《中华人民共和国城乡规划法》《湖南省实施〈中华人民共和国城乡规划法〉办法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_bb257f50462f_1 (e : Evidence) :
    review check_bb257f50462f_1 e = .allSupported ↔ aligned check_bb257f50462f_1 e :=
  allSupported_iff check_bb257f50462f_1 e
example : tests check_bb257f50462f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
