import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第一条（节选）　为了加强机动车和非机动车停车管理，促进停车设施规划、建设，规范停车秩序，推动智慧停车发展，提升停车服务水平，根据《中华人民共和国道路交通安全法》《江苏省道路交通安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_03b784ddc9c4_1 : Rule :=
  ⟨"加强机动车和非机动车停车管理", "促进停车设施规划、建设", ["规范停车秩序", "推动智慧停车发展", "提升停车服务水平"], (some "根据《中华人民共和国道路交通安全法》《江苏省道路交通安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_03b784ddc9c4_1 (e : Evidence) :
    review check_03b784ddc9c4_1 e = .allSupported ↔ aligned check_03b784ddc9c4_1 e :=
  allSupported_iff check_03b784ddc9c4_1 e
example : tests check_03b784ddc9c4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第一条（节选）　为了加快推进农作物秸秆（以下简称秸秆）综合利用，提高资源利用效率，保护生态环境，维护公共安全，促进绿色发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d2944538e56a_1 : Rule :=
  ⟨"加快推进农作物秸秆（以下简称秸秆）综合利用", "提高资源利用效率", ["保护生态环境", "维护公共安全", "促进绿色发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d2944538e56a_1 (e : Evidence) :
    review check_d2944538e56a_1 e = .allSupported ↔ aligned check_d2944538e56a_1 e :=
  allSupported_iff check_d2944538e56a_1 e
example : tests check_d2944538e56a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会制定地方性法规的活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》及其他有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3cc0e546483a_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会制定地方性法规的活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》及其他有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_3cc0e546483a_1 (e : Evidence) :
    review check_3cc0e546483a_1 e = .allSupported ↔ aligned check_3cc0e546483a_1 e :=
  allSupported_iff check_3cc0e546483a_1 e
example : tests check_3cc0e546483a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第一条（节选）　为了加强城乡规划管理，统筹协调城乡空间布局，优化人居环境，保护历史文化和生态资源，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》《江苏省城乡规划条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_28c886dec12c_1 : Rule :=
  ⟨"加强城乡规划管理", "统筹协调城乡空间布局", ["优化人居环境", "保护历史文化和生态资源", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》《江苏省城乡规划条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_28c886dec12c_1 (e : Evidence) :
    review check_28c886dec12c_1 e = .allSupported ↔ aligned check_28c886dec12c_1 e :=
  allSupported_iff check_28c886dec12c_1 e
example : tests check_28c886dec12c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会高质量发展，根据《中华人民共和国安全生产法》《江苏省安全生产条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0919c8706069_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会高质量发展"], (some "根据《中华人民共和国安全生产法》《江苏省安全生产条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0919c8706069_1 (e : Evidence) :
    review check_0919c8706069_1 e = .allSupported ↔ aligned check_0919c8706069_1 e :=
  allSupported_iff check_0919c8706069_1 e
example : tests check_0919c8706069_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文节选
第一条（节选）　为了有效防治扬尘污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7cea6337b33b_1 : Rule :=
  ⟨"有效防治扬尘污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7cea6337b33b_1 (e : Evidence) :
    review check_7cea6337b33b_1 e = .allSupported ↔ aligned check_7cea6337b33b_1 e :=
  allSupported_iff check_7cea6337b33b_1 e
example : tests check_7cea6337b33b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第一条（节选）　为了加强排水管理，改善水环境质量，保障公民生命财产安全和公共安全，促进绿色盐城和国际湿地城市建设，根据《中华人民共和国生态环境法典》和国务院《城镇排水与污水处理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3f62efd9da1e_1 : Rule :=
  ⟨"加强排水管理", "改善水环境质量", ["保障公民生命财产安全和公共安全", "促进绿色盐城和国际湿地城市建设"], (some "根据《中华人民共和国生态环境法典》和国务院《城镇排水与污水处理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_3f62efd9da1e_1 (e : Evidence) :
    review check_3f62efd9da1e_1 e = .allSupported ↔ aligned check_3f62efd9da1e_1 e :=
  allSupported_iff check_3f62efd9da1e_1 e
example : tests check_3f62efd9da1e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第一条（节选）　为了促进旅游业高质量发展，满足多样化、多层次旅游消费需求，发展全域旅游，建设中国生态湿地特色旅游目的地和旅游康养基地，根据《中华人民共和国旅游法》《江苏省旅游条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_823df23ae0bf_1 : Rule :=
  ⟨"促进旅游业高质量发展", "满足多样化、多层次旅游消费需求", ["发展全域旅游", "建设中国生态湿地特色旅游目的地和旅游康养基地"], (some "根据《中华人民共和国旅游法》《江苏省旅游条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_823df23ae0bf_1 (e : Evidence) :
    review check_823df23ae0bf_1 e = .allSupported ↔ aligned check_823df23ae0bf_1 e :=
  allSupported_iff check_823df23ae0bf_1 e
example : tests check_823df23ae0bf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第一条（节选）　为了维护残疾人的合法权益，完善残疾人社会保障制度和关爱服务体系，保障残疾人平等地充分参与社会生活，促进残疾人事业全面发展，根据《中华人民共和国残疾人保障法》、《江苏省残疾人保障条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2b8fd40a3316_1 : Rule :=
  ⟨"维护残疾人的合法权益", "完善残疾人社会保障制度和关爱服务体系", ["保障残疾人平等地充分参与社会生活", "促进残疾人事业全面发展"], (some "根据《中华人民共和国残疾人保障法》、《江苏省残疾人保障条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_2b8fd40a3316_1 (e : Evidence) :
    review check_2b8fd40a3316_1 e = .allSupported ↔ aligned check_2b8fd40a3316_1 e :=
  allSupported_iff check_2b8fd40a3316_1 e
example : tests check_2b8fd40a3316_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》、《江苏省消防条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_95551916b0be_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《江苏省消防条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_95551916b0be_1 (e : Evidence) :
    review check_95551916b0be_1 e = .allSupported ↔ aligned check_95551916b0be_1 e :=
  allSupported_iff check_95551916b0be_1 e
example : tests check_95551916b0be_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理各方的合法权益，营造良好的居住和工作环境，促进和谐文明社区建设，根据《中华人民共和国民法典》、国务院《物业管理条例》和《江苏省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f185a5f37f86_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理各方的合法权益", ["营造良好的居住和工作环境", "促进和谐文明社区建设"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和《江苏省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f185a5f37f86_1 (e : Evidence) :
    review check_f185a5f37f86_1 e = .allSupported ↔ aligned check_f185a5f37f86_1 e :=
  allSupported_iff check_f185a5f37f86_1 e
example : tests check_f185a5f37f86_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少电梯安全事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和《江苏省特种设备安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_47ce0af61449_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少电梯安全事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和《江苏省特种设备安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_47ce0af61449_1 (e : Evidence) :
    review check_47ce0af61449_1 e = .allSupported ↔ aligned check_47ce0af61449_1 e :=
  allSupported_iff check_47ce0af61449_1 e
example : tests check_47ce0af61449_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第一条（节选）　为了防治畜禽养殖污染，推进畜禽养殖废弃物的无害化处理和综合利用，保护和改善生态环境，保障公众身体健康，促进畜牧业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7429da386683_1 : Rule :=
  ⟨"防治畜禽养殖污染", "推进畜禽养殖废弃物的无害化处理和综合利用", ["保护和改善生态环境", "保障公众身体健康", "促进畜牧业高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7429da386683_1 (e : Evidence) :
    review check_7429da386683_1 e = .allSupported ↔ aligned check_7429da386683_1 e :=
  allSupported_iff check_7429da386683_1 e
example : tests check_7429da386683_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第一条（节选）　为了加强对革命遗址和纪念设施的保护，维护社会公共利益，传承红色基因，弘扬新四军铁军精神，培育和践行社会主义核心价值观，激发推动盐城发展的强大精神力量，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5af94f86c7f5_1 : Rule :=
  ⟨"加强对革命遗址和纪念设施的保护", "维护社会公共利益", ["传承红色基因", "弘扬新四军铁军精神", "培育和践行社会主义核心价值观", "激发推动盐城发展的强大精神力量"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5af94f86c7f5_1 (e : Evidence) :
    review check_5af94f86c7f5_1 e = .allSupported ↔ aligned check_5af94f86c7f5_1 e :=
  allSupported_iff check_5af94f86c7f5_1 e
example : tests check_5af94f86c7f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第一条（节选）　为了加强饮用水安全保护，保障公众身体健康，促进经济社会高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_10e8fa9cbdc0_1 : Rule :=
  ⟨"加强饮用水安全保护", "保障公众身体健康", ["促进经济社会高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_10e8fa9cbdc0_1 (e : Evidence) :
    review check_10e8fa9cbdc0_1 e = .allSupported ↔ aligned check_10e8fa9cbdc0_1 e :=
  allSupported_iff check_10e8fa9cbdc0_1 e
example : tests check_10e8fa9cbdc0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
