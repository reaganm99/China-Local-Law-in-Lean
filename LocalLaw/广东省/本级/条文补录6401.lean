import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第四十一条（节选）　支持建立与自贸试验区相适应的本外币账户管理体系，为符合条件的自贸试验区内主体办理经常项下结算业务、国家允许的资本项下结算业务、经批准的资本项目可兑换先行先试业务，促进跨境贸易、投融资便利化。
单项政策用词核对
-/
def check_15853e7aa7af_41 : Rule :=
  ⟨"", "建立与自贸试验区相适应的本外币账户管理体系，为符合条件的自贸试验区内主体办理经常项下结算业务、国家允许的资本项下结算业务、经批准的资本项目可兑换先行先试业务，促进跨境贸易、投融资便利化", .support, none⟩
theorem rule_15853e7aa7af_41 (e : Evidence) (t : Term) :
    review check_15853e7aa7af_41 e t = .stated ↔
    e.applies check_15853e7aa7af_41 = .yes ∧ e.matchesTopic check_15853e7aa7af_41 = .yes ∧
    (t = check_15853e7aa7af_41.main ∨ check_15853e7aa7af_41.paired = some t) :=
  stated_iff check_15853e7aa7af_41 e t
example : tests check_15853e7aa7af_41 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第四十三条（节选）　支持自贸试验区内符合条件的企业根据自身经营和管理需要，开展集团内跨境双向人民币资金池业务，便利自贸试验区内跨国企业开展跨境人民币资金集中运营业务。
单项政策用词核对
-/
def check_15853e7aa7af_43 : Rule :=
  ⟨"", "自贸试验区内符合条件的企业根据自身经营和管理需要，开展集团内跨境双向人民币资金池业务，便利自贸试验区内跨国企业开展跨境人民币资金集中运营业务", .support, none⟩
theorem rule_15853e7aa7af_43 (e : Evidence) (t : Term) :
    review check_15853e7aa7af_43 e t = .stated ↔
    e.applies check_15853e7aa7af_43 = .yes ∧ e.matchesTopic check_15853e7aa7af_43 = .yes ∧
    (t = check_15853e7aa7af_43.main ∨ check_15853e7aa7af_43.paired = some t) :=
  stated_iff check_15853e7aa7af_43 e t
example : tests check_15853e7aa7af_43 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第二十七条（节选）　鼓励和支持华侨华人、归侨侨眷、归国留学人员利用海内外资源参与南沙建设发展或者在南沙投资创业，并按照有关规定享受优惠待遇。
两项政策用词核对
-/
def check_c761efce7b55_27 : Rule :=
  ⟨"", "华侨华人、归侨侨眷、归国留学人员利用海内外资源参与南沙建设发展或者在南沙投资创业，并按照有关规定享受优惠待遇", .encourage, (some .support)⟩
theorem rule_c761efce7b55_27 (e : Evidence) (t : Term) :
    review check_c761efce7b55_27 e t = .stated ↔
    e.applies check_c761efce7b55_27 = .yes ∧ e.matchesTopic check_c761efce7b55_27 = .yes ∧
    (t = check_c761efce7b55_27.main ∨ check_c761efce7b55_27.paired = some t) :=
  stated_iff check_c761efce7b55_27 e t
example : tests check_c761efce7b55_27 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第十五条（节选）　鼓励高等学校、科研机构以及其他企业事业组织培养科技人才和创新团队。
单项政策用词核对
-/
def check_e065a9c9c60c_15 : Rule :=
  ⟨"", "高等学校、科研机构以及其他企业事业组织培养科技人才和创新团队", .encourage, none⟩
theorem rule_e065a9c9c60c_15 (e : Evidence) (t : Term) :
    review check_e065a9c9c60c_15 e t = .stated ↔
    e.applies check_e065a9c9c60c_15 = .yes ∧ e.matchesTopic check_e065a9c9c60c_15 = .yes ∧
    (t = check_e065a9c9c60c_15.main ∨ check_e065a9c9c60c_15.paired = some t) :=
  stated_iff check_e065a9c9c60c_15 e t
example : tests check_e065a9c9c60c_15 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广东省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d24018170ace2184f2c
原文节选
第七条（节选）　提倡在有纪念意义的日子进行义务植树。
单项政策用词核对
-/
def check_e41fec5872eb_7 : Rule :=
  ⟨"", "在有纪念意义的日子进行义务植树", .promote, none⟩
theorem rule_e41fec5872eb_7 (e : Evidence) (t : Term) :
    review check_e41fec5872eb_7 e t = .stated ↔
    e.applies check_e41fec5872eb_7 = .yes ∧ e.matchesTopic check_e41fec5872eb_7 = .yes ∧
    (t = check_e41fec5872eb_7.main ∨ check_e41fec5872eb_7.paired = some t) :=
  stated_iff check_e41fec5872eb_7 e t
