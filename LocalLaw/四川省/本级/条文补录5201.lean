import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第五十八条（节选）　国家规定的适用于自贸试验区改革试点措施发生调整的，按照国家规定执行。
单类引用要求核对
-/
def check_ad3144615eaa_58 : Rule :=
  ⟨"国家规定的适用于自贸试验区改革试点措施发生调整的，", "按照国家规定", .national, none, "执行"⟩
theorem rule_ad3144615eaa_58 (e : Evidence) :
    review check_ad3144615eaa_58 e = .conforms ↔ aligned check_ad3144615eaa_58 e :=
  aligned_iff check_ad3144615eaa_58 e
example : tests check_ad3144615eaa_58 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第二条（节选）　地方各级人民代表大会代表依照法律规定选举产生。
单类引用要求核对
-/
def check_2b47bed82cb9_2 : Rule :=
  ⟨"地方各级人民代表大会代表", "依照法律规定", .laws, none, "选举产生"⟩
theorem rule_2b47bed82cb9_2 (e : Evidence) :
    review check_2b47bed82cb9_2 e = .conforms ↔ aligned check_2b47bed82cb9_2 e :=
  aligned_iff check_2b47bed82cb9_2 e
example : tests check_2b47bed82cb9_2 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第六条（节选）　当地驻军代表的选举，按照有关法律法规的规定办理。
两类引用要求核对
-/
def check_9dd5f7b353fc_6 : Rule :=
  ⟨"当地驻军代表的选举，", "按照有关法律法规的规定", .laws, (some .regulations), "办理"⟩
theorem rule_9dd5f7b353fc_6 (e : Evidence) :
    review check_9dd5f7b353fc_6 e = .conforms ↔ aligned check_9dd5f7b353fc_6 e :=
  aligned_iff check_9dd5f7b353fc_6 e
example : tests check_9dd5f7b353fc_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第二十二条（节选）　公路养护作业单位应当具有与其承担的养护工程项目相适应的人员、设备和技术，具体管理办法由省人民政府交通行政主管部门依照国家有关规定制定。
单类引用要求核对
-/
def check_2767d51d3de0_22 : Rule :=
  ⟨"公路养护作业单位应当具有与其承担的养护工程项目相适应的人员、设备和技术，具体管理办法由省人民政府交通行政主管部门", "依照国家有关规定", .national, none, "制定"⟩
theorem rule_2767d51d3de0_22 (e : Evidence) :
    review check_2767d51d3de0_22 e = .conforms ↔ aligned check_2767d51d3de0_22 e :=
  aligned_iff check_2767d51d3de0_22 e
example : tests check_2767d51d3de0_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文节选
第三十四条（节选）　农民专业合作社按照国家规定享受税收优惠。
单类引用要求核对
-/
def check_9c84d3cee64d_34 : Rule :=
  ⟨"农民专业合作社", "按照国家规定", .national, none, "享受税收优惠"⟩
theorem rule_9c84d3cee64d_34 (e : Evidence) :
    review check_9c84d3cee64d_34 e = .conforms ↔ aligned check_9c84d3cee64d_34 e :=
  aligned_iff check_9c84d3cee64d_34 e
example : tests check_9c84d3cee64d_34 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文节选
第二十一条（节选）　房屋出租人应当按照国家和本省相关规定，如实登记承租人身份信息和通信方式。
两类引用要求核对
-/
def check_2734ba00ba2a_21 : Rule :=
  ⟨"房屋出租人应当", "按照国家和本省相关规定", .national, (some .provincial), "如实登记承租人身份信息和通信方式"⟩
theorem rule_2734ba00ba2a_21 (e : Evidence) :
    review check_2734ba00ba2a_21 e = .conforms ↔ aligned check_2734ba00ba2a_21 e :=
  aligned_iff check_2734ba00ba2a_21 e
example : tests check_2734ba00ba2a_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第十四条（节选）　各级国土空间规划经批准后，按照国家和省相关规定，在本行政区域内公布。
两类引用要求核对
-/
def check_151546df6503_14 : Rule :=
  ⟨"各级国土空间规划经批准后，", "按照国家和省相关规定", .national, (some .provincial), "在本行政区域内公布"⟩
theorem rule_151546df6503_14 (e : Evidence) :
    review check_151546df6503_14 e = .conforms ↔ aligned check_151546df6503_14 e :=
  aligned_iff check_151546df6503_14 e
example : tests check_151546df6503_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第四十条（节选）　市（州）、县（市、区）人民政府应当结合当地经济社会发展水平等实际情况，按照省有关规定确定征收集体建设用地和集体未利用地的补偿标准。
单类引用要求核对
-/
def check_151546df6503_40 : Rule :=
  ⟨"市（州）、县（市、区）人民政府应当结合当地经济社会发展水平等实际情况，", "按照省有关规定", .provincial, none, "确定征收集体建设用地和集体未利用地的补偿标准"⟩
theorem rule_151546df6503_40 (e : Evidence) :
    review check_151546df6503_40 e = .conforms ↔ aligned check_151546df6503_40 e :=
  aligned_iff check_151546df6503_40 e
example : tests check_151546df6503_40 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第五十九条（节选）　市（州）、县（市、区）人民政府应当采取措施，统筹推进集体经营性建设用地以出让、出租等方式交由单位或者个人有偿使用，具体条件、程序等依照国家和省有关规定执行。
两类引用要求核对
-/
def check_151546df6503_59 : Rule :=
  ⟨"市（州）、县（市、区）人民政府应当采取措施，统筹推进集体经营性建设用地以出让、出租等方式交由单位或者个人有偿使用，具体条件、程序等", "依照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_151546df6503_59 (e : Evidence) :
    review check_151546df6503_59 e = .conforms ↔ aligned check_151546df6503_59 e :=
  aligned_iff check_151546df6503_59 e
example : tests check_151546df6503_59 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第五条（节选）　工会依照法律规定通过职工代表大会或者其他形式，组织职工参与本单位的民主选举、民主协商、民主决策、民主管理和民主监督，保障职工民主权利的实现。
单类引用要求核对
-/
def check_77dc3832dd4d_5 : Rule :=
  ⟨"工会", "依照法律规定", .laws, none, "通过职工代表大会或者其他形式，组织职工参与本单位的民主选举、民主协商、民主决策、民主管理和民主监督，保障职工民主权利的实现"⟩
theorem rule_77dc3832dd4d_5 (e : Evidence) :
    review check_77dc3832dd4d_5 e = .conforms ↔ aligned check_77dc3832dd4d_5 e :=
  aligned_iff check_77dc3832dd4d_5 e
example : tests check_77dc3832dd4d_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第三十六条（节选）　国有企业职工代表大会是企业实行民主管理的基本形式，是职工行使民主管理权力的机构，依照法律规定行使职权。
单类引用要求核对
-/
def check_77dc3832dd4d_36 : Rule :=
  ⟨"国有企业职工代表大会是企业实行民主管理的基本形式，是职工行使民主管理权力的机构，", "依照法律规定", .laws, none, "行使职权"⟩
theorem rule_77dc3832dd4d_36 (e : Evidence) :
    review check_77dc3832dd4d_36 e = .conforms ↔ aligned check_77dc3832dd4d_36 e :=
  aligned_iff check_77dc3832dd4d_36 e
example : tests check_77dc3832dd4d_36 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省《中华人民共和国归侨侨眷权益保护法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128849a9d3cb1
原文节选
第二条（节选）　归侨、侨眷的身份由县级以上人民政府负责侨务工作的机构依照法律、行政法规的有关规定确认；
两类引用要求核对
-/
def check_140b3322df49_2 : Rule :=
  ⟨"归侨、侨眷的身份由县级以上人民政府负责侨务工作的机构", "依照法律、行政法规的有关规定", .laws, (some .administrative), "确认"⟩
theorem rule_140b3322df49_2 (e : Evidence) :
    review check_140b3322df49_2 e = .conforms ↔ aligned check_140b3322df49_2 e :=
  aligned_iff check_140b3322df49_2 e
example : tests check_140b3322df49_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第十二条（节选）　教师资格认定部门按照国家有关规定确定。
单类引用要求核对
-/
def check_76e25cb8a3bc_12 : Rule :=
  ⟨"教师资格认定部门", "按照国家有关规定", .national, none, "确定"⟩
theorem rule_76e25cb8a3bc_12 (e : Evidence) :
    review check_76e25cb8a3bc_12 e = .conforms ↔ aligned check_76e25cb8a3bc_12 e :=
  aligned_iff check_76e25cb8a3bc_12 e
example : tests check_76e25cb8a3bc_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省《中华人民共和国民办教育促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be
原文节选
第十条（节选）　民办学校的终止和清算，按照有关法律法规规定办理。
两类引用要求核对
-/
def check_2d6dc5288e99_10 : Rule :=
  ⟨"民办学校的终止和清算，", "按照有关法律法规规定", .laws, (some .regulations), "办理"⟩
