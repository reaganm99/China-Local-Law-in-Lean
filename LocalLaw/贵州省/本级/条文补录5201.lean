import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第十六条（节选）　高等学校毕业生参加教师特设岗位计划、资助行动计划的，按照国家、省有关规定，享受优惠政策。
两类引用要求核对
-/
def check_a3325c4dc336_16 : Rule :=
  ⟨"高等学校毕业生参加教师特设岗位计划、资助行动计划的，", "按照国家、省有关规定", .national, (some .provincial), "享受优惠政策"⟩
theorem rule_a3325c4dc336_16 (e : Evidence) :
    review check_a3325c4dc336_16 e = .conforms ↔ aligned check_a3325c4dc336_16 e :=
  aligned_iff check_a3325c4dc336_16 e
example : tests check_a3325c4dc336_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第七十一条（节选）　社会组织或者个人依法举办的民办学校实施义务教育的，依照有关法律、法规规定执行；
两类引用要求核对
-/
def check_a3325c4dc336_71 : Rule :=
  ⟨"社会组织或者个人依法举办的民办学校实施义务教育的，", "依照有关法律、法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_a3325c4dc336_71 (e : Evidence) :
    review check_a3325c4dc336_71 e = .conforms ↔ aligned check_a3325c4dc336_71 e :=
  aligned_iff check_a3325c4dc336_71 e
example : tests check_a3325c4dc336_71 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第二十八条（节选）　省人民政府依据国家规定在乌江流域重要典型生态系统的完整分布区、生态环境敏感区以及珍贵野生动植物天然集中分布区和重要栖息地、重要自然遗迹分布区等区域，依法设立国家公园、自然保护区、自然公园等自然保护地。
单类引用要求核对
-/
def check_560d0390d2af_28 : Rule :=
  ⟨"省人民政府", "依据国家规定", .national, none, "在乌江流域重要典型生态系统的完整分布区、生态环境敏感区以及珍贵野生动植物天然集中分布区和重要栖息地、重要自然遗迹分布区等区域，依法设立国家公园、自然保护区、自然公园等自然保护地"⟩
theorem rule_560d0390d2af_28 (e : Evidence) :
    review check_560d0390d2af_28 e = .conforms ↔ aligned check_560d0390d2af_28 e :=
  aligned_iff check_560d0390d2af_28 e
example : tests check_560d0390d2af_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文节选
第十四条（节选）　境外企业和其他经济组织拟在本省行政区域内从事人力资源服务活动的，按照国家有关规定办理。
单类引用要求核对
-/
def check_2b19ec6605ac_14 : Rule :=
  ⟨"境外企业和其他经济组织拟在本省行政区域内从事人力资源服务活动的，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_2b19ec6605ac_14 (e : Evidence) :
    review check_2b19ec6605ac_14 e = .conforms ↔ aligned check_2b19ec6605ac_14 e :=
  aligned_iff check_2b19ec6605ac_14 e
example : tests check_2b19ec6605ac_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文节选
第二十条（节选）　县级以上人民政府设立的公益性人力资源服务机构，按照国家有关规定从事相关业务。
单类引用要求核对
-/
def check_2b19ec6605ac_20 : Rule :=
  ⟨"县级以上人民政府设立的公益性人力资源服务机构，", "按照国家有关规定", .national, none, "从事相关业务"⟩
theorem rule_2b19ec6605ac_20 (e : Evidence) :
    review check_2b19ec6605ac_20 e = .conforms ↔ aligned check_2b19ec6605ac_20 e :=
  aligned_iff check_2b19ec6605ac_20 e
example : tests check_2b19ec6605ac_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第九条（节选）　县级以上人民政府对于成绩显著、贡献突出的人民调解委员会和人民调解员，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_b073536c1d8f_9 : Rule :=
  ⟨"县级以上人民政府对于成绩显著、贡献突出的人民调解委员会和人民调解员，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_b073536c1d8f_9 (e : Evidence) :
    review check_b073536c1d8f_9 e = .conforms ↔ aligned check_b073536c1d8f_9 e :=
  aligned_iff check_b073536c1d8f_9 e
example : tests check_b073536c1d8f_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第十二条（节选）　人民调解委员会委员的任期按照国家规定执行。
单类引用要求核对
-/
def check_b073536c1d8f_12 : Rule :=
  ⟨"人民调解委员会委员的任期", "按照国家规定", .national, none, "执行"⟩
theorem rule_b073536c1d8f_12 (e : Evidence) :
    review check_b073536c1d8f_12 e = .conforms ↔ aligned check_b073536c1d8f_12 e :=
  aligned_iff check_b073536c1d8f_12 e
example : tests check_b073536c1d8f_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第二十二条（节选）　人民调解员的补贴根据国家和省有关规定确定。
两类引用要求核对
-/
def check_b073536c1d8f_22 : Rule :=
  ⟨"人民调解员的补贴", "根据国家和省有关规定", .national, (some .provincial), "确定"⟩
theorem rule_b073536c1d8f_22 (e : Evidence) :
    review check_b073536c1d8f_22 e = .conforms ↔ aligned check_b073536c1d8f_22 e :=
  aligned_iff check_b073536c1d8f_22 e
example : tests check_b073536c1d8f_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文节选
第二十九条（节选）　国家行政机关、司法机关或者法律、法规授权的组织行使国家管理职能的收费行为，按照国家和省的有关规定执行。
两类引用要求核对
-/
def check_8eee5ecba6a4_29 : Rule :=
  ⟨"国家行政机关、司法机关或者法律、法规授权的组织行使国家管理职能的收费行为，", "按照国家和省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_8eee5ecba6a4_29 (e : Evidence) :
    review check_8eee5ecba6a4_29 e = .conforms ↔ aligned check_8eee5ecba6a4_29 e :=
  aligned_iff check_8eee5ecba6a4_29 e
example : tests check_8eee5ecba6a4_29 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第七条（节选）　对在体育事业发展中做出突出贡献的组织和个人，按照国家和省的有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_c455b91e5b79_7 : Rule :=
  ⟨"对在体育事业发展中做出突出贡献的组织和个人，", "按照国家和省的有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_c455b91e5b79_7 (e : Evidence) :
    review check_c455b91e5b79_7 e = .conforms ↔ aligned check_c455b91e5b79_7 e :=
  aligned_iff check_c455b91e5b79_7 e
example : tests check_c455b91e5b79_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第三十六条（节选）　按照国家和省有关规定实行信息网络与信息系统安全等级保护制度。
两类引用要求核对
-/
def check_ad01ba2e01b0_36 : Rule :=
  ⟨"", "按照国家和省有关规定", .national, (some .provincial), "实行信息网络与信息系统安全等级保护制度"⟩
theorem rule_ad01ba2e01b0_36 (e : Evidence) :
    review check_ad01ba2e01b0_36 e = .conforms ↔ aligned check_ad01ba2e01b0_36 e :=
  aligned_iff check_ad01ba2e01b0_36 e
example : tests check_ad01ba2e01b0_36 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文节选
第八条（节选）　对在全民阅读促进活动中作出突出贡献的个人、企业事业单位和社会组织，按照国家和省的有关规定，给予表彰、奖励。
两类引用要求核对
-/
def check_7fc973665ef2_8 : Rule :=
  ⟨"对在全民阅读促进活动中作出突出贡献的个人、企业事业单位和社会组织，", "按照国家和省的有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_7fc973665ef2_8 (e : Evidence) :
    review check_7fc973665ef2_8 e = .conforms ↔ aligned check_7fc973665ef2_8 e :=
  aligned_iff check_7fc973665ef2_8 e