example : tests check_e41fec5872eb_7 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第二十一条（节选）　鼓励国家机关、社会团体、企业事业单位和其他组织开放所属场所，为老年人提供就餐、文化、体育、娱乐等服务。
单项政策用词核对
-/
def check_5097f06455cc_21 : Rule :=
  ⟨"", "国家机关、社会团体、企业事业单位和其他组织开放所属场所，为老年人提供就餐、文化、体育、娱乐等服务", .encourage, none⟩
theorem rule_5097f06455cc_21 (e : Evidence) (t : Term) :
    review check_5097f06455cc_21 e t = .stated ↔
    e.applies check_5097f06455cc_21 = .yes ∧ e.matchesTopic check_5097f06455cc_21 = .yes ∧
    (t = check_5097f06455cc_21.main ∨ check_5097f06455cc_21.paired = some t) :=
  stated_iff check_5097f06455cc_21 e t
example : tests check_5097f06455cc_21 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广东省技能人才发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a34839f4454
原文节选
第二十九条（节选）　支持各地级以上市将符合条件的技能人才纳入城市直接落户范围。
单项政策用词核对
-/
def check_eeaad685b987_29 : Rule :=
  ⟨"", "各地级以上市将符合条件的技能人才纳入城市直接落户范围", .support, none⟩
theorem rule_eeaad685b987_29 (e : Evidence) (t : Term) :
    review check_eeaad685b987_29 e t = .stated ↔
    e.applies check_eeaad685b987_29 = .yes ∧ e.matchesTopic check_eeaad685b987_29 = .yes ∧
    (t = check_eeaad685b987_29.main ∨ check_eeaad685b987_29.paired = some t) :=
  stated_iff check_eeaad685b987_29 e t
example : tests check_eeaad685b987_29 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第四十八条（节选）　鼓励社会团体、基层群众性自治组织和媒体开展商品安全知识及相关法律、法规的普及宣传工作，引导消费者选择合法生产者、销售者生产、销售的商品以及有合法标识的商品，增强消费者商品安全意识和防假辨假能力。
单项政策用词核对
-/
def check_cc1bc7fc310f_48 : Rule :=
  ⟨"", "社会团体、基层群众性自治组织和媒体开展商品安全知识及相关法律、法规的普及宣传工作，引导消费者选择合法生产者、销售者生产、销售的商品以及有合法标识的商品，增强消费者商品安全意识和防假辨假能力", .encourage, none⟩
theorem rule_cc1bc7fc310f_48 (e : Evidence) (t : Term) :
    review check_cc1bc7fc310f_48 e t = .stated ↔
    e.applies check_cc1bc7fc310f_48 = .yes ∧ e.matchesTopic check_cc1bc7fc310f_48 = .yes ∧
    (t = check_cc1bc7fc310f_48.main ∨ check_cc1bc7fc310f_48.paired = some t) :=
  stated_iff check_cc1bc7fc310f_48 e t
example : tests check_cc1bc7fc310f_48 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第九条（节选）　鼓励机制砂等河砂替代品的研发、推广和利用。
单项政策用词核对
-/
def check_bdb86caab565_9 : Rule :=
  ⟨"", "机制砂等河砂替代品的研发、推广和利用", .encourage, none⟩
theorem rule_bdb86caab565_9 (e : Evidence) (t : Term) :
    review check_bdb86caab565_9 e t = .stated ↔
    e.applies check_bdb86caab565_9 = .yes ∧ e.matchesTopic check_bdb86caab565_9 = .yes ∧
    (t = check_bdb86caab565_9.main ∨ check_bdb86caab565_9.paired = some t) :=
  stated_iff check_bdb86caab565_9 e t
example : tests check_bdb86caab565_9 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第十五条（节选）　提倡特种设备制造单位从事本单位所制造特种设备的日常维护保养活动。
单项政策用词核对
-/
def check_ecbb29321be5_15 : Rule :=
  ⟨"", "特种设备制造单位从事本单位所制造特种设备的日常维护保养活动", .promote, none⟩
theorem rule_ecbb29321be5_15 (e : Evidence) (t : Term) :
    review check_ecbb29321be5_15 e t = .stated ↔
    e.applies check_ecbb29321be5_15 = .yes ∧ e.matchesTopic check_ecbb29321be5_15 = .yes ∧
    (t = check_ecbb29321be5_15.main ∨ check_ecbb29321be5_15.paired = some t) :=
  stated_iff check_ecbb29321be5_15 e t
example : tests check_ecbb29321be5_15 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文节选
第十六条（节选）　提倡电梯制造单位维护保养本单位制造的电梯。
单项政策用词核对
-/
def check_14da31b3fd67_16 : Rule :=
  ⟨"", "电梯制造单位维护保养本单位制造的电梯", .promote, none⟩
theorem rule_14da31b3fd67_16 (e : Evidence) (t : Term) :
    review check_14da31b3fd67_16 e t = .stated ↔
    e.applies check_14da31b3fd67_16 = .yes ∧ e.matchesTopic check_14da31b3fd67_16 = .yes ∧
    (t = check_14da31b3fd67_16.main ∨ check_14da31b3fd67_16.paired = some t) :=
  stated_iff check_14da31b3fd67_16 e t
example : tests check_14da31b3fd67_16 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