theorem rule_2d6dc5288e99_10 (e : Evidence) :
    review check_2d6dc5288e99_10 e = .conforms ↔ aligned check_2d6dc5288e99_10 e :=
  aligned_iff check_2d6dc5288e99_10 e
example : tests check_2d6dc5288e99_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第二十六条（节选）　气象有偿服务收费办法和标准按照国家和省的规定执行。
两类引用要求核对
-/
def check_d23a15aa40df_26 : Rule :=
  ⟨"气象有偿服务收费办法和标准", "按照国家和省的规定", .national, (some .provincial), "执行"⟩
theorem rule_d23a15aa40df_26 (e : Evidence) :
    review check_d23a15aa40df_26 e = .conforms ↔ aligned check_d23a15aa40df_26 e :=
  aligned_iff check_d23a15aa40df_26 e
example : tests check_d23a15aa40df_26 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第三十八条（节选）　生产、使用列入国家和省推广目录的节能产品、节能技术，以及进口节能科技开发用品、购置节能专用设备的，按照国家和省有关规定享受税收优惠扶持政策。
两类引用要求核对
-/
def check_085d916a94dc_38 : Rule :=
  ⟨"生产、使用列入国家和省推广目录的节能产品、节能技术，以及进口节能科技开发用品、购置节能专用设备的，", "按照国家和省有关规定", .national, (some .provincial), "享受税收优惠扶持政策"⟩
theorem rule_085d916a94dc_38 (e : Evidence) :
    review check_085d916a94dc_38 e = .conforms ↔ aligned check_085d916a94dc_38 e :=
  aligned_iff check_085d916a94dc_38 e
example : tests check_085d916a94dc_38 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第九条（节选）　机动车号牌号码应当通过计算机自动选取，或者按照国家相关规定自行编排；
单类引用要求核对
-/
def check_89eb25c392be_9 : Rule :=
  ⟨"机动车号牌号码应当通过计算机自动选取，或者", "按照国家相关规定", .national, none, "自行编排"⟩
theorem rule_89eb25c392be_9 (e : Evidence) :
    review check_89eb25c392be_9 e = .conforms ↔ aligned check_89eb25c392be_9 e :=
  aligned_iff check_89eb25c392be_9 e
example : tests check_89eb25c392be_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第八条（节选）　对在野生动物保护和科学研究等方面成绩显著的组织和个人，由县级以上地方人民政府按照国家有关规定给予表彰和奖励。
单类引用要求核对
-/
def check_03e2e02345c9_8 : Rule :=
  ⟨"对在野生动物保护和科学研究等方面成绩显著的组织和个人，由县级以上地方人民政府", "按照国家有关规定", .national, none, "给予表彰和奖励"⟩
theorem rule_03e2e02345c9_8 (e : Evidence) :
    review check_03e2e02345c9_8 e = .conforms ↔ aligned check_03e2e02345c9_8 e :=
  aligned_iff check_03e2e02345c9_8 e
example : tests check_03e2e02345c9_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第三十一条（节选）　省人民代表大会常务委员会接受公民对省人民代表大会常务委员会任命的国家机关工作人员的检举、揭发和控告，根据有关法律规定认真处理。
单类引用要求核对
-/
def check_18882679a19f_31 : Rule :=
  ⟨"省人民代表大会常务委员会接受公民对省人民代表大会常务委员会任命的国家机关工作人员的检举、揭发和控告，", "根据有关法律规定", .laws, none, "认真处理"⟩
theorem rule_18882679a19f_31 (e : Evidence) :
    review check_18882679a19f_31 e = .conforms ↔ aligned check_18882679a19f_31 e :=
  aligned_iff check_18882679a19f_31 e
example : tests check_18882679a19f_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第三十条（节选）　列入名录的中国传统村落警示和退出名录按照国家相关规定执行。
单类引用要求核对
-/
def check_2faf9ab3acd2_30 : Rule :=
  ⟨"列入名录的中国传统村落警示和退出名录", "按照国家相关规定", .national, none, "执行"⟩
theorem rule_2faf9ab3acd2_30 (e : Evidence) :
    review check_2faf9ab3acd2_30 e = .conforms ↔ aligned check_2faf9ab3acd2_30 e :=
  aligned_iff check_2faf9ab3acd2_30 e
example : tests check_2faf9ab3acd2_30 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第十条（节选）　对在体育事业发展中做出突出贡献的组织和个人，按照国家和省有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_f25451725166_10 : Rule :=
  ⟨"对在体育事业发展中做出突出贡献的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰和奖励"⟩
theorem rule_f25451725166_10 (e : Evidence) :
    review check_f25451725166_10 e = .conforms ↔ aligned check_f25451725166_10 e :=
  aligned_iff check_f25451725166_10 e
example : tests check_f25451725166_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第二十七条（节选）　体育赛事按照国家有关规定实行分级分类管理。
单类引用要求核对
-/
def check_f25451725166_27 : Rule :=
  ⟨"体育赛事", "按照国家有关规定", .national, none, "实行分级分类管理"⟩
theorem rule_f25451725166_27 (e : Evidence) :
    review check_f25451725166_27 e = .conforms ↔ aligned check_f25451725166_27 e :=
  aligned_iff check_f25451725166_27 e
example : tests check_f25451725166_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第五十九条（节选）　企业、研究开发机构和高等院校取得的技术转让所得，以及在技术转让过程中产生的与技术转让项目密切相关的技术咨询、技术服务和技术培训等收入，按照国家和省有关规定享受税收优惠。
两类引用要求核对
-/
def check_f0cd6d75015f_59 : Rule :=
  ⟨"企业、研究开发机构和高等院校取得的技术转让所得，以及在技术转让过程中产生的与技术转让项目密切相关的技术咨询、技术服务和技术培训等收入，", "按照国家和省有关规定", .national, (some .provincial), "享受税收优惠"⟩
theorem rule_f0cd6d75015f_59 (e : Evidence) :
    review check_f0cd6d75015f_59 e = .conforms ↔ aligned check_f0cd6d75015f_59 e :=
  aligned_iff check_f0cd6d75015f_59 e
example : tests check_f0cd6d75015f_59 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第六十一条（节选）　支持科技企业孵化器、大学科技园、众创空间、高新技术产业开发区、科技城等科技企业孵化机构、科技创新服务平台为科技型中小微企业的科技成果转化提供孵化场地、创业辅导、中间试验、研究开发与管理咨询等服务，并按照国家和省有关规定享受优惠政策。
两类引用要求核对
-/
def check_f0cd6d75015f_61 : Rule :=
  ⟨"支持科技企业孵化器、大学科技园、众创空间、高新技术产业开发区、科技城等科技企业孵化机构、科技创新服务平台为科技型中小微企业的科技成果转化提供孵化场地、创业辅导、中间试验、研究开发与管理咨询等服务，并", "按照国家和省有关规定", .national, (some .provincial), "享受优惠政策"⟩
theorem rule_f0cd6d75015f_61 (e : Evidence) :
    review check_f0cd6d75015f_61 e = .conforms ↔ aligned check_f0cd6d75015f_61 e :=
  aligned_iff check_f0cd6d75015f_61 e
example : tests check_f0cd6d75015f_61 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第三十四条（节选）　社会体育指导员技术等级的认定标准和程序，按照国家有关规定执行。
单类引用要求核对
-/
def check_b9927828a38e_34 : Rule :=
  ⟨"社会体育指导员技术等级的认定标准和程序，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_b9927828a38e_34 (e : Evidence) :
    review check_b9927828a38e_34 e = .conforms ↔ aligned check_b9927828a38e_34 e :=
  aligned_iff check_b9927828a38e_34 e
example : tests check_b9927828a38e_34 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第五十条（节选）　对在公共法律服务工作中作出突出贡献的公民、法人和其他组织，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_711c07427cd1_50 : Rule :=
  ⟨"对在公共法律服务工作中作出突出贡献的公民、法人和其他组织，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_711c07427cd1_50 (e : Evidence) :
    review check_711c07427cd1_50 e = .conforms ↔ aligned check_711c07427cd1_50 e :=
  aligned_iff check_711c07427cd1_50 e
example : tests check_711c07427cd1_50 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第二十七条（节选）　革命烈士墓、知名人士墓、华侨祖墓，具有历史、艺术、科学价值的古墓以及外国人在华墓地的管理，按照国家有关规定执行。
单类引用要求核对
-/
def check_1c5f20a953df_27 : Rule :=
  ⟨"革命烈士墓、知名人士墓、华侨祖墓，具有历史、艺术、科学价值的古墓以及外国人在华墓地的管理，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_1c5f20a953df_27 (e : Evidence) :
    review check_1c5f20a953df_27 e = .conforms ↔ aligned check_1c5f20a953df_27 e :=
  aligned_iff check_1c5f20a953df_27 e
example : tests check_1c5f20a953df_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省公民旁听省人民代表大会及其常务委员会会议规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0b8104325fc
原文节选
第一条（节选）　为了加强人民对省人民代表大会及其常务委员会依法行使职权的监督，进一步扩大公民有序政治参与，根据有关法律规定，结合四川省实际，制定本规定。
单类引用要求核对
-/
def check_b5e5433c1ca5_1 : Rule :=
  ⟨"为了加强人民对省人民代表大会及其常务委员会依法行使职权的监督，进一步扩大公民有序政治参与，", "根据有关法律规定", .laws, none, "结合四川省实际，制定本规定"⟩
