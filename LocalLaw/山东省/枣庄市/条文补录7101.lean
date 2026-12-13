import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第一条（节选）　为了加强中小学校幼儿园周边环境管理，维护教育教学秩序，保障学生、教职工和学校的合法权益，根据《中华人民共和国未成年人保护法》《山东省学校安全条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_97450335b7fc_1 : Rule :=
  ⟨"加强中小学校幼儿园周边环境管理", "维护教育教学秩序", ["保障学生、教职工和学校的合法权益"], (some "根据《中华人民共和国未成年人保护法》《山东省学校安全条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_97450335b7fc_1 (e : Evidence) :
    review check_97450335b7fc_1 e = .allSupported ↔ aligned check_97450335b7fc_1 e :=
  allSupported_iff check_97450335b7fc_1 e
example : tests check_97450335b7fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文节选
第一条（节选）　为了促进企业技术改造，加快产业转型升级，推动产业高端化、智能化、绿色化，推进经济社会高质量发展，根据《山东省企业技术改造条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0d83127593f6_1 : Rule :=
  ⟨"促进企业技术改造", "加快产业转型升级", ["推动产业高端化、智能化、绿色化", "推进经济社会高质量发展"], (some "根据《山东省企业技术改造条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0d83127593f6_1 (e : Evidence) :
    review check_0d83127593f6_1 e = .allSupported ↔ aligned check_0d83127593f6_1 e :=
  allSupported_iff check_0d83127593f6_1 e
example : tests check_0d83127593f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文节选
第一条（节选）　为了加强传统村落的保护和利用，维护传统村落风貌，传承优秀传统文化，促进乡村振兴，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0d3a89d2005b_1 : Rule :=
  ⟨"加强传统村落的保护和利用", "维护传统村落风貌", ["传承优秀传统文化", "促进乡村振兴"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0d3a89d2005b_1 (e : Evidence) :
    review check_0d3a89d2005b_1 e = .allSupported ↔ aligned check_0d3a89d2005b_1 e :=
  allSupported_iff check_0d3a89d2005b_1 e
example : tests check_0d3a89d2005b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文节选
第一条（节选）　为了加强停车管理，规范停车秩序，改善市容和交通环境，根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_69a74300a38c_1 : Rule :=
  ⟨"加强停车管理", "规范停车秩序", ["改善市容和交通环境"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_69a74300a38c_1 (e : Evidence) :
    review check_69a74300a38c_1 e = .allSupported ↔ aligned check_69a74300a38c_1 e :=
  allSupported_iff check_69a74300a38c_1 e
example : tests check_69a74300a38c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第一条（节选）　为了促进农村公路事业发展，服务乡村振兴，推进和保障农业农村现代化，根据《中华人民共和国公路法》《山东省农村公路条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_896bd4a8338d_1 : Rule :=
  ⟨"促进农村公路事业发展", "服务乡村振兴", ["推进和保障农业农村现代化"], (some "根据《中华人民共和国公路法》《山东省农村公路条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_896bd4a8338d_1 (e : Evidence) :
    review check_896bd4a8338d_1 e = .allSupported ↔ aligned check_896bd4a8338d_1 e :=
  allSupported_iff check_896bd4a8338d_1 e
example : tests check_896bd4a8338d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第一条（节选）　为了规范制定地方性法规活动，保证地方性法规质量，建设法治枣庄，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《山东省地方立法条例》等有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1a1ff0c24bb8_1 : Rule :=
  ⟨"规范制定地方性法规活动", "保证地方性法规质量", ["建设法治枣庄"], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《山东省地方立法条例》等有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_1a1ff0c24bb8_1 (e : Evidence) :
    review check_1a1ff0c24bb8_1 e = .allSupported ↔ aligned check_1a1ff0c24bb8_1 e :=
  allSupported_iff check_1a1ff0c24bb8_1 e
example : tests check_1a1ff0c24bb8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《枣庄市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016979f734a062ed
原文节选
第一条（节选）　为了加强古树名木和古树后续资源保护，传承历史文化，促进生态文明建设，根据《中华人民共和国森林法》《城市绿化条例》和《山东省森林资源条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2063620f0223_1 : Rule :=
  ⟨"加强古树名木和古树后续资源保护", "传承历史文化", ["促进生态文明建设"], (some "根据《中华人民共和国森林法》《城市绿化条例》和《山东省森林资源条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_2063620f0223_1 (e : Evidence) :
    review check_2063620f0223_1 e = .allSupported ↔ aligned check_2063620f0223_1 e :=
  allSupported_iff check_2063620f0223_1 e
example : tests check_2063620f0223_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《枣庄市地名管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f7a8bf30dc5
原文节选
第一条（节选）　为了加强和规范地名管理，适应经济社会发展、人民生产生活和国内外交往的需要，传承保护地名文化，根据国务院《地名管理条例》等有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_5d1fd4a28513_1 : Rule :=
  ⟨"加强和规范地名管理", "适应经济社会发展、人民生产生活和国内外交往的需要", ["传承保护地名文化"], (some "根据国务院《地名管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5d1fd4a28513_1 (e : Evidence) :
    review check_5d1fd4a28513_1 e = .allSupported ↔ aligned check_5d1fd4a28513_1 e :=
  allSupported_iff check_5d1fd4a28513_1 e
example : tests check_5d1fd4a28513_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第一条（节选）　为了加强城市绿化管理，保护和改善生态环境，建设宜居城市，根据国务院《城市绿化条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_51c709f4ad2e_1 : Rule :=
  ⟨"加强城市绿化管理", "保护和改善生态环境", ["建设宜居城市"], (some "根据国务院《城市绿化条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_51c709f4ad2e_1 (e : Evidence) :
    review check_51c709f4ad2e_1 e = .allSupported ↔ aligned check_51c709f4ad2e_1 e :=
  allSupported_iff check_51c709f4ad2e_1 e
example : tests check_51c709f4ad2e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第一条（节选）　为了加强大运河文化遗产的保护、传承和利用，弘扬大运河文化，建设大运河文化旅游名城，促进经济社会高质量发展，根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fbddfb168f8a_1 : Rule :=
  ⟨"加强大运河文化遗产的保护、传承和利用", "弘扬大运河文化", ["建设大运河文化旅游名城", "促进经济社会高质量发展"], (some "根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_fbddfb168f8a_1 (e : Evidence) :
    review check_fbddfb168f8a_1 e = .allSupported ↔ aligned check_fbddfb168f8a_1 e :=
  allSupported_iff check_fbddfb168f8a_1 e
example : tests check_fbddfb168f8a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第一条（节选）　为了加强山体保护，合理利用山体资源，保护生态环境，促进经济社会可持续发展，根据《中华人民共和国矿产资源法》《中华人民共和国环境保护法》《中华人民共和国森林法》和《中华人民共和国城乡规划法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0970d1bafc92_1 : Rule :=
  ⟨"加强山体保护", "合理利用山体资源", ["保护生态环境", "促进经济社会可持续发展"], (some "根据《中华人民共和国矿产资源法》《中华人民共和国环境保护法》《中华人民共和国森林法》和《中华人民共和国城乡规划法》等法律法规"), (some "结合本市实际")⟩
theorem rule_0970d1bafc92_1 (e : Evidence) :
    review check_0970d1bafc92_1 e = .allSupported ↔ aligned check_0970d1bafc92_1 e :=
  allSupported_iff check_0970d1bafc92_1 e
example : tests check_0970d1bafc92_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第一条（节选）　为了加强燃气管理，保障公众生命财产安全和公共安全，维护燃气用户和燃气经营企业的合法权益，促进燃气事业健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_82a418a2be96_1 : Rule :=
  ⟨"加强燃气管理", "保障公众生命财产安全和公共安全", ["维护燃气用户和燃气经营企业的合法权益", "促进燃气事业健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_82a418a2be96_1 (e : Evidence) :
    review check_82a418a2be96_1 e = .allSupported ↔ aligned check_82a418a2be96_1 e :=
  allSupported_iff check_82a418a2be96_1 e
example : tests check_82a418a2be96_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《枣庄市环城绿道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6299a67f0a62
原文节选
第一条（节选）　为了加强枣庄市环城绿道的保护和管理，提升环城绿道的综合功能，促进生态文明建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dfeeb3f234f6_1 : Rule :=
  ⟨"加强枣庄市环城绿道的保护和管理", "提升环城绿道的综合功能", ["促进生态文明建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_dfeeb3f234f6_1 (e : Evidence) :
    review check_dfeeb3f234f6_1 e = .allSupported ↔ aligned check_dfeeb3f234f6_1 e :=
  allSupported_iff check_dfeeb3f234f6_1 e
example : tests check_dfeeb3f234f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第一条（节选）　为了加强电梯安全工作，预防和减少电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》《山东省特种设备安全条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_89b9dfa76827_1 : Rule :=
  ⟨"加强电梯安全工作", "预防和减少电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》《山东省特种设备安全条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_89b9dfa76827_1 (e : Evidence) :
    review check_89b9dfa76827_1 e = .allSupported ↔ aligned check_89b9dfa76827_1 e :=
  allSupported_iff check_89b9dfa76827_1 e
example : tests check_89b9dfa76827_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第一条（节选）　为了提升石榴产业市场竞争力和综合效益，弘扬石榴文化，促进石榴产业高质量发展，推动乡村振兴，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_48e95e2d42da_1 : Rule :=
  ⟨"提升石榴产业市场竞争力和综合效益", "弘扬石榴文化", ["促进石榴产业高质量发展", "推动乡村振兴"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_48e95e2d42da_1 (e : Evidence) :
    review check_48e95e2d42da_1 e = .allSupported ↔ aligned check_48e95e2d42da_1 e :=
  allSupported_iff check_48e95e2d42da_1 e
example : tests check_48e95e2d42da_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《枣庄市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186353b43b12270
原文节选
第一条（节选）　为了规范网格化服务管理工作，完善基层社会治理机制，建立共建共治共享的社会治理格局，推进市域治理体系和治理能力现代化，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6cfade724379_1 : Rule :=
  ⟨"规范网格化服务管理工作", "完善基层社会治理机制", ["建立共建共治共享的社会治理格局", "推进市域治理体系和治理能力现代化"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6cfade724379_1 (e : Evidence) :
    review check_6cfade724379_1 e = .allSupported ↔ aligned check_6cfade724379_1 e :=
  allSupported_iff check_6cfade724379_1 e
example : tests check_6cfade724379_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮水安全，维护公众健康，推进生态文明建设，根据《中华人民共和国环境保护法》《中华人民共和国水法》和《中华人民共和国水污染防治法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c4070f56d359_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮水安全", ["维护公众健康", "推进生态文明建设"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水法》和《中华人民共和国水污染防治法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c4070f56d359_1 (e : Evidence) :
    review check_c4070f56d359_1 e = .allSupported ↔ aligned check_c4070f56d359_1 e :=
  allSupported_iff check_c4070f56d359_1 e
example : tests check_c4070f56d359_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