example : tests check_7fc973665ef2_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第八条（节选）　对公共图书馆事业发展作出突出贡献的组织和个人，按照国家和省的有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_3b1abaed1961_8 : Rule :=
  ⟨"对公共图书馆事业发展作出突出贡献的组织和个人，", "按照国家和省的有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_3b1abaed1961_8 (e : Evidence) :
    review check_3b1abaed1961_8 e = .conforms ↔ aligned check_3b1abaed1961_8 e :=
  aligned_iff check_3b1abaed1961_8 e
example : tests check_3b1abaed1961_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第十三条（节选）　对在公共文化服务保障中作出突出贡献的个人、企业事业单位和社会组织，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_9e8339ab0789_13 : Rule :=
  ⟨"对在公共文化服务保障中作出突出贡献的个人、企业事业单位和社会组织，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_9e8339ab0789_13 (e : Evidence) :
    review check_9e8339ab0789_13 e = .conforms ↔ aligned check_9e8339ab0789_13 e :=
  aligned_iff check_9e8339ab0789_13 e
example : tests check_9e8339ab0789_13 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第五十条（节选）　县级以上人民政府鼓励和支持公民、法人和其他组织兴建、捐建公共文化设施，通过兴办实体、资助项目、赞助活动、提供设施、捐赠产品和公益创投、公益众筹等方式参与公共文化服务活动，并按照国家和省有关规定在用地、资金、税收等方面给予支持、优惠。
两类引用要求核对
-/
def check_9e8339ab0789_50 : Rule :=
  ⟨"县级以上人民政府鼓励和支持公民、法人和其他组织兴建、捐建公共文化设施，通过兴办实体、资助项目、赞助活动、提供设施、捐赠产品和公益创投、公益众筹等方式参与公共文化服务活动，并", "按照国家和省有关规定", .national, (some .provincial), "在用地、资金、税收等方面给予支持、优惠"⟩
theorem rule_9e8339ab0789_50 (e : Evidence) :
    review check_9e8339ab0789_50 e = .conforms ↔ aligned check_9e8339ab0789_50 e :=
  aligned_iff check_9e8339ab0789_50 e
example : tests check_9e8339ab0789_50 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第五十一条（节选）　村道的命名和编号，由县级人民政府交通运输主管部门按照国家和省有关规定确定。
两类引用要求核对
-/
def check_fe13ece2359a_51 : Rule :=
  ⟨"村道的命名和编号，由县级人民政府交通运输主管部门", "按照国家和省有关规定", .national, (some .provincial), "确定"⟩
theorem rule_fe13ece2359a_51 (e : Evidence) :
    review check_fe13ece2359a_51 e = .conforms ↔ aligned check_fe13ece2359a_51 e :=
  aligned_iff check_fe13ece2359a_51 e
example : tests check_fe13ece2359a_51 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第七十条（节选）　养老机构按照国家和省有关规定享受税收优惠和行政事业性收费减免政策。
两类引用要求核对
-/
def check_452161a4cf5b_70 : Rule :=
  ⟨"养老机构", "按照国家和省有关规定", .national, (some .provincial), "享受税收优惠和行政事业性收费减免政策"⟩
theorem rule_452161a4cf5b_70 (e : Evidence) :
    review check_452161a4cf5b_70 e = .conforms ↔ aligned check_452161a4cf5b_70 e :=
  aligned_iff check_452161a4cf5b_70 e
example : tests check_452161a4cf5b_70 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第十五条（节选）　按照国家有关规定对经销的产品实行修理、更换、退货。
单类引用要求核对
-/
def check_ab3ae86e2ad9_15 : Rule :=
  ⟨"", "按照国家有关规定", .national, none, "对经销的产品实行修理、更换、退货"⟩
theorem rule_ab3ae86e2ad9_15 (e : Evidence) :
    review check_ab3ae86e2ad9_15 e = .conforms ↔ aligned check_ab3ae86e2ad9_15 e :=
  aligned_iff check_ab3ae86e2ad9_15 e
example : tests check_ab3ae86e2ad9_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第二十六条（节选）　申请拖拉机驾驶证，按照有关法律、法规的规定办理。
两类引用要求核对
-/
def check_ab3ae86e2ad9_26 : Rule :=
  ⟨"申请拖拉机驾驶证，", "按照有关法律、法规的规定", .laws, (some .regulations), "办理"⟩
theorem rule_ab3ae86e2ad9_26 (e : Evidence) :
    review check_ab3ae86e2ad9_26 e = .conforms ↔ aligned check_ab3ae86e2ad9_26 e :=
  aligned_iff check_ab3ae86e2ad9_26 e
example : tests check_ab3ae86e2ad9_26 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文节选
第二十条（节选）　禁用、限制使用的农业投入品名录由省人民政府农业行政主管部门按照国家有关规定向社会公布。
单类引用要求核对
-/
def check_3e277fbdb6ae_20 : Rule :=
  ⟨"禁用、限制使用的农业投入品名录由省人民政府农业行政主管部门", "按照国家有关规定", .national, none, "向社会公布"⟩
theorem rule_3e277fbdb6ae_20 (e : Evidence) :
    review check_3e277fbdb6ae_20 e = .conforms ↔ aligned check_3e277fbdb6ae_20 e :=
  aligned_iff check_3e277fbdb6ae_20 e
example : tests check_3e277fbdb6ae_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第二条（节选）　华侨身份由县级以上侨务主管部门按照国家有关规定确定。
单类引用要求核对
-/
def check_4e438a91b81e_2 : Rule :=
  ⟨"华侨身份由县级以上侨务主管部门", "按照国家有关规定", .national, none, "确定"⟩
theorem rule_4e438a91b81e_2 (e : Evidence) :
    review check_4e438a91b81e_2 e = .conforms ↔ aligned check_4e438a91b81e_2 e :=
  aligned_iff check_4e438a91b81e_2 e
example : tests check_4e438a91b81e_2 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116ce9be1644
原文节选
第十五条（节选）　窃电时间不能查明的，窃电量按照国家有关规定确定。
单类引用要求核对
-/
def check_2774958a63df_15 : Rule :=
  ⟨"窃电时间不能查明的，窃电量", "按照国家有关规定", .national, none, "确定"⟩
theorem rule_2774958a63df_15 (e : Evidence) :
    review check_2774958a63df_15 e = .conforms ↔ aligned check_2774958a63df_15 e :=
  aligned_iff check_2774958a63df_15 e
example : tests check_2774958a63df_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d019a7055b
原文节选
第十八条（节选）　任何单位和个人向境外提供古茶树种质资源，或者与境外机构、个人开展合作研究利用古茶树种质资源的，按照国家有关规定办理。
单类引用要求核对
-/
def check_6ef9cc845d8f_18 : Rule :=
  ⟨"任何单位和个人向境外提供古茶树种质资源，或者与境外机构、个人开展合作研究利用古茶树种质资源的，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_6ef9cc845d8f_18 (e : Evidence) :
    review check_6ef9cc845d8f_18 e = .conforms ↔ aligned check_6ef9cc845d8f_18 e :=
  aligned_iff check_6ef9cc845d8f_18 e
example : tests check_6ef9cc845d8f_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第四十三条（节选）　如果没有选出按照法律规定应该选出的少数民族的代表或者当选的少数民族代表没有达到应选的名额，应当在该少数民族代表候选人中或者该少数民族另提出的候选人中重新进行选举。
单类引用要求核对
-/
def check_e5d95655f0a8_43 : Rule :=
  ⟨"如果没有选出", "按照法律规定", .laws, none, "应该选出的少数民族的代表或者当选的少数民族代表没有达到应选的名额，应当在该少数民族代表候选人中或者该少数民族另提出的候选人中重新进行选举"⟩