theorem rule_b5e5433c1ca5_1 (e : Evidence) :
    review check_b5e5433c1ca5_1 e = .conforms ↔ aligned check_b5e5433c1ca5_1 e :=
  aligned_iff check_b5e5433c1ca5_1 e
example : tests check_b5e5433c1ca5_1 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第四十一条（节选）　省人民政府民政、人力资源社会保障、卫生健康等部门按照国家有关规定健全养老服务职业技能等级认定、专业技术岗位和技能岗位评聘等制度，畅通高技能人才与专业技术人才职业发展通道，提升养老服务人员职业化、专业化水平。
单类引用要求核对
-/
def check_45cf83735c66_41 : Rule :=
  ⟨"省人民政府民政、人力资源社会保障、卫生健康等部门", "按照国家有关规定", .national, none, "健全养老服务职业技能等级认定、专业技术岗位和技能岗位评聘等制度，畅通高技能人才与专业技术人才职业发展通道，提升养老服务人员职业化、专业化水平"⟩
theorem rule_45cf83735c66_41 (e : Evidence) :
    review check_45cf83735c66_41 e = .conforms ↔ aligned check_45cf83735c66_41 e :=
  aligned_iff check_45cf83735c66_41 e
example : tests check_45cf83735c66_41 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c019699b7dc8
原文节选
第二十二条（节选）　军用输油、输水、输气管道、输电线路和军用测量标志的保护依照相关法律法规的规定执行。
两类引用要求核对
-/
def check_3aff882d0371_22 : Rule :=
  ⟨"军用输油、输水、输气管道、输电线路和军用测量标志的保护", "依照相关法律法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_3aff882d0371_22 (e : Evidence) :
    review check_3aff882d0371_22 e = .conforms ↔ aligned check_3aff882d0371_22 e :=
  aligned_iff check_3aff882d0371_22 e
example : tests check_3aff882d0371_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第三十四条（节选）　从事农业机械科研开发、制造以及农业机械生产作业服务等活动的，按照国家规定给予税收优惠。
单类引用要求核对
-/
def check_bd4995be051a_34 : Rule :=
  ⟨"从事农业机械科研开发、制造以及农业机械生产作业服务等活动的，", "按照国家规定", .national, none, "给予税收优惠"⟩
theorem rule_bd4995be051a_34 (e : Evidence) :
    review check_bd4995be051a_34 e = .conforms ↔ aligned check_bd4995be051a_34 e :=
  aligned_iff check_bd4995be051a_34 e
example : tests check_bd4995be051a_34 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第十八条（节选）　县道、乡道建设使用土地由县级以上地方人民政府自然资源部门依照有关法律、法规的规定办理。
两类引用要求核对
-/
def check_a98e25c936a4_18 : Rule :=
  ⟨"县道、乡道建设使用土地由县级以上地方人民政府自然资源部门", "依照有关法律、法规的规定", .laws, (some .regulations), "办理"⟩
theorem rule_a98e25c936a4_18 (e : Evidence) :
    review check_a98e25c936a4_18 e = .conforms ↔ aligned check_a98e25c936a4_18 e :=
  aligned_iff check_a98e25c936a4_18 e
example : tests check_a98e25c936a4_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第四十三条（节选）　农村公路养护工程按照国家有关规定实行质量缺陷责任期制度。
单类引用要求核对
-/
def check_a98e25c936a4_43 : Rule :=
  ⟨"农村公路养护工程", "按照国家有关规定", .national, none, "实行质量缺陷责任期制度"⟩
theorem rule_a98e25c936a4_43 (e : Evidence) :
    review check_a98e25c936a4_43 e = .conforms ↔ aligned check_a98e25c936a4_43 e :=
  aligned_iff check_a98e25c936a4_43 e
example : tests check_a98e25c936a4_43 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128851feb3d0f
原文节选
第二十条（节选）　捐赠公益事业工程项目金额较大的，捐赠人要求在捐赠工程项目内部场所为其本人或者亲属塑像纪念的，按照国家有关规定办理。
单类引用要求核对
-/
def check_98f9dab39c31_20 : Rule :=
  ⟨"捐赠公益事业工程项目金额较大的，捐赠人要求在捐赠工程项目内部场所为其本人或者亲属塑像纪念的，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_98f9dab39c31_20 (e : Evidence) :
    review check_98f9dab39c31_20 e = .conforms ↔ aligned check_98f9dab39c31_20 e :=
  aligned_iff check_98f9dab39c31_20 e
example : tests check_98f9dab39c31_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第三条（节选）　华侨身份的确认，由县级以上地方各级人民政府负责侨务工作的机构，按照国家和本省有关规定，根据本人申请审核认定。
两类引用要求核对
-/
def check_3b792411e3e0_3 : Rule :=
  ⟨"华侨身份的确认，由县级以上地方各级人民政府负责侨务工作的机构，", "按照国家和本省有关规定", .national, (some .provincial), "根据本人申请审核认定"⟩
theorem rule_3b792411e3e0_3 (e : Evidence) :
    review check_3b792411e3e0_3 e = .conforms ↔ aligned check_3b792411e3e0_3 e :=
  aligned_iff check_3b792411e3e0_3 e
example : tests check_3b792411e3e0_3 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第十六条（节选）　华侨向本省公益性社会团体和公益性非营利的事业单位捐赠的用于公益事业的进口物资，依照法律、行政法规的规定减征或者免征进口关税和进口环节增值税。
两类引用要求核对
-/
def check_3b792411e3e0_16 : Rule :=
  ⟨"华侨向本省公益性社会团体和公益性非营利的事业单位捐赠的用于公益事业的进口物资，", "依照法律、行政法规的规定", .laws, (some .administrative), "减征或者免征进口关税和进口环节增值税"⟩
theorem rule_3b792411e3e0_16 (e : Evidence) :
    review check_3b792411e3e0_16 e = .conforms ↔ aligned check_3b792411e3e0_16 e :=
  aligned_iff check_3b792411e3e0_16 e
example : tests check_3b792411e3e0_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第十七条（节选）　对国家和本省经济发展、社会建设、开放合作有突出贡献的华侨，按照国家和本省有关规定给予表彰或者奖励。
两类引用要求核对
-/
def check_3b792411e3e0_17 : Rule :=
  ⟨"对国家和本省经济发展、社会建设、开放合作有突出贡献的华侨，", "按照国家和本省有关规定", .national, (some .provincial), "给予表彰或者奖励"⟩
theorem rule_3b792411e3e0_17 (e : Evidence) :
    review check_3b792411e3e0_17 e = .conforms ↔ aligned check_3b792411e3e0_17 e :=
  aligned_iff check_3b792411e3e0_17 e
example : tests check_3b792411e3e0_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省古籍保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d
原文节选
第三十一条（节选）　对在古籍保护利用中做出突出贡献的公民、法人和其他组织，由县级以上地方人民政府按照国家、省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_6e8a1f28d88d_31 : Rule :=
  ⟨"对在古籍保护利用中做出突出贡献的公民、法人和其他组织，由县级以上地方人民政府", "按照国家、省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_6e8a1f28d88d_31 (e : Evidence) :
    review check_6e8a1f28d88d_31 e = .conforms ↔ aligned check_6e8a1f28d88d_31 e :=
  aligned_iff check_6e8a1f28d88d_31 e
example : tests check_6e8a1f28d88d_31 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第二十一条（节选）　按照国家规定实行排污许可管理的企业事业单位和其他生产经营者，应当依法向设区的市级以上地方人民政府生态环境主管部门申请取得排污许可证，按照排污许可证的规定排放污染物；
单类引用要求核对
-/
def check_2776517efd7d_21 : Rule :=
  ⟨"", "按照国家规定", .national, none, "实行排污许可管理的企业事业单位和其他生产经营者，应当依法向设区的市级以上地方人民政府生态环境主管部门申请取得排污许可证，按照排污许可证的规定排放污染物"⟩
theorem rule_2776517efd7d_21 (e : Evidence) :
    review check_2776517efd7d_21 e = .conforms ↔ aligned check_2776517efd7d_21 e :=
  aligned_iff check_2776517efd7d_21 e
example : tests check_2776517efd7d_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第八条（节选）　省人民政府根据国家有关规定，与重庆市及其他相邻区域协同建立土壤污染防治联动工作机制，组织生态环境等主管部门开展土壤污染预防、风险管控和修复、执法、应急处置等领域的合作。
单类引用要求核对
-/
def check_bc2c28dcaf05_8 : Rule :=
  ⟨"省人民政府", "根据国家有关规定", .national, none, "与重庆市及其他相邻区域协同建立土壤污染防治联动工作机制，组织生态环境等主管部门开展土壤污染预防、风险管控和修复、执法、应急处置等领域的合作"⟩
