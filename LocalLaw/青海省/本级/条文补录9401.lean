import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《青海省人民代表大会代表履职管理办法（试行）》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658a1f30780e20
原文节选
第三条（节选）　无固定收入代表参加集中组织的代表活动时，根据财务规定予以补贴。
按明文援引核对办理
-/
def check_a595edca2ff9_3 : Rule :=
  ⟨"无固定收入代表参加集中组织的代表活动时，", "根据", "财务规定", "予以补贴", .direct⟩
theorem rule_a595edca2ff9_3 (e : Evidence) :
    review check_a595edca2ff9_3 e = success check_a595edca2ff9_3.mode ↔
    e.scope check_a595edca2ff9_3.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a595edca2ff9_3.authority = .yes ∧ e.version check_a595edca2ff9_3.authority = .yes ∧
    route check_a595edca2ff9_3 e = .yes ∧ e.performed check_a595edca2ff9_3.act = .yes ∧
    e.conformity check_a595edca2ff9_3.authority check_a595edca2ff9_3.act = .yes :=
  success_iff check_a595edca2ff9_3 e
example : tests check_a595edca2ff9_3 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第六十二条（节选）　地方性法规和自治条例、单行条例修改和废止的批准程序，按照本章的规定办理。
按明文援引核对办理
-/
def check_e847b4816944_62 : Rule :=
  ⟨"地方性法规和自治条例、单行条例修改和废止的批准程序，", "按照", "本章的规定", "办理", .direct⟩
theorem rule_e847b4816944_62 (e : Evidence) :
    review check_e847b4816944_62 e = success check_e847b4816944_62.mode ↔
    e.scope check_e847b4816944_62.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e847b4816944_62.authority = .yes ∧ e.version check_e847b4816944_62.authority = .yes ∧
    route check_e847b4816944_62 e = .yes ∧ e.performed check_e847b4816944_62.act = .yes ∧
    e.conformity check_e847b4816944_62.authority check_e847b4816944_62.act = .yes :=
  success_iff check_e847b4816944_62 e
example : tests check_e847b4816944_62 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第三十八条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_b84ce2eb02a2_38 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_b84ce2eb02a2_38 (e : Evidence) :
    review check_b84ce2eb02a2_38 e = success check_b84ce2eb02a2_38.mode ↔
    e.scope check_b84ce2eb02a2_38.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b84ce2eb02a2_38.authority = .yes ∧ e.version check_b84ce2eb02a2_38.authority = .yes ∧
    route check_b84ce2eb02a2_38 e = .yes ∧ e.performed check_b84ce2eb02a2_38.act = .yes ∧
    e.conformity check_b84ce2eb02a2_38.authority check_b84ce2eb02a2_38.act = .yes :=
  success_iff check_b84ce2eb02a2_38 e
example : tests check_b84ce2eb02a2_38 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第十一条（节选）　集体企业和集体控股企业职工代表大会依照本条例第九条和有关法律、法规的规定行使职权。
按明文援引核对办理
-/
def check_33061315807e_11 : Rule :=
  ⟨"集体企业和集体控股企业职工代表大会", "依照", "本条例第九条和有关法律、法规的规定", "行使职权", .direct⟩
theorem rule_33061315807e_11 (e : Evidence) :
    review check_33061315807e_11 e = success check_33061315807e_11.mode ↔
    e.scope check_33061315807e_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_33061315807e_11.authority = .yes ∧ e.version check_33061315807e_11.authority = .yes ∧
    route check_33061315807e_11 e = .yes ∧ e.performed check_33061315807e_11.act = .yes ∧
    e.conformity check_33061315807e_11.authority check_33061315807e_11.act = .yes :=
  success_iff check_33061315807e_11 e
example : tests check_33061315807e_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青海省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741063653960fa
原文节选
第二十七条（节选）　无照经营者有劳动用工行为的，由人力资源社会保障部门依照本条例规定实施劳动保障监察，并及时通报市场监管予以查处取缔。
按明文援引核对办理
-/
def check_8f6298c8bfef_27 : Rule :=
  ⟨"无照经营者有劳动用工行为的，由人力资源社会保障部门", "依照", "本条例规定", "实施劳动保障监察，并及时通报市场监管予以查处取缔", .direct⟩
