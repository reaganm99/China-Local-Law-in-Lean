import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文节选
第四条（节选）　育才生态区管理委员会参照本条例有关区人民政府职责的规定，做好中小学校、幼儿园规划建设工作。
按参照援引核对办理
-/
def check_b5a4d57e07a4_4 : Rule :=
  ⟨"育才生态区管理委员会", "参照", "本条例有关区人民政府职责的规定", "做好中小学校、幼儿园规划建设工作", .analogous⟩
theorem rule_b5a4d57e07a4_4 (e : Evidence) :
    review check_b5a4d57e07a4_4 e = success check_b5a4d57e07a4_4.mode ↔
    e.scope check_b5a4d57e07a4_4.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b5a4d57e07a4_4.authority = .yes ∧ e.version check_b5a4d57e07a4_4.authority = .yes ∧
    route check_b5a4d57e07a4_4 e = .yes ∧ e.performed check_b5a4d57e07a4_4.act = .yes ∧
    e.conformity check_b5a4d57e07a4_4.authority check_b5a4d57e07a4_4.act = .yes :=
  success_iff check_b5a4d57e07a4_4 e
example : tests check_b5a4d57e07a4_4 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文节选
第五条（节选）　育才生态区管理委员会参照前款规定履行相关职责。
按参照援引核对办理
-/
def check_c97512fdbe0e_5 : Rule :=
  ⟨"育才生态区管理委员会", "参照", "前款规定", "履行相关职责", .analogous⟩
theorem rule_c97512fdbe0e_5 (e : Evidence) :
    review check_c97512fdbe0e_5 e = success check_c97512fdbe0e_5.mode ↔
    e.scope check_c97512fdbe0e_5.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c97512fdbe0e_5.authority = .yes ∧ e.version check_c97512fdbe0e_5.authority = .yes ∧
    route check_c97512fdbe0e_5 e = .yes ∧ e.performed check_c97512fdbe0e_5.act = .yes ∧
    e.conformity check_c97512fdbe0e_5.authority check_c97512fdbe0e_5.act = .yes :=
  success_iff check_c97512fdbe0e_5 e
example : tests check_c97512fdbe0e_5 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文节选
第二条（节选）　本条例施行后，本市行政区域内经批准公布的历史文化名镇、名村的保护、利用与监督管理活动，可以结合实际，参照本条例的规定执行。
按参照援引核对办理
-/
def check_f3a2a7d50f39_2 : Rule :=
  ⟨"本条例施行后，本市行政区域内经批准公布的历史文化名镇、名村的保护、利用与监督管理活动，可以结合实际，", "参照", "本条例的规定", "执行", .analogous⟩
theorem rule_f3a2a7d50f39_2 (e : Evidence) :
    review check_f3a2a7d50f39_2 e = success check_f3a2a7d50f39_2.mode ↔
    e.scope check_f3a2a7d50f39_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f3a2a7d50f39_2.authority = .yes ∧ e.version check_f3a2a7d50f39_2.authority = .yes ∧
    route check_f3a2a7d50f39_2 e = .yes ∧ e.performed check_f3a2a7d50f39_2.act = .yes ∧
    e.conformity check_f3a2a7d50f39_2.authority check_f3a2a7d50f39_2.act = .yes :=
  success_iff check_f3a2a7d50f39_2 e
example : tests check_f3a2a7d50f39_2 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第二十二条（节选）　地方性法规案的提出、审议和表决，按照本市制定地方性法规有关规定执行。
按明文援引核对办理
-/
def check_5c7e6830570b_22 : Rule :=
  ⟨"地方性法规案的提出、审议和表决，", "按照", "本市制定地方性法规有关规定", "执行", .direct⟩
theorem rule_5c7e6830570b_22 (e : Evidence) :
    review check_5c7e6830570b_22 e = success check_5c7e6830570b_22.mode ↔
    e.scope check_5c7e6830570b_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5c7e6830570b_22.authority = .yes ∧ e.version check_5c7e6830570b_22.authority = .yes ∧
    route check_5c7e6830570b_22 e = .yes ∧ e.performed check_5c7e6830570b_22.act = .yes ∧
    e.conformity check_5c7e6830570b_22.authority check_5c7e6830570b_22.act = .yes :=
  success_iff check_5c7e6830570b_22 e
example : tests check_5c7e6830570b_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第三十九条（节选）　人事任免案的表决按照本市人事任免有关规定执行。
按明文援引核对办理
-/
def check_5c7e6830570b_39 : Rule :=
  ⟨"人事任免案的表决", "按照", "本市人事任免有关规定", "执行", .direct⟩
theorem rule_5c7e6830570b_39 (e : Evidence) :
    review check_5c7e6830570b_39 e = success check_5c7e6830570b_39.mode ↔
    e.scope check_5c7e6830570b_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5c7e6830570b_39.authority = .yes ∧ e.version check_5c7e6830570b_39.authority = .yes ∧
    route check_5c7e6830570b_39 e = .yes ∧ e.performed check_5c7e6830570b_39.act = .yes ∧
    e.conformity check_5c7e6830570b_39.authority check_5c7e6830570b_39.act = .yes :=
  success_iff check_5c7e6830570b_39 e
example : tests check_5c7e6830570b_39 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
