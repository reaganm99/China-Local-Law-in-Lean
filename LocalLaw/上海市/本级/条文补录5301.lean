import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第十七条（节选）　因产品存在缺陷造成人身、财产损害的，受害人可以向产品生产者要求赔偿，也可以向产品销售者要求赔偿。
两条可选路径核对
-/
def check_2515c7d45b79_17 : Rule := ⟨"因产品存在缺陷造成人身、财产损害的，受害人", "向产品生产者要求赔偿", "向产品销售者要求赔偿"⟩
theorem rule_2515c7d45b79_17 (e : Evidence) (choice : Selection) :
    review check_2515c7d45b79_17 e choice = .available ↔ fitsOption check_2515c7d45b79_17 e choice :=
  review_iff check_2515c7d45b79_17 e choice
example : tests check_2515c7d45b79_17 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《上海市人民代表大会关于代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87
原文节选
第五条（节选）　代表建议、批评和意见可以在市人民代表大会会议期间提出，也可以在闭会期间提出。
两条可选路径核对
-/
def check_51bcb0cf8e0a_5 : Rule := ⟨"代表建议、批评和意见", "在市人民代表大会会议期间提出", "在闭会期间提出"⟩
theorem rule_51bcb0cf8e0a_5 (e : Evidence) (choice : Selection) :
    review check_51bcb0cf8e0a_5 e choice = .available ↔ fitsOption check_51bcb0cf8e0a_5 e choice :=
  review_iff check_51bcb0cf8e0a_5 e choice
example : tests check_51bcb0cf8e0a_5 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第五十条（节选）　另行选举时，可以根据在第一次投票时得票多少的顺序确定候选人，也可以依照本规则规定的程序另行提名、确定候选人。
两条可选路径核对
-/
def check_7de648ef3620_50 : Rule := ⟨"另行选举时，", "根据在第一次投票时得票多少的顺序确定候选人", "依照本规则规定的程序另行提名、确定候选人"⟩
theorem rule_7de648ef3620_50 (e : Evidence) (choice : Selection) :
    review check_7de648ef3620_50 e choice = .available ↔ fitsOption check_7de648ef3620_50 e choice :=
  review_iff check_7de648ef3620_50 e choice
example : tests check_7de648ef3620_50 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第十条（节选）　本条列举的监督方式，可以单独运用，也可以综合运用。
两条可选路径核对
-/
def check_c63def2813fc_10 : Rule := ⟨"本条列举的监督方式，", "单独运用", "综合运用"⟩
theorem rule_c63def2813fc_10 (e : Evidence) (choice : Selection) :
    review check_c63def2813fc_10 e choice = .available ↔ fitsOption check_c63def2813fc_10 e choice :=
  review_iff check_c63def2813fc_10 e choice
example : tests check_c63def2813fc_10 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第五十四条（节选）　专题询问可以单独进行，也可以结合审议专项工作报告、执法检查报告或者其他报告进行。
两条可选路径核对
-/
def check_c63def2813fc_54 : Rule := ⟨"专题询问", "单独进行", "结合审议专项工作报告、执法检查报告或者其他报告进行"⟩
theorem rule_c63def2813fc_54 (e : Evidence) (choice : Selection) :
    review check_c63def2813fc_54 e choice = .available ↔ fitsOption check_c63def2813fc_54 e choice :=
  review_iff check_c63def2813fc_54 e choice
example : tests check_c63def2813fc_54 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第六十七条（节选）　常务委员会认为必要时，可以对人民政府、监察委员会、人民法院或者人民检察院对执法检查报告及审议意见研究处理情况或者执行决议情况组织开展跟踪监督，也可以委托有关专门委员会或者常务委员会有关工作机构依法组织开展跟踪监督。
两条可选路径核对
-/
def check_c63def2813fc_67 : Rule := ⟨"常务委员会认为必要时，", "对人民政府、监察委员会、人民法院或者人民检察院对执法检查报告及审议意见研究处理情况或者执行决议情况组织开展跟踪监督", "委托有关专门委员会或者常务委员会有关工作机构依法组织开展跟踪监督"⟩
theorem rule_c63def2813fc_67 (e : Evidence) (choice : Selection) :
    review check_c63def2813fc_67 e choice = .available ↔ fitsOption check_c63def2813fc_67 e choice :=
  review_iff check_c63def2813fc_67 e choice
example : tests check_c63def2813fc_67 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《上海市合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fdf3bfb74d2
原文节选
第十五条（节选）　消费者认为格式条款违反本条例规定，侵害其合法权益的，可以向市场监督管理部门、消费者权益保护委员会提出投诉，也可以依法向人民法院提起诉讼。
两条可选路径核对
-/
def check_c6cf1b4271b6_15 : Rule := ⟨"消费者认为格式条款违反本条例规定，侵害其合法权益的，", "向市场监督管理部门、消费者权益保护委员会提出投诉", "依法向人民法院提起诉讼"⟩
theorem rule_c6cf1b4271b6_15 (e : Evidence) (choice : Selection) :
    review check_c6cf1b4271b6_15 e choice = .available ↔ fitsOption check_c6cf1b4271b6_15 e choice :=
  review_iff check_c6cf1b4271b6_15 e choice
example : tests check_c6cf1b4271b6_15 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第二十七条（节选）　乡镇人民政府、街道办事处可以自行运营管理社区托育点，也可以通过购买服务、委托运营等方式委托具备相应资质、条件的学前教育机构或者托育机构运营管理。
两条可选路径核对
-/
def check_c1af9d7fab8a_27 : Rule := ⟨"乡镇人民政府、街道办事处", "自行运营管理社区托育点", "通过购买服务、委托运营等方式委托具备相应资质、条件的学前教育机构或者托育机构运营管理"⟩
theorem rule_c1af9d7fab8a_27 (e : Evidence) (choice : Selection) :
    review check_c1af9d7fab8a_27 e choice = .available ↔ fitsOption check_c1af9d7fab8a_27 e choice :=
  review_iff check_c1af9d7fab8a_27 e choice
example : tests check_c1af9d7fab8a_27 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第十一条（节选）　志愿者可以自行注册，也可以通过志愿服务组织进行注册。
两条可选路径核对
-/
def check_bfa4b7a34e12_11 : Rule := ⟨"志愿者", "自行注册", "通过志愿服务组织进行注册"⟩
theorem rule_bfa4b7a34e12_11 (e : Evidence) (choice : Selection) :
    review check_bfa4b7a34e12_11 e choice = .available ↔ fitsOption check_bfa4b7a34e12_11 e choice :=
  review_iff check_bfa4b7a34e12_11 e choice
example : tests check_bfa4b7a34e12_11 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第五十六条（节选）　市场主体可以通过依法设立的数据交易所进行数据交易，也可以依法自行交易。
两条可选路径核对
-/
def check_73ae098bb7c2_56 : Rule := ⟨"市场主体", "通过依法设立的数据交易所进行数据交易", "依法自行交易"⟩
theorem rule_73ae098bb7c2_56 (e : Evidence) (choice : Selection) :
    review check_73ae098bb7c2_56 e choice = .available ↔ fitsOption check_73ae098bb7c2_56 e choice :=
  review_iff check_73ae098bb7c2_56 e choice
example : tests check_73ae098bb7c2_56 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