theorem rule_8f6298c8bfef_27 (e : Evidence) :
    review check_8f6298c8bfef_27 e = success check_8f6298c8bfef_27.mode ↔
    e.scope check_8f6298c8bfef_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8f6298c8bfef_27.authority = .yes ∧ e.version check_8f6298c8bfef_27.authority = .yes ∧
    route check_8f6298c8bfef_27 e = .yes ∧ e.performed check_8f6298c8bfef_27.act = .yes ∧
    e.conformity check_8f6298c8bfef_27.authority check_8f6298c8bfef_27.act = .yes :=
  success_iff check_8f6298c8bfef_27 e
example : tests check_8f6298c8bfef_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第八条（节选）　国家公园等自然保护地的土地管理按照国家有关规定执行。
按明文援引核对办理
-/
def check_97e01ac587f5_8 : Rule :=
  ⟨"国家公园等自然保护地的土地管理", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_97e01ac587f5_8 (e : Evidence) :
    review check_97e01ac587f5_8 e = success check_97e01ac587f5_8.mode ↔
    e.scope check_97e01ac587f5_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_97e01ac587f5_8.authority = .yes ∧ e.version check_97e01ac587f5_8.authority = .yes ∧
    route check_97e01ac587f5_8 e = .yes ∧ e.performed check_97e01ac587f5_8.act = .yes ∧
    e.conformity check_97e01ac587f5_8.authority check_97e01ac587f5_8.act = .yes :=
  success_iff check_97e01ac587f5_8 e
example : tests check_97e01ac587f5_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文节选
第十七条（节选）　市场监管部门对收到的产品质量投诉举报，应当依法按照市场监督管理投诉举报的相关规定处理。
按明文援引核对办理
-/
def check_21f017c20b8f_17 : Rule :=
  ⟨"市场监管部门对收到的产品质量投诉举报，应当依法", "按照", "市场监督管理投诉举报的相关规定", "处理", .direct⟩
theorem rule_21f017c20b8f_17 (e : Evidence) :
    review check_21f017c20b8f_17 e = success check_21f017c20b8f_17.mode ↔
    e.scope check_21f017c20b8f_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_21f017c20b8f_17.authority = .yes ∧ e.version check_21f017c20b8f_17.authority = .yes ∧
    route check_21f017c20b8f_17 e = .yes ∧ e.performed check_21f017c20b8f_17.act = .yes ∧
    e.conformity check_21f017c20b8f_17.authority check_21f017c20b8f_17.act = .yes :=
  success_iff check_21f017c20b8f_17 e
example : tests check_21f017c20b8f_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第二条（节选）　本省地方各级人民代表大会代表，依照法律规定选举产生，是本省地方各级国家权力机关组成人员，每届任期五年，从每届本级人民代表大会举行第一次会议开始，到下届本级人民代表大会举行第一次会议为止。
按明文援引核对办理
-/
def check_934efe060df5_2 : Rule :=
  ⟨"本省地方各级人民代表大会代表，", "依照", "法律规定", "选举产生，是本省地方各级国家权力机关组成人员，每届任期五年，从每届本级人民代表大会举行第一次会议开始，到下届本级人民代表大会举行第一次会议为止", .direct⟩
theorem rule_934efe060df5_2 (e : Evidence) :
    review check_934efe060df5_2 e = success check_934efe060df5_2.mode ↔
    e.scope check_934efe060df5_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_934efe060df5_2.authority = .yes ∧ e.version check_934efe060df5_2.authority = .yes ∧
    route check_934efe060df5_2 e = .yes ∧ e.performed check_934efe060df5_2.act = .yes ∧
    e.conformity check_934efe060df5_2.authority check_934efe060df5_2.act = .yes :=
  success_iff check_934efe060df5_2 e
example : tests check_934efe060df5_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第十五条（节选）　省人民代表大会代表名额基数为三百五十名，每十五万人可以增加一名代表，具体名额依照选举法的规定确定。
按明文援引核对办理
-/
def check_3f133be2ef77_15 : Rule :=
  ⟨"省人民代表大会代表名额基数为三百五十名，每十五万人可以增加一名代表，具体名额", "依照", "选举法的规定", "确定", .direct⟩
theorem rule_3f133be2ef77_15 (e : Evidence) :
    review check_3f133be2ef77_15 e = success check_3f133be2ef77_15.mode ↔
    e.scope check_3f133be2ef77_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3f133be2ef77_15.authority = .yes ∧ e.version check_3f133be2ef77_15.authority = .yes ∧
    route check_3f133be2ef77_15 e = .yes ∧ e.performed check_3f133be2ef77_15.act = .yes ∧
    e.conformity check_3f133be2ef77_15.authority check_3f133be2ef77_15.act = .yes :=
  success_iff check_3f133be2ef77_15 e
