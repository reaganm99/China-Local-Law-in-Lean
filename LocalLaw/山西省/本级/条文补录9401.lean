import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第二十六条（节选）　常务委员会组成人员在闭会期间，对各方面工作提出的建议、批评和意见，由有关专门委员会、常务委员会有关工作机构或办事机构按照前款规定办理。
按明文援引核对办理
-/
def check_091aa65d4696_26 : Rule :=
  ⟨"常务委员会组成人员在闭会期间，对各方面工作提出的建议、批评和意见，由有关专门委员会、常务委员会有关工作机构或办事机构", "按照", "前款规定", "办理", .direct⟩
theorem rule_091aa65d4696_26 (e : Evidence) :
    review check_091aa65d4696_26 e = success check_091aa65d4696_26.mode ↔
    e.scope check_091aa65d4696_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_091aa65d4696_26.authority = .yes ∧ e.version check_091aa65d4696_26.authority = .yes ∧
    route check_091aa65d4696_26 e = .yes ∧ e.performed check_091aa65d4696_26.act = .yes ∧
    e.conformity check_091aa65d4696_26.authority check_091aa65d4696_26.act = .yes :=
  success_iff check_091aa65d4696_26 e
example : tests check_091aa65d4696_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第二十九条（节选）　省人民代表大会会议交由常务委员会审议的议案，依照《山西省人民代表大会议事规则》《山西省人民代表大会代表议案的提出和处理办法》的有关规定办理。
按明文援引核对办理
-/
def check_b7c33371cae0_29 : Rule :=
  ⟨"省人民代表大会会议交由常务委员会审议的议案，", "依照", "《山西省人民代表大会议事规则》《山西省人民代表大会代表议案的提出和处理办法》的有关规定", "办理", .direct⟩
theorem rule_b7c33371cae0_29 (e : Evidence) :
    review check_b7c33371cae0_29 e = success check_b7c33371cae0_29.mode ↔
    e.scope check_b7c33371cae0_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b7c33371cae0_29.authority = .yes ∧ e.version check_b7c33371cae0_29.authority = .yes ∧
    route check_b7c33371cae0_29 e = .yes ∧ e.performed check_b7c33371cae0_29.act = .yes ∧
    e.conformity check_b7c33371cae0_29.authority check_b7c33371cae0_29.act = .yes :=
  success_iff check_b7c33371cae0_29 e
example : tests check_b7c33371cae0_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第三十八条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_0e2a86c0d302_38 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_0e2a86c0d302_38 (e : Evidence) :
    review check_0e2a86c0d302_38 e = success check_0e2a86c0d302_38.mode ↔
    e.scope check_0e2a86c0d302_38.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0e2a86c0d302_38.authority = .yes ∧ e.version check_0e2a86c0d302_38.authority = .yes ∧
    route check_0e2a86c0d302_38 e = .yes ∧ e.performed check_0e2a86c0d302_38.act = .yes ∧
    e.conformity check_0e2a86c0d302_38.authority check_0e2a86c0d302_38.act = .yes :=
  success_iff check_0e2a86c0d302_38 e
example : tests check_0e2a86c0d302_38 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第四十六条（节选）　股份合作制企业参照本条例有关集体所有制企业的规定开展民主管理活动。
按参照援引核对办理
-/
def check_eae9ad3893a9_46 : Rule :=
  ⟨"股份合作制企业", "参照", "本条例有关集体所有制企业的规定", "开展民主管理活动", .analogous⟩
theorem rule_eae9ad3893a9_46 (e : Evidence) :
    review check_eae9ad3893a9_46 e = success check_eae9ad3893a9_46.mode ↔
    e.scope check_eae9ad3893a9_46.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_eae9ad3893a9_46.authority = .yes ∧ e.version check_eae9ad3893a9_46.authority = .yes ∧
    route check_eae9ad3893a9_46 e = .yes ∧ e.performed check_eae9ad3893a9_46.act = .yes ∧
    e.conformity check_eae9ad3893a9_46.authority check_eae9ad3893a9_46.act = .yes :=
  success_iff check_eae9ad3893a9_46 e