theorem rule_e5d95655f0a8_43 (e : Evidence) :
    review check_e5d95655f0a8_43 e = .conforms ↔ aligned check_e5d95655f0a8_43 e :=
  aligned_iff check_e5d95655f0a8_43 e
example : tests check_e5d95655f0a8_43 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第三十五条（节选）　火车、机动船舶、民用航空器的噪声污染防治按照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_b581e6e7ef0b_35 : Rule :=
  ⟨"火车、机动船舶、民用航空器的噪声污染防治", "按照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_b581e6e7ef0b_35 (e : Evidence) :
    review check_b581e6e7ef0b_35 e = .conforms ↔ aligned check_b581e6e7ef0b_35 e :=
  aligned_iff check_b581e6e7ef0b_35 e
example : tests check_b581e6e7ef0b_35 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文节选
第七条（节选）　在国有林场建设、保护、管理等方面成绩突出的单位和个人，由县级以上人民政府按照国家和省有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_d2f6205bd09d_7 : Rule :=
  ⟨"在国有林场建设、保护、管理等方面成绩突出的单位和个人，由县级以上人民政府", "按照国家和省有关规定", .national, (some .provincial), "给予表彰和奖励"⟩
theorem rule_d2f6205bd09d_7 (e : Evidence) :
    review check_d2f6205bd09d_7 e = .conforms ↔ aligned check_d2f6205bd09d_7 e :=
  aligned_iff check_d2f6205bd09d_7 e
example : tests check_d2f6205bd09d_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第十九条（节选）　新增建设用地土地有偿使用费按照国家有关规定执行。
单类引用要求核对
-/
def check_02ae5f3ccc9d_19 : Rule :=
  ⟨"新增建设用地土地有偿使用费", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_02ae5f3ccc9d_19 (e : Evidence) :
    review check_02ae5f3ccc9d_19 e = .conforms ↔ aligned check_02ae5f3ccc9d_19 e :=
  aligned_iff check_02ae5f3ccc9d_19 e
example : tests check_02ae5f3ccc9d_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47
原文节选
第七条（节选）　志书、年鉴的出版按照国家有关规定执行。
单类引用要求核对
-/
def check_351b49f9a7e9_7 : Rule :=
  ⟨"志书、年鉴的出版", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_351b49f9a7e9_7 (e : Evidence) :
    review check_351b49f9a7e9_7 e = .conforms ↔ aligned check_351b49f9a7e9_7 e :=
  aligned_iff check_351b49f9a7e9_7 e
example : tests check_351b49f9a7e9_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第二十三条（节选）　流动票箱由居民选举委员会按照国家和省有关规定设置并严格管理。
两类引用要求核对
-/
def check_4b702b7d787b_23 : Rule :=
  ⟨"流动票箱由居民选举委员会", "按照国家和省有关规定", .national, (some .provincial), "设置并严格管理"⟩
theorem rule_4b702b7d787b_23 (e : Evidence) :
    review check_4b702b7d787b_23 e = .conforms ↔ aligned check_4b702b7d787b_23 e :=
  aligned_iff check_4b702b7d787b_23 e
example : tests check_4b702b7d787b_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第四十一条（节选）　本办法规定的近亲属的范围，按照国家有关规定执行。
单类引用要求核对
-/
def check_4b702b7d787b_41 : Rule :=
  ⟨"本办法规定的近亲属的范围，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_4b702b7d787b_41 (e : Evidence) :
    review check_4b702b7d787b_41 e = .conforms ↔ aligned check_4b702b7d787b_41 e :=
  aligned_iff check_4b702b7d787b_41 e
example : tests check_4b702b7d787b_41 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第九条（节选）　一级资质的申请、核定、变更、注销依照国家规定执行。
单类引用要求核对
-/
def check_ccc6e08697fc_9 : Rule :=
  ⟨"一级资质的申请、核定、变更、注销", "依照国家规定", .national, none, "执行"⟩
theorem rule_ccc6e08697fc_9 (e : Evidence) :
    review check_ccc6e08697fc_9 e = .conforms ↔ aligned check_ccc6e08697fc_9 e :=
  aligned_iff check_ccc6e08697fc_9 e
example : tests check_ccc6e08697fc_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第十八条（节选）　房地产开发企业应当按照国家规定将项目资本金储存到开户银行专户。
单类引用要求核对
-/
def check_ccc6e08697fc_18 : Rule :=
  ⟨"房地产开发企业应当", "按照国家规定", .national, none, "将项目资本金储存到开户银行专户"⟩
theorem rule_ccc6e08697fc_18 (e : Evidence) :
    review check_ccc6e08697fc_18 e = .conforms ↔ aligned check_ccc6e08697fc_18 e :=
  aligned_iff check_ccc6e08697fc_18 e
example : tests check_ccc6e08697fc_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第六十六条（节选）　廉租房、经济适用住房等保障性住房的开发经营管理，按照国家和省相关规定执行。
两类引用要求核对
-/
def check_ccc6e08697fc_66 : Rule :=
  ⟨"廉租房、经济适用住房等保障性住房的开发经营管理，", "按照国家和省相关规定", .national, (some .provincial), "执行"⟩
theorem rule_ccc6e08697fc_66 (e : Evidence) :
    review check_ccc6e08697fc_66 e = .conforms ↔ aligned check_ccc6e08697fc_66 e :=
  aligned_iff check_ccc6e08697fc_66 e
example : tests check_ccc6e08697fc_66 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第十六条（节选）　贫困县、贫困乡镇、贫困村、贫困户经脱贫认定后，按照国家和本省有关规定在一定时期内继续享受扶贫政策。
两类引用要求核对
-/
def check_fbfe4831ebdb_16 : Rule :=
  ⟨"贫困县、贫困乡镇、贫困村、贫困户经脱贫认定后，", "按照国家和本省有关规定", .national, (some .provincial), "在一定时期内继续享受扶贫政策"⟩
theorem rule_fbfe4831ebdb_16 (e : Evidence) :
    review check_fbfe4831ebdb_16 e = .conforms ↔ aligned check_fbfe4831ebdb_16 e :=
  aligned_iff check_fbfe4831ebdb_16 e
example : tests check_fbfe4831ebdb_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第四十五条（节选）　各有关主管部门承担本行业、本领域数据安全监管职责，依照法律、法规的规定，采取相应措施保障数据安全。
两类引用要求核对
-/
def check_825fbb2010b8_45 : Rule :=
  ⟨"各有关主管部门承担本行业、本领域数据安全监管职责，", "依照法律、法规的规定", .laws, (some .regulations), "采取相应措施保障数据安全"⟩
theorem rule_825fbb2010b8_45 (e : Evidence) :
    review check_825fbb2010b8_45 e = .conforms ↔ aligned check_825fbb2010b8_45 e :=
  aligned_iff check_825fbb2010b8_45 e
example : tests check_825fbb2010b8_45 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c784a246f5
原文节选
第二十条（节选）　涉及国家安全、国家秘密的技防系统的设计、施工和维修，按照国家有关规定执行。
单类引用要求核对
-/
def check_5f40d56fd4fe_20 : Rule :=
  ⟨"涉及国家安全、国家秘密的技防系统的设计、施工和维修，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_5f40d56fd4fe_20 (e : Evidence) :
    review check_5f40d56fd4fe_20 e = .conforms ↔ aligned check_5f40d56fd4fe_20 e :=
  aligned_iff check_5f40d56fd4fe_20 e