example : tests check_3f133be2ef77_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第二十八条（节选）　县级以上地方总工会和有条件的基层工会按照有关规定设立法律服务机构，为职工提供法律咨询、法律援助等法律服务。
按明文援引核对办理
-/
def check_caa763980188_28 : Rule :=
  ⟨"县级以上地方总工会和有条件的基层工会", "按照", "有关规定", "设立法律服务机构，为职工提供法律咨询、法律援助等法律服务", .direct⟩
theorem rule_caa763980188_28 (e : Evidence) :
    review check_caa763980188_28 e = success check_caa763980188_28.mode ↔
    e.scope check_caa763980188_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_caa763980188_28.authority = .yes ∧ e.version check_caa763980188_28.authority = .yes ∧
    route check_caa763980188_28 e = .yes ∧ e.performed check_caa763980188_28.act = .yes ∧
    e.conformity check_caa763980188_28.authority check_caa763980188_28.act = .yes :=
  success_iff check_caa763980188_28 e
example : tests check_caa763980188_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第四十一条（节选）　工资总额按照国家统计局的规定计算。
按明文援引核对办理
-/
def check_caa763980188_41 : Rule :=
  ⟨"工资总额", "按照", "国家统计局的规定", "计算", .direct⟩
theorem rule_caa763980188_41 (e : Evidence) :
    review check_caa763980188_41 e = success check_caa763980188_41.mode ↔
    e.scope check_caa763980188_41.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_caa763980188_41.authority = .yes ∧ e.version check_caa763980188_41.authority = .yes ∧
    route check_caa763980188_41 e = .yes ∧ e.performed check_caa763980188_41.act = .yes ∧
    e.conformity check_caa763980188_41.authority check_caa763980188_41.act = .yes :=
  success_iff check_caa763980188_41 e
example : tests check_caa763980188_41 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青海省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943aee38bc51e8
原文节选
第十五条（节选）　在本省的外资、合资、私营企业的归侨、侨眷职工出境探亲，参照前款规定执行。
按参照援引核对办理
-/
def check_34be0b939556_15 : Rule :=
  ⟨"在本省的外资、合资、私营企业的归侨、侨眷职工出境探亲，", "参照", "前款规定", "执行", .analogous⟩
theorem rule_34be0b939556_15 (e : Evidence) :
    review check_34be0b939556_15 e = success check_34be0b939556_15.mode ↔
    e.scope check_34be0b939556_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_34be0b939556_15.authority = .yes ∧ e.version check_34be0b939556_15.authority = .yes ∧
    route check_34be0b939556_15 e = .yes ∧ e.performed check_34be0b939556_15.act = .yes ∧
    e.conformity check_34be0b939556_15.authority check_34be0b939556_15.act = .yes :=
  success_iff check_34be0b939556_15 e
example : tests check_34be0b939556_15 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第二十九条（节选）　测绘成果有偿使用的办法，按照国家有关规定执行。
按明文援引核对办理
-/
def check_21a7bf31c675_29 : Rule :=
  ⟨"测绘成果有偿使用的办法，", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_21a7bf31c675_29 (e : Evidence) :
    review check_21a7bf31c675_29 e = success check_21a7bf31c675_29.mode ↔
    e.scope check_21a7bf31c675_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_21a7bf31c675_29.authority = .yes ∧ e.version check_21a7bf31c675_29.authority = .yes ∧
    route check_21a7bf31c675_29 e = .yes ∧ e.performed check_21a7bf31c675_29.act = .yes ∧
    e.conformity check_21a7bf31c675_29.authority check_21a7bf31c675_29.act = .yes :=
  success_iff check_21a7bf31c675_29 e
example : tests check_21a7bf31c675_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第十一条（节选）　县级以上人民政府和有关部门对保护未成年人做出显著成绩的组织和个人，按照有关规定给予表彰和奖励。
按明文援引核对办理
-/
def check_d6fcc620bbf9_11 : Rule :=
  ⟨"县级以上人民政府和有关部门对保护未成年人做出显著成绩的组织和个人，", "按照", "有关规定", "给予表彰和奖励", .direct⟩