example : tests check_eae9ad3893a9_46 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第二十三条（节选）　变更、解除集体合同，按照本条例规定签订集体合同的程序办理。
按明文援引核对办理
-/
def check_ba35a0ef2261_23 : Rule :=
  ⟨"变更、解除集体合同，", "按照", "本条例规定", "签订集体合同的程序办理", .direct⟩
theorem rule_ba35a0ef2261_23 (e : Evidence) :
    review check_ba35a0ef2261_23 e = success check_ba35a0ef2261_23.mode ↔
    e.scope check_ba35a0ef2261_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ba35a0ef2261_23.authority = .yes ∧ e.version check_ba35a0ef2261_23.authority = .yes ∧
    route check_ba35a0ef2261_23 e = .yes ∧ e.performed check_ba35a0ef2261_23.act = .yes ∧
    e.conformity check_ba35a0ef2261_23.authority check_ba35a0ef2261_23.act = .yes :=
  success_iff check_ba35a0ef2261_23 e
example : tests check_ba35a0ef2261_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
原文节选
第十九条（节选）　农民专业合作社用于经营性养殖的畜禽舍、工厂化作物栽培、水产养殖等生产设施用地及其附属设施用地，农村宅基地以外的晾晒场等农业设施用地，按照国家设施农用地管理的有关规定办理。
按明文援引核对办理
-/
def check_ea300d78147b_19 : Rule :=
  ⟨"农民专业合作社用于经营性养殖的畜禽舍、工厂化作物栽培、水产养殖等生产设施用地及其附属设施用地，农村宅基地以外的晾晒场等农业设施用地，", "按照", "国家设施农用地管理的有关规定", "办理", .direct⟩
theorem rule_ea300d78147b_19 (e : Evidence) :
    review check_ea300d78147b_19 e = success check_ea300d78147b_19.mode ↔
    e.scope check_ea300d78147b_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ea300d78147b_19.authority = .yes ∧ e.version check_ea300d78147b_19.authority = .yes ∧
    route check_ea300d78147b_19 e = .yes ∧ e.performed check_ea300d78147b_19.act = .yes ∧
    e.conformity check_ea300d78147b_19.authority check_ea300d78147b_19.act = .yes :=
  success_iff check_ea300d78147b_19 e
example : tests check_ea300d78147b_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第十一条（节选）　省人民代表大会代表名额基数为三百五十名，每十五万人可以增加一名代表，具体名额依照选举法的规定确定。
按明文援引核对办理
-/
def check_4d4f4eb0ccae_11 : Rule :=
  ⟨"省人民代表大会代表名额基数为三百五十名，每十五万人可以增加一名代表，具体名额", "依照", "选举法的规定", "确定", .direct⟩
theorem rule_4d4f4eb0ccae_11 (e : Evidence) :
    review check_4d4f4eb0ccae_11 e = success check_4d4f4eb0ccae_11.mode ↔
    e.scope check_4d4f4eb0ccae_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4d4f4eb0ccae_11.authority = .yes ∧ e.version check_4d4f4eb0ccae_11.authority = .yes ∧
    route check_4d4f4eb0ccae_11 e = .yes ∧ e.performed check_4d4f4eb0ccae_11.act = .yes ∧
    e.conformity check_4d4f4eb0ccae_11.authority check_4d4f4eb0ccae_11.act = .yes :=
  success_iff check_4d4f4eb0ccae_11 e
example : tests check_4d4f4eb0ccae_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第二十七条（节选）　选区设立选民登记站，对选民名单按照本细则第二十四条的规定进行核对。
按明文援引核对办理
-/
def check_4d4f4eb0ccae_27 : Rule :=
  ⟨"选区设立选民登记站，对选民名单", "按照", "本细则第二十四条的规定", "进行核对", .direct⟩