example : tests check_5f40d56fd4fe_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第三十五条（节选）　宗教教职人员和宗教团体的专职工作人员依法享有社会保障的权利，参加社会保险、符合当地最低生活保障和农村五保供养条件的，按照国家和本省有关规定执行。
两类引用要求核对
-/
def check_5ca8e990f689_35 : Rule :=
  ⟨"宗教教职人员和宗教团体的专职工作人员依法享有社会保障的权利，参加社会保险、符合当地最低生活保障和农村五保供养条件的，", "按照国家和本省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_5ca8e990f689_35 (e : Evidence) :
    review check_5ca8e990f689_35 e = .conforms ↔ aligned check_5ca8e990f689_35 e :=
  aligned_iff check_5ca8e990f689_35 e
example : tests check_5ca8e990f689_35 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第五十二条（节选）　宗教团体、宗教院校、宗教教职人员应邀出访或者邀请境外宗教组织、宗教人士来访，按照国家有关规定执行。
单类引用要求核对
-/
def check_5ca8e990f689_52 : Rule :=
  ⟨"宗教团体、宗教院校、宗教教职人员应邀出访或者邀请境外宗教组织、宗教人士来访，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_5ca8e990f689_52 (e : Evidence) :
    review check_5ca8e990f689_52 e = .conforms ↔ aligned check_5ca8e990f689_52 e :=
  aligned_iff check_5ca8e990f689_52 e
example : tests check_5ca8e990f689_52 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第三十八条（节选）　代表依法执行代表职务，依照法律、法规规定给予往返的旅费和必要的物质上的便利或者补贴。
两类引用要求核对
-/
def check_e614d2d8eabb_38 : Rule :=
  ⟨"代表依法执行代表职务，", "依照法律、法规规定", .laws, (some .regulations), "给予往返的旅费和必要的物质上的便利或者补贴"⟩
theorem rule_e614d2d8eabb_38 (e : Evidence) :
    review check_e614d2d8eabb_38 e = .conforms ↔ aligned check_e614d2d8eabb_38 e :=
  aligned_iff check_e614d2d8eabb_38 e
example : tests check_e614d2d8eabb_38 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文节选
第七条（节选）　对在居民自治工作中做出突出贡献的组织和个人，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_39e9a4982da2_7 : Rule :=
  ⟨"对在居民自治工作中做出突出贡献的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_39e9a4982da2_7 (e : Evidence) :
    review check_39e9a4982da2_7 e = .conforms ↔ aligned check_39e9a4982da2_7 e :=
  aligned_iff check_39e9a4982da2_7 e
example : tests check_39e9a4982da2_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文节选
第八条（节选）　近亲属的范围按照国家有关规定执行。
单类引用要求核对
-/
def check_39e9a4982da2_8 : Rule :=
  ⟨"近亲属的范围", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_39e9a4982da2_8 (e : Evidence) :
    review check_39e9a4982da2_8 e = .conforms ↔ aligned check_39e9a4982da2_8 e :=
  aligned_iff check_39e9a4982da2_8 e
example : tests check_39e9a4982da2_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第十二条（节选）　各级人民代表大会的代表中，应当有适当数量的妇女代表，并按照国家规定，逐步提高妇女代表的比例。
单类引用要求核对
-/
def check_8c87335f528a_12 : Rule :=
  ⟨"各级人民代表大会的代表中，应当有适当数量的妇女代表，并", "按照国家规定", .national, none, "逐步提高妇女代表的比例"⟩
theorem rule_8c87335f528a_12 (e : Evidence) :
    review check_8c87335f528a_12 e = .conforms ↔ aligned check_8c87335f528a_12 e :=
  aligned_iff check_8c87335f528a_12 e
example : tests check_8c87335f528a_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第十条（节选）　归侨、侨眷接受境外亲友赠与的款物用于公益事业，或者接受境外亲友赠与的直接用于工农业生产、加工、经营、维修的小型生产工具等物品，按照国家有关规定办理。
单类引用要求核对
-/
def check_a0ab15c35129_10 : Rule :=
  ⟨"归侨、侨眷接受境外亲友赠与的款物用于公益事业，或者接受境外亲友赠与的直接用于工农业生产、加工、经营、维修的小型生产工具等物品，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_a0ab15c35129_10 (e : Evidence) :
    review check_a0ab15c35129_10 e = .conforms ↔ aligned check_a0ab15c35129_10 e :=
  aligned_iff check_a0ab15c35129_10 e
example : tests check_a0ab15c35129_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第十五条（节选）　归侨、侨眷按照国家有关规定享受出境探亲待遇。
单类引用要求核对
-/
def check_a0ab15c35129_15 : Rule :=
  ⟨"归侨、侨眷", "按照国家有关规定", .national, none, "享受出境探亲待遇"⟩
theorem rule_a0ab15c35129_15 (e : Evidence) :
    review check_a0ab15c35129_15 e = .conforms ↔ aligned check_a0ab15c35129_15 e :=
  aligned_iff check_a0ab15c35129_15 e
example : tests check_a0ab15c35129_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文节选
第七条（节选）　对在村民自治工作中做出突出贡献的组织和个人，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_9c33de8baf07_7 : Rule :=
  ⟨"对在村民自治工作中做出突出贡献的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_9c33de8baf07_7 (e : Evidence) :
    review check_9c33de8baf07_7 e = .conforms ↔ aligned check_9c33de8baf07_7 e :=
  aligned_iff check_9c33de8baf07_7 e
example : tests check_9c33de8baf07_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文节选
第八条（节选）　近亲属的范围按照国家有关规定执行。
单类引用要求核对
-/
def check_9c33de8baf07_8 : Rule :=
  ⟨"近亲属的范围", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_9c33de8baf07_8 (e : Evidence) :
    review check_9c33de8baf07_8 e = .conforms ↔ aligned check_9c33de8baf07_8 e :=
  aligned_iff check_9c33de8baf07_8 e
example : tests check_9c33de8baf07_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895
原文节选
第十六条（节选）　其他项目缴纳的耕地开垦费，依照国家有关规定留给民族自治地方依法用于开垦新的耕地，实行占补平衡。
单类引用要求核对
-/
def check_3c5c2a096c79_16 : Rule :=
  ⟨"其他项目缴纳的耕地开垦费，", "依照国家有关规定", .national, none, "留给民族自治地方依法用于开垦新的耕地，实行占补平衡"⟩
theorem rule_3c5c2a096c79_16 (e : Evidence) :
    review check_3c5c2a096c79_16 e = .conforms ↔ aligned check_3c5c2a096c79_16 e :=
  aligned_iff check_3c5c2a096c79_16 e
example : tests check_3c5c2a096c79_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文节选
第八条（节选）　其中，跨省河流水资源综合规划的编制和批准，按照国家有关规定执行；
单类引用要求核对
-/
def check_76fa98a93921_8 : Rule :=
  ⟨"其中，跨省河流水资源综合规划的编制和批准，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_76fa98a93921_8 (e : Evidence) :
    review check_76fa98a93921_8 e = .conforms ↔ aligned check_76fa98a93921_8 e :=
  aligned_iff check_76fa98a93921_8 e
example : tests check_76fa98a93921_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第四十三条（节选）　工会组织撤销或者解散，其经费、财产按照国家相关规定处置。
单类引用要求核对
-/
def check_43176c0f8570_43 : Rule :=
  ⟨"工会组织撤销或者解散，其经费、财产", "按照国家相关规定", .national, none, "处置"⟩
theorem rule_43176c0f8570_43 (e : Evidence) :
    review check_43176c0f8570_43 e = .conforms ↔ aligned check_43176c0f8570_43 e :=
  aligned_iff check_43176c0f8570_43 e