theorem rule_bc2c28dcaf05_8 (e : Evidence) :
    review check_bc2c28dcaf05_8 e = .conforms ↔ aligned check_bc2c28dcaf05_8 e :=
  aligned_iff check_bc2c28dcaf05_8 e
example : tests check_bc2c28dcaf05_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第三十五条（节选）　因自然因素造成的地质灾害，确需治理的，在县级以上地方人民政府领导下，由本级自然资源主管部门会同应急管理、水行政、住房城乡建设、交通运输、铁路、能源等有关主管部门按照国家和省有关规定组织治理。
两类引用要求核对
-/
def check_8e7ec063d542_35 : Rule :=
  ⟨"因自然因素造成的地质灾害，确需治理的，在县级以上地方人民政府领导下，由本级自然资源主管部门会同应急管理、水行政、住房城乡建设、交通运输、铁路、能源等有关主管部门", "按照国家和省有关规定", .national, (some .provincial), "组织治理"⟩
theorem rule_8e7ec063d542_35 (e : Evidence) :
    review check_8e7ec063d542_35 e = .conforms ↔ aligned check_8e7ec063d542_35 e :=
  aligned_iff check_8e7ec063d542_35 e
example : tests check_8e7ec063d542_35 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第四十条（节选）　地质灾害治理工程的竣工验收和管理维护，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_8e7ec063d542_40 : Rule :=
  ⟨"地质灾害治理工程的竣工验收和管理维护，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_8e7ec063d542_40 (e : Evidence) :
    review check_8e7ec063d542_40 e = .conforms ↔ aligned check_8e7ec063d542_40 e :=
  aligned_iff check_8e7ec063d542_40 e
example : tests check_8e7ec063d542_40 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第六十四条（节选）　地质灾害防治工作中形成的地质资料，应当按照国家有关规定汇交到县级以上地方人民政府自然资源主管部门。
单类引用要求核对
-/
def check_8e7ec063d542_64 : Rule :=
  ⟨"地质灾害防治工作中形成的地质资料，应当", "按照国家有关规定", .national, none, "汇交到县级以上地方人民政府自然资源主管部门"⟩
theorem rule_8e7ec063d542_64 (e : Evidence) :
    review check_8e7ec063d542_64 e = .conforms ↔ aligned check_8e7ec063d542_64 e :=
  aligned_iff check_8e7ec063d542_64 e
example : tests check_8e7ec063d542_64 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第十二条（节选）　城市建成区绿化覆盖率、绿地率、人均公园绿地面积及规划远期目标，由市（州）、县（市、区）人民政府按照国家有关规定确定。
单类引用要求核对
-/
def check_69c6da57150c_12 : Rule :=
  ⟨"城市建成区绿化覆盖率、绿地率、人均公园绿地面积及规划远期目标，由市（州）、县（市、区）人民政府", "按照国家有关规定", .national, none, "确定"⟩
theorem rule_69c6da57150c_12 (e : Evidence) :
    review check_69c6da57150c_12 e = .conforms ↔ aligned check_69c6da57150c_12 e :=
  aligned_iff check_69c6da57150c_12 e
example : tests check_69c6da57150c_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第十一条（节选）　城镇排水与污水处理设施项目竣工后，建设单位应按国家规定的验收标准和验收程序组织工程竣工验收，验收合格试运行一年后，按照国家和省有关规定进行评估，合格的投入正式运营。
两类引用要求核对
-/
def check_54a1352e089c_11 : Rule :=
  ⟨"城镇排水与污水处理设施项目竣工后，建设单位应按国家规定的验收标准和验收程序组织工程竣工验收，验收合格试运行一年后，", "按照国家和省有关规定", .national, (some .provincial), "进行评估，合格的投入正式运营"⟩
theorem rule_54a1352e089c_11 (e : Evidence) :
    review check_54a1352e089c_11 e = .conforms ↔ aligned check_54a1352e089c_11 e :=
  aligned_iff check_54a1352e089c_11 e
example : tests check_54a1352e089c_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第十五条（节选）　基层法律服务所的执业条件、变更、终止、清算以及工作制度依照国家有关规定执行。
单类引用要求核对
-/
def check_fa60f12b1b44_15 : Rule :=
  ⟨"基层法律服务所的执业条件、变更、终止、清算以及工作制度", "依照国家有关规定", .national, none, "执行"⟩
theorem rule_fa60f12b1b44_15 (e : Evidence) :
    review check_fa60f12b1b44_15 e = .conforms ↔ aligned check_fa60f12b1b44_15 e :=
  aligned_iff check_fa60f12b1b44_15 e
example : tests check_fa60f12b1b44_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第二十五条（节选）　省人民政府根据国家有关规定，与周边相邻省、自治区、直辖市人民政府建立大气污染联合防治机制，开展大气污染联合防治。
单类引用要求核对
-/
def check_f8489137bad8_25 : Rule :=
  ⟨"省人民政府", "根据国家有关规定", .national, none, "与周边相邻省、自治区、直辖市人民政府建立大气污染联合防治机制，开展大气污染联合防治"⟩
theorem rule_f8489137bad8_25 (e : Evidence) :
    review check_f8489137bad8_25 e = .conforms ↔ aligned check_f8489137bad8_25 e :=
  aligned_iff check_f8489137bad8_25 e
example : tests check_f8489137bad8_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第三十条（节选）　省人民政府根据国家规定履行大熊猫国家公园四川片区全民所有自然资源资产所有者职责，管理机构具体承担自然资源资产管理职责，落实自然资源有偿使用制度。
单类引用要求核对
-/
def check_a918762fe453_30 : Rule :=
  ⟨"省人民政府", "根据国家规定", .national, none, "履行大熊猫国家公园四川片区全民所有自然资源资产所有者职责，管理机构具体承担自然资源资产管理职责，落实自然资源有偿使用制度"⟩
theorem rule_a918762fe453_30 (e : Evidence) :
    review check_a918762fe453_30 e = .conforms ↔ aligned check_a918762fe453_30 e :=
  aligned_iff check_a918762fe453_30 e
example : tests check_a918762fe453_30 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第十七条（节选）　以保护、培育天然林为目的的抚育性采伐，经省林业主管部门按照国家和省的有关规定审批后，由森林经营单位按照批准的方案组织实施。
两类引用要求核对
-/
def check_0b15e21c1158_17 : Rule :=
  ⟨"以保护、培育天然林为目的的抚育性采伐，经省林业主管部门", "按照国家和省的有关规定", .national, (some .provincial), "审批后，由森林经营单位按照批准的方案组织实施"⟩
theorem rule_0b15e21c1158_17 (e : Evidence) :
    review check_0b15e21c1158_17 e = .conforms ↔ aligned check_0b15e21c1158_17 e :=
  aligned_iff check_0b15e21c1158_17 e
example : tests check_0b15e21c1158_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第十八条（节选）　勘查、开采矿藏和从事各项工程建设，确需征用、占用天然林林地的，应经省级以上林业主管部门审核同意，并依照有关法律法规的规定缴纳林地补偿、安置补助等费用，办理用地手续。
两类引用要求核对
-/
def check_0b15e21c1158_18 : Rule :=
  ⟨"勘查、开采矿藏和从事各项工程建设，确需征用、占用天然林林地的，应经省级以上林业主管部门审核同意，并", "依照有关法律法规的规定", .laws, (some .regulations), "缴纳林地补偿、安置补助等费用，办理用地手续"⟩
theorem rule_0b15e21c1158_18 (e : Evidence) :
    review check_0b15e21c1158_18 e = .conforms ↔ aligned check_0b15e21c1158_18 e :=
  aligned_iff check_0b15e21c1158_18 e
example : tests check_0b15e21c1158_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第十九条（节选）　建设工程的安全生产及其监督管理按照国家有关规定执行。
单类引用要求核对
-/
def check_57de30009e03_19 : Rule :=
  ⟨"建设工程的安全生产及其监督管理", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_57de30009e03_19 (e : Evidence) :
    review check_57de30009e03_19 e = .conforms ↔ aligned check_57de30009e03_19 e :=
  aligned_iff check_57de30009e03_19 e
example : tests check_57de30009e03_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第三十一条（节选）　宗教活动场所变更登记或者终止的，按照国家有关规定执行。
单类引用要求核对
-/
def check_41b71eea06fb_31 : Rule :=
  ⟨"宗教活动场所变更登记或者终止的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_41b71eea06fb_31 (e : Evidence) :
    review check_41b71eea06fb_31 e = .conforms ↔ aligned check_41b71eea06fb_31 e :=
  aligned_iff check_41b71eea06fb_31 e
example : tests check_41b71eea06fb_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第三十八条（节选）　宗教教职人员兼任宗教活动场所主要教职或者跨省担任宗教活动场所主要教职的，按照国家有关规定执行。
单类引用要求核对
-/
def check_41b71eea06fb_38 : Rule :=
  ⟨"宗教教职人员兼任宗教活动场所主要教职或者跨省担任宗教活动场所主要教职的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_41b71eea06fb_38 (e : Evidence) :
    review check_41b71eea06fb_38 e = .conforms ↔ aligned check_41b71eea06fb_38 e :=
  aligned_iff check_41b71eea06fb_38 e