theorem rule_4d4f4eb0ccae_27 (e : Evidence) :
    review check_4d4f4eb0ccae_27 e = success check_4d4f4eb0ccae_27.mode ↔
    e.scope check_4d4f4eb0ccae_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4d4f4eb0ccae_27.authority = .yes ∧ e.version check_4d4f4eb0ccae_27.authority = .yes ∧
    route check_4d4f4eb0ccae_27 e = .yes ∧ e.performed check_4d4f4eb0ccae_27.act = .yes ∧
    e.conformity check_4d4f4eb0ccae_27.authority check_4d4f4eb0ccae_27.act = .yes :=
  success_iff check_4d4f4eb0ccae_27 e
example : tests check_4d4f4eb0ccae_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第六十二条（节选）　对补选的代表，依照本细则第五十一条的规定进行代表资格审查。
按明文援引核对办理
-/
def check_4d4f4eb0ccae_62 : Rule :=
  ⟨"对补选的代表，", "依照", "本细则第五十一条的规定", "进行代表资格审查", .direct⟩
theorem rule_4d4f4eb0ccae_62 (e : Evidence) :
    review check_4d4f4eb0ccae_62 e = success check_4d4f4eb0ccae_62.mode ↔
    e.scope check_4d4f4eb0ccae_62.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4d4f4eb0ccae_62.authority = .yes ∧ e.version check_4d4f4eb0ccae_62.authority = .yes ∧
    route check_4d4f4eb0ccae_62 e = .yes ∧ e.performed check_4d4f4eb0ccae_62.act = .yes ∧
    e.conformity check_4d4f4eb0ccae_62.authority check_4d4f4eb0ccae_62.act = .yes :=
  success_iff check_4d4f4eb0ccae_62 e
example : tests check_4d4f4eb0ccae_62 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第十六条（节选）　土地权利人自筹资金和其他民间资本参与土地整治的项目，可以参照本条第二款的规定执行。
按参照援引核对办理
-/
def check_eda67111f45a_16 : Rule :=
  ⟨"土地权利人自筹资金和其他民间资本参与土地整治的项目，可以", "参照", "本条第二款的规定", "执行", .analogous⟩
theorem rule_eda67111f45a_16 (e : Evidence) :
    review check_eda67111f45a_16 e = success check_eda67111f45a_16.mode ↔
    e.scope check_eda67111f45a_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_eda67111f45a_16.authority = .yes ∧ e.version check_eda67111f45a_16.authority = .yes ∧
    route check_eda67111f45a_16 e = .yes ∧ e.performed check_eda67111f45a_16.act = .yes ∧
    e.conformity check_eda67111f45a_16.authority check_eda67111f45a_16.act = .yes :=
  success_iff check_eda67111f45a_16 e
example : tests check_eda67111f45a_16 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第二条（节选）　设区的市的人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，以及省人民政府和设区的市人民政府制定、修改、废止规章，依照本条例有关规定执行。
按明文援引核对办理
-/
def check_5801dd930fe3_2 : Rule :=
  ⟨"设区的市的人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，以及省人民政府和设区的市人民政府制定、修改、废止规章，", "依照", "本条例有关规定", "执行", .direct⟩
theorem rule_5801dd930fe3_2 (e : Evidence) :
    review check_5801dd930fe3_2 e = success check_5801dd930fe3_2.mode ↔
    e.scope check_5801dd930fe3_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5801dd930fe3_2.authority = .yes ∧ e.version check_5801dd930fe3_2.authority = .yes ∧
    route check_5801dd930fe3_2 e = .yes ∧ e.performed check_5801dd930fe3_2.act = .yes ∧
    e.conformity check_5801dd930fe3_2.authority check_5801dd930fe3_2.act = .yes :=
  success_iff check_5801dd930fe3_2 e
