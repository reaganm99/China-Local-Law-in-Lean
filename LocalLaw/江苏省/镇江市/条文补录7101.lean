import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第一条（节选）　为了规范住宅物业管理活动，维护住宅物业管理各方合法权益，营造良好居住环境，促进和谐社区建设，根据《中华人民共和国民法典》、国务院《物业管理条例》和《江苏省物业管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d7f796a17a9e_1 : Rule :=
  ⟨"规范住宅物业管理活动", "维护住宅物业管理各方合法权益", ["营造良好居住环境", "促进和谐社区建设"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和《江苏省物业管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_d7f796a17a9e_1 (e : Evidence) :
    review check_d7f796a17a9e_1 e = .allSupported ↔ aligned check_d7f796a17a9e_1 e :=
  allSupported_iff check_d7f796a17a9e_1 e
example : tests check_d7f796a17a9e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第一条（节选）　为了促进农村公路事业发展，落实乡村振兴战略，根据《中华人民共和国公路法》《江苏省公路条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_55469f52a95f_1 : Rule :=
  ⟨"促进农村公路事业发展", "落实乡村振兴战略", [], (some "根据《中华人民共和国公路法》《江苏省公路条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_55469f52a95f_1 (e : Evidence) :
    review check_55469f52a95f_1 e = .allSupported ↔ aligned check_55469f52a95f_1 e :=
  allSupported_iff check_55469f52a95f_1 e
example : tests check_55469f52a95f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文节选
第一条（节选）　为了规范农贸市场建设和管理，维护农贸市场经营秩序，促进农贸市场健康发展，更好满足人民群众生活需要，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2b7ce37ec522_1 : Rule :=
  ⟨"规范农贸市场建设和管理", "维护农贸市场经营秩序", ["促进农贸市场健康发展", "更好满足人民群众生活需要"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2b7ce37ec522_1 (e : Evidence) :
    review check_2b7ce37ec522_1 e = .allSupported ↔ aligned check_2b7ce37ec522_1 e :=
  allSupported_iff check_2b7ce37ec522_1 e
example : tests check_2b7ce37ec522_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥地方立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《江苏省制定和批准地方性法规条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a006f5967c82_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥地方立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《江苏省制定和批准地方性法规条例》"), (some "结合本市实际")⟩
theorem rule_a006f5967c82_1 (e : Evidence) :
    review check_a006f5967c82_1 e = .allSupported ↔ aligned check_a006f5967c82_1 e :=
  allSupported_iff check_a006f5967c82_1 e
example : tests check_a006f5967c82_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《镇江市城乡网格化社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a57021fd83182
原文节选
第一条（节选）　为了规范城乡网格化社会治理工作，健全城乡基层治理体系，完善社会治理制度，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_93acef6c4369_1 : Rule :=
  ⟨"规范城乡网格化社会治理工作", "健全城乡基层治理体系", ["完善社会治理制度"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_93acef6c4369_1 (e : Evidence) :
    review check_93acef6c4369_1 e = .allSupported ↔ aligned check_93acef6c4369_1 e :=
  allSupported_iff check_93acef6c4369_1 e
example : tests check_93acef6c4369_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第一条（节选）　为了加强山体保护和管理，维护和改善生态环境，促进人与自然和谐发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f497d4000a5c_1 : Rule :=
  ⟨"加强山体保护和管理", "维护和改善生态环境", ["促进人与自然和谐发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_f497d4000a5c_1 (e : Evidence) :
    review check_f497d4000a5c_1 e = .allSupported ↔ aligned check_f497d4000a5c_1 e :=
  allSupported_iff check_f497d4000a5c_1 e
example : tests check_f497d4000a5c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《镇江市工业固体废物管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f3220c0f51
原文节选
第一条（节选）　为了加强工业固体废物管理，防治污染环境，保障公众健康，推进生态文明建设，节约和合理利用资源，推动绿色低碳发展，根据《中华人民共和国生态环境法典》、《江苏省生态环境保护条例》、《江苏省固体废物污染环境防治条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_422cbb0e73f5_1 : Rule :=
  ⟨"加强工业固体废物管理", "防治污染环境", ["保障公众健康", "推进生态文明建设", "节约和合理利用资源", "推动绿色低碳发展"], (some "根据《中华人民共和国生态环境法典》、《江苏省生态环境保护条例》、《江苏省固体废物污染环境防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_422cbb0e73f5_1 (e : Evidence) :
    review check_422cbb0e73f5_1 e = .allSupported ↔ aligned check_422cbb0e73f5_1 e :=
  allSupported_iff check_422cbb0e73f5_1 e
example : tests check_422cbb0e73f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第一条（节选）　为了加强房屋安全管理，保障公民、法人和其他组织的人身、财产安全，维护公共安全和公众利益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c5fafa6f8ab2_1 : Rule :=
  ⟨"加强房屋安全管理", "保障公民、法人和其他组织的人身、财产安全", ["维护公共安全和公众利益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c5fafa6f8ab2_1 (e : Evidence) :
    review check_c5fafa6f8ab2_1 e = .allSupported ↔ aligned check_c5fafa6f8ab2_1 e :=
  allSupported_iff check_c5fafa6f8ab2_1 e
example : tests check_c5fafa6f8ab2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《镇江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f1d7c92963
原文节选
第一条（节选）　为了有效防治扬尘污染，保护和改善大气环境，保障公众健康，推进生态文明和美丽镇江建设，根据《中华人民共和国生态环境法典》、《江苏省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1e7b3b9168d1_1 : Rule :=
  ⟨"有效防治扬尘污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明和美丽镇江建设"], (some "根据《中华人民共和国生态环境法典》、《江苏省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1e7b3b9168d1_1 (e : Evidence) :
    review check_1e7b3b9168d1_1 e = .allSupported ↔ aligned check_1e7b3b9168d1_1 e :=
  allSupported_iff check_1e7b3b9168d1_1 e
example : tests check_1e7b3b9168d1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《镇江市未成年残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4ca28204eb2
原文节选
第一条（节选）　为了维护未成年残疾人合法权益，保障未成年残疾人健康成长，根据《中华人民共和国残疾人保障法》《中华人民共和国未成年人保护法》《江苏省残疾人保障条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_f7c25936246c_1 : Rule :=
  ⟨"维护未成年残疾人合法权益", "保障未成年残疾人健康成长", [], (some "根据《中华人民共和国残疾人保障法》《中华人民共和国未成年人保护法》《江苏省残疾人保障条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f7c25936246c_1 (e : Evidence) :
    review check_f7c25936246c_1 e = .allSupported ↔ aligned check_f7c25936246c_1 e :=
  allSupported_iff check_f7c25936246c_1 e
example : tests check_f7c25936246c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《镇江市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f24c26360c
原文节选
第一条（节选）　为了加强河道管理，保障防洪、抗旱和供水安全，改善河道生态环境，维护河道岸线资源，推进幸福河湖建设，发挥河道综合效益，根据《中华人民共和国生态环境法典》、《中华人民共和国河道管理条例》、《江苏省河道管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1fdde00d4b74_1 : Rule :=
  ⟨"加强河道管理", "保障防洪、抗旱和供水安全", ["改善河道生态环境", "维护河道岸线资源", "推进幸福河湖建设", "发挥河道综合效益"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国河道管理条例》、《江苏省河道管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1fdde00d4b74_1 (e : Evidence) :
    review check_1fdde00d4b74_1 e = .allSupported ↔ aligned check_1fdde00d4b74_1 e :=
  allSupported_iff check_1fdde00d4b74_1 e
example : tests check_1fdde00d4b74_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保障人身、财产安全，维护公共安全，根据《中华人民共和国消防法》、《江苏省消防条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5f98bc38da1f_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保障人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《江苏省消防条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5f98bc38da1f_1 (e : Evidence) :
    review check_5f98bc38da1f_1 e = .allSupported ↔ aligned check_5f98bc38da1f_1 e :=
  allSupported_iff check_5f98bc38da1f_1 e
example : tests check_5f98bc38da1f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文节选
第一条（节选）　为了加强电梯安全管理，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《江苏省特种设备安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e68a25aa4d11_1 : Rule :=
  ⟨"加强电梯安全管理", "保障人身和财产安全", [], (some "根据《中华人民共和国特种设备安全法》《江苏省特种设备安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e68a25aa4d11_1 (e : Evidence) :
    review check_e68a25aa4d11_1 e = .allSupported ↔ aligned check_e68a25aa4d11_1 e :=
  allSupported_iff check_e68a25aa4d11_1 e
example : tests check_e68a25aa4d11_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文节选
第一条（节选）　为了加强对金山焦山北固山南山风景名胜区的管理，有效保护和合理开发利用风景名胜资源，根据国务院《风景名胜区条例》、《江苏省风景名胜区管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_16454eef4f5d_1 : Rule :=
  ⟨"加强对金山焦山北固山南山风景名胜区的管理", "有效保护和合理开发利用风景名胜资源", [], (some "根据国务院《风景名胜区条例》、《江苏省风景名胜区管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_16454eef4f5d_1 (e : Evidence) :
    review check_16454eef4f5d_1 e = .allSupported ↔ aligned check_16454eef4f5d_1 e :=
  allSupported_iff check_16454eef4f5d_1 e
example : tests check_16454eef4f5d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文节选
第一条（节选）　为了加强长江岸线资源保护，提高长江岸线资源利用的综合效益，保障经济、社会和生态的可持续发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6e25e1714a0c_1 : Rule :=
  ⟨"加强长江岸线资源保护", "提高长江岸线资源利用的综合效益", ["保障经济、社会和生态的可持续发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6e25e1714a0c_1 (e : Evidence) :
    review check_6e25e1714a0c_1 e = .allSupported ↔ aligned check_6e25e1714a0c_1 e :=
  allSupported_iff check_6e25e1714a0c_1 e
example : tests check_6e25e1714a0c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文节选
第一条（节选）　为了保护镇江香醋的品牌和工艺特色，继承和弘扬镇江香醋文化，促进镇江香醋产业持续健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f257aa95d353_1 : Rule :=
  ⟨"保护镇江香醋的品牌和工艺特色", "继承和弘扬镇江香醋文化", ["促进镇江香醋产业持续健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f257aa95d353_1 (e : Evidence) :
    review check_f257aa95d353_1 e = .allSupported ↔ aligned check_f257aa95d353_1 e :=
  allSupported_iff check_f257aa95d353_1 e
example : tests check_f257aa95d353_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
