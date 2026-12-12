import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第二十五条（节选）　提请常务委员会审议的地方性法规案，有关专门委员会、常务委员会工作机构或办事机构应当就制定该地方性法规的必要性、可行性以及该地方性法规案中的专门性问题提出审议意见，并在四个月内向主任会议报告。
同案两步履行核对
-/
def check_16dfab14d359_25 : Rule :=
  ⟨"提请常务委员会审议的地方性法规案，有关专门委员会、常务委员会工作机构或办事机构应当", "就制定该地方性法规的必要性、可行性以及该地方性法规案中的专门性问题提出审议意见", "并", "在四个月内向主任会议报告", .must⟩
theorem rule_16dfab14d359_25 (e : Evidence) :
    review check_16dfab14d359_25 e = .met ↔ complete check_16dfab14d359_25 e :=
  met_iff check_16dfab14d359_25 e
example : tests check_16dfab14d359_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第十一条（节选）　新建、改建、扩建的公共建筑、商业街区、居住区等，应当根据停车设施配建标准配建，并与主体建筑同步设计、同步施工、同步验收、同步交付使用。
同案两步履行核对
-/
def check_baf0b35fe86c_11 : Rule :=
  ⟨"新建、改建、扩建的公共建筑、商业街区、居住区等，应当", "根据停车设施配建标准配建", "并", "与主体建筑同步设计、同步施工、同步验收、同步交付使用", .must⟩
theorem rule_baf0b35fe86c_11 (e : Evidence) :
    review check_baf0b35fe86c_11 e = .met ↔ complete check_baf0b35fe86c_11 e :=
  met_iff check_baf0b35fe86c_11 e
example : tests check_baf0b35fe86c_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第三十五条（节选）　停放非机动车应当整齐有序，不得影响道路通行和市容环境、秩序。
同案履行及禁止核对
-/
def check_baf0b35fe86c_35 : Rule :=
  ⟨"停放非机动车应当", "整齐有序", "不得", "影响道路通行和市容环境、秩序", .mustNot⟩
theorem rule_baf0b35fe86c_35 (e : Evidence) :
    review check_baf0b35fe86c_35 e = .met ↔ complete check_baf0b35fe86c_35 e :=
  met_iff check_baf0b35fe86c_35 e
example : tests check_baf0b35fe86c_35 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《洛阳市关林保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a
原文节选
第十条（节选）　在关林建设控制地带内进行工程建设，应当确保建设规模、体量、风格、色调与关林历史风貌相协调，不得破坏关林历史风貌。
同案履行及禁止核对
-/
def check_d1fe0527a545_10 : Rule :=
  ⟨"在关林建设控制地带内进行工程建设，应当", "确保建设规模、体量、风格、色调与关林历史风貌相协调", "不得", "破坏关林历史风貌", .mustNot⟩
theorem rule_d1fe0527a545_10 (e : Evidence) :
    review check_d1fe0527a545_10 e = .met ↔ complete check_d1fe0527a545_10 e :=
  met_iff check_d1fe0527a545_10 e
example : tests check_d1fe0527a545_10 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第二十三条（节选）　各类城乡规划经过修改后应当按照《中华人民共和国城乡规划法》、《河南省实施〈中华人民共和国城乡规划法〉办法》和本条例规定的程序报批，并向社会公布。
同案两步履行核对
-/
def check_a3a759068a4b_23 : Rule :=
  ⟨"各类城乡规划经过修改后应当", "按照《中华人民共和国城乡规划法》、《河南省实施〈中华人民共和国城乡规划法〉办法》和本条例规定的程序报批", "并", "向社会公布", .must⟩
theorem rule_a3a759068a4b_23 (e : Evidence) :
    review check_a3a759068a4b_23 e = .met ↔ complete check_a3a759068a4b_23 e :=
  met_iff check_a3a759068a4b_23 e
example : tests check_a3a759068a4b_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《洛阳市村级道路管理养护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1
原文节选
第十八条（节选）　农村规划宅基地、土地延包（调整）、通电、通水等，应当统筹安排，不得妨碍村级道路的畅通和安全。
同案履行及禁止核对
-/
def check_51c67d151935_18 : Rule :=
  ⟨"农村规划宅基地、土地延包（调整）、通电、通水等，应当", "统筹安排", "不得", "妨碍村级道路的畅通和安全", .mustNot⟩
theorem rule_51c67d151935_18 (e : Evidence) :
    review check_51c67d151935_18 e = .met ↔ complete check_51c67d151935_18 e :=
  met_iff check_51c67d151935_18 e
example : tests check_51c67d151935_18 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第十六条（节选）　市、县级湿地自然公园建设应当符合湿地自然公园总体规划，不得建设污染或者破坏湿地、自然景观和地质遗迹的工程设施。
同案履行及禁止核对
-/
def check_feaebb307d06_16 : Rule :=
  ⟨"市、县级湿地自然公园建设应当", "符合湿地自然公园总体规划", "不得", "建设污染或者破坏湿地、自然景观和地质遗迹的工程设施", .mustNot⟩
theorem rule_feaebb307d06_16 (e : Evidence) :
    review check_feaebb307d06_16 e = .met ↔ complete check_feaebb307d06_16 e :=
  met_iff check_feaebb307d06_16 e
example : tests check_feaebb307d06_16 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第三十一条（节选）　生产后的尾水必须回收利用，不得直接排放。
同案履行及禁止核对
-/
def check_e0e9044255aa_31 : Rule :=
  ⟨"生产后的尾水必须", "回收利用", "不得", "直接排放", .mustNot⟩
theorem rule_e0e9044255aa_31 (e : Evidence) :
    review check_e0e9044255aa_31 e = .met ↔ complete check_e0e9044255aa_31 e :=
  met_iff check_e0e9044255aa_31 e
example : tests check_e0e9044255aa_31 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《洛阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4e11423e8
原文节选
第十一条（节选）　该保护区应当保持历史风貌和传统文化生态，不得擅自改变与其依存的自然景观和人居环境。
同案履行及禁止核对
-/
def check_aef6dd94e169_11 : Rule :=
  ⟨"该保护区应当", "保持历史风貌和传统文化生态", "不得", "擅自改变与其依存的自然景观和人居环境", .mustNot⟩
theorem rule_aef6dd94e169_11 (e : Evidence) :
    review check_aef6dd94e169_11 e = .met ↔ complete check_aef6dd94e169_11 e :=
  met_iff check_aef6dd94e169_11 e
example : tests check_aef6dd94e169_11 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文节选
第十四条（节选）　龙门石窟保护区域和龙门景区内所有的石刻文物、古遗址、古墓葬、历史建筑物等人文资源和山体、森林植被、古树名木、野生动物、河流、地下水（温泉群）等自然资源应当严格保护，不得破坏或者随意改变。
同案履行及禁止核对
-/
def check_6b80aebe99ad_14 : Rule :=
  ⟨"龙门石窟保护区域和龙门景区内所有的石刻文物、古遗址、古墓葬、历史建筑物等人文资源和山体、森林植被、古树名木、野生动物、河流、地下水（温泉群）等自然资源应当", "严格保护", "不得", "破坏或者随意改变", .mustNot⟩
theorem rule_6b80aebe99ad_14 (e : Evidence) :
    review check_6b80aebe99ad_14 e = .met ↔ complete check_6b80aebe99ad_14 e :=
  met_iff check_6b80aebe99ad_14 e
example : tests check_6b80aebe99ad_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