example : tests check_5801dd930fe3_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第四十七条（节选）　前款规定的法规案在审议时有重大问题需要进一步研究的，按照本条例第四十五条的规定办理。
按明文援引核对办理
-/
def check_5801dd930fe3_47 : Rule :=
  ⟨"前款规定的法规案在审议时有重大问题需要进一步研究的，", "按照", "本条例第四十五条的规定", "办理", .direct⟩
theorem rule_5801dd930fe3_47 (e : Evidence) :
    review check_5801dd930fe3_47 e = success check_5801dd930fe3_47.mode ↔
    e.scope check_5801dd930fe3_47.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5801dd930fe3_47.authority = .yes ∧ e.version check_5801dd930fe3_47.authority = .yes ∧
    route check_5801dd930fe3_47 e = .yes ∧ e.performed check_5801dd930fe3_47.act = .yes ∧
    e.conformity check_5801dd930fe3_47.authority check_5801dd930fe3_47.act = .yes :=
  success_iff check_5801dd930fe3_47 e
example : tests check_5801dd930fe3_47 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第七十条（节选）　常务委员会认为报请批准的法规和省人民政府制定的规章均不适当的，分别按照前款规定予以处理。
按明文援引核对办理
-/
def check_5801dd930fe3_70 : Rule :=
  ⟨"常务委员会认为报请批准的法规和省人民政府制定的规章均不适当的，分别", "按照", "前款规定", "予以处理", .direct⟩
theorem rule_5801dd930fe3_70 (e : Evidence) :
    review check_5801dd930fe3_70 e = success check_5801dd930fe3_70.mode ↔
    e.scope check_5801dd930fe3_70.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5801dd930fe3_70.authority = .yes ∧ e.version check_5801dd930fe3_70.authority = .yes ∧
    route check_5801dd930fe3_70 e = .yes ∧ e.performed check_5801dd930fe3_70.act = .yes ∧
    e.conformity check_5801dd930fe3_70.authority check_5801dd930fe3_70.act = .yes :=
  success_iff check_5801dd930fe3_70 e
example : tests check_5801dd930fe3_70 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第九十四条（节选）　省人民政府和设区的市人民政府制定的规章的备案审查，按照《山西省各级人民代表大会常务委员会规范性文件备案审查条例》的规定执行。
按明文援引核对办理
-/
def check_5801dd930fe3_94 : Rule :=
  ⟨"省人民政府和设区的市人民政府制定的规章的备案审查，", "按照", "《山西省各级人民代表大会常务委员会规范性文件备案审查条例》的规定", "执行", .direct⟩
theorem rule_5801dd930fe3_94 (e : Evidence) :
    review check_5801dd930fe3_94 e = success check_5801dd930fe3_94.mode ↔
    e.scope check_5801dd930fe3_94.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5801dd930fe3_94.authority = .yes ∧ e.version check_5801dd930fe3_94.authority = .yes ∧
    route check_5801dd930fe3_94 e = .yes ∧ e.performed check_5801dd930fe3_94.act = .yes ∧
    e.conformity check_5801dd930fe3_94.authority check_5801dd930fe3_94.act = .yes :=
  success_iff check_5801dd930fe3_94 e
example : tests check_5801dd930fe3_94 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第九十九条（节选）　省人民代表大会及其常务委员会制定的法规的修改和废止程序，按照本条例有关规定执行。
按明文援引核对办理
-/
def check_5801dd930fe3_99 : Rule :=
  ⟨"省人民代表大会及其常务委员会制定的法规的修改和废止程序，", "按照", "本条例有关规定", "执行", .direct⟩