example : tests check_41b71eea06fb_38 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第五十一条（节选）　宗教团体、宗教院校和寺观教堂申请编印、发送宗教内部资料性出版物或者其他宗教用品，应当按照国家有关规定执行。
单类引用要求核对
-/
def check_41b71eea06fb_51 : Rule :=
  ⟨"宗教团体、宗教院校和寺观教堂申请编印、发送宗教内部资料性出版物或者其他宗教用品，应当", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_41b71eea06fb_51 (e : Evidence) :
    review check_41b71eea06fb_51 e = .conforms ↔ aligned check_41b71eea06fb_51 e :=
  aligned_iff check_41b71eea06fb_51 e
example : tests check_41b71eea06fb_51 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第六十六条（节选）　本省宗教团体、宗教院校、宗教活动场所及宗教教职人员邀请境外宗教组织、宗教人士来访或者应邀出访参加宗教活动，按照国家有关规定办理手续。
单类引用要求核对
-/
def check_41b71eea06fb_66 : Rule :=
  ⟨"本省宗教团体、宗教院校、宗教活动场所及宗教教职人员邀请境外宗教组织、宗教人士来访或者应邀出访参加宗教活动，", "按照国家有关规定", .national, none, "办理手续"⟩
theorem rule_41b71eea06fb_66 (e : Evidence) :
    review check_41b71eea06fb_66 e = .conforms ↔ aligned check_41b71eea06fb_66 e :=
  aligned_iff check_41b71eea06fb_66 e
example : tests check_41b71eea06fb_66 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文节选
第三十八条（节选）　就业失业登记凭证由省人力资源社会保障行政部门按照国家规定统一制作。
单类引用要求核对
-/
def check_d6911ad3f3a7_38 : Rule :=
  ⟨"就业失业登记凭证由省人力资源社会保障行政部门", "按照国家规定", .national, none, "统一制作"⟩
theorem rule_d6911ad3f3a7_38 (e : Evidence) :
    review check_d6911ad3f3a7_38 e = .conforms ↔ aligned check_d6911ad3f3a7_38 e :=
  aligned_iff check_d6911ad3f3a7_38 e
example : tests check_d6911ad3f3a7_38 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第三十三条（节选）　对川剧保护传承作出突出贡献的组织和个人，由省和相关市（州）、县（市、区）人民政府按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_4f733ee067d6_33 : Rule :=
  ⟨"对川剧保护传承作出突出贡献的组织和个人，由省和相关市（州）、县（市、区）人民政府", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_4f733ee067d6_33 (e : Evidence) :
    review check_4f733ee067d6_33 e = .conforms ↔ aligned check_4f733ee067d6_33 e :=
  aligned_iff check_4f733ee067d6_33 e
example : tests check_4f733ee067d6_33 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第八条（节选）　省人民政府社会保险、财政、税务等部门，在各自职责范围内，经省人民政府授权，依据国家相关规定，做好确定、调整、发布我省工伤保险待遇标准、费率等工作。
单类引用要求核对
-/
def check_0b3ea3538ae3_8 : Rule :=
  ⟨"省人民政府社会保险、财政、税务等部门，在各自职责范围内，经省人民政府授权，", "依据国家相关规定", .national, none, "做好确定、调整、发布我省工伤保险待遇标准、费率等工作"⟩
theorem rule_0b3ea3538ae3_8 (e : Evidence) :
    review check_0b3ea3538ae3_8 e = .conforms ↔ aligned check_0b3ea3538ae3_8 e :=
  aligned_iff check_0b3ea3538ae3_8 e
example : tests check_0b3ea3538ae3_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第二十四条（节选）　省人民政府住房城乡建设主管部门会同有关部门根据国家规定，制定、发布本省建设工程计价定额、费用定额和计价方法。
单类引用要求核对
-/
def check_c7d575a98049_24 : Rule :=
  ⟨"省人民政府住房城乡建设主管部门会同有关部门", "根据国家规定", .national, none, "制定、发布本省建设工程计价定额、费用定额和计价方法"⟩
theorem rule_c7d575a98049_24 (e : Evidence) :
    review check_c7d575a98049_24 e = .conforms ↔ aligned check_c7d575a98049_24 e :=
  aligned_iff check_c7d575a98049_24 e
example : tests check_c7d575a98049_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第五十条（节选）　建筑施工生产发生安全事故，应当依照有关法律、法规的规定及时报告和处理。
两类引用要求核对
-/
def check_c7d575a98049_50 : Rule :=
  ⟨"建筑施工生产发生安全事故，应当", "依照有关法律、法规的规定", .laws, (some .regulations), "及时报告和处理"⟩
theorem rule_c7d575a98049_50 (e : Evidence) :
    review check_c7d575a98049_50 e = .conforms ↔ aligned check_c7d575a98049_50 e :=
  aligned_iff check_c7d575a98049_50 e
example : tests check_c7d575a98049_50 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第二十一条（节选）　方案设计阶段、初步设计阶段和施工图设计阶段的文件审查按照国家和省有关规定执行。
两类引用要求核对
-/
def check_0173abf23bc5_21 : Rule :=
  ⟨"方案设计阶段、初步设计阶段和施工图设计阶段的文件审查", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_0173abf23bc5_21 (e : Evidence) :
    review check_0173abf23bc5_21 e = .conforms ↔ aligned check_0173abf23bc5_21 e :=
  aligned_iff check_0173abf23bc5_21 e
example : tests check_0173abf23bc5_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第十四条（节选）　对在征兵工作中作出突出贡献的组织和个人，按照国家和本省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_426e0aff018a_14 : Rule :=
  ⟨"对在征兵工作中作出突出贡献的组织和个人，", "按照国家和本省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_426e0aff018a_14 (e : Evidence) :
    review check_426e0aff018a_14 e = .conforms ↔ aligned check_426e0aff018a_14 e :=
  aligned_iff check_426e0aff018a_14 e
example : tests check_426e0aff018a_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第十九条（节选）　确定应征公民、组织应征公民初步核查、初步体检按照国家有关规定执行。
单类引用要求核对
-/
def check_426e0aff018a_19 : Rule :=
  ⟨"确定应征公民、组织应征公民初步核查、初步体检", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_426e0aff018a_19 (e : Evidence) :
    review check_426e0aff018a_19 e = .conforms ↔ aligned check_426e0aff018a_19 e :=
  aligned_iff check_426e0aff018a_19 e
example : tests check_426e0aff018a_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281665c95722
原文节选
第十六条（节选）　从境外引进技术所订立的合同，按照国家有关规定享受税收优惠。
单类引用要求核对
-/
def check_fa9f1e9728de_16 : Rule :=
  ⟨"从境外引进技术所订立的合同，", "按照国家有关规定", .national, none, "享受税收优惠"⟩
theorem rule_fa9f1e9728de_16 (e : Evidence) :
    review check_fa9f1e9728de_16 e = .conforms ↔ aligned check_fa9f1e9728de_16 e :=
  aligned_iff check_fa9f1e9728de_16 e
example : tests check_fa9f1e9728de_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第五十七条（节选）　省网信部门会同有关部门建立健全本省数据分类分级保护制度，按照国家规定编制本省重要数据目录，加强对重要数据的保护。
单类引用要求核对
-/
def check_183c35c39f87_57 : Rule :=
  ⟨"省网信部门会同有关部门建立健全本省数据分类分级保护制度，", "按照国家规定", .national, none, "编制本省重要数据目录，加强对重要数据的保护"⟩
theorem rule_183c35c39f87_57 (e : Evidence) :
    review check_183c35c39f87_57 e = .conforms ↔ aligned check_183c35c39f87_57 e :=
  aligned_iff check_183c35c39f87_57 e
example : tests check_183c35c39f87_57 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第三十一条（节选）　县级人民政府建设行政主管部门按照国家有关规定加强村镇房屋产权、产籍的管理，依法保护房屋所有人对房屋的所有权。
单类引用要求核对
-/
def check_2ae89507143a_31 : Rule :=
  ⟨"县级人民政府建设行政主管部门", "按照国家有关规定", .national, none, "加强村镇房屋产权、产籍的管理，依法保护房屋所有人对房屋的所有权"⟩
theorem rule_2ae89507143a_31 (e : Evidence) :
    review check_2ae89507143a_31 e = .conforms ↔ aligned check_2ae89507143a_31 e :=
  aligned_iff check_2ae89507143a_31 e
example : tests check_2ae89507143a_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文节选
第十八条（节选）　获得《采用国际标准产品认可合格证书》的产品，企业可以按照国家有关规定在产品标志、标签、包装或者使用说明书上使用采用国际标准产品标志。
单类引用要求核对
-/
def check_69bcf05b0150_18 : Rule :=
  ⟨"获得《采用国际标准产品认可合格证书》的产品，企业可以", "按照国家有关规定", .national, none, "在产品标志、标签、包装或者使用说明书上使用采用国际标准产品标志"⟩
