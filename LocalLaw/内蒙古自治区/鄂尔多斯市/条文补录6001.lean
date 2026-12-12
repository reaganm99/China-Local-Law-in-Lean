import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文节选
第三十四条（节选）　非机动车停放应当整齐有序，不得影响道路通行和市容环境秩序。
同案履行及禁止核对
-/
def check_445459cded0a_34 : Rule :=
  ⟨"非机动车停放应当", "整齐有序", "不得", "影响道路通行和市容环境秩序", .mustNot⟩
theorem rule_445459cded0a_34 (e : Evidence) :
    review check_445459cded0a_34 e = .met ↔ complete check_445459cded0a_34 e :=
  met_iff check_445459cded0a_34 e
example : tests check_445459cded0a_34 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第四十三条（节选）　有条件的村镇棚圈应当与生活区分设，不得临街临路搭建缺少有效遮挡的棚圈。
同案履行及禁止核对
-/
def check_1a31f5ffe9b1_43 : Rule :=
  ⟨"有条件的村镇棚圈应当", "与生活区分设", "不得", "临街临路搭建缺少有效遮挡的棚圈", .mustNot⟩
theorem rule_1a31f5ffe9b1_43 (e : Evidence) :
    review check_1a31f5ffe9b1_43 e = .met ↔ complete check_1a31f5ffe9b1_43 e :=
  met_iff check_1a31f5ffe9b1_43 e
example : tests check_1a31f5ffe9b1_43 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第二十八条（节选）　市、旗区人民政府及其有关部门应当依法及时办理沙漠沙地治理项目的报批、变更、招投标等相关手续，保障项目顺利实施。
并列行动分别核对
-/
def check_d1405020d9d6_28 : Rule :=
  ⟨"市、旗区人民政府及其有关部门应当", "依法及时办理沙漠沙地治理项目的报批、变更、招投标等相关手续", "", "保障项目顺利实施", .must⟩
theorem rule_d1405020d9d6_28 (e : Evidence) :
    review check_d1405020d9d6_28 e = .met ↔ complete check_d1405020d9d6_28 e :=
  met_iff check_d1405020d9d6_28 e
example : tests check_d1405020d9d6_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第四十一条（节选）　智能网联汽车以及功能型无人车的安全员等基本信息发生变更的，应用主体应当对安全性自我声明的信息进行更新，并向工业和信息化部门提交变更说明以及相应材料。
同案两步履行核对
-/
def check_f34818534d4b_41 : Rule :=
  ⟨"智能网联汽车以及功能型无人车的安全员等基本信息发生变更的，应用主体应当", "对安全性自我声明的信息进行更新", "并", "向工业和信息化部门提交变更说明以及相应材料", .must⟩
theorem rule_f34818534d4b_41 (e : Evidence) :
    review check_f34818534d4b_41 e = .met ↔ complete check_f34818534d4b_41 e :=
  met_iff check_f34818534d4b_41 e
example : tests check_f34818534d4b_41 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第四十条（节选）　新建、改建、扩建的建设项目，应当配套建设节水设施，并与主体工程同时设计、同时施工、同时投入使用。
同案两步履行核对
-/
def check_50b22565abb8_40 : Rule :=
  ⟨"新建、改建、扩建的建设项目，应当", "配套建设节水设施", "并", "与主体工程同时设计、同时施工、同时投入使用", .must⟩
theorem rule_50b22565abb8_40 (e : Evidence) :
    review check_50b22565abb8_40 e = .met ↔ complete check_50b22565abb8_40 e :=
  met_iff check_50b22565abb8_40 e
example : tests check_50b22565abb8_40 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第四十一条（节选）　农牧业灌溉应当采用滴灌、喷灌、水肥一体化等先进节水方式，不得大水漫灌。
同案履行及禁止核对
-/
def check_50b22565abb8_41 : Rule :=
  ⟨"农牧业灌溉应当", "采用滴灌、喷灌、水肥一体化等先进节水方式", "不得", "大水漫灌", .mustNot⟩
theorem rule_50b22565abb8_41 (e : Evidence) :
    review check_50b22565abb8_41 e = .met ↔ complete check_50b22565abb8_41 e :=
  met_iff check_50b22565abb8_41 e
example : tests check_50b22565abb8_41 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第十二条（节选）　开发利用自然资源或者从事影响生态环境的建设活动，应当严守生态保护红线，不得造成生态环境的损害。
同案履行及禁止核对
-/
def check_acf0f3999ed2_12 : Rule :=
  ⟨"开发利用自然资源或者从事影响生态环境的建设活动，应当", "严守生态保护红线", "不得", "造成生态环境的损害", .mustNot⟩
theorem rule_acf0f3999ed2_12 (e : Evidence) :
    review check_acf0f3999ed2_12 e = .met ↔ complete check_acf0f3999ed2_12 e :=
  met_iff check_acf0f3999ed2_12 e
example : tests check_acf0f3999ed2_12 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
