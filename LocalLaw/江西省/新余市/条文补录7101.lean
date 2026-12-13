import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文节选
第一条（节选）　为保障饮用水安全，维护人民生命健康，改善仙女湖生态环境，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》《中华人民共和国水法》等法律法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_2b5c4e9dd3b9_1 : Rule :=
  ⟨"保障饮用水安全", "维护人民生命健康", ["改善仙女湖生态环境", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》《中华人民共和国水法》等法律法规"), (some "结合实际")⟩
theorem rule_2b5c4e9dd3b9_1 (e : Evidence) :
    review check_2b5c4e9dd3b9_1 e = .allSupported ↔ aligned check_2b5c4e9dd3b9_1 e :=
  allSupported_iff check_2b5c4e9dd3b9_1 e
example : tests check_2b5c4e9dd3b9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第一条（节选）　为了加强农村房屋建设管理，节约利用土地，改善农村人居环境，根据《中华人民共和国城乡规划法》《中华人民共和国土地管理法》《江西省城乡规划条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_62e80ebdc2cd_1 : Rule :=
  ⟨"加强农村房屋建设管理", "节约利用土地", ["改善农村人居环境"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国土地管理法》《江西省城乡规划条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_62e80ebdc2cd_1 (e : Evidence) :
    review check_62e80ebdc2cd_1 e = .allSupported ↔ aligned check_62e80ebdc2cd_1 e :=
  allSupported_iff check_62e80ebdc2cd_1 e
example : tests check_62e80ebdc2cd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《新余市城乡供水一体化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13b7b85a0b77
原文节选
第一条（节选）　为了加强城乡供水管理，统筹发展城乡供水事业，满足城乡生活、生产用水以及其他用水需求，保障城乡居民饮用水质量和安全，根据《中华人民共和国水法》《城市供水条例》《江西省农村供水条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_869dfc596e89_1 : Rule :=
  ⟨"加强城乡供水管理", "统筹发展城乡供水事业", ["满足城乡生活、生产用水以及其他用水需求", "保障城乡居民饮用水质量和安全"], (some "根据《中华人民共和国水法》《城市供水条例》《江西省农村供水条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_869dfc596e89_1 (e : Evidence) :
    review check_869dfc596e89_1 e = .allSupported ↔ aligned check_869dfc596e89_1 e :=
  allSupported_iff check_869dfc596e89_1 e
example : tests check_869dfc596e89_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文节选
第一条（节选）　为了加强孔目江水体保护，合理开发、利用和节约水资源，防治水污染，保护水生态，保障饮用水安全，根据《中华人民共和国水法》《中华人民共和国水污染防治法》《中华人民共和国长江保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_44f06a5d86ea_1 : Rule :=
  ⟨"加强孔目江水体保护", "合理开发、利用和节约水资源", ["防治水污染", "保护水生态", "保障饮用水安全"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》《中华人民共和国长江保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_44f06a5d86ea_1 (e : Evidence) :
    review check_44f06a5d86ea_1 e = .allSupported ↔ aligned check_44f06a5d86ea_1 e :=
  allSupported_iff check_44f06a5d86ea_1 e
example : tests check_44f06a5d86ea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《新余市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89
原文节选
第一条（节选）　为了防治畜禽养殖污染，推进畜禽养殖废弃物资源化利用和无害化处理，保护和改善环境，促进畜牧业健康发展，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》和国务院《畜禽规模养殖污染防治条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bbfb52fcf1b7_1 : Rule :=
  ⟨"防治畜禽养殖污染", "推进畜禽养殖废弃物资源化利用和无害化处理", ["保护和改善环境", "促进畜牧业健康发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》和国务院《畜禽规模养殖污染防治条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_bbfb52fcf1b7_1 (e : Evidence) :
    review check_bbfb52fcf1b7_1 e = .allSupported ↔ aligned check_bbfb52fcf1b7_1 e :=
  allSupported_iff check_bbfb52fcf1b7_1 e
example : tests check_bbfb52fcf1b7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》和《江西省立法条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f74f5f7998ea_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》和《江西省立法条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_f74f5f7998ea_1 (e : Evidence) :
    review check_f74f5f7998ea_1 e = .allSupported ↔ aligned check_f74f5f7998ea_1 e :=
  allSupported_iff check_f74f5f7998ea_1 e
example : tests check_f74f5f7998ea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《新余市颐养之家条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7
原文节选
第一条（节选）　为了促进颐养之家发展，满足老年人的养老服务需求，提高老年人的生活质量，根据《中华人民共和国老年人权益保障法》《江西省实施〈中华人民共和国老年人权益保障法〉办法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0ea7872f2569_1 : Rule :=
  ⟨"促进颐养之家发展", "满足老年人的养老服务需求", ["提高老年人的生活质量"], (some "根据《中华人民共和国老年人权益保障法》《江西省实施〈中华人民共和国老年人权益保障法〉办法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0ea7872f2569_1 (e : Evidence) :
    review check_0ea7872f2569_1 e = .allSupported ↔ aligned check_0ea7872f2569_1 e :=
  allSupported_iff check_0ea7872f2569_1 e
example : tests check_0ea7872f2569_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西仰天岗国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0900b9d11ed7
原文节选
第一条（节选）　为保护和合理利用江西仰天岗国家森林公园（以下简称森林公园）的森林风景资源，促进生态文明建设，根据《中华人民共和国森林法》《江西省森林公园条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cc1afb0255c4_1 : Rule :=
  ⟨"保护和合理利用江西仰天岗国家森林公园（以下简称森林公园）的森林风景资源", "促进生态文明建设", [], (some "根据《中华人民共和国森林法》《江西省森林公园条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_cc1afb0255c4_1 (e : Evidence) :
    review check_cc1afb0255c4_1 e = .allSupported ↔ aligned check_cc1afb0255c4_1 e :=
  allSupported_iff check_cc1afb0255c4_1 e
example : tests check_cc1afb0255c4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