example : tests check_43176c0f8570_43 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第二十一条（节选）　政务服务机构制作生成的电子证照,应当按照国家和省有关规定汇集、存储在省政府数据共享平台,并及时更新电子证照信息,满足政务服务证照信息共享需要。
两类引用要求核对
-/
def check_8c04426c8c57_21 : Rule :=
  ⟨"政务服务机构制作生成的电子证照,应当", "按照国家和省有关规定", .national, (some .provincial), "汇集、存储在省政府数据共享平台,并及时更新电子证照信息,满足政务服务证照信息共享需要"⟩
theorem rule_8c04426c8c57_21 (e : Evidence) :
    review check_8c04426c8c57_21 e = .conforms ↔ aligned check_8c04426c8c57_21 e :=
  aligned_iff check_8c04426c8c57_21 e
example : tests check_8c04426c8c57_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文节选
第十四条（节选）　县级以上人民政府及其有关部门，对已经取得任用证或者试用证的合格民办教师，按照国家和本省有关规定转为公办教师。
两类引用要求核对
-/
def check_94309a0da2f0_14 : Rule :=
  ⟨"县级以上人民政府及其有关部门，对已经取得任用证或者试用证的合格民办教师，", "按照国家和本省有关规定", .national, (some .provincial), "转为公办教师"⟩
theorem rule_94309a0da2f0_14 (e : Evidence) :
    review check_94309a0da2f0_14 e = .conforms ↔ aligned check_94309a0da2f0_14 e :=
  aligned_iff check_94309a0da2f0_14 e
example : tests check_94309a0da2f0_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文节选
第二十条（节选）　师范专业毕业生应当按照国家有关规定从事教育教学工作，实行任教服务期制度，服务期５年。
单类引用要求核对
-/
def check_94309a0da2f0_20 : Rule :=
  ⟨"师范专业毕业生应当", "按照国家有关规定", .national, none, "从事教育教学工作，实行任教服务期制度，服务期５年"⟩
theorem rule_94309a0da2f0_20 (e : Evidence) :
    review check_94309a0da2f0_20 e = .conforms ↔ aligned check_94309a0da2f0_20 e :=
  aligned_iff check_94309a0da2f0_20 e
example : tests check_94309a0da2f0_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第三十七条（节选）　民航、铁路、广播电视等有关部门，对本系统（行业）设置、使用的无线电台（站）受到的有害干扰，应当按照国家有关规定先行组织排查，必要时派出机构或者省人民政府无线电主管部门予以协助。
单类引用要求核对
-/
def check_930d5c4b7697_37 : Rule :=
  ⟨"民航、铁路、广播电视等有关部门，对本系统（行业）设置、使用的无线电台（站）受到的有害干扰，应当", "按照国家有关规定", .national, none, "先行组织排查，必要时派出机构或者省人民政府无线电主管部门予以协助"⟩
theorem rule_930d5c4b7697_37 (e : Evidence) :
    review check_930d5c4b7697_37 e = .conforms ↔ aligned check_930d5c4b7697_37 e :=
  aligned_iff check_930d5c4b7697_37 e
example : tests check_930d5c4b7697_37 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第九条（节选）　对家庭教育工作作出显著成绩和突出贡献的家庭、单位及个人，按照国家有关规定给予表彰和奖励。
单类引用要求核对
-/
def check_fa3cc8e38677_9 : Rule :=
  ⟨"对家庭教育工作作出显著成绩和突出贡献的家庭、单位及个人，", "按照国家有关规定", .national, none, "给予表彰和奖励"⟩
theorem rule_fa3cc8e38677_9 (e : Evidence) :
    review check_fa3cc8e38677_9 e = .conforms ↔ aligned check_fa3cc8e38677_9 e :=
  aligned_iff check_fa3cc8e38677_9 e
example : tests check_fa3cc8e38677_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第四十一条（节选）　本办法规定的近亲属的范围，按照国家有关规定执行。
单类引用要求核对
-/
def check_62ffca8ef43f_41 : Rule :=
  ⟨"本办法规定的近亲属的范围，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_62ffca8ef43f_41 (e : Evidence) :
    review check_62ffca8ef43f_41 e = .conforms ↔ aligned check_62ffca8ef43f_41 e :=
  aligned_iff check_62ffca8ef43f_41 e
example : tests check_62ffca8ef43f_41 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
原文节选
第十二条（节选）　国家和农民集体所有，依法由农民集体使用的林地，根据有关法律、法规的规定承包时，发包方和承包方应当签订林地承包经营合同，并由发包方将林地承包经营合同报县级人民政府林业主管部门备案。
两类引用要求核对
-/
def check_8c6fef6b2cdb_12 : Rule :=
  ⟨"国家和农民集体所有，依法由农民集体使用的林地，", "根据有关法律、法规的规定", .laws, (some .regulations), "承包时，发包方和承包方应当签订林地承包经营合同，并由发包方将林地承包经营合同报县级人民政府林业主管部门备案"⟩
theorem rule_8c6fef6b2cdb_12 (e : Evidence) :
    review check_8c6fef6b2cdb_12 e = .conforms ↔ aligned check_8c6fef6b2cdb_12 e :=
  aligned_iff check_8c6fef6b2cdb_12 e
example : tests check_8c6fef6b2cdb_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第二十三条（节选）　科学技术研究项目档案的审查或者验收、重大建设项目档案的验收按照国家有关规定办理。
单类引用要求核对
-/
def check_97a7792f7b11_23 : Rule :=
  ⟨"科学技术研究项目档案的审查或者验收、重大建设项目档案的验收", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_97a7792f7b11_23 (e : Evidence) :
    review check_97a7792f7b11_23 e = .conforms ↔ aligned check_97a7792f7b11_23 e :=
  aligned_iff check_97a7792f7b11_23 e
example : tests check_97a7792f7b11_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第十五条（节选）　其中涉及国有土地出让、转让或者改变土地用途的，按照有关法律、法规规定执行。
两类引用要求核对
-/
def check_3449659e2555_15 : Rule :=
  ⟨"其中涉及国有土地出让、转让或者改变土地用途的，", "按照有关法律、法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_3449659e2555_15 (e : Evidence) :
    review check_3449659e2555_15 e = .conforms ↔ aligned check_3449659e2555_15 e :=
  aligned_iff check_3449659e2555_15 e
example : tests check_3449659e2555_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d103cd0571
原文节选
第十七条（节选）　因特殊需要猎捕的，按照国家有关规定办理。
单类引用要求核对
-/
def check_b2061f3dfb25_17 : Rule :=
  ⟨"因特殊需要猎捕的，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_b2061f3dfb25_17 (e : Evidence) :
    review check_b2061f3dfb25_17 e = .conforms ↔ aligned check_b2061f3dfb25_17 e :=
  aligned_iff check_b2061f3dfb25_17 e
example : tests check_b2061f3dfb25_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第八条（节选）　县级残疾人联合会根据国家和省的有关规定进行残疾评定工作。
两类引用要求核对
-/
def check_0cb752a9e8f6_8 : Rule :=
  ⟨"县级残疾人联合会", "根据国家和省的有关规定", .national, (some .provincial), "进行残疾评定工作"⟩
theorem rule_0cb752a9e8f6_8 (e : Evidence) :
    review check_0cb752a9e8f6_8 e = .conforms ↔ aligned check_0cb752a9e8f6_8 e :=
  aligned_iff check_0cb752a9e8f6_8 e
example : tests check_0cb752a9e8f6_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文节选
第十七条（节选）　公墓墓穴使用年限按照国家有关规定办理。
单类引用要求核对
-/
def check_d2ece5196b79_17 : Rule :=
  ⟨"公墓墓穴使用年限", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_d2ece5196b79_17 (e : Evidence) :
    review check_d2ece5196b79_17 e = .conforms ↔ aligned check_d2ece5196b79_17 e :=
  aligned_iff check_d2ece5196b79_17 e
