import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文节选
第六条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_443cceb2e3e1_6 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_443cceb2e3e1_6 (e : Evidence) :
    review check_443cceb2e3e1_6 e = .allowed ↔ established check_443cceb2e3e1_6 e :=
  established_iff check_443cceb2e3e1_6 e
example : tests check_443cceb2e3e1_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文节选
第十八条（节选）　有关的专门委员会审议法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_443cceb2e3e1_18 : Rule := ⟨.may, some "有关的专门委员会审议法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_443cceb2e3e1_18 (e : Evidence) :
    review check_443cceb2e3e1_18 e = .allowed ↔ established check_443cceb2e3e1_18 e :=
  established_iff check_443cceb2e3e1_18 e
example : tests check_443cceb2e3e1_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文节选
第三十条（节选）　市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各县（市、区）的人民代表大会常务委员会可以向市人民代表大会常务委员会提出对市人民代表大会及其常务委员会制定的地方性法规解释的要求。
许可条件与完整事项
-/
def check_443cceb2e3e1_30 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各县（市、区）的人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出对市人民代表大会及其常务委员会制定的地方性法规解释的要求"⟩
theorem rule_443cceb2e3e1_30 (e : Evidence) :
    review check_443cceb2e3e1_30 e = .allowed ↔ established check_443cceb2e3e1_30 e :=
  established_iff check_443cceb2e3e1_30 e
example : tests check_443cceb2e3e1_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《白山市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708545046e1125
原文节选
第十八条（节选）　城市管理行政执法部门可以划定城市管理行政执法网格单元区域，明确区域责任单位和责任人，并在政府门户网站、责任区范围明显位置公示。
许可条件与完整事项
-/
def check_081176c8c6fd_18 : Rule := ⟨.may, none, some "城市管理行政执法部门", .none, "划定城市管理行政执法网格单元区域，明确区域责任单位和责任人，并在政府门户网站、责任区范围明显位置公示"⟩
theorem rule_081176c8c6fd_18 (e : Evidence) :
    review check_081176c8c6fd_18 e = .allowed ↔ established check_081176c8c6fd_18 e :=
  established_iff check_081176c8c6fd_18 e
example : tests check_081176c8c6fd_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《白山市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708545046e1125
原文节选
第二十二条（节选）　城市管理行政执法部门可以根据工作需要向乡（镇）人民政府、街道办事处派驻执法机构，具体负责本行政区域内的城市管理行政执法工作。
许可条件与完整事项
-/
def check_081176c8c6fd_22 : Rule := ⟨.may, none, some "城市管理行政执法部门", .none, "根据工作需要向乡（镇）人民政府、街道办事处派驻执法机构，具体负责本行政区域内的城市管理行政执法工作"⟩
theorem rule_081176c8c6fd_22 (e : Evidence) :
    review check_081176c8c6fd_22 e = .allowed ↔ established check_081176c8c6fd_22 e :=
  established_iff check_081176c8c6fd_22 e
example : tests check_081176c8c6fd_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《白山市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708545046e1125
原文节选
第二十八条（节选）　市、县（市、区）人民代表大会及其常务委员会可以通过听取和审议关于城市管理行政执法专项工作报告和执法检查等形式，加强对城市管理行政执法工作的监督。
许可条件与方式
-/
def check_081176c8c6fd_28 : Rule := ⟨.may, none, some "市、县（市、区）人民代表大会及其常务委员会", .method "通过听取和审议关于城市管理行政执法专项工作报告和执法检查等形式", "加强对城市管理行政执法工作的监督"⟩
theorem rule_081176c8c6fd_28 (e : Evidence) :
    review check_081176c8c6fd_28 e = .allowed ↔ established check_081176c8c6fd_28 e :=
  established_iff check_081176c8c6fd_28 e
example : tests check_081176c8c6fd_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《白山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175b18f12515a
原文节选
第十七条（节选）　确因客观条件无法在居民住宅区内设置的，可以在符合国土空间规划的前提下，依法申请利用居民住宅区周边闲置空地等区域统筹设置。
许可条件与完整事项
-/
def check_2fd8bc6eea64_17 : Rule := ⟨.may, some "确因客观条件无法在居民住宅区内设置的", none, .none, "在符合国土空间规划的前提下，依法申请利用居民住宅区周边闲置空地等区域统筹设置"⟩
theorem rule_2fd8bc6eea64_17 (e : Evidence) :
    review check_2fd8bc6eea64_17 e = .allowed ↔ established check_2fd8bc6eea64_17 e :=
  established_iff check_2fd8bc6eea64_17 e
example : tests check_2fd8bc6eea64_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《白山市杨靖宇将军殉国地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
原文节选
第八条（节选）　根据保护文物的实际需要，可以在杨靖宇将军殉国地保护范围周围依法划定建设控制地带。
许可条件与完整事项
-/
def check_a37af1cb31b6_8 : Rule := ⟨.may, some "根据保护文物的实际需要", none, .none, "在杨靖宇将军殉国地保护范围周围依法划定建设控制地带"⟩
theorem rule_a37af1cb31b6_8 (e : Evidence) :
    review check_a37af1cb31b6_8 e = .allowed ↔ established check_a37af1cb31b6_8 e :=
  established_iff check_a37af1cb31b6_8 e
example : tests check_a37af1cb31b6_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第五条（节选）　村（居）民委员会可以通过村规民约、文明公约等方式，规范村（居）民行为，引导村（居）民养成保护环境、爱护河流的良好习俗，做好浑江流域水环境保护工作。
许可条件与方式
-/
def check_d69535dbb2d1_5 : Rule := ⟨.may, none, some "村（居）民委员会", .method "通过村规民约、文明公约等方式", "规范村（居）民行为，引导村（居）民养成保护环境、爱护河流的良好习俗，做好浑江流域水环境保护工作"⟩
theorem rule_d69535dbb2d1_5 (e : Evidence) :
    review check_d69535dbb2d1_5 e = .allowed ↔ established check_d69535dbb2d1_5 e :=
  established_iff check_d69535dbb2d1_5 e
example : tests check_d69535dbb2d1_5 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《白山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410be5239486d
原文节选
第六条（节选）　市、县（市、区）人民政府可以采取特许经营、政府购买服务等形式，鼓励吸引社会资本参与海绵城市建设和运营管理。
许可条件与方式
-/
def check_521d6bdf6a3e_6 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .method "采取特许经营、政府购买服务等形式", "鼓励吸引社会资本参与海绵城市建设和运营管理"⟩
theorem rule_521d6bdf6a3e_6 (e : Evidence) :
    review check_521d6bdf6a3e_6 e = .allowed ↔ established check_521d6bdf6a3e_6 e :=
  established_iff check_521d6bdf6a3e_6 e
example : tests check_521d6bdf6a3e_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
