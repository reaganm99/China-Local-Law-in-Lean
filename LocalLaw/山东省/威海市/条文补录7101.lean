import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第一条（节选）　为了加强传统村落保护，合理利用传统村落资源，传承优秀传统文化，促进乡村振兴，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_820066c043cf_1 : Rule :=
  ⟨"加强传统村落保护", "合理利用传统村落资源", ["传承优秀传统文化", "促进乡村振兴"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_820066c043cf_1 (e : Evidence) :
    review check_820066c043cf_1 e = .allSupported ↔ aligned check_820066c043cf_1 e :=
  allSupported_iff check_820066c043cf_1 e
example : tests check_820066c043cf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第一条（节选）　为了规范停车秩序，改善交通环境，推进精致城市建设，根据《中华人民共和国道路交通安全法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b1f0c753829c_1 : Rule :=
  ⟨"规范停车秩序", "改善交通环境", ["推进精致城市建设"], (some "根据《中华人民共和国道路交通安全法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_b1f0c753829c_1 (e : Evidence) :
    review check_b1f0c753829c_1 e = .allSupported ↔ aligned check_b1f0c753829c_1 e :=
  allSupported_iff check_b1f0c753829c_1 e
example : tests check_b1f0c753829c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文节选
第一条（节选）　为了加强刘公岛的生态环境和历史文化资源等的保护，合理利用生态、历史文化资源，根据《中华人民共和国生态环境法典》《中华人民共和国海岛保护法》《中华人民共和国文物保护法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c4c35e0d212c_1 : Rule :=
  ⟨"加强刘公岛的生态环境和历史文化资源等的保护", "合理利用生态、历史文化资源", [], (some "根据《中华人民共和国生态环境法典》《中华人民共和国海岛保护法》《中华人民共和国文物保护法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_c4c35e0d212c_1 (e : Evidence) :
    review check_c4c35e0d212c_1 e = .allSupported ↔ aligned check_c4c35e0d212c_1 e :=
  allSupported_iff check_c4c35e0d212c_1 e
example : tests check_c4c35e0d212c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第一条（节选）　为了保障城乡供水安全，维护公众健康，根据有关法律法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0aad0ee87cbc_1 : Rule :=
  ⟨"保障城乡供水安全", "维护公众健康", [], (some "根据有关法律法规规定"), (some "结合本市实际")⟩
theorem rule_0aad0ee87cbc_1 (e : Evidence) :
    review check_0aad0ee87cbc_1 e = .allSupported ↔ aligned check_0aad0ee87cbc_1 e :=
  allSupported_iff check_0aad0ee87cbc_1 e
example : tests check_0aad0ee87cbc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第一条（节选）　为了促进城市国际化，增强城市整体实力和国际竞争力，建设精致、幸福、现代化的国际城市，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7ab13944d29f_1 : Rule :=
  ⟨"促进城市国际化", "增强城市整体实力和国际竞争力", ["建设精致、幸福、现代化的国际城市"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7ab13944d29f_1 (e : Evidence) :
    review check_7ab13944d29f_1 e = .allSupported ↔ aligned check_7ab13944d29f_1 e :=
  allSupported_iff check_7ab13944d29f_1 e
example : tests check_7ab13944d29f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文节选
第一条（节选）　为了加强山体保护，维护生态安全，推动精致城市建设，促进经济社会可持续发展，根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》《中华人民共和国森林法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_59c3e7be575d_1 : Rule :=
  ⟨"加强山体保护", "维护生态安全", ["推动精致城市建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》《中华人民共和国森林法》等法律法规"), (some "结合本市实际")⟩
theorem rule_59c3e7be575d_1 (e : Evidence) :
    review check_59c3e7be575d_1 e = .allSupported ↔ aligned check_59c3e7be575d_1 e :=
  allSupported_iff check_59c3e7be575d_1 e
example : tests check_59c3e7be575d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第一条（节选）　为了加强文登西洋参保护，保障质量安全，传承特色文化，促进产业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f1b72052fde5_1 : Rule :=
  ⟨"加强文登西洋参保护", "保障质量安全", ["传承特色文化", "促进产业高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f1b72052fde5_1 (e : Evidence) :
    review check_f1b72052fde5_1 e = .allSupported ↔ aligned check_f1b72052fde5_1 e :=
  allSupported_iff check_f1b72052fde5_1 e
example : tests check_f1b72052fde5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《威海市森林防火规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b
原文节选
第一条（节选）　为了有效预防和扑救森林火灾，保障人民生命财产安全，保护森林资源，维护生态安全，根据《中华人民共和国森林法》、《森林防火条例》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_58940e2b3e6b_1 : Rule :=
  ⟨"有效预防和扑救森林火灾", "保障人民生命财产安全", ["保护森林资源", "维护生态安全"], (some "根据《中华人民共和国森林法》、《森林防火条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_58940e2b3e6b_1 (e : Evidence) :
    review check_58940e2b3e6b_1 e = .allSupported ↔ aligned check_58940e2b3e6b_1 e :=
  allSupported_iff check_58940e2b3e6b_1 e
example : tests check_58940e2b3e6b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第一条（节选）　为了加强海上交通安全管理，维护海上交通秩序，保护人民生命、财产安全和生态环境，促进经济社会可持续发展，根据《中华人民共和国海上交通安全法》《中华人民共和国安全生产法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8fc48d1f0467_1 : Rule :=
  ⟨"加强海上交通安全管理", "维护海上交通秩序", ["保护人民生命、财产安全和生态环境", "促进经济社会可持续发展"], (some "根据《中华人民共和国海上交通安全法》《中华人民共和国安全生产法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_8fc48d1f0467_1 (e : Evidence) :
    review check_8fc48d1f0467_1 e = .allSupported ↔ aligned check_8fc48d1f0467_1 e :=
  allSupported_iff check_8fc48d1f0467_1 e
example : tests check_8fc48d1f0467_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第一条（节选）　为了加强海岸带保护、利用与管理，保障海岸带生态安全，促进经济社会持续健康发展，根据《中华人民共和国生态环境法典》《中华人民共和国海域使用管理法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_329ec2c4b1d8_1 : Rule :=
  ⟨"加强海岸带保护、利用与管理", "保障海岸带生态安全", ["促进经济社会持续健康发展"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国海域使用管理法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_329ec2c4b1d8_1 (e : Evidence) :
    review check_329ec2c4b1d8_1 e = .allSupported ↔ aligned check_329ec2c4b1d8_1 e :=
  allSupported_iff check_329ec2c4b1d8_1 e
example : tests check_329ec2c4b1d8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
原文节选
第一条（节选）　为了规范海洋牧场管理，加强海洋生态环境保护，推动海洋经济高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d5cae19aab85_1 : Rule :=
  ⟨"规范海洋牧场管理", "加强海洋生态环境保护", ["推动海洋经济高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d5cae19aab85_1 (e : Evidence) :
    review check_d5cae19aab85_1 e = .allSupported ↔ aligned check_d5cae19aab85_1 e :=
  allSupported_iff check_d5cae19aab85_1 e
example : tests check_d5cae19aab85_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第一条（节选）　为了加强温泉资源保护，促进温泉资源合理开发和可持续利用，根据《中华人民共和国水法》《中华人民共和国矿产资源法》《地下水管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5aebaae81f5b_1 : Rule :=
  ⟨"加强温泉资源保护", "促进温泉资源合理开发和可持续利用", [], (some "根据《中华人民共和国水法》《中华人民共和国矿产资源法》《地下水管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5aebaae81f5b_1 (e : Evidence) :
    review check_5aebaae81f5b_1 e = .allSupported ↔ aligned check_5aebaae81f5b_1 e :=
  allSupported_iff check_5aebaae81f5b_1 e
example : tests check_5aebaae81f5b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《威海市生活垃圾资源化利用规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02405d73f7d8d
原文节选
第一条（节选）　为了推进生活垃圾资源化利用，提升生活垃圾分类管理水平，促进精致城市建设，根据《中华人民共和国生态环境法典》《中华人民共和国循环经济促进法》《山东省生活垃圾管理条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_4bcd00716b3e_1 : Rule :=
  ⟨"推进生活垃圾资源化利用", "提升生活垃圾分类管理水平", ["促进精致城市建设"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国循环经济促进法》《山东省生活垃圾管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_4bcd00716b3e_1 (e : Evidence) :
    review check_4bcd00716b3e_1 e = .allSupported ↔ aligned check_4bcd00716b3e_1 e :=
  allSupported_iff check_4bcd00716b3e_1 e
example : tests check_4bcd00716b3e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第一条（节选）　为了促进和保障本市向精致城市方向发展，提升城市品质，改善居民生活环境和质量，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a351da003a05_1 : Rule :=
  ⟨"促进和保障本市向精致城市方向发展", "提升城市品质", ["改善居民生活环境和质量"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_a351da003a05_1 (e : Evidence) :
    review check_a351da003a05_1 e = .allSupported ↔ aligned check_a351da003a05_1 e :=
  allSupported_iff check_a351da003a05_1 e
example : tests check_a351da003a05_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第一条（节选）　为了节约利用水资源，提高用水效率，促进经济社会可持续发展，根据《中华人民共和国水法》、《节约用水条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_96c2df1d4fe3_1 : Rule :=
  ⟨"节约利用水资源", "提高用水效率", ["促进经济社会可持续发展"], (some "根据《中华人民共和国水法》、《节约用水条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_96c2df1d4fe3_1 (e : Evidence) :
    review check_96c2df1d4fe3_1 e = .allSupported ↔ aligned check_96c2df1d4fe3_1 e :=
  allSupported_iff check_96c2df1d4fe3_1 e
example : tests check_96c2df1d4fe3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第一条（节选）　为了加强饮用水水源地保护，保障饮用水水质安全，根据《中华人民共和国生态环境法典》《中华人民共和国水法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ccbaa8488601_1 : Rule :=
  ⟨"加强饮用水水源地保护", "保障饮用水水质安全", [], (some "根据《中华人民共和国生态环境法典》《中华人民共和国水法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ccbaa8488601_1 (e : Evidence) :
    review check_ccbaa8488601_1 e = .allSupported ↔ aligned check_ccbaa8488601_1 e :=
  allSupported_iff check_ccbaa8488601_1 e
example : tests check_ccbaa8488601_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