theorem rule_69bcf05b0150_18 (e : Evidence) :
    review check_69bcf05b0150_18 e = .conforms ↔ aligned check_69bcf05b0150_18 e :=
  aligned_iff check_69bcf05b0150_18 e
example : tests check_69bcf05b0150_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c95f94882
原文节选
第十二条（节选）　国家级森林公园规划的审批按照国家有关规定执行。
单类引用要求核对
-/
def check_ff6dbec764d2_12 : Rule :=
  ⟨"国家级森林公园规划的审批", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_ff6dbec764d2_12 (e : Evidence) :
    review check_ff6dbec764d2_12 e = .conforms ↔ aligned check_ff6dbec764d2_12 e :=
  aligned_iff check_ff6dbec764d2_12 e
example : tests check_ff6dbec764d2_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第四十七条（节选）　森林火灾等级分为一般森林火灾、较大森林火灾、重大森林火灾和特别重大森林火灾，具体划分标准按照国家有关规定执行。
单类引用要求核对
-/
def check_b96fa3783d71_47 : Rule :=
  ⟨"森林火灾等级分为一般森林火灾、较大森林火灾、重大森林火灾和特别重大森林火灾，具体划分标准", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_b96fa3783d71_47 (e : Evidence) :
    review check_b96fa3783d71_47 e = .conforms ↔ aligned check_b96fa3783d71_47 e :=
  aligned_iff check_b96fa3783d71_47 e
example : tests check_b96fa3783d71_47 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第十八条（节选）　国家保护的革命烈士墓、著名人士墓、华侨祖墓和具有历史、艺术、科学考察价值的古墓，因国家建设用地需要迁移的，按照国家有关规定办理。
单类引用要求核对
-/
def check_9ebfc8ee6000_18 : Rule :=
  ⟨"国家保护的革命烈士墓、著名人士墓、华侨祖墓和具有历史、艺术、科学考察价值的古墓，因国家建设用地需要迁移的，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_9ebfc8ee6000_18 (e : Evidence) :
    review check_9ebfc8ee6000_18 e = .conforms ↔ aligned check_9ebfc8ee6000_18 e :=
  aligned_iff check_9ebfc8ee6000_18 e
example : tests check_9ebfc8ee6000_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第六十三条（节选）　县级以上地方人民政府按照国家和本省有关规定，对在民族团结进步工作中作出显著成绩的集体和个人予以表彰和奖励。
两类引用要求核对
-/
def check_3442ad3a94db_63 : Rule :=
  ⟨"县级以上地方人民政府", "按照国家和本省有关规定", .national, (some .provincial), "对在民族团结进步工作中作出显著成绩的集体和个人予以表彰和奖励"⟩
theorem rule_3442ad3a94db_63 (e : Evidence) :
    review check_3442ad3a94db_63 e = .conforms ↔ aligned check_3442ad3a94db_63 e :=
  aligned_iff check_3442ad3a94db_63 e
example : tests check_3442ad3a94db_63 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第十三条（节选）　具体管理方式由县级以上地方人民政府水行政主管部门会同有关部门按照国家有关规定提出，报同级人民政府批准。
单类引用要求核对
-/
def check_1ef748246169_13 : Rule :=
  ⟨"具体管理方式由县级以上地方人民政府水行政主管部门会同有关部门", "按照国家有关规定", .national, none, "提出，报同级人民政府批准"⟩
theorem rule_1ef748246169_13 (e : Evidence) :
    review check_1ef748246169_13 e = .conforms ↔ aligned check_1ef748246169_13 e :=
  aligned_iff check_1ef748246169_13 e
example : tests check_1ef748246169_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第二十二条（节选）　水利工程的升级、降等、停建、报废按照国家和省相关规定执行。
两类引用要求核对
-/
def check_1ef748246169_22 : Rule :=
  ⟨"水利工程的升级、降等、停建、报废", "按照国家和省相关规定", .national, (some .provincial), "执行"⟩
theorem rule_1ef748246169_22 (e : Evidence) :
    review check_1ef748246169_22 e = .conforms ↔ aligned check_1ef748246169_22 e :=
  aligned_iff check_1ef748246169_22 e
example : tests check_1ef748246169_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第十六条（节选）　在水资源配置、集约节约利用和保护等方面成绩显著的单位或者个人，县级以上地方各级人民政府按照国家和省有关规定予以表彰和奖励。
两类引用要求核对
-/
def check_f870708159c4_16 : Rule :=
  ⟨"在水资源配置、集约节约利用和保护等方面成绩显著的单位或者个人，县级以上地方各级人民政府", "按照国家和省有关规定", .national, (some .provincial), "予以表彰和奖励"⟩
theorem rule_f870708159c4_16 (e : Evidence) :
    review check_f870708159c4_16 e = .conforms ↔ aligned check_f870708159c4_16 e :=
  aligned_iff check_f870708159c4_16 e
example : tests check_f870708159c4_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第六条（节选）　从事水路运输、水路运输服务业的单位或个人，应当按照国家规定向航务管理机构申请水路运输许可证或水路运输服务许可证，并凭证向当地工商行政管理机关办理营业执照后，方可开业。
单类引用要求核对
-/
def check_5395ba9b949f_6 : Rule :=
  ⟨"从事水路运输、水路运输服务业的单位或个人，应当", "按照国家规定", .national, none, "向航务管理机构申请水路运输许可证或水路运输服务许可证，并凭证向当地工商行政管理机关办理营业执照后，方可开业"⟩
theorem rule_5395ba9b949f_6 (e : Evidence) :
    review check_5395ba9b949f_6 e = .conforms ↔ aligned check_5395ba9b949f_6 e :=
  aligned_iff check_5395ba9b949f_6 e
example : tests check_5395ba9b949f_6 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第九条（节选）　各级总河长、副总河长、河湖长的确定和调整，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_f73a5d331b4b_9 : Rule :=
  ⟨"各级总河长、副总河长、河湖长的确定和调整，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_f73a5d331b4b_9 (e : Evidence) :
    review check_f73a5d331b4b_9 e = .conforms ↔ aligned check_f73a5d331b4b_9 e :=
  aligned_iff check_f73a5d331b4b_9 e
example : tests check_f73a5d331b4b_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第十一条（节选）　总河长办公室主任、副主任的确定按照国家和省有关规定执行，成员由河湖长制责任单位和相关单位的负责人担任。
两类引用要求核对
-/
def check_f73a5d331b4b_11 : Rule :=
  ⟨"总河长办公室主任、副主任的确定", "按照国家和省有关规定", .national, (some .provincial), "执行，成员由河湖长制责任单位和相关单位的负责人担任"⟩
theorem rule_f73a5d331b4b_11 (e : Evidence) :
    review check_f73a5d331b4b_11 e = .conforms ↔ aligned check_f73a5d331b4b_11 e :=
  aligned_iff check_f73a5d331b4b_11 e
example : tests check_f73a5d331b4b_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第二十二条（节选）　县级以上河湖长根据省有关规定可以签发河湖长令。
单类引用要求核对
-/
def check_f73a5d331b4b_22 : Rule :=
  ⟨"县级以上河湖长", "根据省有关规定", .provincial, none, "可以签发河湖长令"⟩
theorem rule_f73a5d331b4b_22 (e : Evidence) :
    review check_f73a5d331b4b_22 e = .conforms ↔ aligned check_f73a5d331b4b_22 e :=
  aligned_iff check_f73a5d331b4b_22 e
example : tests check_f73a5d331b4b_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第三十九条（节选）　对河湖长制工作中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰、激励。
两类引用要求核对
-/
def check_f73a5d331b4b_39 : Rule :=
  ⟨"对河湖长制工作中做出显著成绩的单位和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、激励"⟩
theorem rule_f73a5d331b4b_39 (e : Evidence) :
    review check_f73a5d331b4b_39 e = .conforms ↔ aligned check_f73a5d331b4b_39 e :=
  aligned_iff check_f73a5d331b4b_39 e
example : tests check_f73a5d331b4b_39 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b32afa95762a
原文节选
第十条（节选）　对在法律援助工作中做出突出贡献的组织和个人，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_7debec27dd99_10 : Rule :=
  ⟨"对在法律援助工作中做出突出贡献的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_7debec27dd99_10 (e : Evidence) :
    review check_7debec27dd99_10 e = .conforms ↔ aligned check_7debec27dd99_10 e :=
  aligned_iff check_7debec27dd99_10 e
example : tests check_7debec27dd99_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第十条（节选）　永久性测量标志保护按照国家有关规定执行。
单类引用要求核对
-/
def check_1e26ca2df728_10 : Rule :=
  ⟨"永久性测量标志保护", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_1e26ca2df728_10 (e : Evidence) :
    review check_1e26ca2df728_10 e = .conforms ↔ aligned check_1e26ca2df728_10 e :=
  aligned_iff check_1e26ca2df728_10 e