theorem rule_5801dd930fe3_99 (e : Evidence) :
    review check_5801dd930fe3_99 e = success check_5801dd930fe3_99.mode ↔
    e.scope check_5801dd930fe3_99.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5801dd930fe3_99.authority = .yes ∧ e.version check_5801dd930fe3_99.authority = .yes ∧
    route check_5801dd930fe3_99 e = .yes ∧ e.performed check_5801dd930fe3_99.act = .yes ∧
    e.conformity check_5801dd930fe3_99.authority check_5801dd930fe3_99.act = .yes :=
  success_iff check_5801dd930fe3_99 e
example : tests check_5801dd930fe3_99 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第四十条（节选）　从事房地产价格评估、咨询、经纪等中介服务的机构，应当领取营业执照，并依照国家有关房地产中介服务从业资质的规定，取得房地产中介服务机构资质证书，在资质等级许可范围内从事中介服务活动。
按明文援引核对办理
-/
def check_f9c337ff9d6b_40 : Rule :=
  ⟨"从事房地产价格评估、咨询、经纪等中介服务的机构，应当领取营业执照，并", "依照", "国家有关房地产中介服务从业资质的规定", "取得房地产中介服务机构资质证书，在资质等级许可范围内从事中介服务活动", .direct⟩
theorem rule_f9c337ff9d6b_40 (e : Evidence) :
    review check_f9c337ff9d6b_40 e = success check_f9c337ff9d6b_40.mode ↔
    e.scope check_f9c337ff9d6b_40.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f9c337ff9d6b_40.authority = .yes ∧ e.version check_f9c337ff9d6b_40.authority = .yes ∧
    route check_f9c337ff9d6b_40 e = .yes ∧ e.performed check_f9c337ff9d6b_40.act = .yes ∧
    e.conformity check_f9c337ff9d6b_40.authority check_f9c337ff9d6b_40.act = .yes :=
  success_iff check_f9c337ff9d6b_40 e
example : tests check_f9c337ff9d6b_40 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山西省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd
原文节选
第二十四条（节选）　引进、培育数字经济领域技术、管理、市场和财务等优秀骨干人才的大数据企业，其骨干人才年薪达到规定数额的，按照有关规定给予奖励。
按明文援引核对办理
-/
def check_353f3def5c6e_24 : Rule :=
  ⟨"引进、培育数字经济领域技术、管理、市场和财务等优秀骨干人才的大数据企业，其骨干人才年薪达到规定数额的，", "按照", "有关规定", "给予奖励", .direct⟩
theorem rule_353f3def5c6e_24 (e : Evidence) :
    review check_353f3def5c6e_24 e = success check_353f3def5c6e_24.mode ↔
    e.scope check_353f3def5c6e_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_353f3def5c6e_24.authority = .yes ∧ e.version check_353f3def5c6e_24.authority = .yes ∧
    route check_353f3def5c6e_24 e = .yes ∧ e.performed check_353f3def5c6e_24.act = .yes ∧
    e.conformity check_353f3def5c6e_24.authority check_353f3def5c6e_24.act = .yes :=
  success_iff check_353f3def5c6e_24 e
example : tests check_353f3def5c6e_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第四十条（节选）　无固定工资收入代表的履职补贴，由人事代表工作委员会按照规定办理。
按明文援引核对办理
-/
def check_7c3410b654ad_40 : Rule :=
  ⟨"无固定工资收入代表的履职补贴，由人事代表工作委员会", "按照", "规定", "办理", .direct⟩
theorem rule_7c3410b654ad_40 (e : Evidence) :
    review check_7c3410b654ad_40 e = success check_7c3410b654ad_40.mode ↔
    e.scope check_7c3410b654ad_40.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7c3410b654ad_40.authority = .yes ∧ e.version check_7c3410b654ad_40.authority = .yes ∧
    route check_7c3410b654ad_40 e = .yes ∧ e.performed check_7c3410b654ad_40.act = .yes ∧
    e.conformity check_7c3410b654ad_40.authority check_7c3410b654ad_40.act = .yes :=
  success_iff check_7c3410b654ad_40 e