theorem rule_d6fcc620bbf9_11 (e : Evidence) :
    review check_d6fcc620bbf9_11 e = success check_d6fcc620bbf9_11.mode ↔
    e.scope check_d6fcc620bbf9_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d6fcc620bbf9_11.authority = .yes ∧ e.version check_d6fcc620bbf9_11.authority = .yes ∧
    route check_d6fcc620bbf9_11 e = .yes ∧ e.performed check_d6fcc620bbf9_11.act = .yes ∧
    e.conformity check_d6fcc620bbf9_11.authority check_d6fcc620bbf9_11.act = .yes :=
  success_iff check_d6fcc620bbf9_11 e
example : tests check_d6fcc620bbf9_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第三十六条（节选）　通用机场的安全与运营管理，参照本章有关规定执行。
按参照援引核对办理
-/
def check_a87929740bc3_36 : Rule :=
  ⟨"通用机场的安全与运营管理，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_a87929740bc3_36 (e : Evidence) :
    review check_a87929740bc3_36 e = success check_a87929740bc3_36.mode ↔
    e.scope check_a87929740bc3_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a87929740bc3_36.authority = .yes ∧ e.version check_a87929740bc3_36.authority = .yes ∧
    route check_a87929740bc3_36 e = .yes ∧ e.performed check_a87929740bc3_36.act = .yes ∧
    e.conformity check_a87929740bc3_36.authority check_a87929740bc3_36.act = .yes :=
  success_iff check_a87929740bc3_36 e
example : tests check_a87929740bc3_36 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文节选
第十七条（节选）　除小型水利工程以外的其他水利工程产权的确定及产权证书的颁发，按照国家有关规定执行。
按明文援引核对办理
-/
def check_a5ccae2ed23d_17 : Rule :=
  ⟨"除小型水利工程以外的其他水利工程产权的确定及产权证书的颁发，", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_a5ccae2ed23d_17 (e : Evidence) :
    review check_a5ccae2ed23d_17 e = success check_a5ccae2ed23d_17.mode ↔
    e.scope check_a5ccae2ed23d_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a5ccae2ed23d_17.authority = .yes ∧ e.version check_a5ccae2ed23d_17.authority = .yes ∧
    route check_a5ccae2ed23d_17 e = .yes ∧ e.performed check_a5ccae2ed23d_17.act = .yes ∧
    e.conformity check_a5ccae2ed23d_17.authority check_a5ccae2ed23d_17.act = .yes :=
  success_iff check_a5ccae2ed23d_17 e
example : tests check_a5ccae2ed23d_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文节选
第二十四条（节选）　除前款规定以外的其他水利工程管理范围划定标准按照有关规定执行。
按明文援引核对办理
-/
def check_a5ccae2ed23d_24 : Rule :=
  ⟨"除前款规定以外的其他水利工程管理范围划定标准", "按照", "有关规定", "执行", .direct⟩
theorem rule_a5ccae2ed23d_24 (e : Evidence) :
    review check_a5ccae2ed23d_24 e = success check_a5ccae2ed23d_24.mode ↔
    e.scope check_a5ccae2ed23d_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a5ccae2ed23d_24.authority = .yes ∧ e.version check_a5ccae2ed23d_24.authority = .yes ∧
    route check_a5ccae2ed23d_24 e = .yes ∧ e.performed check_a5ccae2ed23d_24.act = .yes ∧
    e.conformity check_a5ccae2ed23d_24.authority check_a5ccae2ed23d_24.act = .yes :=
  success_iff check_a5ccae2ed23d_24 e
example : tests check_a5ccae2ed23d_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第三十七条（节选）　在划定的临时经营地点、确定的经营时段外占用城市道路和户外公共场所从事经营活动的食品摊贩，由城市管理主管部门依据市容环境卫生管理的有关规定进行处理。
按明文援引核对办理
-/
def check_356f829d330f_37 : Rule :=
  ⟨"在划定的临时经营地点、确定的经营时段外占用城市道路和户外公共场所从事经营活动的食品摊贩，由城市管理主管部门", "依据", "市容环境卫生管理的有关规定", "进行处理", .direct⟩
theorem rule_356f829d330f_37 (e : Evidence) :
    review check_356f829d330f_37 e = success check_356f829d330f_37.mode ↔
    e.scope check_356f829d330f_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_356f829d330f_37.authority = .yes ∧ e.version check_356f829d330f_37.authority = .yes ∧
    route check_356f829d330f_37 e = .yes ∧ e.performed check_356f829d330f_37.act = .yes ∧
    e.conformity check_356f829d330f_37.authority check_356f829d330f_37.act = .yes :=
  success_iff check_356f829d330f_37 e
example : tests check_356f829d330f_37 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
