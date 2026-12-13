import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第一条（节选）　为了贯彻实施建设海南国际旅游岛的国家战略，促进海南经济社会又好又快发展，根据《国务院关于推进海南国际旅游岛建设发展的若干意见》（以下简称《若干意见》）、《海南国际旅游岛建设发展规划纲要》（以下简称《规划纲要》）和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9227e2f3ffe9_1 : Rule :=
  ⟨"贯彻实施建设海南国际旅游岛的国家战略", "促进海南经济社会又好又快发展", [], (some "根据《国务院关于推进海南国际旅游岛建设发展的若干意见》（以下简称《若干意见》）、《海南国际旅游岛建设发展规划纲要》（以下简称《规划纲要》）和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_9227e2f3ffe9_1 (e : Evidence) :
    review check_9227e2f3ffe9_1 e = .allSupported ↔ aligned check_9227e2f3ffe9_1 e :=
  allSupported_iff check_9227e2f3ffe9_1 e
example : tests check_9227e2f3ffe9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第一条（节选）　为保护万泉河流域的水资源及生态环境，防治万泉河水污染，保障人民群众饮水用水安全，根据《中华人民共和国水污染防治法》和有关法律、法规，结合万泉河流域的实际，制定本规定。
并列立法目的与制定依据
-/
def check_d858a1088755_1 : Rule :=
  ⟨"保护万泉河流域的水资源及生态环境", "防治万泉河水污染", ["保障人民群众饮水用水安全"], (some "根据《中华人民共和国水污染防治法》和有关法律、法规"), (some "结合万泉河流域的实际")⟩
theorem rule_d858a1088755_1 (e : Evidence) :
    review check_d858a1088755_1 e = .allSupported ↔ aligned check_d858a1088755_1 e :=
  allSupported_iff check_d858a1088755_1 e
example : tests check_d858a1088755_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省乡村振兴促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7e0846432937
原文节选
第一条（节选）　为了全面实施乡村振兴战略，推动农业强省建设，推进宜居宜业和美乡村建设，加快实现农业农村现代化，根据《中华人民共和国乡村振兴促进法》等法律、行政法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_06db1280a219_1 : Rule :=
  ⟨"全面实施乡村振兴战略", "推动农业强省建设", ["推进宜居宜业和美乡村建设", "加快实现农业农村现代化"], (some "根据《中华人民共和国乡村振兴促进法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_06db1280a219_1 (e : Evidence) :
    review check_06db1280a219_1 e = .allSupported ↔ aligned check_06db1280a219_1 e :=
  allSupported_iff check_06db1280a219_1 e
example : tests check_06db1280a219_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第一条（节选）　为了加强乡镇人民代表大会的制度建设，保障乡镇人民代表大会依法行使职权，根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3763467d367c_1 : Rule :=
  ⟨"加强乡镇人民代表大会的制度建设", "保障乡镇人民代表大会依法行使职权", [], (some "根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律的规定"), (some "结合本省实际")⟩
theorem rule_3763467d367c_1 (e : Evidence) :
    review check_3763467d367c_1 e = .allSupported ↔ aligned check_3763467d367c_1 e :=
  allSupported_iff check_3763467d367c_1 e
example : tests check_3763467d367c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第一条（节选）　为加强对产品质量的监督管理，明确产品质量责任，保护用户、消费者以及生产者、销售者的合法权益，维护社会经济秩序，根据《中华人民共和国产品质量法》及有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_817c99c75cae_1 : Rule :=
  ⟨"加强对产品质量的监督管理", "明确产品质量责任", ["保护用户、消费者以及生产者、销售者的合法权益", "维护社会经济秩序"], (some "根据《中华人民共和国产品质量法》及有关法律、法规"), (some "结合本省实际")⟩
theorem rule_817c99c75cae_1 (e : Evidence) :
    review check_817c99c75cae_1 e = .allSupported ↔ aligned check_817c99c75cae_1 e :=
  allSupported_iff check_817c99c75cae_1 e
example : tests check_817c99c75cae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文节选
第一条（节选）　为保障省人民代表大会代表依法行使代表的职权，做好代表建议、批评和意见办理工作，发挥代表作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a51730f02f87_1 : Rule :=
  ⟨"保障省人民代表大会代表依法行使代表的职权", "做好代表建议、批评和意见办理工作", ["发挥代表作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定"), (some "结合本省实际")⟩
theorem rule_a51730f02f87_1 (e : Evidence) :
    review check_a51730f02f87_1 e = .allSupported ↔ aligned check_a51730f02f87_1 e :=
  allSupported_iff check_a51730f02f87_1 e
example : tests check_a51730f02f87_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省人民代表大会及其常务委员会处理质询案规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee68652e2b
原文节选
第一条（节选）　为规范质询案处理程序，保障省人民代表大会代表（以下简称代表）及省人民代表大会常务委员会（以下简称省人大常委会）组成人员依法行使职权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律的有关规定，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_f3291d371061_1 : Rule :=
  ⟨"规范质询案处理程序", "保障省人民代表大会代表（以下简称代表）及省人民代表大会常务委员会（以下简称省人大常委会）组成人员依法行使职权", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律的有关规定"), (some "结合本省实际")⟩
theorem rule_f3291d371061_1 (e : Evidence) :
    review check_f3291d371061_1 e = .allSupported ↔ aligned check_f3291d371061_1 e :=
  allSupported_iff check_f3291d371061_1 e
example : tests check_f3291d371061_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018272bdd3a571e9
原文节选
第一条（节选）　为了规范人事任免工作，保障海南省人民代表大会常务委员会（以下简称省人大常委会）依法行使人事任免权，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律和全国人民代表大会常务委员会的有关规定，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_172da9795a45_1 : Rule :=
  ⟨"规范人事任免工作", "保障海南省人民代表大会常务委员会（以下简称省人大常委会）依法行使人事任免权", [], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律和全国人民代表大会常务委员会的有关规定"), (some "结合本省实际")⟩
theorem rule_172da9795a45_1 (e : Evidence) :
    review check_172da9795a45_1 e = .allSupported ↔ aligned check_172da9795a45_1 e :=
  allSupported_iff check_172da9795a45_1 e
example : tests check_172da9795a45_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018272b5cc045921
原文节选
第一条（节选）　为了保护企业和企业经营者的合法权益，进一步改善和优化企业的经营环境，促进经济与社会的和谐发展，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a1b660aa61e4_1 : Rule :=
  ⟨"保护企业和企业经营者的合法权益", "进一步改善和优化企业的经营环境", ["促进经济与社会的和谐发展"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_a1b660aa61e4_1 (e : Evidence) :
    review check_a1b660aa61e4_1 e = .allSupported ↔ aligned check_a1b660aa61e4_1 e :=
  allSupported_iff check_a1b660aa61e4_1 e
example : tests check_a1b660aa61e4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第一条（节选）　为了保障职工依法行使民主管理权利，构建和谐稳定的劳动关系，促进企业健康发展，根据《中华人民共和国劳动法》、《中华人民共和国工会法》以及其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3d9a3046d31d_1 : Rule :=
  ⟨"保障职工依法行使民主管理权利", "构建和谐稳定的劳动关系", ["促进企业健康发展"], (some "根据《中华人民共和国劳动法》、《中华人民共和国工会法》以及其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3d9a3046d31d_1 (e : Evidence) :
    review check_3d9a3046d31d_1 e = .allSupported ↔ aligned check_3d9a3046d31d_1 e :=
  allSupported_iff check_3d9a3046d31d_1 e
example : tests check_3d9a3046d31d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第一条（节选）　为了加强公路的建设和管理，促进公路事业的发展，根据《中华人民共和国公路法》、《公路安全保护条例》等有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d41770e9370c_1 : Rule :=
  ⟨"加强公路的建设和管理", "促进公路事业的发展", [], (some "根据《中华人民共和国公路法》、《公路安全保护条例》等有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_d41770e9370c_1 (e : Evidence) :
    review check_d41770e9370c_1 e = .allSupported ↔ aligned check_d41770e9370c_1 e :=
  allSupported_iff check_d41770e9370c_1 e
example : tests check_d41770e9370c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文节选
第一条（节选）　为了应对人口老龄化，规范养老服务工作，完善养老服务体系，促进养老服务健康发展，根据《中华人民共和国老年人权益保障法》等相关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0fd56186d8c8_1 : Rule :=
  ⟨"应对人口老龄化", "规范养老服务工作", ["完善养老服务体系", "促进养老服务健康发展"], (some "根据《中华人民共和国老年人权益保障法》等相关法律法规"), (some "结合本省实际")⟩
theorem rule_0fd56186d8c8_1 (e : Evidence) :
    review check_0fd56186d8c8_1 e = .allSupported ↔ aligned check_0fd56186d8c8_1 e :=
  allSupported_iff check_0fd56186d8c8_1 e
example : tests check_0fd56186d8c8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第一条（节选）　为了规范养老机构管理，促进养老机构健康发展，维护入住老年人和养老机构的合法权益，根据《中华人民共和国老年人权益保障法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0d894aa28dd8_1 : Rule :=
  ⟨"规范养老机构管理", "促进养老机构健康发展", ["维护入住老年人和养老机构的合法权益"], (some "根据《中华人民共和国老年人权益保障法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0d894aa28dd8_1 (e : Evidence) :
    review check_0d894aa28dd8_1 e = .allSupported ↔ aligned check_0d894aa28dd8_1 e :=
  allSupported_iff check_0d894aa28dd8_1 e
example : tests check_0d894aa28dd8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
原文节选
第一条（节选）　为了加强农业机械管理，保护农业机械生产者、经营者和使用者的合法权益，促进农村经济的发展，根据《中华人民共和国农业机械化促进法》和《农业机械安全监督管理条例》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3f7d5215997a_1 : Rule :=
  ⟨"加强农业机械管理", "保护农业机械生产者、经营者和使用者的合法权益", ["促进农村经济的发展"], (some "根据《中华人民共和国农业机械化促进法》和《农业机械安全监督管理条例》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_3f7d5215997a_1 (e : Evidence) :
    review check_3f7d5215997a_1 e = .allSupported ↔ aligned check_3f7d5215997a_1 e :=
  allSupported_iff check_3f7d5215997a_1 e
example : tests check_3f7d5215997a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省农产品质量安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192742ed76300e4
原文节选
第一条（节选）　为了保障农产品质量安全，维护公众健康，促进农业和农村经济发展，根据《中华人民共和国农产品质量安全法》《中华人民共和国食品安全法》等有关法律法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_bd1d39290ad4_1 : Rule :=
  ⟨"保障农产品质量安全", "维护公众健康", ["促进农业和农村经济发展"], (some "根据《中华人民共和国农产品质量安全法》《中华人民共和国食品安全法》等有关法律法规"), (some "结合本省实际")⟩
theorem rule_bd1d39290ad4_1 (e : Evidence) :
    review check_bd1d39290ad4_1 e = .allSupported ↔ aligned check_bd1d39290ad4_1 e :=
  allSupported_iff check_bd1d39290ad4_1 e
example : tests check_bd1d39290ad4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第一条（节选）　为了规范地方立法活动，提高地方立法质量，发挥立法的引领和推动作用，全面推进依法治省，建设法治海南，根据宪法、《中华人民共和国立法法》（以下简称立法法）、《中华人民共和国海南自由贸易港法》（以下简称海南自由贸易港法）等有关法律，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f96c7ddec92d_1 : Rule :=
  ⟨"规范地方立法活动", "提高地方立法质量", ["发挥立法的引领和推动作用", "全面推进依法治省", "建设法治海南"], (some "根据宪法、《中华人民共和国立法法》（以下简称立法法）、《中华人民共和国海南自由贸易港法》（以下简称海南自由贸易港法）等有关法律"), (some "结合本省实际")⟩
theorem rule_f96c7ddec92d_1 (e : Evidence) :
    review check_f96c7ddec92d_1 e = .allSupported ↔ aligned check_f96c7ddec92d_1 e :=
  allSupported_iff check_f96c7ddec92d_1 e
example : tests check_f96c7ddec92d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省劳动保障监察若干规定》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ed638c43b42
原文节选
第一条（节选）　为了规范和加强劳动保障监察工作，维护劳动者的合法权益，根据《中华人民共和国劳动法》《中华人民共和国劳动合同法》及国务院《劳动保障监察条例》等国家有关法律、行政法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_5222498be841_1 : Rule :=
  ⟨"规范和加强劳动保障监察工作", "维护劳动者的合法权益", [], (some "根据《中华人民共和国劳动法》《中华人民共和国劳动合同法》及国务院《劳动保障监察条例》等国家有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5222498be841_1 (e : Evidence) :
    review check_5222498be841_1 e = .allSupported ↔ aligned check_5222498be841_1 e :=
  allSupported_iff check_5222498be841_1 e
example : tests check_5222498be841_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第一条（节选）　为了保护华侨的合法权益，发挥华侨在本省经济社会发展和海南自由贸易港建设中的独特作用，根据宪法和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ce186ae79d0c_1 : Rule :=
  ⟨"保护华侨的合法权益", "发挥华侨在本省经济社会发展和海南自由贸易港建设中的独特作用", [], (some "根据宪法和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ce186ae79d0c_1 (e : Evidence) :
    review check_ce186ae79d0c_1 e = .allSupported ↔ aligned check_ce186ae79d0c_1 e :=
  allSupported_iff check_ce186ae79d0c_1 e
example : tests check_ce186ae79d0c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第一条（节选）　为保护南渡江流域的生态环境，保护南渡江水源，防治南渡江水污染，根据国家有关法律、法规，结合南渡江流域的实际，制定本规定。
并列立法目的与制定依据
-/
def check_85a1932dad39_1 : Rule :=
  ⟨"保护南渡江流域的生态环境", "保护南渡江水源", ["防治南渡江水污染"], (some "根据国家有关法律、法规"), (some "结合南渡江流域的实际")⟩
theorem rule_85a1932dad39_1 (e : Evidence) :
    review check_85a1932dad39_1 e = .allSupported ↔ aligned check_85a1932dad39_1 e :=
  allSupported_iff check_85a1932dad39_1 e
example : tests check_85a1932dad39_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文节选
第一条（节选）　为了保护古树名木资源，促进生态文明建设和经济社会全面协调可持续发展，根据《中华人民共和国森林法》、国务院《城市绿化条例》等有关法律法规的规定，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_615757c8efba_1 : Rule :=
  ⟨"保护古树名木资源", "促进生态文明建设和经济社会全面协调可持续发展", [], (some "根据《中华人民共和国森林法》、国务院《城市绿化条例》等有关法律法规的规定"), (some "结合本省实际")⟩
theorem rule_615757c8efba_1 (e : Evidence) :
    review check_615757c8efba_1 e = .allSupported ↔ aligned check_615757c8efba_1 e :=
  allSupported_iff check_615757c8efba_1 e
example : tests check_615757c8efba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会信访工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e2fac4e99
原文节选
第一条（节选）　为保障人民群众参与管理国家和社会事务的民主权利，保护来信来访人的合法权益，维护信访活动秩序，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_c556b32112ac_1 : Rule :=
  ⟨"保障人民群众参与管理国家和社会事务的民主权利", "保护来信来访人的合法权益", ["维护信访活动秩序"], (some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》"), (some "结合本省实际")⟩
theorem rule_c556b32112ac_1 (e : Evidence) :
    review check_c556b32112ac_1 e = .allSupported ↔ aligned check_c556b32112ac_1 e :=
  allSupported_iff check_c556b32112ac_1 e
example : tests check_c556b32112ac_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文节选
第一条（节选）　为加强城乡供水管理，统筹发展城乡供水事业，满足城乡生活、生产用水以及其他用水需求，确保居民饮用水质量和安全，根据《中华人民共和国水法》、国务院《城市供水条例》等有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f50b929bac03_1 : Rule :=
  ⟨"加强城乡供水管理", "统筹发展城乡供水事业", ["满足城乡生活、生产用水以及其他用水需求", "确保居民饮用水质量和安全"], (some "根据《中华人民共和国水法》、国务院《城市供水条例》等有关法律法规"), (some "结合本省实际")⟩
theorem rule_f50b929bac03_1 (e : Evidence) :
    review check_f50b929bac03_1 e = .allSupported ↔ aligned check_f50b929bac03_1 e :=
  allSupported_iff check_f50b929bac03_1 e
example : tests check_f50b929bac03_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文节选
第一条（节选）　为保障城镇失业人员失业期间的基本生活，促进其再就业，根据《中华人民共和国社会保险法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5be887f8ce9a_1 : Rule :=
  ⟨"保障城镇失业人员失业期间的基本生活", "促进其再就业", [], (some "根据《中华人民共和国社会保险法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_5be887f8ce9a_1 (e : Evidence) :
    review check_5be887f8ce9a_1 e = .allSupported ↔ aligned check_5be887f8ce9a_1 e :=
  allSupported_iff check_5be887f8ce9a_1 e
example : tests check_5be887f8ce9a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第一条（节选）　为了规范城镇园林绿化规划、建设、保护和管理，改善城镇生态环境，促进经济和社会可持续发展，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_aeadc4615c3a_1 : Rule :=
  ⟨"规范城镇园林绿化规划、建设、保护和管理", "改善城镇生态环境", ["促进经济和社会可持续发展"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_aeadc4615c3a_1 (e : Evidence) :
    review check_aeadc4615c3a_1 e = .allSupported ↔ aligned check_aeadc4615c3a_1 e :=
  allSupported_iff check_aeadc4615c3a_1 e
example : tests check_aeadc4615c3a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第一条（节选）　为了规范和促进多元化解纠纷工作，提高社会治理能力，促进社会和谐稳定，优化营商环境，服务和保障海南自由贸易港建设，根据有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_efdd6ec6e3bf_1 : Rule :=
  ⟨"规范和促进多元化解纠纷工作", "提高社会治理能力", ["促进社会和谐稳定", "优化营商环境", "服务和保障海南自由贸易港建设"], (some "根据有关法律法规"), (some "结合本省实际")⟩
theorem rule_efdd6ec6e3bf_1 (e : Evidence) :
    review check_efdd6ec6e3bf_1 e = .allSupported ↔ aligned check_efdd6ec6e3bf_1 e :=
  allSupported_iff check_efdd6ec6e3bf_1 e
example : tests check_efdd6ec6e3bf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第一条（节选）　为了推动大数据的开发应用，发挥大数据提升经济发展、社会治理和改善民生的作用，促进大数据产业的发展，培育壮大数字经济，服务中国（海南）自由贸易试验区和中国特色自由贸易港建设，根据有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9693e8ff41f2_1 : Rule :=
  ⟨"推动大数据的开发应用", "发挥大数据提升经济发展、社会治理和改善民生的作用", ["促进大数据产业的发展", "培育壮大数字经济", "服务中国（海南）自由贸易试验区和中国特色自由贸易港建设"], (some "根据有关法律法规"), (some "结合本省实际")⟩
theorem rule_9693e8ff41f2_1 (e : Evidence) :
    review check_9693e8ff41f2_1 e = .allSupported ↔ aligned check_9693e8ff41f2_1 e :=
  allSupported_iff check_9693e8ff41f2_1 e
example : tests check_9693e8ff41f2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第一条（节选）　为了防治大气污染，持续改善大气环境质量，保障公众健康，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2d7c3fc23df0_1 : Rule :=
  ⟨"防治大气污染", "持续改善大气环境质量", ["保障公众健康", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2d7c3fc23df0_1 (e : Evidence) :
    review check_2d7c3fc23df0_1 e = .allSupported ↔ aligned check_2d7c3fc23df0_1 e :=
  allSupported_iff check_2d7c3fc23df0_1 e
example : tests check_2d7c3fc23df0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文节选
第一条（节选）　为了保障妇女的合法权益，促进男女平等，充分发挥妇女在社会主义现代化建设中的作用，根据《中华人民共和国妇女权益保障法》和有关法律法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_ca28d14acef3_1 : Rule :=
  ⟨"保障妇女的合法权益", "促进男女平等", ["充分发挥妇女在社会主义现代化建设中的作用"], (some "根据《中华人民共和国妇女权益保障法》和有关法律法规"), (some "结合本省实际")⟩
theorem rule_ca28d14acef3_1 (e : Evidence) :
    review check_ca28d14acef3_1 e = .allSupported ↔ aligned check_ca28d14acef3_1 e :=
  allSupported_iff check_ca28d14acef3_1 e
example : tests check_ca28d14acef3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省宗教事务管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185098c16b37db2
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据宪法、有关法律和国务院《宗教事务条例》等行政法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_01f12d90b26e_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理", "提高宗教工作法治化水平"], (some "根据宪法、有关法律和国务院《宗教事务条例》等行政法规"), (some "结合本省实际")⟩
theorem rule_01f12d90b26e_1 (e : Evidence) :
    review check_01f12d90b26e_1 e = .allSupported ↔ aligned check_01f12d90b26e_1 e :=
  allSupported_iff check_01f12d90b26e_1 e
example : tests check_01f12d90b26e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第一条（节选）　为规范、稳定和完善我省农村土地承包关系，切实保障农民和其他农村土地承包当事人的合法权益，促进农业、农村经济发展和农村社会稳定，根据《中华人民共和国农村土地承包法》（以下简称《农村土地承包法》）和有关法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_12f4262db827_1 : Rule :=
  ⟨"规范、稳定和完善我省农村土地承包关系", "切实保障农民和其他农村土地承包当事人的合法权益", ["促进农业、农村经济发展和农村社会稳定"], (some "根据《中华人民共和国农村土地承包法》（以下简称《农村土地承包法》）和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_12f4262db827_1 (e : Evidence) :
    review check_12f4262db827_1 e = .allSupported ↔ aligned check_12f4262db827_1 e :=
  allSupported_iff check_12f4262db827_1 e
example : tests check_12f4262db827_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第一条（节选）　为了保障本省各级人民代表大会常务委员会（以下简称人大常委会）依法行使监督职权，发展社会主义民主，推进依法治省，根据监督法等有关法律，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_2bb9efee1002_1 : Rule :=
  ⟨"保障本省各级人民代表大会常务委员会（以下简称人大常委会）依法行使监督职权", "发展社会主义民主", ["推进依法治省"], (some "根据监督法等有关法律"), (some "结合本省实际")⟩
theorem rule_2bb9efee1002_1 (e : Evidence) :
    review check_2bb9efee1002_1 e = .allSupported ↔ aligned check_2bb9efee1002_1 e :=
  allSupported_iff check_2bb9efee1002_1 e
example : tests check_2bb9efee1002_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文节选
第一条（节选）　为了推广普通话和推行规范汉字，加强国家通用语言文字使用管理，根据《中华人民共和国国家通用语言文字法》等有关法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_93a2bf78f879_1 : Rule :=
  ⟨"推广普通话和推行规范汉字", "加强国家通用语言文字使用管理", [], (some "根据《中华人民共和国国家通用语言文字法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_93a2bf78f879_1 (e : Evidence) :
    review check_93a2bf78f879_1 e = .allSupported ↔ aligned check_93a2bf78f879_1 e :=
  allSupported_iff check_93a2bf78f879_1 e
example : tests check_93a2bf78f879_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be8b748454259
原文节选
第一条（节选）　为了实施就业优先战略，促进高质量充分就业，推动经济社会发展与就业促进协调联动，促进社会和谐稳定，增强劳动者的获得感、幸福感、安全感，根据《中华人民共和国就业促进法》等有关法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_b63f335a2243_1 : Rule :=
  ⟨"实施就业优先战略", "促进高质量充分就业", ["推动经济社会发展与就业促进协调联动", "促进社会和谐稳定", "增强劳动者的获得感、幸福感、安全感"], (some "根据《中华人民共和国就业促进法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_b63f335a2243_1 (e : Evidence) :
    review check_b63f335a2243_1 e = .allSupported ↔ aligned check_b63f335a2243_1 e :=
  allSupported_iff check_b63f335a2243_1 e
example : tests check_b63f335a2243_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第一条（节选）　为贯彻实施《中华人民共和国工会法》，保障各级工会依法行使权利和履行义务，结合本省实际，制定本规定。
并列立法目的及地方背景
-/
def check_b30070b3e33a_1 : Rule :=
  ⟨"贯彻实施《中华人民共和国工会法》", "保障各级工会依法行使权利和履行义务", [], none, (some "结合本省实际")⟩
theorem rule_b30070b3e33a_1 (e : Evidence) :
    review check_b30070b3e33a_1 e = .allSupported ↔ aligned check_b30070b3e33a_1 e :=
  allSupported_iff check_b30070b3e33a_1 e
example : tests check_b30070b3e33a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《海南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869fc07288e
原文节选
第一条（节选）　为保障教师的合法权益，加强教师队伍建设，促进教育事业发展，根据《中华人民共和国教师法》（以下简称《教师法》）和有关法律、法规的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_bc78baa2e6bb_1 : Rule :=
  ⟨"保障教师的合法权益", "加强教师队伍建设", ["促进教育事业发展"], (some "根据《中华人民共和国教师法》（以下简称《教师法》）和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_bc78baa2e6bb_1 (e : Evidence) :
    review check_bc78baa2e6bb_1 e = .allSupported ↔ aligned check_bc78baa2e6bb_1 e :=
  allSupported_iff check_bc78baa2e6bb_1 e
example : tests check_bc78baa2e6bb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第一条（节选）　为了加强海域使用管理，维护国家海域所有权和海域使用权人的合法权益，促进海域的合理开发和可持续利用，根据《中华人民共和国海域使用管理法》、全国人民代表大会有关决定和有关法律法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_8cd26a304bbc_1 : Rule :=
  ⟨"加强海域使用管理", "维护国家海域所有权和海域使用权人的合法权益", ["促进海域的合理开发和可持续利用"], (some "根据《中华人民共和国海域使用管理法》、全国人民代表大会有关决定和有关法律法规"), (some "结合本省实际")⟩
theorem rule_8cd26a304bbc_1 (e : Evidence) :
    review check_8cd26a304bbc_1 e = .allSupported ↔ aligned check_8cd26a304bbc_1 e :=
  allSupported_iff check_8cd26a304bbc_1 e
example : tests check_8cd26a304bbc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第一条（节选）　为了保护消费者的合法权益，加强对经营者的社会监督，维护社会经济秩序，促进社会主义市场经济的健康发展，根据《中华人民共和国消费者权益保护法》和有关法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_f748abf5ed92_1 : Rule :=
  ⟨"保护消费者的合法权益", "加强对经营者的社会监督", ["维护社会经济秩序", "促进社会主义市场经济的健康发展"], (some "根据《中华人民共和国消费者权益保护法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_f748abf5ed92_1 (e : Evidence) :
    review check_f748abf5ed92_1 e = .allSupported ↔ aligned check_f748abf5ed92_1 e :=
  allSupported_iff check_f748abf5ed92_1 e
example : tests check_f748abf5ed92_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第一条（节选）　为了加强渔业资源的保护、增殖、开发和合理利用，维护渔业生产者合法权益，保障水产品质量安全，促进渔业持续健康发展，根据《中华人民共和国渔业法》等法律法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_0e1f08581592_1 : Rule :=
  ⟨"加强渔业资源的保护、增殖、开发和合理利用", "维护渔业生产者合法权益", ["保障水产品质量安全", "促进渔业持续健康发展"], (some "根据《中华人民共和国渔业法》等法律法规"), (some "结合本省实际")⟩
theorem rule_0e1f08581592_1 (e : Evidence) :
    review check_0e1f08581592_1 e = .allSupported ↔ aligned check_0e1f08581592_1 e :=
  allSupported_iff check_0e1f08581592_1 e
example : tests check_0e1f08581592_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第一条（节选）　为了加快职业教育的发展，提高劳动者素质，根据《中华人民共和国职业教育法》等法律法规的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_467d15cffff0_1 : Rule :=
  ⟨"加快职业教育的发展", "提高劳动者素质", [], (some "根据《中华人民共和国职业教育法》等法律法规的规定"), (some "结合本省实际")⟩
theorem rule_467d15cffff0_1 (e : Evidence) :
    review check_467d15cffff0_1 e = .allSupported ↔ aligned check_467d15cffff0_1 e :=
  allSupported_iff check_467d15cffff0_1 e
example : tests check_467d15cffff0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a7785095a
原文节选
第一条（节选）　为实施《中华人民共和国集会游行示威法》(以下简称《集会游行示威法》)，保障公民依法行使集会、游行、示威的权利，维护社会安定和公共秩序，结合本省实际，制定本办法。
并列立法目的及地方背景
-/
def check_b0ec215c7918_1 : Rule :=
  ⟨"实施《中华人民共和国集会游行示威法》(以下简称《集会游行示威法》)", "保障公民依法行使集会、游行、示威的权利", ["维护社会安定和公共秩序"], none, (some "结合本省实际")⟩
theorem rule_b0ec215c7918_1 (e : Evidence) :
    review check_b0ec215c7918_1 e = .allSupported ↔ aligned check_b0ec215c7918_1 e :=
  allSupported_iff check_b0ec215c7918_1 e
example : tests check_b0ec215c7918_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第一条（节选）　为了加强审计监督，维护财政经济秩序，提高财政资金使用效益，促进廉政建设，保障经济和社会健康发展，根据《中华人民共和国审计法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c1ad6430e66b_1 : Rule :=
  ⟨"加强审计监督", "维护财政经济秩序", ["提高财政资金使用效益", "促进廉政建设", "保障经济和社会健康发展"], (some "根据《中华人民共和国审计法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_c1ad6430e66b_1 (e : Evidence) :
    review check_c1ad6430e66b_1 e = .allSupported ↔ aligned check_c1ad6430e66b_1 e :=
  allSupported_iff check_c1ad6430e66b_1 e
example : tests check_c1ad6430e66b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省少数民族文化保护与开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806e79748a4
原文节选
第一条（节选）　为了加强对少数民族文化的保护，传承和弘扬少数民族优秀文化，促进少数民族文化事业健康发展和产业有序开发，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a301548b3d4d_1 : Rule :=
  ⟨"加强对少数民族文化的保护", "传承和弘扬少数民族优秀文化", ["促进少数民族文化事业健康发展和产业有序开发"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_a301548b3d4d_1 (e : Evidence) :
    review check_a301548b3d4d_1 e = .allSupported ↔ aligned check_a301548b3d4d_1 e :=
  allSupported_iff check_a301548b3d4d_1 e
example : tests check_a301548b3d4d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第一条（节选）　为了保障征兵工作的顺利进行，保证兵员质量，根据国家有关法律法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_01ae8465a5f7_1 : Rule :=
  ⟨"保障征兵工作的顺利进行", "保证兵员质量", [], (some "根据国家有关法律法规的规定"), (some "结合本省实际")⟩
theorem rule_01ae8465a5f7_1 (e : Evidence) :
    review check_01ae8465a5f7_1 e = .allSupported ↔ aligned check_01ae8465a5f7_1 e :=
  allSupported_iff check_01ae8465a5f7_1 e
example : tests check_01ae8465a5f7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第一条（节选）　为了倡导奉献、友爱、互助、进步的志愿服务精神，规范志愿服务活动，维护志愿者的合法权益，促进志愿服务事业发展，结合本省实际，制定本条例。
并列立法目的及地方背景
-/
def check_6f1dcee04ca7_1 : Rule :=
  ⟨"倡导奉献、友爱、互助、进步的志愿服务精神", "规范志愿服务活动", ["维护志愿者的合法权益", "促进志愿服务事业发展"], none, (some "结合本省实际")⟩
theorem rule_6f1dcee04ca7_1 (e : Evidence) :
    review check_6f1dcee04ca7_1 e = .allSupported ↔ aligned check_6f1dcee04ca7_1 e :=
  allSupported_iff check_6f1dcee04ca7_1 e
example : tests check_6f1dcee04ca7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文节选
第一条（节选）　为了规范政府非税收入管理，健全公共财政职能，促进经济社会健康发展，保护缴款人的合法权益，根据《中华人民共和国预算法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0c926f0b3f59_1 : Rule :=
  ⟨"规范政府非税收入管理", "健全公共财政职能", ["促进经济社会健康发展", "保护缴款人的合法权益"], (some "根据《中华人民共和国预算法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_0c926f0b3f59_1 (e : Evidence) :
    review check_0c926f0b3f59_1 e = .allSupported ↔ aligned check_0c926f0b3f59_1 e :=
  allSupported_iff check_0c926f0b3f59_1 e
example : tests check_0c926f0b3f59_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省散居少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e2873750
原文节选
第一条（节选）　为保障散居少数民族合法权益，维护和发展平等、团结、互助、和谐的社会主义民族关系，根据宪法和有关法律、法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_3922394558f4_1 : Rule :=
  ⟨"保障散居少数民族合法权益", "维护和发展平等、团结、互助、和谐的社会主义民族关系", [], (some "根据宪法和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_3922394558f4_1 (e : Evidence) :
    review check_3922394558f4_1 e = .allSupported ↔ aligned check_3922394558f4_1 e :=
  allSupported_iff check_3922394558f4_1 e
example : tests check_3922394558f4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第一条（节选）　为了加强对旅游景区的开发、建设和管理，提升旅游景区服务质量，有效保护、利用和科学开发旅游资源，促进旅游业持续健康发展，维护旅游者和旅游景区经营者的合法权益，根据《中华人民共和国旅游法》等法律、法规的规定，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_1b2cdf90fd3b_1 : Rule :=
  ⟨"加强对旅游景区的开发、建设和管理", "提升旅游景区服务质量", ["有效保护、利用和科学开发旅游资源", "促进旅游业持续健康发展", "维护旅游者和旅游景区经营者的合法权益"], (some "根据《中华人民共和国旅游法》等法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_1b2cdf90fd3b_1 (e : Evidence) :
    review check_1b2cdf90fd3b_1 e = .allSupported ↔ aligned check_1b2cdf90fd3b_1 e :=
  allSupported_iff check_1b2cdf90fd3b_1 e
example : tests check_1b2cdf90fd3b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第一条（节选）　为了有效利用无线电频谱资源，保护电磁环境，维护无线电波秩序，保证各种无线电业务正常进行，服务经济社会发展，根据《中华人民共和国无线电管理条例》和有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f42452526143_1 : Rule :=
  ⟨"有效利用无线电频谱资源", "保护电磁环境", ["维护无线电波秩序", "保证各种无线电业务正常进行", "服务经济社会发展"], (some "根据《中华人民共和国无线电管理条例》和有关法律法规"), (some "结合本省实际")⟩
theorem rule_f42452526143_1 (e : Evidence) :
    review check_f42452526143_1 e = .allSupported ↔ aligned check_f42452526143_1 e :=
  allSupported_iff check_f42452526143_1 e
example : tests check_f42452526143_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第一条（节选）　为提升海南社会文明程度和国际化水平，创造优良人居环境，保障残疾人等社会成员平等参与社会生活，根据《中华人民共和国残疾人保障法》《无障碍环境建设条例》等有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a5a87b670d7f_1 : Rule :=
  ⟨"提升海南社会文明程度和国际化水平", "创造优良人居环境", ["保障残疾人等社会成员平等参与社会生活"], (some "根据《中华人民共和国残疾人保障法》《无障碍环境建设条例》等有关法律法规"), (some "结合本省实际")⟩
theorem rule_a5a87b670d7f_1 (e : Evidence) :
    review check_a5a87b670d7f_1 e = .allSupported ↔ aligned check_a5a87b670d7f_1 e :=
  allSupported_iff check_a5a87b670d7f_1 e
example : tests check_a5a87b670d7f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第一条（节选）　为了保障未成年人合法权益，有效预防未成年人违法犯罪，根据《中华人民共和国未成年人保护法》《中华人民共和国预防未成年人犯罪法》等法律法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_211c1696d7b9_1 : Rule :=
  ⟨"保障未成年人合法权益", "有效预防未成年人违法犯罪", [], (some "根据《中华人民共和国未成年人保护法》《中华人民共和国预防未成年人犯罪法》等法律法规"), (some "结合本省实际")⟩
theorem rule_211c1696d7b9_1 (e : Evidence) :
    review check_211c1696d7b9_1 e = .allSupported ↔ aligned check_211c1696d7b9_1 e :=
  allSupported_iff check_211c1696d7b9_1 e
example : tests check_211c1696d7b9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13483cf097c13
原文节选
第一条（节选）　为了防治机动车排气污染，保护和改善大气环境，保障公众健康，根据《中华人民共和国生态环境法典》等有关法律法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_020c32d3a2f5_1 : Rule :=
  ⟨"防治机动车排气污染", "保护和改善大气环境", ["保障公众健康"], (some "根据《中华人民共和国生态环境法典》等有关法律法规"), (some "结合本省实际")⟩
theorem rule_020c32d3a2f5_1 (e : Evidence) :
    review check_020c32d3a2f5_1 e = .allSupported ↔ aligned check_020c32d3a2f5_1 e :=
  allSupported_iff check_020c32d3a2f5_1 e
example : tests check_020c32d3a2f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第一条（节选）　为保障村民依法行使民主选举权利，规范村民委员会选举，根据《中华人民共和国村民委员会组织法》，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_95be9d924bec_1 : Rule :=
  ⟨"保障村民依法行使民主选举权利", "规范村民委员会选举", [], (some "根据《中华人民共和国村民委员会组织法》"), (some "结合本省实际")⟩
theorem rule_95be9d924bec_1 (e : Evidence) :
    review check_95be9d924bec_1 e = .allSupported ↔ aligned check_95be9d924bec_1 e :=
  allSupported_iff check_95be9d924bec_1 e
example : tests check_95be9d924bec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第一条（节选）　为了加强松涛水库生态环境的保护和管理，充分发挥松涛水库的综合效益，根据有关法律、法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_112288aac7f6_1 : Rule :=
  ⟨"加强松涛水库生态环境的保护和管理", "充分发挥松涛水库的综合效益", [], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_112288aac7f6_1 (e : Evidence) :
    review check_112288aac7f6_1 e = .allSupported ↔ aligned check_112288aac7f6_1 e :=
  allSupported_iff check_112288aac7f6_1 e
example : tests check_112288aac7f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省校外托管机构管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912bb26f410144
原文节选
第一条（节选）　为了规范校外托管机构管理，保障中小学生（以下简称学生）身心健康和安全成长，根据《中华人民共和国未成年人保护法》《中华人民共和国消防法》《中华人民共和国食品安全法》等有关法律、法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_07ca87ca45ce_1 : Rule :=
  ⟨"规范校外托管机构管理", "保障中小学生（以下简称学生）身心健康和安全成长", [], (some "根据《中华人民共和国未成年人保护法》《中华人民共和国消防法》《中华人民共和国食品安全法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_07ca87ca45ce_1 (e : Evidence) :
    review check_07ca87ca45ce_1 e = .allSupported ↔ aligned check_07ca87ca45ce_1 e :=
  allSupported_iff check_07ca87ca45ce_1 e
example : tests check_07ca87ca45ce_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省档案管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9c086f352b
原文节选
第一条（节选）　为了加强档案管理，发挥档案在国民经济和社会发展中的作用，根据《中华人民共和国档案法》以及有关法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_68bc4ca3ed03_1 : Rule :=
  ⟨"加强档案管理", "发挥档案在国民经济和社会发展中的作用", [], (some "根据《中华人民共和国档案法》以及有关法律、法规"), (some "结合本省实际")⟩
theorem rule_68bc4ca3ed03_1 (e : Evidence) :
    review check_68bc4ca3ed03_1 e = .allSupported ↔ aligned check_68bc4ca3ed03_1 e :=
  allSupported_iff check_68bc4ca3ed03_1 e
example : tests check_68bc4ca3ed03_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第一条（节选）　为了有效预防和扑救森林火灾，保障人民生命财产安全，保护森林资源，维护生态安全，根据《中华人民共和国森林法》、国务院《森林防火条例》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e9152350f818_1 : Rule :=
  ⟨"有效预防和扑救森林火灾", "保障人民生命财产安全", ["保护森林资源", "维护生态安全"], (some "根据《中华人民共和国森林法》、国务院《森林防火条例》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_e9152350f818_1 (e : Evidence) :
    review check_e9152350f818_1 e = .allSupported ↔ aligned check_e9152350f818_1 e :=
  allSupported_iff check_e9152350f818_1 e
example : tests check_e9152350f818_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第一条（节选）　为保护和改善环境，防治水污染，维护水生态，保障饮用水安全，维护公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》、《中华人民共和国水污染防治法》等有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_92329498e39f_1 : Rule :=
  ⟨"保护和改善环境", "防治水污染", ["维护水生态", "保障饮用水安全", "维护公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》、《中华人民共和国水污染防治法》等有关法律法规"), (some "结合本省实际")⟩
theorem rule_92329498e39f_1 (e : Evidence) :
    review check_92329498e39f_1 e = .allSupported ↔ aligned check_92329498e39f_1 e :=
  allSupported_iff check_92329498e39f_1 e
example : tests check_92329498e39f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文节选
第一条（节选）　为加强河道采砂管理，保障防洪、通航、供水和水工程安全，合理开发利用河砂资源，根据《中华人民共和国水法》、《中华人民共和国河道管理条例》、《中华人民共和国内河交通安全管理条例》等法律法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_b021d08ccdaf_1 : Rule :=
  ⟨"加强河道采砂管理", "保障防洪、通航、供水和水工程安全", ["合理开发利用河砂资源"], (some "根据《中华人民共和国水法》、《中华人民共和国河道管理条例》、《中华人民共和国内河交通安全管理条例》等法律法规"), (some "结合本省实际")⟩
theorem rule_b021d08ccdaf_1 (e : Evidence) :
    review check_b021d08ccdaf_1 e = .allSupported ↔ aligned check_b021d08ccdaf_1 e :=
  allSupported_iff check_b021d08ccdaf_1 e
example : tests check_b021d08ccdaf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省河长制湖长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af6005950846
原文节选
第一条（节选）　为加强河湖管理保护，保障河长制、湖长制实施，根据有关法律法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_74a952cfd2f9_1 : Rule :=
  ⟨"加强河湖管理保护", "保障河长制、湖长制实施", [], (some "根据有关法律法规"), (some "结合本省实际")⟩
theorem rule_74a952cfd2f9_1 (e : Evidence) :
    review check_74a952cfd2f9_1 e = .allSupported ↔ aligned check_74a952cfd2f9_1 e :=
  allSupported_iff check_74a952cfd2f9_1 e
example : tests check_74a952cfd2f9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第一条（节选）　为了加强沿海防护林的建设、管理和保护，改善沿海生态环境，促进经济和社会可持续发展，根据《中华人民共和国森林法》等有关法律、法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_8e65e8c1b75f_1 : Rule :=
  ⟨"加强沿海防护林的建设、管理和保护", "改善沿海生态环境", ["促进经济和社会可持续发展"], (some "根据《中华人民共和国森林法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_8e65e8c1b75f_1 (e : Evidence) :
    review check_8e65e8c1b75f_1 e = .allSupported ↔ aligned check_8e65e8c1b75f_1 e :=
  allSupported_iff check_8e65e8c1b75f_1 e
example : tests check_8e65e8c1b75f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007add41cf
原文节选
第一条（节选）　为了加强法制宣传教育，提高公民的法律素质和社会管理法治化水平，根据宪法和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5f1c1849c1ef_1 : Rule :=
  ⟨"加强法制宣传教育", "提高公民的法律素质和社会管理法治化水平", [], (some "根据宪法和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5f1c1849c1ef_1 (e : Evidence) :
    review check_5f1c1849c1ef_1 e = .allSupported ↔ aligned check_5f1c1849c1ef_1 e :=
  allSupported_iff check_5f1c1849c1ef_1 e
example : tests check_5f1c1849c1ef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省法律援助规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501819391cd4108f1
原文节选
第一条（节选）　为了规范和促进法律援助工作，保障公民和有关当事人的合法权益，维护社会公平正义，根据《中华人民共和国法律援助法》等法律、法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_0b01b1ab2899_1 : Rule :=
  ⟨"规范和促进法律援助工作", "保障公民和有关当事人的合法权益", ["维护社会公平正义"], (some "根据《中华人民共和国法律援助法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_0b01b1ab2899_1 (e : Evidence) :
    review check_0b01b1ab2899_1 e = .allSupported ↔ aligned check_0b01b1ab2899_1 e :=
  allSupported_iff check_0b01b1ab2899_1 e
example : tests check_0b01b1ab2899_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第一条（节选）　为了保护和改善海洋环境，防治海洋污染损害，维护海洋生态平衡，促进经济和社会可持续发展，根据《中华人民共和国海洋环境保护法》和有关法律、法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_cf28889c0d39_1 : Rule :=
  ⟨"保护和改善海洋环境", "防治海洋污染损害", ["维护海洋生态平衡", "促进经济和社会可持续发展"], (some "根据《中华人民共和国海洋环境保护法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_cf28889c0d39_1 (e : Evidence) :
    review check_cf28889c0d39_1 e = .allSupported ↔ aligned check_cf28889c0d39_1 e :=
  allSupported_iff check_cf28889c0d39_1 e
example : tests check_cf28889c0d39_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文节选
第一条（节选）　为了严格规范涉企行政检查，切实保护企业合法权益，营造稳定、公平、透明、可预期的营商环境，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ea681ae97780_1 : Rule :=
  ⟨"严格规范涉企行政检查", "切实保护企业合法权益", ["营造稳定、公平、透明、可预期的营商环境"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ea681ae97780_1 (e : Evidence) :
    review check_ea681ae97780_1 e = .allSupported ↔ aligned check_ea681ae97780_1 e :=
  allSupported_iff check_ea681ae97780_1 e
example : tests check_ea681ae97780_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省生态保护红线管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a8bc79664369
原文节选
第一条（节选）　为了加强生态保护红线管理，保障本省生态安全和生态环境质量，促进经济社会可持续发展，根据《中华人民共和国环境保护法》、《中华人民共和国海洋环境保护法》等法律、法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_5b94af03ea2b_1 : Rule :=
  ⟨"加强生态保护红线管理", "保障本省生态安全和生态环境质量", ["促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》、《中华人民共和国海洋环境保护法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_5b94af03ea2b_1 (e : Evidence) :
    review check_5b94af03ea2b_1 e = .allSupported ↔ aligned check_5b94af03ea2b_1 e :=
  allSupported_iff check_5b94af03ea2b_1 e
example : tests check_5b94af03ea2b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省生态保护补偿条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768950b6240a8f
原文节选
第一条（节选）　为了建立与海南自由贸易港相适应的生态保护补偿机制，保护和改善生态环境，促进国家生态文明试验区建设，推动经济社会可持续发展，根据《中华人民共和国环境保护法》等有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_edc8d98f497f_1 : Rule :=
  ⟨"建立与海南自由贸易港相适应的生态保护补偿机制", "保护和改善生态环境", ["促进国家生态文明试验区建设", "推动经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》等有关法律法规"), (some "结合本省实际")⟩
theorem rule_edc8d98f497f_1 (e : Evidence) :
    review check_edc8d98f497f_1 e = .allSupported ↔ aligned check_edc8d98f497f_1 e :=
  allSupported_iff check_edc8d98f497f_1 e
example : tests check_edc8d98f497f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省生态环境监测和评价规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a100e48d2506e
原文节选
第一条（节选）　为了规范生态环境监测和评价活动，提升生态环境治理水平，推进国家生态文明试验区建设，根据有关法律法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_764739cdae21_1 : Rule :=
  ⟨"规范生态环境监测和评价活动", "提升生态环境治理水平", ["推进国家生态文明试验区建设"], (some "根据有关法律法规"), (some "结合本省实际")⟩
theorem rule_764739cdae21_1 (e : Evidence) :
    review check_764739cdae21_1 e = .allSupported ↔ aligned check_764739cdae21_1 e :=
  allSupported_iff check_764739cdae21_1 e
example : tests check_764739cdae21_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第一条（节选）　为了规范电信设施建设，保障电信设施安全，维护电信用户和电信业务经营者的合法权益，根据《中华人民共和国电信条例》和其他有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9cae984094d0_1 : Rule :=
  ⟨"规范电信设施建设", "保障电信设施安全", ["维护电信用户和电信业务经营者的合法权益"], (some "根据《中华人民共和国电信条例》和其他有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_9cae984094d0_1 (e : Evidence) :
    review check_9cae984094d0_1 e = .allSupported ↔ aligned check_9cae984094d0_1 e :=
  allSupported_iff check_9cae984094d0_1 e
example : tests check_9cae984094d0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文节选
第一条（节选）　为了促进电力事业的发展，维护公共安全和供用电秩序，保护电力投资者、经营者、使用者的合法权益，根据《中华人民共和国电力法》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b939f600d908_1 : Rule :=
  ⟨"促进电力事业的发展", "维护公共安全和供用电秩序", ["保护电力投资者、经营者、使用者的合法权益"], (some "根据《中华人民共和国电力法》等法律法规"), (some "结合本省实际")⟩
theorem rule_b939f600d908_1 (e : Evidence) :
    review check_b939f600d908_1 e = .allSupported ↔ aligned check_b939f600d908_1 e :=
  allSupported_iff check_b939f600d908_1 e
example : tests check_b939f600d908_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第一条（节选）　为加强矿产资源的勘查、开采和保护，促进我省矿产资源开发利用与环境保护协调、可持续发展，根据《中华人民共和国矿产资源法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_06c0be1e6aae_1 : Rule :=
  ⟨"加强矿产资源的勘查、开采和保护", "促进我省矿产资源开发利用与环境保护协调、可持续发展", [], (some "根据《中华人民共和国矿产资源法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_06c0be1e6aae_1 (e : Evidence) :
    review check_06c0be1e6aae_1 e = .allSupported ↔ aligned check_06c0be1e6aae_1 e :=
  allSupported_iff check_06c0be1e6aae_1 e
example : tests check_06c0be1e6aae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e9ee24efe
原文节选
第一条（节选）　为保障各级科学技术协会（以下简称科协）依法开展活动，发挥科协在社会主义现代化建设事业中的作用，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6ad3129aa173_1 : Rule :=
  ⟨"保障各级科学技术协会（以下简称科协）依法开展活动", "发挥科协在社会主义现代化建设事业中的作用", [], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_6ad3129aa173_1 (e : Evidence) :
    review check_6ad3129aa173_1 e = .allSupported ↔ aligned check_6ad3129aa173_1 e :=
  allSupported_iff check_6ad3129aa173_1 e
example : tests check_6ad3129aa173_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdea0d1276e9b
原文节选
第一条（节选）　为了加强税收征收管理，保障税收收入，保护纳税人的合法权益，促进经济和社会发展，根据《中华人民共和国税收征收管理法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4aad6caace83_1 : Rule :=
  ⟨"加强税收征收管理", "保障税收收入", ["保护纳税人的合法权益", "促进经济和社会发展"], (some "根据《中华人民共和国税收征收管理法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_4aad6caace83_1 (e : Evidence) :
    review check_4aad6caace83_1 e = .allSupported ↔ aligned check_4aad6caace83_1 e :=
  allSupported_iff check_4aad6caace83_1 e
example : tests check_4aad6caace83_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文节选
第一条（节选）　为了促进海南省红十字事业发展，保障红十字会依法履行职责，根据《中华人民共和国红十字会法》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_71b23470f524_1 : Rule :=
  ⟨"促进海南省红十字事业发展", "保障红十字会依法履行职责", [], (some "根据《中华人民共和国红十字会法》"), (some "结合本省实际")⟩
theorem rule_71b23470f524_1 (e : Evidence) :
    review check_71b23470f524_1 e = .allSupported ↔ aligned check_71b23470f524_1 e :=
  allSupported_iff check_71b23470f524_1 e
example : tests check_71b23470f524_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省统计管理规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501898c6d8d2e6e91
原文节选
第一条（节选）　为了加强统计管理，保障统计资料的真实性、准确性、完整性和及时性，发挥统计在经济和社会发展中的重要作用，根据《中华人民共和国统计法》和《中华人民共和国统计法实施条例》等有关法律、行政法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_e80af3bbafce_1 : Rule :=
  ⟨"加强统计管理", "保障统计资料的真实性、准确性、完整性和及时性", ["发挥统计在经济和社会发展中的重要作用"], (some "根据《中华人民共和国统计法》和《中华人民共和国统计法实施条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e80af3bbafce_1 (e : Evidence) :
    review check_e80af3bbafce_1 e = .allSupported ↔ aligned check_e80af3bbafce_1 e :=
  allSupported_iff check_e80af3bbafce_1 e
example : tests check_e80af3bbafce_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省综合行政执法条例（试行）》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90a16f742f43
原文节选
第一条（节选）　为了推进综合行政执法工作，促进严格规范公正文明执法，保护公民、法人和其他组织的合法权益，根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bd65ed9b2f8e_1 : Rule :=
  ⟨"推进综合行政执法工作", "促进严格规范公正文明执法", ["保护公民、法人和其他组织的合法权益"], (some "根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等法律法规"), (some "结合本省实际")⟩
theorem rule_bd65ed9b2f8e_1 (e : Evidence) :
    review check_bd65ed9b2f8e_1 e = .allSupported ↔ aligned check_bd65ed9b2f8e_1 e :=
  allSupported_iff check_bd65ed9b2f8e_1 e
example : tests check_bd65ed9b2f8e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d94119de11c9e
原文节选
第一条（节选）　为规范优化网格化服务管理，提升网格精准化管理和精细化服务水平，推进社会治理体系和治理能力现代化，根据有关法律、法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_60bfad2c2212_1 : Rule :=
  ⟨"规范优化网格化服务管理", "提升网格精准化管理和精细化服务水平", ["推进社会治理体系和治理能力现代化"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_60bfad2c2212_1 (e : Evidence) :
    review check_60bfad2c2212_1 e = .allSupported ↔ aligned check_60bfad2c2212_1 e :=
  allSupported_iff check_60bfad2c2212_1 e
example : tests check_60bfad2c2212_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第一条（节选）　为了加强自然保护区的建设和管理，保护自然环境和自然资源，维护生态平衡，根据《中华人民共和国环境保护法》《中华人民共和国自然保护区条例》等法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_91fccf5c65b4_1 : Rule :=
  ⟨"加强自然保护区的建设和管理", "保护自然环境和自然资源", ["维护生态平衡"], (some "根据《中华人民共和国环境保护法》《中华人民共和国自然保护区条例》等法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_91fccf5c65b4_1 (e : Evidence) :
    review check_91fccf5c65b4_1 e = .allSupported ↔ aligned check_91fccf5c65b4_1 e :=
  allSupported_iff check_91fccf5c65b4_1 e
example : tests check_91fccf5c65b4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第一条（节选）　为了加强船舶污染防治，支持航运业绿色低碳发展，保护生态环境，推进生态文明建设，促进经济社会高质量发展，根据生态环境保护有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3ea86ae5dc84_1 : Rule :=
  ⟨"加强船舶污染防治", "支持航运业绿色低碳发展", ["保护生态环境", "推进生态文明建设", "促进经济社会高质量发展"], (some "根据生态环境保护有关法律法规"), (some "结合本省实际")⟩
theorem rule_3ea86ae5dc84_1 (e : Evidence) :
    review check_3ea86ae5dc84_1 e = .allSupported ↔ aligned check_3ea86ae5dc84_1 e :=
  allSupported_iff check_3ea86ae5dc84_1 e
example : tests check_3ea86ae5dc84_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文节选
第一条（节选）　为了推动全社会节约能源，提高能源利用效率，保护和改善环境，促进经济社会全面协调可持续发展，根据《中华人民共和国节约能源法》等有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2eb23fab9946_1 : Rule :=
  ⟨"推动全社会节约能源", "提高能源利用效率", ["保护和改善环境", "促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国节约能源法》等有关法律法规"), (some "结合本省实际")⟩
theorem rule_2eb23fab9946_1 (e : Evidence) :
    review check_2eb23fab9946_1 e = .allSupported ↔ aligned check_2eb23fab9946_1 e :=
  allSupported_iff check_2eb23fab9946_1 e
example : tests check_2eb23fab9946_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第一条（节选）　为了加强计量监督管理，保证国家计量单位制的统一和量值准确可靠，维护国家利益和消费者、经营者的合法权益，促进海南省经济和社会的发展，根据国家有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_80853f44d315_1 : Rule :=
  ⟨"加强计量监督管理", "保证国家计量单位制的统一和量值准确可靠", ["维护国家利益和消费者、经营者的合法权益", "促进海南省经济和社会的发展"], (some "根据国家有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_80853f44d315_1 (e : Evidence) :
    review check_80853f44d315_1 e = .allSupported ↔ aligned check_80853f44d315_1 e :=
  allSupported_iff check_80853f44d315_1 e
example : tests check_80853f44d315_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第一条（节选）　为保障邮政普遍服务，规范邮政市场秩序，保护邮政通信与信息安全，维护用户、邮政企业和快递企业的合法权益，促进邮政业健康发展，根据《中华人民共和国邮政法》等法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_54f7ec134c97_1 : Rule :=
  ⟨"保障邮政普遍服务", "规范邮政市场秩序", ["保护邮政通信与信息安全", "维护用户、邮政企业和快递企业的合法权益", "促进邮政业健康发展"], (some "根据《中华人民共和国邮政法》等法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_54f7ec134c97_1 (e : Evidence) :
    review check_54f7ec134c97_1 e = .allSupported ↔ aligned check_54f7ec134c97_1 e :=
  allSupported_iff check_54f7ec134c97_1 e
example : tests check_54f7ec134c97_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第一条（节选）　为了加强铁路安全管理，保障铁路运输安全和畅通，保护人民生命财产安全，根据《中华人民共和国铁路法》《铁路安全管理条例》等法律、法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_bdadb3aadfc6_1 : Rule :=
  ⟨"加强铁路安全管理", "保障铁路运输安全和畅通", ["保护人民生命财产安全"], (some "根据《中华人民共和国铁路法》《铁路安全管理条例》等法律、法规"), (some "结合本省实际")⟩
theorem rule_bdadb3aadfc6_1 (e : Evidence) :
    review check_bdadb3aadfc6_1 e = .allSupported ↔ aligned check_bdadb3aadfc6_1 e :=
  allSupported_iff check_bdadb3aadfc6_1 e
example : tests check_bdadb3aadfc6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第一条（节选）　为了规范、促进和保障集体合同制度的实施，明确集体合同双方当事人的权利和义务，维护劳动者的合法权益，构建和谐稳定的劳动关系，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》和《中华人民共和国工会法》等法律、行政法规的有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c4ae13643224_1 : Rule :=
  ⟨"规范、促进和保障集体合同制度的实施", "明确集体合同双方当事人的权利和义务", ["维护劳动者的合法权益", "构建和谐稳定的劳动关系"], (some "根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》和《中华人民共和国工会法》等法律、行政法规的有关规定"), (some "结合本省实际")⟩
theorem rule_c4ae13643224_1 (e : Evidence) :
    review check_c4ae13643224_1 e = .allSupported ↔ aligned check_c4ae13643224_1 e :=
  allSupported_iff check_c4ae13643224_1 e
example : tests check_c4ae13643224_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省非物质文化遗产规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a482b7ce3455
原文节选
第一条（节选）　为了加强非物质文化遗产保护，传承海南历史文脉，弘扬中华优秀传统文化，根据《中华人民共和国非物质文化遗产法》，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_bd265aa28a01_1 : Rule :=
  ⟨"加强非物质文化遗产保护", "传承海南历史文脉", ["弘扬中华优秀传统文化"], (some "根据《中华人民共和国非物质文化遗产法》"), (some "结合本省实际")⟩
theorem rule_bd265aa28a01_1 (e : Evidence) :
    review check_bd265aa28a01_1 e = .allSupported ↔ aligned check_bd265aa28a01_1 e :=
  allSupported_iff check_bd265aa28a01_1 e
example : tests check_bd265aa28a01_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南省预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f882b2f2a2b
原文节选
第一条（节选）　为了预防中小学生溺水事故发生，保障中小学生生命安全，结合本省实际，制定本规定。
并列立法目的及地方背景
-/
def check_9eab14b58129_1 : Rule :=
  ⟨"预防中小学生溺水事故发生", "保障中小学生生命安全", [], none, (some "结合本省实际")⟩
theorem rule_9eab14b58129_1 (e : Evidence) :
    review check_9eab14b58129_1 e = .allSupported ↔ aligned check_9eab14b58129_1 e :=
  allSupported_iff check_9eab14b58129_1 e
example : tests check_9eab14b58129_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第一条（节选）　为加强饮用水水源保护，保障饮用水安全，维护公众身体健康和生命安全，促进经济社会全面协调可持续发展，根据《中华人民共和国水污染防治法》、《中华人民共和国水法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b5843ebd5bd0_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全", ["维护公众身体健康和生命安全", "促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国水污染防治法》、《中华人民共和国水法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b5843ebd5bd0_1 (e : Evidence) :
    review check_b5843ebd5bd0_1 e = .allSupported ↔ aligned check_b5843ebd5bd0_1 e :=
  allSupported_iff check_b5843ebd5bd0_1 e
example : tests check_b5843ebd5bd0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第一条（节选）　为提升海南自由贸易港国际船舶检验、登记、营运等活动的便利化和服务保障水平，促进海运业及相关产业发展，根据《中华人民共和国海上交通安全法》《中华人民共和国船舶登记条例》等有关法律、法规，结合海南自由贸易港实际，制定本条例。
并列立法目的与制定依据
-/
def check_b4a055744cc3_1 : Rule :=
  ⟨"提升海南自由贸易港国际船舶检验、登记、营运等活动的便利化和服务保障水平", "促进海运业及相关产业发展", [], (some "根据《中华人民共和国海上交通安全法》《中华人民共和国船舶登记条例》等有关法律、法规"), (some "结合海南自由贸易港实际")⟩
theorem rule_b4a055744cc3_1 (e : Evidence) :
    review check_b4a055744cc3_1 e = .allSupported ↔ aligned check_b4a055744cc3_1 e :=
  allSupported_iff check_b4a055744cc3_1 e
example : tests check_b4a055744cc3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