example : tests check_7c3410b654ad_40 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第二十六条（节选）　省人民政府，太原市、大同市人民政府的规章的备案、审查和撤销，依照《中华人民共和国立法法》和《山西省地方立法条例》的有关规定办理。
按明文援引核对办理
-/
def check_3b4db355cb08_26 : Rule :=
  ⟨"省人民政府，太原市、大同市人民政府的规章的备案、审查和撤销，", "依照", "《中华人民共和国立法法》和《山西省地方立法条例》的有关规定", "办理", .direct⟩
theorem rule_3b4db355cb08_26 (e : Evidence) :
    review check_3b4db355cb08_26 e = success check_3b4db355cb08_26.mode ↔
    e.scope check_3b4db355cb08_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3b4db355cb08_26.authority = .yes ∧ e.version check_3b4db355cb08_26.authority = .yes ∧
    route check_3b4db355cb08_26 e = .yes ∧ e.performed check_3b4db355cb08_26.act = .yes ∧
    e.conformity check_3b4db355cb08_26.authority check_3b4db355cb08_26.act = .yes :=
  success_iff check_3b4db355cb08_26 e
example : tests check_3b4db355cb08_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第三十九条（节选）　财政拨款且已建立工会组织的机关、事业单位的工会经费，由财政部门列入年度财政预算，机关、事业单位按照规定向同级总工会足额拨缴。
按明文援引核对办理
-/
def check_d71271ee31c6_39 : Rule :=
  ⟨"财政拨款且已建立工会组织的机关、事业单位的工会经费，由财政部门列入年度财政预算，机关、事业单位", "按照", "规定", "向同级总工会足额拨缴", .direct⟩
theorem rule_d71271ee31c6_39 (e : Evidence) :
    review check_d71271ee31c6_39 e = success check_d71271ee31c6_39.mode ↔
    e.scope check_d71271ee31c6_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d71271ee31c6_39.authority = .yes ∧ e.version check_d71271ee31c6_39.authority = .yes ∧
    route check_d71271ee31c6_39 e = .yes ∧ e.performed check_d71271ee31c6_39.act = .yes ∧
    e.conformity check_d71271ee31c6_39.authority check_d71271ee31c6_39.act = .yes :=
  success_iff check_d71271ee31c6_39 e
example : tests check_d71271ee31c6_39 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第七条（节选）　依法必须进行招标的工程建设项目采取公开招标方式的，招标人应当按照规定在国家或者省人民政府发展和改革行政主管部门指定的媒介上发布招标公告。
按明文援引核对办理
-/
def check_18b91f7b3923_7 : Rule :=
  ⟨"依法必须进行招标的工程建设项目采取公开招标方式的，招标人应当", "按照", "规定", "在国家或者省人民政府发展和改革行政主管部门指定的媒介上发布招标公告", .direct⟩
theorem rule_18b91f7b3923_7 (e : Evidence) :
    review check_18b91f7b3923_7 e = success check_18b91f7b3923_7.mode ↔
    e.scope check_18b91f7b3923_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_18b91f7b3923_7.authority = .yes ∧ e.version check_18b91f7b3923_7.authority = .yes ∧
    route check_18b91f7b3923_7 e = .yes ∧ e.performed check_18b91f7b3923_7.act = .yes ∧
    e.conformity check_18b91f7b3923_7.authority check_18b91f7b3923_7.act = .yes :=
  success_iff check_18b91f7b3923_7 e