example : tests check_d2ece5196b79_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第九条（节选）　对做出突出贡献的民营经济组织及其经营者按照国家和省的有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_8717252db81a_9 : Rule :=
  ⟨"对做出突出贡献的民营经济组织及其经营者", "按照国家和省的有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_8717252db81a_9 (e : Evidence) :
    review check_8717252db81a_9 e = .conforms ↔ aligned check_8717252db81a_9 e :=
  aligned_iff check_8717252db81a_9 e
example : tests check_8717252db81a_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文节选
第十七条（节选）　按照国家有关规定，气象主管机构应当与其他从事气象工作的机构交换有关气象资料；
单类引用要求核对
-/
def check_f284913e1242_17 : Rule :=
  ⟨"", "按照国家有关规定", .national, none, "气象主管机构应当与其他从事气象工作的机构交换有关气象资料"⟩
theorem rule_f284913e1242_17 (e : Evidence) :
    review check_f284913e1242_17 e = .conforms ↔ aligned check_f284913e1242_17 e :=
  aligned_iff check_f284913e1242_17 e
example : tests check_f284913e1242_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第二十一条（节选）　承担测绘项目的单位应当按照国家有关规定，向县级以上人民政府自然资源主管部门进行项目备案。
单类引用要求核对
-/
def check_67148e06e594_21 : Rule :=
  ⟨"承担测绘项目的单位应当", "按照国家有关规定", .national, none, "向县级以上人民政府自然资源主管部门进行项目备案"⟩
theorem rule_67148e06e594_21 (e : Evidence) :
    review check_67148e06e594_21 e = .conforms ↔ aligned check_67148e06e594_21 e :=
  aligned_iff check_67148e06e594_21 e
example : tests check_67148e06e594_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第五条（节选）　本省加大消费者合法权益保护力度，按照国家规定建立和完善经营者守法、消费者参与、政府监管、行业自律和社会监督相结合的消费者权益保护共同治理体系；
单类引用要求核对
-/
def check_e89378e5bdcf_5 : Rule :=
  ⟨"本省加大消费者合法权益保护力度，", "按照国家规定", .national, none, "建立和完善经营者守法、消费者参与、政府监管、行业自律和社会监督相结合的消费者权益保护共同治理体系"⟩
theorem rule_e89378e5bdcf_5 (e : Evidence) :
    review check_e89378e5bdcf_5 e = .conforms ↔ aligned check_e89378e5bdcf_5 e :=
  aligned_iff check_e89378e5bdcf_5 e
example : tests check_e89378e5bdcf_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c
原文节选
第十六条（节选）　禁渔期按照国家规定执行，并由省人民政府渔业行政主管部门发布通告。
单类引用要求核对
-/
def check_b1f26de35566_16 : Rule :=
  ⟨"禁渔期", "按照国家规定", .national, none, "执行，并由省人民政府渔业行政主管部门发布通告"⟩
theorem rule_b1f26de35566_16 (e : Evidence) :
    review check_b1f26de35566_16 e = .conforms ↔ aligned check_b1f26de35566_16 e :=
  aligned_iff check_b1f26de35566_16 e
example : tests check_b1f26de35566_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第九条（节选）　国家重要湿地的认定，按照国家有关规定执行。
单类引用要求核对
-/
def check_e9596a42e5c3_9 : Rule :=
  ⟨"国家重要湿地的认定，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_e9596a42e5c3_9 (e : Evidence) :
    review check_e9596a42e5c3_9 e = .conforms ↔ aligned check_e9596a42e5c3_9 e :=
  aligned_iff check_e9596a42e5c3_9 e
example : tests check_e9596a42e5c3_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第十三条（节选）　建成物业可以按照国家和省的有关规定逐步改造建设充电基础设施，物业服务人、业主应当予以配合。
两类引用要求核对
-/
def check_6294190bf7d2_13 : Rule :=
  ⟨"建成物业可以", "按照国家和省的有关规定", .national, (some .provincial), "逐步改造建设充电基础设施，物业服务人、业主应当予以配合"⟩
theorem rule_6294190bf7d2_13 (e : Evidence) :
    review check_6294190bf7d2_13 e = .conforms ↔ aligned check_6294190bf7d2_13 e :=
  aligned_iff check_6294190bf7d2_13 e
example : tests check_6294190bf7d2_13 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第七条（节选）　电梯生产、使用、维护保养等单位按照有关法律、行政法规的规定投保电梯责任保险。
两类引用要求核对
-/
def check_66b9ba44518c_7 : Rule :=
  ⟨"电梯生产、使用、维护保养等单位", "按照有关法律、行政法规的规定", .laws, (some .administrative), "投保电梯责任保险"⟩
theorem rule_66b9ba44518c_7 (e : Evidence) :
    review check_66b9ba44518c_7 e = .conforms ↔ aligned check_66b9ba44518c_7 e :=
  aligned_iff check_66b9ba44518c_7 e
example : tests check_66b9ba44518c_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第四十七条（节选）　少数民族食用畜禽的定点屠宰活动，应当尊重少数民族的风俗习惯，按照国家和省的有关规定执行。
两类引用要求核对
-/
def check_a05095de9da9_47 : Rule :=
  ⟨"少数民族食用畜禽的定点屠宰活动，应当尊重少数民族的风俗习惯，", "按照国家和省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_a05095de9da9_47 (e : Evidence) :
    review check_a05095de9da9_47 e = .conforms ↔ aligned check_a05095de9da9_47 e :=
  aligned_iff check_a05095de9da9_47 e
example : tests check_a05095de9da9_47 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第十九条（节选）　管道建设工程与其他工程相遇时，依照法律的规定处理；
单类引用要求核对
-/
def check_6e85c9b5517a_19 : Rule :=
  ⟨"管道建设工程与其他工程相遇时，", "依照法律的规定", .laws, none, "处理"⟩
theorem rule_6e85c9b5517a_19 (e : Evidence) :
    review check_6e85c9b5517a_19 e = .conforms ↔ aligned check_6e85c9b5517a_19 e :=
  aligned_iff check_6e85c9b5517a_19 e
example : tests check_6e85c9b5517a_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省科学技术资金投入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3249b947594
原文节选
第二十二条（节选）　科技计划项目的安排，由单位或者个人向项目主管部门提出申请，项目主管部门应当严格按照国家规定组织专家评定，择优立项。
单类引用要求核对
-/
def check_4f9d5559754f_22 : Rule :=
  ⟨"科技计划项目的安排，由单位或者个人向项目主管部门提出申请，项目主管部门应当严格", "按照国家规定", .national, none, "组织专家评定，择优立项"⟩
theorem rule_4f9d5559754f_22 (e : Evidence) :
    review check_4f9d5559754f_22 e = .conforms ↔ aligned check_4f9d5559754f_22 e :=
  aligned_iff check_4f9d5559754f_22 e
example : tests check_4f9d5559754f_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第十条（节选）　省人民政府及有关部门按照国家有关规定推进知识产权归属和权益分配机制改革，探索赋予科学技术人员职务科技成果所有权或者长期使用权制度。
单类引用要求核对
-/
def check_48c96caf5639_10 : Rule :=
  ⟨"省人民政府及有关部门", "按照国家有关规定", .national, none, "推进知识产权归属和权益分配机制改革，探索赋予科学技术人员职务科技成果所有权或者长期使用权制度"⟩
