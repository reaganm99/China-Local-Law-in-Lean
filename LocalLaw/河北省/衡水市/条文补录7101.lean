import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第一条（节选）　为了积极应对人口老龄化，健全养老服务体系，规范养老服务工作，满足老年人多样化、多层次养老服务需求，促进养老服务业高质量发展，根据《中华人民共和国老年人权益保障法》、《河北省养老服务条例》、《河北省居家养老服务条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_43f60a68e5f4_1 : Rule :=
  ⟨"积极应对人口老龄化", "健全养老服务体系", ["规范养老服务工作", "满足老年人多样化、多层次养老服务需求", "促进养老服务业高质量发展"], (some "根据《中华人民共和国老年人权益保障法》、《河北省养老服务条例》、《河北省居家养老服务条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_43f60a68e5f4_1 (e : Evidence) :
    review check_43f60a68e5f4_1 e = .allSupported ↔ aligned check_43f60a68e5f4_1 e :=
  allSupported_iff check_43f60a68e5f4_1 e
example : tests check_43f60a68e5f4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第一条（节选）　为了加强地下水保护和管理，防治地下水超采和污染，保障地下水质量和可持续利用，推进生态文明建设，根据《中华人民共和国水法》、《中华人民共和国水污染防治法》、《地下水管理条例》和《河北省地下水管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c03a27a1bde6_1 : Rule :=
  ⟨"加强地下水保护和管理", "防治地下水超采和污染", ["保障地下水质量和可持续利用", "推进生态文明建设"], (some "根据《中华人民共和国水法》、《中华人民共和国水污染防治法》、《地下水管理条例》和《河北省地下水管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c03a27a1bde6_1 (e : Evidence) :
    review check_c03a27a1bde6_1 e = .allSupported ↔ aligned check_c03a27a1bde6_1 e :=
  allSupported_iff check_c03a27a1bde6_1 e
example : tests check_c03a27a1bde6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第一条（节选）　为了规范城市供水用水管理，保障城市供水用水安全，维护供水用水双方合法权益，根据《中华人民共和国水法》《城市供水条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_08883c70dd4b_1 : Rule :=
  ⟨"规范城市供水用水管理", "保障城市供水用水安全", ["维护供水用水双方合法权益"], (some "根据《中华人民共和国水法》《城市供水条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_08883c70dd4b_1 (e : Evidence) :
    review check_08883c70dd4b_1 e = .allSupported ↔ aligned check_08883c70dd4b_1 e :=
  allSupported_iff check_08883c70dd4b_1 e
example : tests check_08883c70dd4b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衡水市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8ee713a1429
原文节选
第一条（节选）　为了保护和改善生态环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《河北省大气污染防治条例》等有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_9eefe054f758_1 : Rule :=
  ⟨"保护和改善生态环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《河北省大气污染防治条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_9eefe054f758_1 (e : Evidence) :
    review check_9eefe054f758_1 e = .allSupported ↔ aligned check_9eefe054f758_1 e :=
  allSupported_iff check_9eefe054f758_1 e
example : tests check_9eefe054f758_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衡水市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1
原文节选
第一条（节选）　为了规范快递服务，加强对快递业的监督管理，保障快递安全，保护快递用户、经营快递业务的企业（以下简称快递经营企业）及其从业人员等各方主体合法权益，促进快递业健康发展，根据《中华人民共和国邮政法》《快递暂行条例》《河北省邮政条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fcc82348d1ae_1 : Rule :=
  ⟨"规范快递服务", "加强对快递业的监督管理", ["保障快递安全", "保护快递用户、经营快递业务的企业（以下简称快递经营企业）及其从业人员等各方主体合法权益", "促进快递业健康发展"], (some "根据《中华人民共和国邮政法》《快递暂行条例》《河北省邮政条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_fcc82348d1ae_1 (e : Evidence) :
    review check_fcc82348d1ae_1 e = .allSupported ↔ aligned check_fcc82348d1ae_1 e :=
  allSupported_iff check_fcc82348d1ae_1 e
example : tests check_fcc82348d1ae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第一条（节选）　为了推进海绵城市建设，规范海绵城市建设管理，增强城市防涝能力，保护和改善城市生态环境，促进人与自然和谐共生，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a9f786702985_1 : Rule :=
  ⟨"推进海绵城市建设", "规范海绵城市建设管理", ["增强城市防涝能力", "保护和改善城市生态环境", "促进人与自然和谐共生"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a9f786702985_1 (e : Evidence) :
    review check_a9f786702985_1 e = .allSupported ↔ aligned check_a9f786702985_1 e :=
  allSupported_iff check_a9f786702985_1 e
example : tests check_a9f786702985_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
原文节选
第一条（节选）　为了推动生态环境教育，增强公民生态环境保护意识，促进生态文明建设，根据《中华人民共和国环境保护法》《中华人民共和国教育法》和《河北省环境保护公众参与条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_64c2593cbcf4_1 : Rule :=
  ⟨"推动生态环境教育", "增强公民生态环境保护意识", ["促进生态文明建设"], (some "根据《中华人民共和国环境保护法》《中华人民共和国教育法》和《河北省环境保护公众参与条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_64c2593cbcf4_1 (e : Evidence) :
    review check_64c2593cbcf4_1 e = .allSupported ↔ aligned check_64c2593cbcf4_1 e :=
  allSupported_iff check_64c2593cbcf4_1 e
example : tests check_64c2593cbcf4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少电梯安全事故，保障人身和财产安全，根据《中华人民共和国安全生产法》、《中华人民共和国特种设备安全法》、《特种设备安全监察条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3c3275fb22f5_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少电梯安全事故", ["保障人身和财产安全"], (some "根据《中华人民共和国安全生产法》、《中华人民共和国特种设备安全法》、《特种设备安全监察条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_3c3275fb22f5_1 (e : Evidence) :
    review check_3c3275fb22f5_1 e = .allSupported ↔ aligned check_3c3275fb22f5_1 e :=
  allSupported_iff check_3c3275fb22f5_1 e
example : tests check_3c3275fb22f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第一条（节选）　为了加强节约用水管理，提高用水效率，遏制地下水超采，实现地下水位持续回升和水资源可持续利用，保护和改善生态环境，保障经济社会可持续发展，根据《中华人民共和国水法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3c866d3e024b_1 : Rule :=
  ⟨"加强节约用水管理", "提高用水效率", ["遏制地下水超采", "实现地下水位持续回升和水资源可持续利用", "保护和改善生态环境", "保障经济社会可持续发展"], (some "根据《中华人民共和国水法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3c866d3e024b_1 (e : Evidence) :
    review check_3c866d3e024b_1 e = .allSupported ↔ aligned check_3c866d3e024b_1 e :=
  allSupported_iff check_3c866d3e024b_1 e
example : tests check_3c866d3e024b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文节选
第一条（节选）　为了加强非物质文化遗产保护、保存工作，传承与发展中华民族优秀传统文化，根据《中华人民共和国非物质文化遗产法》《河北省非物质文化遗产条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_21ca395ce06e_1 : Rule :=
  ⟨"加强非物质文化遗产保护、保存工作", "传承与发展中华民族优秀传统文化", [], (some "根据《中华人民共和国非物质文化遗产法》《河北省非物质文化遗产条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_21ca395ce06e_1 (e : Evidence) :
    review check_21ca395ce06e_1 e = .allSupported ↔ aligned check_21ca395ce06e_1 e :=
  allSupported_iff check_21ca395ce06e_1 e
example : tests check_21ca395ce06e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
原文节选
第一条（节选）　为了保护和改善衡水湖水质，防治水污染，保护衡水湖水生态，推进生态文明建设，促进衡水市经济社会全面协调可持续发展，根据《中华人民共和国水污染防治法》《中华人民共和国自然保护区条例》《河北省湿地保护条例》《河北省水污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d15d64d8fec7_1 : Rule :=
  ⟨"保护和改善衡水湖水质", "防治水污染", ["保护衡水湖水生态", "推进生态文明建设", "促进衡水市经济社会全面协调可持续发展"], (some "根据《中华人民共和国水污染防治法》《中华人民共和国自然保护区条例》《河北省湿地保护条例》《河北省水污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d15d64d8fec7_1 (e : Evidence) :
    review check_d15d64d8fec7_1 e = .allSupported ↔ aligned check_d15d64d8fec7_1 e :=
  allSupported_iff check_d15d64d8fec7_1 e
example : tests check_d15d64d8fec7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