example : tests check_1e26ca2df728_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第九条（节选）　消费者有权要求经营者在提供商品或者服务时，按照国家规定出具合法的服务单据、发票、凭证、收费清单等，经营者应当提供，并方便查询。
单类引用要求核对
-/
def check_4ba3cd5029e6_9 : Rule :=
  ⟨"消费者有权要求经营者在提供商品或者服务时，", "按照国家规定", .national, none, "出具合法的服务单据、发票、凭证、收费清单等，经营者应当提供，并方便查询"⟩
theorem rule_4ba3cd5029e6_9 (e : Evidence) :
    review check_4ba3cd5029e6_9 e = .conforms ↔ aligned check_4ba3cd5029e6_9 e :=
  aligned_iff check_4ba3cd5029e6_9 e
example : tests check_4ba3cd5029e6_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文节选
第十二条（节选）　持证人在核定的经营地址之外从事烟草制品零售业务的，按照国家有关规定查处。
单类引用要求核对
-/
def check_faf0861f09f6_12 : Rule :=
  ⟨"持证人在核定的经营地址之外从事烟草制品零售业务的，", "按照国家有关规定", .national, none, "查处"⟩
theorem rule_faf0861f09f6_12 (e : Evidence) :
    review check_faf0861f09f6_12 e = .conforms ↔ aligned check_faf0861f09f6_12 e :=
  aligned_iff check_faf0861f09f6_12 e
example : tests check_faf0861f09f6_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文节选
第十八条（节选）　寄递、异地携带烟叶、烟草制品、电子烟产品、雾化物、电子烟用烟碱等的限量，按照国家有关规定执行。
单类引用要求核对
-/
def check_faf0861f09f6_18 : Rule :=
  ⟨"寄递、异地携带烟叶、烟草制品、电子烟产品、雾化物、电子烟用烟碱等的限量，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_faf0861f09f6_18 (e : Evidence) :
    review check_faf0861f09f6_18 e = .conforms ↔ aligned check_faf0861f09f6_18 e :=
  aligned_iff check_faf0861f09f6_18 e
example : tests check_faf0861f09f6_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文节选
第二十二条（节选）　当事人在其烟草专卖品或者涉案物资被烟草专卖行政主管部门登记保存后，不接受调查处理的，经烟草专卖行政主管部门书面通知或者自公告通知之日起满六十日仍不接受调查处理的，按照国家有关规定处理。
单类引用要求核对
-/
def check_faf0861f09f6_22 : Rule :=
  ⟨"当事人在其烟草专卖品或者涉案物资被烟草专卖行政主管部门登记保存后，不接受调查处理的，经烟草专卖行政主管部门书面通知或者自公告通知之日起满六十日仍不接受调查处理的，", "按照国家有关规定", .national, none, "处理"⟩
theorem rule_faf0861f09f6_22 (e : Evidence) :
    review check_faf0861f09f6_22 e = .conforms ↔ aligned check_faf0861f09f6_22 e :=
  aligned_iff check_faf0861f09f6_22 e
example : tests check_faf0861f09f6_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第九条（节选）　县级以上地方人民政府其他有关部门依照有关法律法规规定，在各自职责范围内开展生态环境保护、污染防治、环境质量管理等监督管理工作。
两类引用要求核对
-/
def check_e344322d1fe5_9 : Rule :=
  ⟨"县级以上地方人民政府其他有关部门", "依照有关法律法规规定", .laws, (some .regulations), "在各自职责范围内开展生态环境保护、污染防治、环境质量管理等监督管理工作"⟩
theorem rule_e344322d1fe5_9 (e : Evidence) :
    review check_e344322d1fe5_9 e = .conforms ↔ aligned check_e344322d1fe5_9 e :=
  aligned_iff check_e344322d1fe5_9 e
example : tests check_e344322d1fe5_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第四十六条（节选）　依照法律规定实行排污许可证管理制度。
单类引用要求核对
-/
def check_e344322d1fe5_46 : Rule :=
  ⟨"", "依照法律规定", .laws, none, "实行排污许可证管理制度"⟩
theorem rule_e344322d1fe5_46 (e : Evidence) :
    review check_e344322d1fe5_46 e = .conforms ↔ aligned check_e344322d1fe5_46 e :=
  aligned_iff check_e344322d1fe5_46 e
example : tests check_e344322d1fe5_46 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b0db3a83e40
原文节选
第二条（节选）　渔业、畜牧用盐按照国家有关规定执行。
单类引用要求核对
-/
def check_1e9cd5f54d14_2 : Rule :=
  ⟨"渔业、畜牧用盐", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_1e9cd5f54d14_2 (e : Evidence) :
    review check_1e9cd5f54d14_2 e = .conforms ↔ aligned check_1e9cd5f54d14_2 e :=
  aligned_iff check_1e9cd5f54d14_2 e
example : tests check_1e9cd5f54d14_2 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第二十八条（节选）　企业发生的知识产权申请费、注册费、代理费、研发成果的检索和评议费用，以及与研发活动直接相关的其他费用，按照国家有关规定享受研发费用加计扣除优惠。
单类引用要求核对
-/
def check_679f42f8e08b_28 : Rule :=
  ⟨"企业发生的知识产权申请费、注册费、代理费、研发成果的检索和评议费用，以及与研发活动直接相关的其他费用，", "按照国家有关规定", .national, none, "享受研发费用加计扣除优惠"⟩
theorem rule_679f42f8e08b_28 (e : Evidence) :
    review check_679f42f8e08b_28 e = .conforms ↔ aligned check_679f42f8e08b_28 e :=
  aligned_iff check_679f42f8e08b_28 e
example : tests check_679f42f8e08b_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第六十五条（节选）　征信业的监督管理，依照法律、行政法规的有关规定执行。
两类引用要求核对
-/
def check_cce8bf4aba01_65 : Rule :=
  ⟨"征信业的监督管理，", "依照法律、行政法规的有关规定", .laws, (some .administrative), "执行"⟩
theorem rule_cce8bf4aba01_65 (e : Evidence) :
    review check_cce8bf4aba01_65 e = .conforms ↔ aligned check_cce8bf4aba01_65 e :=
  aligned_iff check_cce8bf4aba01_65 e
example : tests check_cce8bf4aba01_65 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第三十五条（节选）　出版发行科普类图书、报纸、期刊、音像制品和电子出版物，依据国家有关规定享受优惠政策。
单类引用要求核对
-/
def check_25cf2ed37aa3_35 : Rule :=
  ⟨"出版发行科普类图书、报纸、期刊、音像制品和电子出版物，", "依据国家有关规定", .national, none, "享受优惠政策"⟩
theorem rule_25cf2ed37aa3_35 (e : Evidence) :
    review check_25cf2ed37aa3_35 e = .conforms ↔ aligned check_25cf2ed37aa3_35 e :=
  aligned_iff check_25cf2ed37aa3_35 e
example : tests check_25cf2ed37aa3_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第四十条（节选）　科学技术研究开发机构、高等学校的科学技术人员可以按照国家有关规定，从事兼职、挂职或者参与项目合作，并依法取得收入报酬。
单类引用要求核对
-/
def check_f741a7a60715_40 : Rule :=
  ⟨"科学技术研究开发机构、高等学校的科学技术人员可以", "按照国家有关规定", .national, none, "从事兼职、挂职或者参与项目合作，并依法取得收入报酬"⟩
theorem rule_f741a7a60715_40 (e : Evidence) :
    review check_f741a7a60715_40 e = .conforms ↔ aligned check_f741a7a60715_40 e :=
  aligned_iff check_f741a7a60715_40 e
example : tests check_f741a7a60715_40 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第二十三条（节选）　红十字会应当将接受的捐赠财产及其产生的收益与其他财产分别管理、独立核算，并依照法律法规的有关规定处分捐赠财产。
两类引用要求核对
-/
def check_1228c84fcc44_23 : Rule :=
  ⟨"红十字会应当将接受的捐赠财产及其产生的收益与其他财产分别管理、独立核算，并", "依照法律法规的有关规定", .laws, (some .regulations), "处分捐赠财产"⟩
theorem rule_1228c84fcc44_23 (e : Evidence) :
    review check_1228c84fcc44_23 e = .conforms ↔ aligned check_1228c84fcc44_23 e :=
  aligned_iff check_1228c84fcc44_23 e
example : tests check_1228c84fcc44_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第八条（节选）　地方各级人民政府和有关部门对维护老年人权益和敬老、养老、孝老、助老成绩显著的组织、家庭或者个人，对参与社会发展做出突出贡献的老年人，按照国家和省有关规定给予表彰或者奖励。
两类引用要求核对
-/
def check_8a406e4094cf_8 : Rule :=
  ⟨"地方各级人民政府和有关部门对维护老年人权益和敬老、养老、孝老、助老成绩显著的组织、家庭或者个人，对参与社会发展做出突出贡献的老年人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰或者奖励"⟩
theorem rule_8a406e4094cf_8 (e : Evidence) :
    review check_8a406e4094cf_8 e = .conforms ↔ aligned check_8a406e4094cf_8 e :=
  aligned_iff check_8a406e4094cf_8 e