example : tests check_18b91f7b3923_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a
原文节选
第二十三条（节选）　县级以上人民政府及其有关部门按照国家有关部门规定，通过政府购买服务等方式，支持志愿服务组织承接扶贫、济困、扶老、救孤、助残、救灾、助医、助学等领域的志愿服务及其运营管理。
按明文援引核对办理
-/
def check_ff656b7e3f30_23 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "按照", "国家有关部门规定", "通过政府购买服务等方式，支持志愿服务组织承接扶贫、济困、扶老、救孤、助残、救灾、助医、助学等领域的志愿服务及其运营管理", .direct⟩
theorem rule_ff656b7e3f30_23 (e : Evidence) :
    review check_ff656b7e3f30_23 e = success check_ff656b7e3f30_23.mode ↔
    e.scope check_ff656b7e3f30_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ff656b7e3f30_23.authority = .yes ∧ e.version check_ff656b7e3f30_23.authority = .yes ∧
    route check_ff656b7e3f30_23 e = .yes ∧ e.performed check_ff656b7e3f30_23.act = .yes ∧
    e.conformity check_ff656b7e3f30_23.authority check_ff656b7e3f30_23.act = .yes :=
  success_iff check_ff656b7e3f30_23 e
example : tests check_ff656b7e3f30_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第四十四条（节选）　涉及国家秘密的机关运行保障建设项目、政府采购、资产处置等按照有关规定执行。
按明文援引核对办理
-/
def check_4f43aa8b1966_44 : Rule :=
  ⟨"涉及国家秘密的机关运行保障建设项目、政府采购、资产处置等", "按照", "有关规定", "执行", .direct⟩
theorem rule_4f43aa8b1966_44 (e : Evidence) :
    review check_4f43aa8b1966_44 e = success check_4f43aa8b1966_44.mode ↔
    e.scope check_4f43aa8b1966_44.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4f43aa8b1966_44.authority = .yes ∧ e.version check_4f43aa8b1966_44.authority = .yes ∧
    route check_4f43aa8b1966_44 e = .yes ∧ e.performed check_4f43aa8b1966_44.act = .yes ∧
    e.conformity check_4f43aa8b1966_44.authority check_4f43aa8b1966_44.act = .yes :=
  success_iff check_4f43aa8b1966_44 e
example : tests check_4f43aa8b1966_44 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第三十四条（节选）　提倡居住建筑和其他公共建筑参照前款规定，对室内温度进行合理调控。
按参照援引核对办理
-/
def check_fe8bf1208709_34 : Rule :=
  ⟨"提倡居住建筑和其他公共建筑", "参照", "前款规定", "对室内温度进行合理调控", .analogous⟩
theorem rule_fe8bf1208709_34 (e : Evidence) :
    review check_fe8bf1208709_34 e = success check_fe8bf1208709_34.mode ↔
    e.scope check_fe8bf1208709_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fe8bf1208709_34.authority = .yes ∧ e.version check_fe8bf1208709_34.authority = .yes ∧
    route check_fe8bf1208709_34 e = .yes ∧ e.performed check_fe8bf1208709_34.act = .yes ∧
    e.conformity check_fe8bf1208709_34.authority check_fe8bf1208709_34.act = .yes :=
  success_iff check_fe8bf1208709_34 e
example : tests check_fe8bf1208709_34 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山西省清真食品监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03
原文节选
第十三条（节选）　清真食品生产经营许可证有效期届满，需要延续的，依照行政许可法的有关规定办理。
按明文援引核对办理
-/
def check_81b35950058a_13 : Rule :=
  ⟨"清真食品生产经营许可证有效期届满，需要延续的，", "依照", "行政许可法的有关规定", "办理", .direct⟩
theorem rule_81b35950058a_13 (e : Evidence) :
    review check_81b35950058a_13 e = success check_81b35950058a_13.mode ↔
    e.scope check_81b35950058a_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_81b35950058a_13.authority = .yes ∧ e.version check_81b35950058a_13.authority = .yes ∧
    route check_81b35950058a_13 e = .yes ∧ e.performed check_81b35950058a_13.act = .yes ∧
    e.conformity check_81b35950058a_13.authority check_81b35950058a_13.act = .yes :=
  success_iff check_81b35950058a_13 e
example : tests check_81b35950058a_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