theorem rule_48c96caf5639_10 (e : Evidence) :
    review check_48c96caf5639_10 e = .conforms ↔ aligned check_48c96caf5639_10 e :=
  aligned_iff check_48c96caf5639_10 e
example : tests check_48c96caf5639_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第四十一条（节选）　县级以上人民政府民政部门会同相关部门和残疾人联合会等团体制定支持精神障碍社区康复服务工作发展政策措施，按照国家有关规定，对特困供养人员和最低生活保障家庭成员、最低生活保障边缘家庭成员等属于社会救助范围的精神障碍患者实施救助。
单类引用要求核对
-/
def check_5022c4c628c6_41 : Rule :=
  ⟨"县级以上人民政府民政部门会同相关部门和残疾人联合会等团体制定支持精神障碍社区康复服务工作发展政策措施，", "按照国家有关规定", .national, none, "对特困供养人员和最低生活保障家庭成员、最低生活保障边缘家庭成员等属于社会救助范围的精神障碍患者实施救助"⟩
theorem rule_5022c4c628c6_41 (e : Evidence) :
    review check_5022c4c628c6_41 e = .conforms ↔ aligned check_5022c4c628c6_41 e :=
  aligned_iff check_5022c4c628c6_41 e
example : tests check_5022c4c628c6_41 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce352d0e2d
原文节选
第九条（节选）　县级以上红十字会兴办的与其宗旨相符的社会福利事业，按照国家有关规定享受优惠待遇。
单类引用要求核对
-/
def check_3f23b75b7416_9 : Rule :=
  ⟨"县级以上红十字会兴办的与其宗旨相符的社会福利事业，", "按照国家有关规定", .national, none, "享受优惠待遇"⟩
theorem rule_3f23b75b7416_9 (e : Evidence) :
    review check_3f23b75b7416_9 e = .conforms ↔ aligned check_3f23b75b7416_9 e :=
  aligned_iff check_3f23b75b7416_9 e
example : tests check_3f23b75b7416_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce352d0e2d
原文节选
第二十二条（节选）　拒绝停止使用的，按照有关法律、法规的规定予以处理。
两类引用要求核对
-/
def check_3f23b75b7416_22 : Rule :=
  ⟨"拒绝停止使用的，", "按照有关法律、法规的规定", .laws, (some .regulations), "予以处理"⟩
theorem rule_3f23b75b7416_22 (e : Evidence) :
    review check_3f23b75b7416_22 e = .conforms ↔ aligned check_3f23b75b7416_22 e :=
  aligned_iff check_3f23b75b7416_22 e
example : tests check_3f23b75b7416_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第十一条（节选）　对在红色资源保护传承利用工作中作出突出贡献的组织和个人，按照国家和省有关规定给予表彰奖励。
两类引用要求核对
-/
def check_de3c6091d0b1_11 : Rule :=
  ⟨"对在红色资源保护传承利用工作中作出突出贡献的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰奖励"⟩
theorem rule_de3c6091d0b1_11 (e : Evidence) :
    review check_de3c6091d0b1_11 e = .conforms ↔ aligned check_de3c6091d0b1_11 e :=
  aligned_iff check_de3c6091d0b1_11 e
example : tests check_de3c6091d0b1_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第三十一条（节选）　展览陈列内容和解说词应当准确、完整、权威，按照国家有关规定履行报批或者备案手续。
单类引用要求核对
-/
def check_de3c6091d0b1_31 : Rule :=
  ⟨"展览陈列内容和解说词应当准确、完整、权威，", "按照国家有关规定", .national, none, "履行报批或者备案手续"⟩
theorem rule_de3c6091d0b1_31 (e : Evidence) :
    review check_de3c6091d0b1_31 e = .conforms ↔ aligned check_de3c6091d0b1_31 e :=
  aligned_iff check_de3c6091d0b1_31 e
example : tests check_de3c6091d0b1_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第十四条（节选）　农村集体所有的宜林荒山、荒地、半石山和牧草地由当地村民委员会负责绿化，也可以按照国家有关规定承包或者将使用权租赁、拍卖给单位或者个人负责绿化。
单类引用要求核对
-/
def check_e9f8a6ff89a5_14 : Rule :=
  ⟨"农村集体所有的宜林荒山、荒地、半石山和牧草地由当地村民委员会负责绿化，也可以", "按照国家有关规定", .national, none, "承包或者将使用权租赁、拍卖给单位或者个人负责绿化"⟩
theorem rule_e9f8a6ff89a5_14 (e : Evidence) :
    review check_e9f8a6ff89a5_14 e = .conforms ↔ aligned check_e9f8a6ff89a5_14 e :=
  aligned_iff check_e9f8a6ff89a5_14 e
example : tests check_e9f8a6ff89a5_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6
原文节选
第八条（节选）　各级人民政府和有关部门对维护老年人合法权益、发展老龄事业和敬老、养老、助老成绩显著的组织、家庭或者个人，对参与社会发展做出突出贡献的老年人，按照国家和省的有关规定给予表彰或者奖励。
两类引用要求核对
-/
def check_cf0eaed83d48_8 : Rule :=
  ⟨"各级人民政府和有关部门对维护老年人合法权益、发展老龄事业和敬老、养老、助老成绩显著的组织、家庭或者个人，对参与社会发展做出突出贡献的老年人，", "按照国家和省的有关规定", .national, (some .provincial), "给予表彰或者奖励"⟩
theorem rule_cf0eaed83d48_8 (e : Evidence) :
    review check_cf0eaed83d48_8 e = .conforms ↔ aligned check_cf0eaed83d48_8 e :=
  aligned_iff check_cf0eaed83d48_8 e
example : tests check_cf0eaed83d48_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6
原文节选
第十三条（节选）　用人单位应当按照国家和省的有关规定保障赡养人探亲休假的权利。
两类引用要求核对
-/
def check_cf0eaed83d48_13 : Rule :=
  ⟨"用人单位应当", "按照国家和省的有关规定", .national, (some .provincial), "保障赡养人探亲休假的权利"⟩
theorem rule_cf0eaed83d48_13 (e : Evidence) :
    review check_cf0eaed83d48_13 e = .conforms ↔ aligned check_cf0eaed83d48_13 e :=
  aligned_iff check_cf0eaed83d48_13 e
example : tests check_cf0eaed83d48_13 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第十二条（节选）　职业培训机构、职业学校应当立足本省经济社会发展、产业转型升级和人力资源开发等实际，按照国家和省有关规定组织实施职业培训。
两类引用要求核对
-/
def check_9955a6bf07c3_12 : Rule :=
  ⟨"职业培训机构、职业学校应当立足本省经济社会发展、产业转型升级和人力资源开发等实际，", "按照国家和省有关规定", .national, (some .provincial), "组织实施职业培训"⟩
theorem rule_9955a6bf07c3_12 (e : Evidence) :
    review check_9955a6bf07c3_12 e = .conforms ↔ aligned check_9955a6bf07c3_12 e :=
  aligned_iff check_9955a6bf07c3_12 e
example : tests check_9955a6bf07c3_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第二十条（节选）　职业学校、职业培训机构的设立、变更和终止，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_9955a6bf07c3_20 : Rule :=
  ⟨"职业学校、职业培训机构的设立、变更和终止，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_9955a6bf07c3_20 (e : Evidence) :
    review check_9955a6bf07c3_20 e = .conforms ↔ aligned check_9955a6bf07c3_20 e :=
  aligned_iff check_9955a6bf07c3_20 e
example : tests check_9955a6bf07c3_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第二十二条（节选）　技工院校招收全日制学生按照国家和省有关规定执行。
两类引用要求核对
-/
def check_9955a6bf07c3_22 : Rule :=
  ⟨"技工院校招收全日制学生", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_9955a6bf07c3_22 (e : Evidence) :
    review check_9955a6bf07c3_22 e = .conforms ↔ aligned check_9955a6bf07c3_22 e :=
  aligned_iff check_9955a6bf07c3_22 e