example : tests check_8a406e4094cf_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第十三条（节选）　老鹰水库饮用水水源实行饮用水水源保护区制度，按照国家和省有关规定划定保护区和准保护区，保护区分为一级保护区和二级保护区。
两类引用要求核对
-/
def check_e9444439b58a_13 : Rule :=
  ⟨"老鹰水库饮用水水源实行饮用水水源保护区制度，", "按照国家和省有关规定", .national, (some .provincial), "划定保护区和准保护区，保护区分为一级保护区和二级保护区"⟩
theorem rule_e9444439b58a_13 (e : Evidence) :
    review check_e9444439b58a_13 e = .conforms ↔ aligned check_e9444439b58a_13 e :=
  aligned_iff check_e9444439b58a_13 e
example : tests check_e9444439b58a_13 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第五十八条（节选）　职业学校举办者应当按照国家和本省有关规定，根据办学规模，确保职业学校在用地、校舍建设、师资队伍、设施设备等方面达到职业学校设置标准和建设标准。
两类引用要求核对
-/
def check_3198c03cb11b_58 : Rule :=
  ⟨"职业学校举办者应当", "按照国家和本省有关规定", .national, (some .provincial), "根据办学规模，确保职业学校在用地、校舍建设、师资队伍、设施设备等方面达到职业学校设置标准和建设标准"⟩
theorem rule_3198c03cb11b_58 (e : Evidence) :
    review check_3198c03cb11b_58 e = .conforms ↔ aligned check_3198c03cb11b_58 e :=
  aligned_iff check_3198c03cb11b_58 e
example : tests check_3198c03cb11b_58 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第八条（节选）　财政、地方税务、社保等部门、单位应当按照国家有关规定，与审计机关实现信息数据共享，配合审计机关开展审计工作。
单类引用要求核对
-/
def check_1efee7485f97_8 : Rule :=
  ⟨"财政、地方税务、社保等部门、单位应当", "按照国家有关规定", .national, none, "与审计机关实现信息数据共享，配合审计机关开展审计工作"⟩
theorem rule_1efee7485f97_8 (e : Evidence) :
    review check_1efee7485f97_8 e = .conforms ↔ aligned check_1efee7485f97_8 e :=
  aligned_iff check_1efee7485f97_8 e
example : tests check_1efee7485f97_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第二十条（节选）　国库按照国家有关规定，办理地方预算收入的收纳、划分、留解和预算支出资金的拨付情况；
单类引用要求核对
-/
def check_1efee7485f97_20 : Rule :=
  ⟨"国库", "按照国家有关规定", .national, none, "办理地方预算收入的收纳、划分、留解和预算支出资金的拨付情况"⟩
theorem rule_1efee7485f97_20 (e : Evidence) :
    review check_1efee7485f97_20 e = .conforms ↔ aligned check_1efee7485f97_20 e :=
  aligned_iff check_1efee7485f97_20 e
example : tests check_1efee7485f97_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第五十六条（节选）　军用或者涉密的辐射污染防治，依照国家有关规定执行。
单类引用要求核对
-/
def check_a693e8884dc3_56 : Rule :=
  ⟨"军用或者涉密的辐射污染防治，", "依照国家有关规定", .national, none, "执行"⟩
theorem rule_a693e8884dc3_56 (e : Evidence) :
    review check_a693e8884dc3_56 e = .conforms ↔ aligned check_a693e8884dc3_56 e :=
  aligned_iff check_a693e8884dc3_56 e
example : tests check_a693e8884dc3_56 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第三十条（节选）　实行班车和包车客运车辆营运使用年限制，具体类型等级要求和营运使用年限由省人民政府交通运输行政主管部门按照国家有关规定制定。
单类引用要求核对
-/
def check_64d4165d6897_30 : Rule :=
  ⟨"实行班车和包车客运车辆营运使用年限制，具体类型等级要求和营运使用年限由省人民政府交通运输行政主管部门", "按照国家有关规定", .national, none, "制定"⟩
theorem rule_64d4165d6897_30 (e : Evidence) :
    review check_64d4165d6897_30 e = .conforms ↔ aligned check_64d4165d6897_30 e :=
  aligned_iff check_64d4165d6897_30 e
example : tests check_64d4165d6897_30 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第二十条（节选）　都江堰水利工程用地范围，应当依照有关法律法规的规定划定，由县级以上地方人民政府自然资源主管部门登记造册，核发证书。
两类引用要求核对
-/
def check_5cd03b01ac95_20 : Rule :=
  ⟨"都江堰水利工程用地范围，应当", "依照有关法律法规的规定", .laws, (some .regulations), "划定，由县级以上地方人民政府自然资源主管部门登记造册，核发证书"⟩
theorem rule_5cd03b01ac95_20 (e : Evidence) :
    review check_5cd03b01ac95_20 e = .conforms ↔ aligned check_5cd03b01ac95_20 e :=
  aligned_iff check_5cd03b01ac95_20 e
example : tests check_5cd03b01ac95_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第十条（节选）　长江防护林体系建设县级总体规划应按照国家规定进行。
单类引用要求核对
-/
def check_e5ac3e7d973e_10 : Rule :=
  ⟨"长江防护林体系建设县级总体规划应", "按照国家规定", .national, none, "进行"⟩
theorem rule_e5ac3e7d973e_10 (e : Evidence) :
    review check_e5ac3e7d973e_10 e = .conforms ↔ aligned check_e5ac3e7d973e_10 e :=
  aligned_iff check_e5ac3e7d973e_10 e
example : tests check_e5ac3e7d973e_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省防灾避险人员安全转移若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406164da8204b
原文节选
第十五条（节选）　单位和个人在防灾避险人员转移中表现突出、成绩显著的，由县级以上地方人民政府按照国家和省有关规定给予表扬或者奖励。
两类引用要求核对
-/
def check_56826fc4c561_15 : Rule :=
  ⟨"单位和个人在防灾避险人员转移中表现突出、成绩显著的，由县级以上地方人民政府", "按照国家和省有关规定", .national, (some .provincial), "给予表扬或者奖励"⟩
theorem rule_56826fc4c561_15 (e : Evidence) :
    review check_56826fc4c561_15 e = .conforms ↔ aligned check_56826fc4c561_15 e :=
  aligned_iff check_56826fc4c561_15 e
example : tests check_56826fc4c561_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第五十六条（节选）　省防震减灾工作主管部门会同省发展和改革、财政、住房和城乡建设、交通运输、民政等部门，按照国家有关规定开展地震灾害损失调查评估。
单类引用要求核对
-/
def check_e6dde9287e30_56 : Rule :=
  ⟨"省防震减灾工作主管部门会同省发展和改革、财政、住房和城乡建设、交通运输、民政等部门，", "按照国家有关规定", .national, none, "开展地震灾害损失调查评估"⟩
theorem rule_e6dde9287e30_56 (e : Evidence) :
    review check_e6dde9287e30_56 e = .conforms ↔ aligned check_e6dde9287e30_56 e :=
  aligned_iff check_e6dde9287e30_56 e
example : tests check_e6dde9287e30_56 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第三十八条（节选）　省人民政府及其有关部门支持东部新区按照国家规定在便利化通关等方面开展制度创新，支持成都天府国际机场开展口岸通关监管模式创新改革，推动高水平对外开放。
单类引用要求核对
-/
def check_422eb1c415b2_38 : Rule :=
  ⟨"省人民政府及其有关部门支持东部新区", "按照国家规定", .national, none, "在便利化通关等方面开展制度创新，支持成都天府国际机场开展口岸通关监管模式创新改革，推动高水平对外开放"⟩
theorem rule_422eb1c415b2_38 (e : Evidence) :
    review check_422eb1c415b2_38 e = .conforms ↔ aligned check_422eb1c415b2_38 e :=
  aligned_iff check_422eb1c415b2_38 e
example : tests check_422eb1c415b2_38 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第二十八条（节选）　在示范区创新创业并作出突出贡献的人员，按照国家和省有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_98d30541d00d_28 : Rule :=
  ⟨"在示范区创新创业并作出突出贡献的人员，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰和奖励"⟩
theorem rule_98d30541d00d_28 (e : Evidence) :
    review check_98d30541d00d_28 e = .conforms ↔ aligned check_98d30541d00d_28 e :=
  aligned_iff check_98d30541d00d_28 e
example : tests check_98d30541d00d_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第四十条（节选）　对取得重大成果或者作出突出贡献的人才，可以按照省有关规定，破格申报评审相应职称。
单类引用要求核对
-/
def check_98d30541d00d_40 : Rule :=
  ⟨"对取得重大成果或者作出突出贡献的人才，可以", "按照省有关规定", .provincial, none, "破格申报评审相应职称"⟩
theorem rule_98d30541d00d_40 (e : Evidence) :
    review check_98d30541d00d_40 e = .conforms ↔ aligned check_98d30541d00d_40 e :=
  aligned_iff check_98d30541d00d_40 e
example : tests check_98d30541d00d_40 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
