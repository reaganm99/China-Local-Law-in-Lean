import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第一条（节选）　为了促进本市体育事业发展，提高体育运动水平，增强人民体质，提升城市软实力，根据《中华人民共和国体育法》《全民健身条例》《山东省体育条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b5d95046d618_1 : Rule :=
  ⟨"促进本市体育事业发展", "提高体育运动水平", ["增强人民体质", "提升城市软实力"], (some "根据《中华人民共和国体育法》《全民健身条例》《山东省体育条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_b5d95046d618_1 (e : Evidence) :
    review check_b5d95046d618_1 e = .allSupported ↔ aligned check_b5d95046d618_1 e :=
  allSupported_iff check_b5d95046d618_1 e
example : tests check_b5d95046d618_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第一条（节选）　为了规范制定地方性法规活动，保证地方性法规质量，发挥地方立法的引领和推动作用，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《山东省地方立法条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8cc1596624e5_1 : Rule :=
  ⟨"规范制定地方性法规活动", "保证地方性法规质量", ["发挥地方立法的引领和推动作用"], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《山东省地方立法条例》"), (some "结合本市实际")⟩
theorem rule_8cc1596624e5_1 (e : Evidence) :
    review check_8cc1596624e5_1 e = .allSupported ↔ aligned check_8cc1596624e5_1 e :=
  allSupported_iff check_8cc1596624e5_1 e
example : tests check_8cc1596624e5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第一条（节选）　为了加强历史文化名城、名镇、名村的保护与管理，传承优秀历史文化遗产，根据《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》《山东省历史文化名城名镇名村保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3fcc33cad437_1 : Rule :=
  ⟨"加强历史文化名城、名镇、名村的保护与管理", "传承优秀历史文化遗产", [], (some "根据《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》《山东省历史文化名城名镇名村保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_3fcc33cad437_1 (e : Evidence) :
    review check_3fcc33cad437_1 e = .allSupported ↔ aligned check_3fcc33cad437_1 e :=
  allSupported_iff check_3fcc33cad437_1 e
example : tests check_3fcc33cad437_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《聊城市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3
原文节选
第一条（节选）　为了加强古树名木以及古树后备资源的保护，传承鲁西历史文化，促进生态文明建设，根据《中华人民共和国森林法》《城市绿化条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2933b2590f2b_1 : Rule :=
  ⟨"加强古树名木以及古树后备资源的保护", "传承鲁西历史文化", ["促进生态文明建设"], (some "根据《中华人民共和国森林法》《城市绿化条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_2933b2590f2b_1 (e : Evidence) :
    review check_2933b2590f2b_1 e = .allSupported ↔ aligned check_2933b2590f2b_1 e :=
  allSupported_iff check_2933b2590f2b_1 e
example : tests check_2933b2590f2b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《聊城市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e
原文节选
第一条（节选）　为了规范城乡网格化服务管理，有效整合社会资源，提升基层社会治理效能，推进基层治理体系和治理能力现代化，构建共建共治共享的社会治理格局，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2e5a840703cc_1 : Rule :=
  ⟨"规范城乡网格化服务管理", "有效整合社会资源", ["提升基层社会治理效能", "推进基层治理体系和治理能力现代化", "构建共建共治共享的社会治理格局"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_2e5a840703cc_1 (e : Evidence) :
    review check_2e5a840703cc_1 e = .allSupported ↔ aligned check_2e5a840703cc_1 e :=
  allSupported_iff check_2e5a840703cc_1 e
example : tests check_2e5a840703cc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第一条（节选）　为了防治大气污染，保护和改善大气环境，保障公众健康，促进经济和社会可持续发展，根据《中华人民共和国生态环境法典》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f51297b3b9c9_1 : Rule :=
  ⟨"防治大气污染", "保护和改善大气环境", ["保障公众健康", "促进经济和社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_f51297b3b9c9_1 (e : Evidence) :
    review check_f51297b3b9c9_1 e = .allSupported ↔ aligned check_f51297b3b9c9_1 e :=
  allSupported_iff check_f51297b3b9c9_1 e
example : tests check_f51297b3b9c9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文节选
第一条（节选）　为了加强大运河文化遗产的保护传承利用，促进区域经济社会高质量发展，根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《历史文化名城名镇名村保护条例》等相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3f97e241c666_1 : Rule :=
  ⟨"加强大运河文化遗产的保护传承利用", "促进区域经济社会高质量发展", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《历史文化名城名镇名村保护条例》等相关法律、法规"), (some "结合本市实际")⟩
theorem rule_3f97e241c666_1 (e : Evidence) :
    review check_3f97e241c666_1 e = .allSupported ↔ aligned check_3f97e241c666_1 e :=
  allSupported_iff check_3f97e241c666_1 e
example : tests check_3f97e241c666_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《聊城市失能老年人照护服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
原文节选
第一条（节选）　为了提高失能老年人生活品质，促进失能老年人照护服务事业健康发展，根据《中华人民共和国老年人权益保障法》《山东省养老服务条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ce119d5a9910_1 : Rule :=
  ⟨"提高失能老年人生活品质", "促进失能老年人照护服务事业健康发展", [], (some "根据《中华人民共和国老年人权益保障法》《山东省养老服务条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ce119d5a9910_1 (e : Evidence) :
    review check_ce119d5a9910_1 e = .allSupported ↔ aligned check_ce119d5a9910_1 e :=
  allSupported_iff check_ce119d5a9910_1 e
example : tests check_ce119d5a9910_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第一条（节选）　为了规范户外广告设施和招牌的设置管理，维护公共利益和公共安全，合理规划利用城乡空间资源，保护城乡景观风貌，提升城市品质，根据《中华人民共和国广告法》《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6686af0e959d_1 : Rule :=
  ⟨"规范户外广告设施和招牌的设置管理", "维护公共利益和公共安全", ["合理规划利用城乡空间资源", "保护城乡景观风貌", "提升城市品质"], (some "根据《中华人民共和国广告法》《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6686af0e959d_1 (e : Evidence) :
    review check_6686af0e959d_1 e = .allSupported ↔ aligned check_6686af0e959d_1 e :=
  allSupported_iff check_6686af0e959d_1 e
example : tests check_6686af0e959d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第一条（节选）　为了加强我市文物保护和管理，传承优秀历史文化遗产，根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》《中华人民共和国文物保护法实施条例》《山东省文物保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_306def16cd77_1 : Rule :=
  ⟨"加强我市文物保护和管理", "传承优秀历史文化遗产", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》《中华人民共和国文物保护法实施条例》《山东省文物保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_306def16cd77_1 (e : Evidence) :
    review check_306def16cd77_1 e = .allSupported ↔ aligned check_306def16cd77_1 e :=
  allSupported_iff check_306def16cd77_1 e
example : tests check_306def16cd77_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第一条（节选）　为了保护和改善水生态环境，保障水体功能和饮用水安全，推进全域水城、生态聊城建设，根据《中华人民共和国生态环境法典》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c05b328b2e02_1 : Rule :=
  ⟨"保护和改善水生态环境", "保障水体功能和饮用水安全", ["推进全域水城、生态聊城建设"], (some "根据《中华人民共和国生态环境法典》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c05b328b2e02_1 (e : Evidence) :
    review check_c05b328b2e02_1 e = .allSupported ↔ aligned check_c05b328b2e02_1 e :=
  allSupported_iff check_c05b328b2e02_1 e
example : tests check_c05b328b2e02_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，创造良好的消防安全环境，根据《中华人民共和国消防法》《山东省消防条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3c46f8904565_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全", "创造良好的消防安全环境"], (some "根据《中华人民共和国消防法》《山东省消防条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_3c46f8904565_1 (e : Evidence) :
    review check_3c46f8904565_1 e = .allSupported ↔ aligned check_3c46f8904565_1 e :=
  allSupported_iff check_3c46f8904565_1 e
example : tests check_3c46f8904565_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业使用人、物业服务人的合法权益，改善人民群众的居住和工作环境，提升物业服务品质和城市精细化管理水平，促进和谐社区建设，根据《中华人民共和国民法典》《物业管理条例》《山东省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1d5ed61d42c6_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业使用人、物业服务人的合法权益", ["改善人民群众的居住和工作环境", "提升物业服务品质和城市精细化管理水平", "促进和谐社区建设"], (some "根据《中华人民共和国民法典》《物业管理条例》《山东省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1d5ed61d42c6_1 (e : Evidence) :
    review check_1d5ed61d42c6_1 e = .allSupported ↔ aligned check_1d5ed61d42c6_1 e :=
  allSupported_iff check_1d5ed61d42c6_1 e
example : tests check_1d5ed61d42c6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第一条（节选）　为了维护道路交通秩序，预防和减少道路交通事故，提高通行效率，保障道路交通有序、安全、畅通，根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《中华人民共和国道路运输条例》《山东省实施〈中华人民共和国道路交通安全法〉办法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c558358b5288_1 : Rule :=
  ⟨"维护道路交通秩序", "预防和减少道路交通事故", ["提高通行效率", "保障道路交通有序、安全、畅通"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《中华人民共和国道路运输条例》《山东省实施〈中华人民共和国道路交通安全法〉办法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c558358b5288_1 (e : Evidence) :
    review check_c558358b5288_1 e = .allSupported ↔ aligned check_c558358b5288_1 e :=
  allSupported_iff check_c558358b5288_1 e
example : tests check_c558358b5288_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《聊城市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11d45ad71a1
原文节选
第一条（节选）　为了节约集约利用黄河水资源，促进生态文明建设和经济社会高质量发展，根据《中华人民共和国水法》《中华人民共和国黄河保护法》《山东省节约用水条例》等有关法律法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_6f6df8c23dc0_1 : Rule :=
  ⟨"节约集约利用黄河水资源", "促进生态文明建设和经济社会高质量发展", [], (some "根据《中华人民共和国水法》《中华人民共和国黄河保护法》《山东省节约用水条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_6f6df8c23dc0_1 (e : Evidence) :
    review check_6f6df8c23dc0_1 e = .allSupported ↔ aligned check_6f6df8c23dc0_1 e :=
  allSupported_iff check_6f6df8c23dc0_1 e
example : tests check_6f6df8c23dc0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