example : tests check_9955a6bf07c3_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第四十九条（节选）　技工院校的分类，按照国家有关规定执行。
单类引用要求核对
-/
def check_9955a6bf07c3_49 : Rule :=
  ⟨"技工院校的分类，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_9955a6bf07c3_49 (e : Evidence) :
    review check_9955a6bf07c3_49 e = .conforms ↔ aligned check_9955a6bf07c3_49 e :=
  aligned_iff check_9955a6bf07c3_49 e
example : tests check_9955a6bf07c3_49 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第十八条（节选）　见义勇为人员所得物质奖励，税务机关按照国家有关规定免征个人所得税。
单类引用要求核对
-/
def check_fd11b7e61055_18 : Rule :=
  ⟨"见义勇为人员所得物质奖励，税务机关", "按照国家有关规定", .national, none, "免征个人所得税"⟩
theorem rule_fd11b7e61055_18 (e : Evidence) :
    review check_fd11b7e61055_18 e = .conforms ↔ aligned check_fd11b7e61055_18 e :=
  aligned_iff check_fd11b7e61055_18 e
example : tests check_fd11b7e61055_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第二十五条（节选）　未被评定为烈士的，其遗属按照国家有关规定享受相关待遇。
单类引用要求核对
-/
def check_fd11b7e61055_25 : Rule :=
  ⟨"未被评定为烈士的，其遗属", "按照国家有关规定", .national, none, "享受相关待遇"⟩
theorem rule_fd11b7e61055_25 (e : Evidence) :
    review check_fd11b7e61055_25 e = .conforms ↔ aligned check_fd11b7e61055_25 e :=
  aligned_iff check_fd11b7e61055_25 e
example : tests check_fd11b7e61055_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第七条（节选）　进出口商品，出版古籍、文学历史书籍，制作文学历史音像制品及其他需要使用非国家法定计量单位的，按照国家有关规定执行。
单类引用要求核对
-/
def check_ecb8dece76b6_7 : Rule :=
  ⟨"进出口商品，出版古籍、文学历史书籍，制作文学历史音像制品及其他需要使用非国家法定计量单位的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_ecb8dece76b6_7 (e : Evidence) :
    review check_ecb8dece76b6_7 e = .conforms ↔ aligned check_ecb8dece76b6_7 e :=
  aligned_iff check_ecb8dece76b6_7 e
example : tests check_ecb8dece76b6_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第二十二条（节选）　直接用于贸易结算的住宅水表、电能表、燃气表，应当按照国家规定经法定或者授权的计量检定机构首次强制检定合格，方可安装、使用。
单类引用要求核对
-/
def check_ecb8dece76b6_22 : Rule :=
  ⟨"直接用于贸易结算的住宅水表、电能表、燃气表，应当", "按照国家规定", .national, none, "经法定或者授权的计量检定机构首次强制检定合格，方可安装、使用"⟩
theorem rule_ecb8dece76b6_22 (e : Evidence) :
    review check_ecb8dece76b6_22 e = .conforms ↔ aligned check_ecb8dece76b6_22 e :=
  aligned_iff check_ecb8dece76b6_22 e
example : tests check_ecb8dece76b6_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第三十五条（节选）　按照国家规定实行排污许可管理的企业事业单位和其他生产经营者，应当依法向市级以上人民政府生态环境主管部门申请取得排污许可证，按照排污许可证的规定排放污染物；
单类引用要求核对
-/
def check_346715be7abf_35 : Rule :=
  ⟨"", "按照国家规定", .national, none, "实行排污许可管理的企业事业单位和其他生产经营者，应当依法向市级以上人民政府生态环境主管部门申请取得排污许可证，按照排污许可证的规定排放污染物"⟩
theorem rule_346715be7abf_35 (e : Evidence) :
    review check_346715be7abf_35 e = .conforms ↔ aligned check_346715be7abf_35 e :=
  aligned_iff check_346715be7abf_35 e
example : tests check_346715be7abf_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第十条（节选）　在野生动物保护和科学研究方面成绩显著的组织和个人，由县级以上人民政府按照国家有关规定给予表彰和奖励。
单类引用要求核对
-/
def check_e5c89c2fbe26_10 : Rule :=
  ⟨"在野生动物保护和科学研究方面成绩显著的组织和个人，由县级以上人民政府", "按照国家有关规定", .national, none, "给予表彰和奖励"⟩
theorem rule_e5c89c2fbe26_10 (e : Evidence) :
    review check_e5c89c2fbe26_10 e = .conforms ↔ aligned check_e5c89c2fbe26_10 e :=
  aligned_iff check_e5c89c2fbe26_10 e
example : tests check_e5c89c2fbe26_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第三十八条（节选）　野生动物制品按照国家相关规定进行处理。
单类引用要求核对
-/
def check_e5c89c2fbe26_38 : Rule :=
  ⟨"野生动物制品", "按照国家相关规定", .national, none, "进行处理"⟩
theorem rule_e5c89c2fbe26_38 (e : Evidence) :
    review check_e5c89c2fbe26_38 e = .conforms ↔ aligned check_e5c89c2fbe26_38 e :=
  aligned_iff check_e5c89c2fbe26_38 e
example : tests check_e5c89c2fbe26_38 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第四十六条（节选）　单位和个人开发非物质文化遗产产品、开展非物质文化遗产旅游服务等相关产业的，依照国家和省的相关规定享受税收等优惠政策。
两类引用要求核对
-/
def check_7fb59c48724e_46 : Rule :=
  ⟨"单位和个人开发非物质文化遗产产品、开展非物质文化遗产旅游服务等相关产业的，", "依照国家和省的相关规定", .national, (some .provincial), "享受税收等优惠政策"⟩
theorem rule_7fb59c48724e_46 (e : Evidence) :
    review check_7fb59c48724e_46 e = .conforms ↔ aligned check_7fb59c48724e_46 e :=
  aligned_iff check_7fb59c48724e_46 e
example : tests check_7fb59c48724e_46 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第二十五条（节选）　其中属于经营性的国有土地应当按照国家有关规定实行招标、拍卖和挂牌出让。
单类引用要求核对
-/
def check_5398ec2875e1_25 : Rule :=
  ⟨"其中属于经营性的国有土地应当", "按照国家有关规定", .national, none, "实行招标、拍卖和挂牌出让"⟩
theorem rule_5398ec2875e1_25 (e : Evidence) :
    review check_5398ec2875e1_25 e = .conforms ↔ aligned check_5398ec2875e1_25 e :=
  aligned_iff check_5398ec2875e1_25 e
example : tests check_5398ec2875e1_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文节选
第八条（节选）　鼓励单位和个人研究开发高新技术，取得高新技术知识产权，将高新技术成果在本省行政区域内实施转化或者产业化，并按照国家和省的有关规定获得相应专项资金的支持。
两类引用要求核对
-/
def check_bb0aaecca007_8 : Rule :=
  ⟨"鼓励单位和个人研究开发高新技术，取得高新技术知识产权，将高新技术成果在本省行政区域内实施转化或者产业化，并", "按照国家和省的有关规定", .national, (some .provincial), "获得相应专项资金的支持"⟩
theorem rule_bb0aaecca007_8 (e : Evidence) :
    review check_bb0aaecca007_8 e = .conforms ↔ aligned check_bb0aaecca007_8 e :=
  aligned_iff check_bb0aaecca007_8 e
example : tests check_bb0aaecca007_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
