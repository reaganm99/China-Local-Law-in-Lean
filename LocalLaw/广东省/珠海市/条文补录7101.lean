import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第一条（节选）　为了规范制定法规活动，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国立法法》的规定，制定本条例。
并列立法目的与制定依据
-/
def check_4bf95396d49a_1 : Rule :=
  ⟨"规范制定法规活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国立法法》的规定"), none⟩
theorem rule_4bf95396d49a_1 (e : Evidence) :
    review check_4bf95396d49a_1 e = .allSupported ↔ aligned check_4bf95396d49a_1 e :=
  allSupported_iff check_4bf95396d49a_1 e
example : tests check_4bf95396d49a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第一条（节选）　为促进商品交易市场的发展，加强商品交易市场的管理，维护市场交易秩序，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_301cf70e3713_1 : Rule :=
  ⟨"促进商品交易市场的发展", "加强商品交易市场的管理", ["维护市场交易秩序"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_301cf70e3713_1 (e : Evidence) :
    review check_301cf70e3713_1 e = .allSupported ↔ aligned check_301cf70e3713_1 e :=
  allSupported_iff check_301cf70e3713_1 e
example : tests check_301cf70e3713_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《珠海市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd94ce60d3355
原文节选
第一条（节选）　为了加强珠海市与中山市、江门市的固体废物污染协同防治，推进区域固体废物综合治理，保障公众健康，维护生态安全，促进经济社会高质量和可持续发展，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_03ce6f31901d_1 : Rule :=
  ⟨"加强珠海市与中山市、江门市的固体废物污染协同防治", "推进区域固体废物综合治理", ["保障公众健康", "维护生态安全", "促进经济社会高质量和可持续发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_03ce6f31901d_1 (e : Evidence) :
    review check_03ce6f31901d_1 e = .allSupported ↔ aligned check_03ce6f31901d_1 e :=
  allSupported_iff check_03ce6f31901d_1 e
example : tests check_03ce6f31901d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第一条（节选）　为加强地下管线管理，合理开发利用地下管线空间资源，保护地下管线设施，保障地下管线安全运行，依据《中华人民共和国城乡规划法》和《城市道路管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e5f1db6603dc_1 : Rule :=
  ⟨"加强地下管线管理", "合理开发利用地下管线空间资源", ["保护地下管线设施", "保障地下管线安全运行"], (some "依据《中华人民共和国城乡规划法》和《城市道路管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e5f1db6603dc_1 (e : Evidence) :
    review check_e5f1db6603dc_1 e = .allSupported ↔ aligned check_e5f1db6603dc_1 e :=
  allSupported_iff check_e5f1db6603dc_1 e
example : tests check_e5f1db6603dc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文节选
第一条（节选）　为了加强大型群众性活动安全管理，维护我市社会秩序、公共安全和社会稳定，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c0a529df17ad_1 : Rule :=
  ⟨"加强大型群众性活动安全管理", "维护我市社会秩序、公共安全和社会稳定", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c0a529df17ad_1 (e : Evidence) :
    review check_c0a529df17ad_1 e = .allSupported ↔ aligned check_c0a529df17ad_1 e :=
  allSupported_iff check_c0a529df17ad_1 e
example : tests check_c0a529df17ad_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文节选
第一条（节选）　为加强房地产管理，保障房地产权利人的合法权益，根据《中华人民共和国土地管理法》和《中华人民共和国城市房地产管理法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_449cd5692bdf_1 : Rule :=
  ⟨"加强房地产管理", "保障房地产权利人的合法权益", [], (some "根据《中华人民共和国土地管理法》和《中华人民共和国城市房地产管理法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_449cd5692bdf_1 (e : Evidence) :
    review check_449cd5692bdf_1 e = .allSupported ↔ aligned check_449cd5692bdf_1 e :=
  allSupported_iff check_449cd5692bdf_1 e
example : tests check_449cd5692bdf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《珠海市政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e311932211
原文节选
第一条（节选）　为了规范政府非税收入管理，加强宏观调控，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_020f70037f84_1 : Rule :=
  ⟨"规范政府非税收入管理", "加强宏观调控", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_020f70037f84_1 (e : Evidence) :
    review check_020f70037f84_1 e = .allSupported ↔ aligned check_020f70037f84_1 e :=
  allSupported_iff check_020f70037f84_1 e
example : tests check_020f70037f84_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文节选
第一条（节选）　为加强服务业的环境管理，保护居民生活环境，防治污染，保障人体健康，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6fe909cd165b_1 : Rule :=
  ⟨"加强服务业的环境管理", "保护居民生活环境", ["防治污染", "保障人体健康"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6fe909cd165b_1 (e : Evidence) :
    review check_6fe909cd165b_1 e = .allSupported ↔ aligned check_6fe909cd165b_1 e :=
  allSupported_iff check_6fe909cd165b_1 e
example : tests check_6fe909cd165b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第一条（节选）　为加强水上交通安全管理，保障人身和财产安全，根据《中华人民共和国海上交通安全法》、《中华人民共和国内河交通安全管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3c4dcfe661fa_1 : Rule :=
  ⟨"加强水上交通安全管理", "保障人身和财产安全", [], (some "根据《中华人民共和国海上交通安全法》、《中华人民共和国内河交通安全管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3c4dcfe661fa_1 (e : Evidence) :
    review check_3c4dcfe661fa_1 e = .allSupported ↔ aligned check_3c4dcfe661fa_1 e :=
  allSupported_iff check_3c4dcfe661fa_1 e
example : tests check_3c4dcfe661fa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第一条（节选）　为规范港口管理，促进港口事业发展，发挥珠海港在区域经济发展中的作用，根据国家法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4ad8bd349c7e_1 : Rule :=
  ⟨"规范港口管理", "促进港口事业发展", ["发挥珠海港在区域经济发展中的作用"], (some "根据国家法律、法规"), (some "结合本市实际")⟩
theorem rule_4ad8bd349c7e_1 (e : Evidence) :
    review check_4ad8bd349c7e_1 e = .allSupported ↔ aligned check_4ad8bd349c7e_1 e :=
  allSupported_iff check_4ad8bd349c7e_1 e
example : tests check_4ad8bd349c7e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《珠海市社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854232913ac
原文节选
第一条（节选）　为加强社会保险基金的监督，确保社会保险基金的安全，根据国家有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dca747e4086d_1 : Rule :=
  ⟨"加强社会保险基金的监督", "确保社会保险基金的安全", [], (some "根据国家有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_dca747e4086d_1 (e : Evidence) :
    review check_dca747e4086d_1 e = .allSupported ↔ aligned check_dca747e4086d_1 e :=
  allSupported_iff check_dca747e4086d_1 e
example : tests check_dca747e4086d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第一条（节选）　为了防治船舶及有关作业活动污染水域，保护珠海市辖区水域生态环境及资源，保障人体健康，根据《中华人民共和国海洋环境保护法》、《中华人民共和国水污染防治法》等法律和有关法规的规定，结合珠海市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0624062ffdf0_1 : Rule :=
  ⟨"防治船舶及有关作业活动污染水域", "保护珠海市辖区水域生态环境及资源", ["保障人体健康"], (some "根据《中华人民共和国海洋环境保护法》、《中华人民共和国水污染防治法》等法律和有关法规的规定"), (some "结合珠海市实际")⟩
theorem rule_0624062ffdf0_1 (e : Evidence) :
    review check_0624062ffdf0_1 e = .allSupported ↔ aligned check_0624062ffdf0_1 e :=
  allSupported_iff check_0624062ffdf0_1 e
example : tests check_0624062ffdf0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
