import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第二十八条（节选）　当事人申请鉴定或者申请复核时，应当提出书面申请，并提交与鉴定有关的材料。
条件下的两项义务
-/
def check_78aeaaba71f9_28 : Branch := ⟨.dd, "当事人申请鉴定或者申请复核时", "", "提出书面申请", "提交与鉴定有关的材料"⟩
theorem rule_78aeaaba71f9_28 (e) :
    evaluate check_78aeaaba71f9_28 e = .opposed ↔ Violated check_78aeaaba71f9_28 e :=
  conflict_iff _ _
example : tests check_78aeaaba71f9_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第二十九条（节选）　因检测、返修或者退房给买受人造成损失的，房地产开发企业应当予以赔偿。
分句条件义务
-/
def check_b8f215997880_29 : Branch := ⟨.d, "因检测、返修或者退房给买受人造成损失的", "房地产开发企业", "予以赔偿", ""⟩
theorem rule_b8f215997880_29 (e) :
    evaluate check_b8f215997880_29 e = .opposed ↔ Violated check_b8f215997880_29 e :=
  conflict_iff _ _
example : tests check_b8f215997880_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第三十条（节选）　民用建筑围护结构保温工程在保修范围和保修期内发生质量问题的，施工单位应当履行保修义务，并对造成的损失承担赔偿责任；
条件下的两项义务
-/
def check_b8f215997880_30 : Branch := ⟨.dd, "民用建筑围护结构保温工程在保修范围和保修期内发生质量问题的", "施工单位", "履行保修义务", "对造成的损失承担赔偿责任"⟩
theorem rule_b8f215997880_30 (e) :
    evaluate check_b8f215997880_30 e = .opposed ↔ Violated check_b8f215997880_30 e :=
  conflict_iff _ _
example : tests check_b8f215997880_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第三十七条（节选）　具备条件的，应当将可再生能源用于民用建筑的采暖、制冷、照明、热水供应，并与民用建筑主体工程同步设计、同步施工、同步验收。
条件下的两项义务
-/
def check_b8f215997880_37 : Branch := ⟨.dd, "具备条件的", "", "将可再生能源用于民用建筑的采暖、制冷、照明、热水供应", "与民用建筑主体工程同步设计、同步施工、同步验收"⟩
theorem rule_b8f215997880_37 (e) :
    evaluate check_b8f215997880_37 e = .opposed ↔ Violated check_b8f215997880_37 e :=
  conflict_iff _ _
example : tests check_b8f215997880_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第四十六条（节选）　对超过能源消耗指标的，应当要求供热单位制定相应的改进措施，并监督实施。
条件下的两项义务
-/
def check_b8f215997880_46 : Branch := ⟨.dd, "对超过能源消耗指标的", "", "要求供热单位制定相应的改进措施", "监督实施"⟩
theorem rule_b8f215997880_46 (e) :
    evaluate check_b8f215997880_46 e = .opposed ↔ Violated check_b8f215997880_46 e :=
  conflict_iff _ _
example : tests check_b8f215997880_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文节选
第六条（节选）　依法需要具备相应资格的，应当取得相应资格，并在资格范围内从事建筑装饰装修活动。
条件下的两项义务
-/
def check_a922e41480ae_6 : Branch := ⟨.dd, "依法需要具备相应资格的", "", "取得相应资格", "在资格范围内从事建筑装饰装修活动"⟩
theorem rule_a922e41480ae_6 (e) :
    evaluate check_a922e41480ae_6 e = .opposed ↔ Violated check_a922e41480ae_6 e :=
  conflict_iff _ _
example : tests check_a922e41480ae_6 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文节选
第二十条（节选）　建筑装饰装修工程竣工验收合格后，施工单位应当向装修人出具工程质量保修书，并移交水、电、供暖、通讯等装饰装修竣工图。
条件下的两项义务
-/
def check_a922e41480ae_20 : Branch := ⟨.dd, "建筑装饰装修工程竣工验收合格后", "施工单位", "向装修人出具工程质量保修书", "移交水、电、供暖、通讯等装饰装修竣工图"⟩
theorem rule_a922e41480ae_20 (e) :
    evaluate check_a922e41480ae_20 e = .opposed ↔ Violated check_a922e41480ae_20 e :=
  conflict_iff _ _
example : tests check_a922e41480ae_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文节选
第二十二条（节选）　在限制建设区域内确需建设噪声敏感建筑物的，建设单位应当对噪声敏感建筑物进行建筑隔声设计，符合民用建筑隔声设计相关标准要求。
分句条件义务
-/
def check_31b9e74b77e8_22 : Branch := ⟨.d, "在限制建设区域内确需建设噪声敏感建筑物的", "建设单位", "对噪声敏感建筑物进行建筑隔声设计，符合民用建筑隔声设计相关标准要求", ""⟩
theorem rule_31b9e74b77e8_22 (e) :
    evaluate check_31b9e74b77e8_22 e = .opposed ↔ Violated check_31b9e74b77e8_22 e :=
  conflict_iff _ _
example : tests check_31b9e74b77e8_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第五十七条（节选）　各级人民政府及有关部门应当履行依法向民营经济组织作出的政策承诺和与民营经济组织订立的合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关人员更替等为由违约、毁约。
义务与禁止
-/
def check_f6a8a87281b7_57 : Branch := ⟨.db, "", "各级人民政府及有关部门", "履行依法向民营经济组织作出的政策承诺和与民营经济组织订立的合同", "以行政区划调整、政府换届、机构或者职能调整以及相关人员更替等为由违约、毁约"⟩
theorem rule_f6a8a87281b7_57 (e) :
    evaluate check_f6a8a87281b7_57 e = .opposed ↔ Violated check_f6a8a87281b7_57 e :=
  conflict_iff _ _
example : tests check_f6a8a87281b7_57 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130
原文节选
第十一条（节选）　任何组织和个人不得向未经批准的境外组织、机构和个人提供气象探测场所和气象资料，不得将涉及国家秘密的气象资料以任何方式提供、泄露给其他组织和个人或者予以发表。
两项禁止
-/
def check_bae668b900a5_11 : Branch := ⟨.bb, "", "任何组织和个人", "向未经批准的境外组织、机构和个人提供气象探测场所和气象资料", "将涉及国家秘密的气象资料以任何方式提供、泄露给其他组织和个人或者予以发表"⟩
theorem rule_bae668b900a5_11 (e) :
    evaluate check_bae668b900a5_11 e = .opposed ↔ Violated check_bae668b900a5_11 e :=
  conflict_iff _ _
example : tests check_bae668b900a5_11 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文节选
第十二条（节选）　未经审查或者审查不合格的，不得在气象探测活动中使用。
分句条件禁止
-/
def check_e597296f2b7a_12 : Branch := ⟨.b, "未经审查或者审查不合格的", "", "在气象探测活动中使用", ""⟩
theorem rule_e597296f2b7a_12 (e) :
    evaluate check_e597296f2b7a_12 e = .opposed ↔ Violated check_e597296f2b7a_12 e :=
  conflict_iff _ _
example : tests check_e597296f2b7a_12 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第八条（节选）　需要变更或者调整的，应当报原审批机关批准。
分句条件义务
-/
def check_27b0267123e0_8 : Branch := ⟨.d, "需要变更或者调整的", "", "报原审批机关批准", ""⟩
theorem rule_27b0267123e0_8 (e) :
    evaluate check_27b0267123e0_8 e = .opposed ↔ Violated check_27b0267123e0_8 e :=
  conflict_iff _ _
example : tests check_27b0267123e0_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第二十一条（节选）　新闻单位向社会传播水文情报预报时，必须使用水文机构提供的实时信息，并标明水文情报的编制时间和水文机构的名称。
条件下的两项义务
-/
def check_27b0267123e0_21 : Branch := ⟨.dd, "新闻单位向社会传播水文情报预报时", "", "使用水文机构提供的实时信息", "标明水文情报的编制时间和水文机构的名称"⟩
theorem rule_27b0267123e0_21 (e) :
    evaluate check_27b0267123e0_21 e = .opposed ↔ Violated check_27b0267123e0_21 e :=
  conflict_iff _ _
example : tests check_27b0267123e0_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第三十条（节选）　如确需迁移的，建设单位应当负责提前新建一处不低于原有功能的水文测站，并承担包括并行运行在内的所有费用。
条件下的两项义务
-/
def check_27b0267123e0_30 : Branch := ⟨.dd, "如确需迁移的", "建设单位", "负责提前新建一处不低于原有功能的水文测站", "承担包括并行运行在内的所有费用"⟩
theorem rule_27b0267123e0_30 (e) :
    evaluate check_27b0267123e0_30 e = .opposed ↔ Violated check_27b0267123e0_30 e :=
  conflict_iff _ _
example : tests check_27b0267123e0_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第十六条（节选）　在饮用水水源二级保护区内从事网箱养殖、旅游等活动的，应当按照规定采取有效措施，防止污染饮用水水体。
分句条件义务
-/
def check_2fc163dd2369_16 : Branch := ⟨.d, "在饮用水水源二级保护区内从事网箱养殖、旅游等活动的", "", "按照规定采取有效措施，防止污染饮用水水体", ""⟩
theorem rule_2fc163dd2369_16 (e) :
    evaluate check_2fc163dd2369_16 e = .opposed ↔ Violated check_2fc163dd2369_16 e :=
  conflict_iff _ _
example : tests check_2fc163dd2369_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第五十一条（节选）　未能正常运行的，应当及时采取有效措施，并向所在地人民政府生态环境主管部门报告。
条件下的两项义务
-/
def check_2fc163dd2369_51 : Branch := ⟨.dd, "未能正常运行的", "", "及时采取有效措施", "向所在地人民政府生态环境主管部门报告"⟩
theorem rule_2fc163dd2369_51 (e) :
    evaluate check_2fc163dd2369_51 e = .opposed ↔ Violated check_2fc163dd2369_51 e :=
  conflict_iff _ _
example : tests check_2fc163dd2369_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第五十二条（节选）　排放水污染物的，应当符合国家或者本省水污染物排放标准；
分句条件义务
-/
def check_2fc163dd2369_52 : Branch := ⟨.d, "排放水污染物的", "", "符合国家或者本省水污染物排放标准", ""⟩
theorem rule_2fc163dd2369_52 (e) :
    evaluate check_2fc163dd2369_52 e = .opposed ↔ Violated check_2fc163dd2369_52 e :=
  conflict_iff _ _
example : tests check_2fc163dd2369_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第二十五条（节选）　公民、法人和其他组织应当服从防汛避险人员转移命令，不得拒绝、拖延、干扰、阻挠防汛避险人员转移工作。
义务与禁止
-/
def check_6f3c9167d9fc_25 : Branch := ⟨.db, "", "公民、法人和其他组织", "服从防汛避险人员转移命令", "拒绝、拖延、干扰、阻挠防汛避险人员转移工作"⟩
theorem rule_6f3c9167d9fc_25 (e) :
    evaluate check_6f3c9167d9fc_25 e = .opposed ↔ Violated check_6f3c9167d9fc_25 e :=
  conflict_iff _ _
example : tests check_6f3c9167d9fc_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文节选
第十八条（节选）　出海船舶进出港口、码头或者其他停泊点时，应当向当地公安边防机关或者其授权的船舶签证点办理签证手续，接受监督检查。
分句条件义务
-/
def check_5fe9abf6c46b_18 : Branch := ⟨.d, "出海船舶进出港口、码头或者其他停泊点时", "", "向当地公安边防机关或者其授权的船舶签证点办理签证手续，接受监督检查", ""⟩
theorem rule_5fe9abf6c46b_18 (e) :
    evaluate check_5fe9abf6c46b_18 e = .opposed ↔ Violated check_5fe9abf6c46b_18 e :=
  conflict_iff _ _
example : tests check_5fe9abf6c46b_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文节选
第二十条（节选）　在海上拾得船舶、渔业设施等遗失物的，应当及时返还权利人；
分句条件义务
-/
def check_5fe9abf6c46b_20 : Branch := ⟨.d, "在海上拾得船舶、渔业设施等遗失物的", "", "及时返还权利人", ""⟩
theorem rule_5fe9abf6c46b_20 (e) :
    evaluate check_5fe9abf6c46b_20 e = .opposed ↔ Violated check_5fe9abf6c46b_20 e :=
  conflict_iff _ _
example : tests check_5fe9abf6c46b_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第三十一条（节选）　编制导航电子地图和公开发行的交通图、旅游图等其他专题地图的，应当根据地图载负量标载国家机关和医疗机构、学校、图书馆、体育馆等公共服务机构及设施，并不得收取标载费用。
条件下的义务与禁止
-/
def check_cd176c1254da_31 : Branch := ⟨.db, "编制导航电子地图和公开发行的交通图、旅游图等其他专题地图的", "", "根据地图载负量标载国家机关和医疗机构、学校、图书馆、体育馆等公共服务机构及设施", "收取标载费用"⟩
theorem rule_cd176c1254da_31 (e) :
    evaluate check_cd176c1254da_31 e = .opposed ↔ Violated check_cd176c1254da_31 e :=
  conflict_iff _ _
example : tests check_cd176c1254da_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第十五条（节选）　申请使用的海域毗邻沿海设区的市所辖各区的行政区或者毗邻两个以上县（市）行政区的，应当向设区的市海洋行政主管部门提出申请；
分句条件义务
-/
def check_67c069c82dd8_15 : Branch := ⟨.d, "申请使用的海域毗邻沿海设区的市所辖各区的行政区或者毗邻两个以上县（市）行政区的", "", "向设区的市海洋行政主管部门提出申请", ""⟩
theorem rule_67c069c82dd8_15 (e) :
    evaluate check_67c069c82dd8_15 e = .opposed ↔ Violated check_67c069c82dd8_15 e :=
  conflict_iff _ _
example : tests check_67c069c82dd8_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第十七条（节选）　海域使用申请人应当根据项目总体设计方案整体提出海域使用申请，不得将用海项目分解申报。
义务与禁止
-/
def check_67c069c82dd8_17 : Branch := ⟨.db, "", "海域使用申请人", "根据项目总体设计方案整体提出海域使用申请", "将用海项目分解申报"⟩
theorem rule_67c069c82dd8_17 (e) :
    evaluate check_67c069c82dd8_17 e = .opposed ↔ Violated check_67c069c82dd8_17 e :=
  conflict_iff _ _
example : tests check_67c069c82dd8_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第六条（节选）　在制定涉及消费者的行业规则时，应当听取消费者的意见和建议，不得作出损害消费者合法权益的规定。
条件下的义务与禁止
-/
def check_e832468b6ebf_6 : Branch := ⟨.db, "在制定涉及消费者的行业规则时", "", "听取消费者的意见和建议", "作出损害消费者合法权益的规定"⟩
theorem rule_e832468b6ebf_6 (e) :
    evaluate check_e832468b6ebf_6 e = .opposed ↔ Violated check_e832468b6ebf_6 e :=
  conflict_iff _ _
example : tests check_e832468b6ebf_6 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第十条（节选）　以电子信息方式发送广告的，应当明示发送者的真实身份和联系方式，并向接收者提供拒绝继续接收的方式。
条件下的两项义务
-/
def check_e832468b6ebf_10 : Branch := ⟨.dd, "以电子信息方式发送广告的", "", "明示发送者的真实身份和联系方式", "向接收者提供拒绝继续接收的方式"⟩
theorem rule_e832468b6ebf_10 (e) :
    evaluate check_e832468b6ebf_10 e = .opposed ↔ Violated check_e832468b6ebf_10 e :=
  conflict_iff _ _
example : tests check_e832468b6ebf_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第十三条（节选）　没有国家标准的，应当不存在危及人身、财产安全的危险。
分句条件义务
-/
def check_e832468b6ebf_13 : Branch := ⟨.d, "没有国家标准的", "", "不存在危及人身、财产安全的危险", ""⟩
theorem rule_e832468b6ebf_13 (e) :
    evaluate check_e832468b6ebf_13 e = .opposed ↔ Violated check_e832468b6ebf_13 e :=
  conflict_iff _ _
example : tests check_e832468b6ebf_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第二十九条（节选）　开展购买家用汽车贷款业务的金融经营者应当明示收费项目，并不得在合同外收取金融服务费、贷款手续费、保险保证金等费用。
义务与禁止
-/
def check_e832468b6ebf_29 : Branch := ⟨.db, "", "开展购买家用汽车贷款业务的金融经营者", "明示收费项目", "在合同外收取金融服务费、贷款手续费、保险保证金等费用"⟩
theorem rule_e832468b6ebf_29 (e) :
    evaluate check_e832468b6ebf_29 e = .opposed ↔ Violated check_e832468b6ebf_29 e :=
  conflict_iff _ _
example : tests check_e832468b6ebf_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第三十三条（节选）　没有国家标准的，应当符合行业标准。
分句条件义务
-/
def check_7f6d626aee9b_33 : Branch := ⟨.d, "没有国家标准的", "", "符合行业标准", ""⟩
theorem rule_7f6d626aee9b_33 (e) :
    evaluate check_7f6d626aee9b_33 e = .opposed ↔ Violated check_7f6d626aee9b_33 e :=
  conflict_iff _ _
example : tests check_7f6d626aee9b_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第六十一条（节选）　起火方无责任或者无力赔偿的，火灾发生地人民政府应当给予适当补偿。
分句条件义务
-/
def check_7f6d626aee9b_61 : Branch := ⟨.d, "起火方无责任或者无力赔偿的", "火灾发生地人民政府", "给予适当补偿", ""⟩
theorem rule_7f6d626aee9b_61 (e) :
    evaluate check_7f6d626aee9b_61 e = .opposed ↔ Violated check_7f6d626aee9b_61 e :=
  conflict_iff _ _
example : tests check_7f6d626aee9b_61 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文节选
第十二条（节选）　不予受理的，应当出具不予受理通知书，并说明理由。
条件下的两项义务
-/
def check_a2ba1dbb9968_12 : Branch := ⟨.dd, "不予受理的", "", "出具不予受理通知书", "说明理由"⟩
theorem rule_a2ba1dbb9968_12 (e) :
    evaluate check_a2ba1dbb9968_12 e = .opposed ↔ Violated check_a2ba1dbb9968_12 e :=
  conflict_iff _ _
example : tests check_a2ba1dbb9968_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859af5a1911
原文节选
第十四条（节选）　生产经营清真食品的单位和个人不得将清真食品专用包装物用于非清真食品，不得私自转让或出售。
两项禁止
-/
def check_68f1d18be020_14 : Branch := ⟨.bb, "", "生产经营清真食品的单位和个人", "将清真食品专用包装物用于非清真食品", "私自转让或出售"⟩
theorem rule_68f1d18be020_14 (e) :
    evaluate check_68f1d18be020_14 e = .opposed ↔ Violated check_68f1d18be020_14 e :=
  conflict_iff _ _
example : tests check_68f1d18be020_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859af5a1911
原文节选
第十八条（节选）　县级以上人民政府民族事务行政主管部门和工商行政管理部门作出责令停业整顿、吊销清真食品准营证、较大数额罚款等行政处罚决定之前，应当告知当事人有要求举行听证的权利；
分句条件义务
-/
def check_68f1d18be020_18 : Branch := ⟨.d, "县级以上人民政府民族事务行政主管部门和工商行政管理部门作出责令停业整顿、吊销清真食品准营证、较大数额罚款等行政处罚决定之前", "", "告知当事人有要求举行听证的权利", ""⟩
theorem rule_68f1d18be020_18 (e) :
    evaluate check_68f1d18be020_18 e = .opposed ↔ Violated check_68f1d18be020_18 e :=
  conflict_iff _ _
example : tests check_68f1d18be020_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第三十三条（节选）　对不予批准的，应当书面说明理由。
分句条件义务
-/
def check_02a90266dee8_33 : Branch := ⟨.d, "对不予批准的", "", "书面说明理由", ""⟩
theorem rule_02a90266dee8_33 (e) :
    evaluate check_02a90266dee8_33 e = .opposed ↔ Violated check_02a90266dee8_33 e :=
  conflict_iff _ _
example : tests check_02a90266dee8_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第二十六条（节选）　因设备故障或者其他原因导致海洋渔业船舶无法定位的，不得出海作业；
分句条件禁止
-/
def check_aadfa7586b43_26 : Branch := ⟨.b, "因设备故障或者其他原因导致海洋渔业船舶无法定位的", "", "出海作业", ""⟩
theorem rule_aadfa7586b43_26 (e) :
    evaluate check_aadfa7586b43_26 e = .opposed ↔ Violated check_aadfa7586b43_26 e :=
  conflict_iff _ _
example : tests check_aadfa7586b43_26 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第二十八条（节选）　县级以上人民政府渔业行政主管部门在检查中发现渔业船舶存在事故隐患的，应当责令立即排除；
分句条件义务
-/
def check_aadfa7586b43_28 : Branch := ⟨.d, "县级以上人民政府渔业行政主管部门在检查中发现渔业船舶存在事故隐患的", "", "责令立即排除", ""⟩
theorem rule_aadfa7586b43_28 (e) :
    evaluate check_aadfa7586b43_28 e = .opposed ↔ Violated check_aadfa7586b43_28 e :=
  conflict_iff _ _
example : tests check_aadfa7586b43_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第三十三条（节选）　任何单位和个人不得向无船名船号、无船舶证书、无船籍港从事渔业活动的船舶供油、供水或者供冰，不得为其代冻、收购、销售或者转载渔获物。
两项禁止
-/
def check_aadfa7586b43_33 : Branch := ⟨.bb, "", "任何单位和个人", "向无船名船号、无船舶证书、无船籍港从事渔业活动的船舶供油、供水或者供冰", "为其代冻、收购、销售或者转载渔获物"⟩
theorem rule_aadfa7586b43_33 (e) :
    evaluate check_aadfa7586b43_33 e = .opposed ↔ Violated check_aadfa7586b43_33 e :=
  conflict_iff _ _
example : tests check_aadfa7586b43_33 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第五十三条（节选）　渔业船舶遇险时，应当采取有效措施进行自救，并立即向水上搜救中心报告。
条件下的两项义务
-/
def check_aadfa7586b43_53 : Branch := ⟨.dd, "渔业船舶遇险时", "", "采取有效措施进行自救", "立即向水上搜救中心报告"⟩
theorem rule_aadfa7586b43_53 (e) :
    evaluate check_aadfa7586b43_53 e = .opposed ↔ Violated check_aadfa7586b43_53 e :=
  conflict_iff _ _
example : tests check_aadfa7586b43_53 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第十九条（节选）　港口岸线使用人应当按照批准的范围和功能使用港口岸线，不得擅自改变使用范围和使用功能；
义务与禁止
-/
def check_eec7fa385f1c_19 : Branch := ⟨.db, "", "港口岸线使用人", "按照批准的范围和功能使用港口岸线", "擅自改变使用范围和使用功能"⟩
theorem rule_eec7fa385f1c_19 (e) :
    evaluate check_eec7fa385f1c_19 e = .opposed ↔ Violated check_eec7fa385f1c_19 e :=
  conflict_iff _ _
example : tests check_eec7fa385f1c_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第二十八条（节选）　港口工程建设项目完工后，应当按照国家有关规定及时组织竣工验收；
分句条件义务
-/
def check_eec7fa385f1c_28 : Branch := ⟨.d, "港口工程建设项目完工后", "", "按照国家有关规定及时组织竣工验收", ""⟩
theorem rule_eec7fa385f1c_28 (e) :
    evaluate check_eec7fa385f1c_28 e = .opposed ↔ Violated check_eec7fa385f1c_28 e :=
  conflict_iff _ _
example : tests check_eec7fa385f1c_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第四十三条（节选）　未经公布的，不得实施。
分句条件禁止
-/
def check_eec7fa385f1c_43 : Branch := ⟨.b, "未经公布的", "", "实施", ""⟩
theorem rule_eec7fa385f1c_43 (e) :
    evaluate check_eec7fa385f1c_43 e = .opposed ↔ Violated check_eec7fa385f1c_43 e :=
  conflict_iff _ _
example : tests check_eec7fa385f1c_43 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第五十五条（节选）　港口作业的委托人不得在委托作业的普通货物中夹带危险货物，不得匿报、谎报危险货物。
两项禁止
-/
def check_eec7fa385f1c_55 : Branch := ⟨.bb, "", "港口作业的委托人", "在委托作业的普通货物中夹带危险货物", "匿报、谎报危险货物"⟩
theorem rule_eec7fa385f1c_55 (e) :
    evaluate check_eec7fa385f1c_55 e = .opposed ↔ Violated check_eec7fa385f1c_55 e :=
  conflict_iff _ _
example : tests check_eec7fa385f1c_55 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第二十九条（节选）　船舶如需启封排污设备或者发现铅封有损坏现象的，应当事先向当地海事管理机构报告并说明原因；
分句条件义务
-/
def check_abfd3a490c9c_29 : Branch := ⟨.d, "船舶如需启封排污设备或者发现铅封有损坏现象的", "", "事先向当地海事管理机构报告并说明原因", ""⟩
theorem rule_abfd3a490c9c_29 (e) :
    evaluate check_abfd3a490c9c_29 e = .opposed ↔ Violated check_abfd3a490c9c_29 e :=
  conflict_iff _ _
example : tests check_abfd3a490c9c_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第十八条（节选）　涉及一般湿地的，应当征求设区的市人民政府林业草原主管部门或者设区的市人民政府授权的其他部门的意见。
分句条件义务
-/
def check_a1e3bca57542_18 : Branch := ⟨.d, "涉及一般湿地的", "", "征求设区的市人民政府林业草原主管部门或者设区的市人民政府授权的其他部门的意见", ""⟩
theorem rule_a1e3bca57542_18 (e) :
    evaluate check_a1e3bca57542_18 e = .opposed ↔ Violated check_a1e3bca57542_18 e :=
  conflict_iff _ _
example : tests check_a1e3bca57542_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第十九条（节选）　没有条件恢复、重建的，应当缴纳湿地恢复费。
分句条件义务
-/
def check_a1e3bca57542_19 : Branch := ⟨.d, "没有条件恢复、重建的", "", "缴纳湿地恢复费", ""⟩
theorem rule_a1e3bca57542_19 (e) :
    evaluate check_a1e3bca57542_19 e = .opposed ↔ Violated check_a1e3bca57542_19 e :=
  conflict_iff _ _
example : tests check_a1e3bca57542_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第四十五条（节选）　有关部门依法履行监督检查职责时，有关单位和个人应当予以配合，不得拒绝、阻碍。
条件下的义务与禁止
-/
def check_a1e3bca57542_45 : Branch := ⟨.db, "有关部门依法履行监督检查职责时", "有关单位和个人", "予以配合", "拒绝、阻碍"⟩
theorem rule_a1e3bca57542_45 (e) :
    evaluate check_a1e3bca57542_45 e = .opposed ↔ Violated check_a1e3bca57542_45 e :=
  conflict_iff _ _
example : tests check_a1e3bca57542_45 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第三十条（节选）　燃气经营者巡查人员入户检查时，应当提前通知燃气用户，并出示有效工作证件。
条件下的两项义务
-/
def check_b321c6bf1871_30 : Branch := ⟨.dd, "燃气经营者巡查人员入户检查时", "", "提前通知燃气用户", "出示有效工作证件"⟩
theorem rule_b321c6bf1871_30 (e) :
    evaluate check_b321c6bf1871_30 e = .opposed ↔ Violated check_b321c6bf1871_30 e :=
  conflict_iff _ _
example : tests check_b321c6bf1871_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第三十一条（节选）　燃气用户不按照规定进行整改可能造成安全事故的，燃气经营者应当停止供气，并在隐患消除后二十四小时内恢复供气。
条件下的两项义务
-/
def check_b321c6bf1871_31 : Branch := ⟨.dd, "燃气用户不按照规定进行整改可能造成安全事故的", "燃气经营者", "停止供气", "在隐患消除后二十四小时内恢复供气"⟩
theorem rule_b321c6bf1871_31 (e) :
    evaluate check_b321c6bf1871_31 e = .opposed ↔ Violated check_b321c6bf1871_31 e :=
  conflict_iff _ _
example : tests check_b321c6bf1871_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第三十二条（节选）　燃气经营者在接到燃气用户燃气设施故障的报告后，应当按照约定的时间派人检修；
分句条件义务
-/
def check_b321c6bf1871_32 : Branch := ⟨.d, "燃气经营者在接到燃气用户燃气设施故障的报告后", "", "按照约定的时间派人检修", ""⟩
theorem rule_b321c6bf1871_32 (e) :
    evaluate check_b321c6bf1871_32 e = .opposed ↔ Violated check_b321c6bf1871_32 e :=
  conflict_iff _ _
example : tests check_b321c6bf1871_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第五十一条（节选）　燃气经营者接到事故隐患报告后，应当立即组织排除隐患，并同时报告当地燃气管理部门和消防救援机构。
条件下的两项义务
-/
def check_b321c6bf1871_51 : Branch := ⟨.dd, "燃气经营者接到事故隐患报告后", "", "立即组织排除隐患", "同时报告当地燃气管理部门和消防救援机构"⟩
theorem rule_b321c6bf1871_51 (e) :
    evaluate check_b321c6bf1871_51 e = .opposed ↔ Violated check_b321c6bf1871_51 e :=
  conflict_iff _ _
example : tests check_b321c6bf1871_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第四十八条（节选）　县级以上人民政府及其有关部门应当保障辖区内道路货运畅通，不得违法设置妨碍货车通行的道路限高限宽设施、检查卡点或者无故封堵道路线路等。
义务与禁止
-/
def check_6271251644c5_48 : Branch := ⟨.db, "", "县级以上人民政府及其有关部门", "保障辖区内道路货运畅通", "违法设置妨碍货车通行的道路限高限宽设施、检查卡点或者无故封堵道路线路等"⟩
theorem rule_6271251644c5_48 (e) :
    evaluate check_6271251644c5_48 e = .opposed ↔ Violated check_6271251644c5_48 e :=
  conflict_iff _ _
example : tests check_6271251644c5_48 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第三十八条（节选）　未取得排污许可证的，不得排放污染物。
分句条件禁止
-/
def check_11bc839b1335_38 : Branch := ⟨.b, "未取得排污许可证的", "", "排放污染物", ""⟩
theorem rule_11bc839b1335_38 (e) :
    evaluate check_11bc839b1335_38 e = .opposed ↔ Violated check_11bc839b1335_38 e :=
  conflict_iff _ _
example : tests check_11bc839b1335_38 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第五十五条（节选）　产生固体废物的企业事业单位和其他生产经营者应当防止或者减少固体废物对生态环境的污染，不得擅自倾倒、堆放、丢弃、遗撒固体废物。
义务与禁止
-/
def check_11bc839b1335_55 : Branch := ⟨.db, "", "产生固体废物的企业事业单位和其他生产经营者", "防止或者减少固体废物对生态环境的污染", "擅自倾倒、堆放、丢弃、遗撒固体废物"⟩
theorem rule_11bc839b1335_55 (e) :
    evaluate check_11bc839b1335_55 e = .opposed ↔ Violated check_11bc839b1335_55 e :=
  conflict_iff _ _
example : tests check_11bc839b1335_55 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文节选
第五条（节选）　任何单位和个人不得阻碍依法进行的电信设施建设，不得危害电信设施安全。
两项禁止
-/
def check_a9ba5b68939c_5 : Branch := ⟨.bb, "", "任何单位和个人", "阻碍依法进行的电信设施建设", "危害电信设施安全"⟩
theorem rule_a9ba5b68939c_5 (e) :
    evaluate check_a9ba5b68939c_5 e = .opposed ↔ Violated check_a9ba5b68939c_5 e :=
  conflict_iff _ _
example : tests check_a9ba5b68939c_5 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文节选
第十二条（节选）　造成重大损失的，电信设施建设和相关设计、施工、监理、咨询、招投标代理等单位和个人应当承担相应法律责任。
分句条件义务
-/
def check_a9ba5b68939c_12 : Branch := ⟨.d, "造成重大损失的", "电信设施建设和相关设计、施工、监理、咨询、招投标代理等单位和个人", "承担相应法律责任", ""⟩
theorem rule_a9ba5b68939c_12 (e) :
    evaluate check_a9ba5b68939c_12 e = .opposed ↔ Violated check_a9ba5b68939c_12 e :=
  conflict_iff _ _
example : tests check_a9ba5b68939c_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文节选
第十四条（节选）　商务楼宇的所有者或者管理者以及城镇居民住宅小区、具备条件的农村居民住宅小区的管理者应当为电信业务经营者提供平等的电信设施接入和使用条件，不得收取进场费、接入费、使用费等性质类似的相关费用。
义务与禁止
-/
def check_a9ba5b68939c_14 : Branch := ⟨.db, "", "商务楼宇的所有者或者管理者以及城镇居民住宅小区、具备条件的农村居民住宅小区的管理者", "为电信业务经营者提供平等的电信设施接入和使用条件", "收取进场费、接入费、使用费等性质类似的相关费用"⟩
theorem rule_a9ba5b68939c_14 (e) :
    evaluate check_a9ba5b68939c_14 e = .opposed ↔ Violated check_a9ba5b68939c_14 e :=
  conflict_iff _ _
example : tests check_a9ba5b68939c_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文节选
第二十三条（节选）　任何单位和个人不得阻止重要通信保障、应急通信保障、电信设施抢修人员、车辆进入通信保障应急处置场所或者电信设施抢修、维护现场，不得收取费用。
两项禁止
-/
def check_a9ba5b68939c_23 : Branch := ⟨.bb, "", "任何单位和个人", "阻止重要通信保障、应急通信保障、电信设施抢修人员、车辆进入通信保障应急处置场所或者电信设施抢修、维护现场", "收取费用"⟩
theorem rule_a9ba5b68939c_23 (e) :
    evaluate check_a9ba5b68939c_23 e = .opposed ↔ Violated check_a9ba5b68939c_23 e :=
  conflict_iff _ _
example : tests check_a9ba5b68939c_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文节选
第二十六条（节选）　省电信主管部门工作人员在进行监督检查时，不得妨碍被检查单位正常的工作秩序，不得泄露被检查单位的商业秘密、技术秘密或者个人隐私。
条件下的两项禁止
-/
def check_a9ba5b68939c_26 : Branch := ⟨.bb, "省电信主管部门工作人员在进行监督检查时", "", "妨碍被检查单位正常的工作秩序", "泄露被检查单位的商业秘密、技术秘密或者个人隐私"⟩
theorem rule_a9ba5b68939c_26 (e) :
    evaluate check_a9ba5b68939c_26 e = .opposed ↔ Violated check_a9ba5b68939c_26 e :=
  conflict_iff _ _
example : tests check_a9ba5b68939c_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第四十八条（节选）　发现重大安全隐患的，应当及时采取相应措施消除隐患，并报告县级以上人民政府电力管理部门。
条件下的两项义务
-/
def check_7cba8fe9d43a_48 : Branch := ⟨.dd, "发现重大安全隐患的", "", "及时采取相应措施消除隐患", "报告县级以上人民政府电力管理部门"⟩
theorem rule_7cba8fe9d43a_48 (e) :
    evaluate check_7cba8fe9d43a_48 e = .opposed ↔ Violated check_7cba8fe9d43a_48 e :=
  conflict_iff _ _
example : tests check_7cba8fe9d43a_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第十六条（节选）　公安机关交通管理部门对申请材料齐全、符合法定要求的，应当当场登记并发放号牌；
分句条件义务
-/
def check_5929cc01053f_16 : Branch := ⟨.d, "公安机关交通管理部门对申请材料齐全、符合法定要求的", "", "当场登记并发放号牌", ""⟩
theorem rule_5929cc01053f_16 (e) :
    evaluate check_5929cc01053f_16 e = .opposed ↔ Violated check_5929cc01053f_16 e :=
  conflict_iff _ _
example : tests check_5929cc01053f_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第十七条（节选）　已登记的电动自行车所有人信息等登记内容发生变更的，应当及时向公安机关交通管理部门申请变更登记；
分句条件义务
-/
def check_5929cc01053f_17 : Branch := ⟨.d, "已登记的电动自行车所有人信息等登记内容发生变更的", "", "及时向公安机关交通管理部门申请变更登记", ""⟩
theorem rule_5929cc01053f_17 (e) :
    evaluate check_5929cc01053f_17 e = .opposed ↔ Violated check_5929cc01053f_17 e :=
  conflict_iff _ _
example : tests check_5929cc01053f_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第十九条（节选）　任何单位和个人不得买卖、伪造、变造号牌或者使用伪造、变造的号牌，不得使用其他电动自行车的号牌。
两项禁止
-/
def check_5929cc01053f_19 : Branch := ⟨.bb, "", "任何单位和个人", "买卖、伪造、变造号牌或者使用伪造、变造的号牌", "使用其他电动自行车的号牌"⟩
theorem rule_5929cc01053f_19 (e) :
    evaluate check_5929cc01053f_19 e = .opposed ↔ Violated check_5929cc01053f_19 e :=
  conflict_iff _ _
example : tests check_5929cc01053f_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第三十五条（节选）　电动自行车所有人或者管理人应当将废铅蓄电池交由铅蓄电池生产企业、具有危险废物经营许可证单位或者具备条件的废铅蓄电池收集单位集中收集，不得擅自倾倒、堆放、丢弃。
义务与禁止
-/
def check_5929cc01053f_35 : Branch := ⟨.db, "", "电动自行车所有人或者管理人", "将废铅蓄电池交由铅蓄电池生产企业、具有危险废物经营许可证单位或者具备条件的废铅蓄电池收集单位集中收集", "擅自倾倒、堆放、丢弃"⟩
theorem rule_5929cc01053f_35 (e) :
    evaluate check_5929cc01053f_35 e = .opposed ↔ Violated check_5929cc01053f_35 e :=
  conflict_iff _ _
example : tests check_5929cc01053f_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第五十条（节选）　县级以上人民政府农业农村主管部门在监督检查中发现畜禽定点屠宰厂（点）不再具备法定设立条件的，应当责令停业整顿，并限期整改；
条件下的两项义务
-/
def check_66b50374a6d6_50 : Branch := ⟨.dd, "县级以上人民政府农业农村主管部门在监督检查中发现畜禽定点屠宰厂（点）不再具备法定设立条件的", "", "责令停业整顿", "限期整改"⟩
theorem rule_66b50374a6d6_50 (e) :
    evaluate check_66b50374a6d6_50 e = .opposed ↔ Violated check_66b50374a6d6_50 e :=
  conflict_iff _ _
example : tests check_66b50374a6d6_50 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第六条（节选）　知识产权权利人应当遵循诚实信用原则，不得滥用知识产权损害社会公共利益或者他人合法权益。
义务与禁止
-/
def check_e6bc2931737d_6 : Branch := ⟨.db, "", "知识产权权利人", "遵循诚实信用原则", "滥用知识产权损害社会公共利益或者他人合法权益"⟩
theorem rule_e6bc2931737d_6 (e) :
    evaluate check_e6bc2931737d_6 e = .opposed ↔ Violated check_e6bc2931737d_6 e :=
  conflict_iff _ _
example : tests check_e6bc2931737d_6 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第十四条（节选）　利用财政资金形成的科研成果拟申请专利的，应当自行做好价值和市场评估，提升授权专利质量。
分句条件义务
-/
def check_e6bc2931737d_14 : Branch := ⟨.d, "利用财政资金形成的科研成果拟申请专利的", "", "自行做好价值和市场评估，提升授权专利质量", ""⟩
theorem rule_e6bc2931737d_14 (e) :
    evaluate check_e6bc2931737d_14 e = .opposed ↔ Violated check_e6bc2931737d_14 e :=
  conflict_iff _ _
example : tests check_e6bc2931737d_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第三十条（节选）　自授权、批准或登记公告之日起满三年无正当理由未转移转化的，省人民政府知识产权主管部门、管理部门和相关部门应当将其纳入公开转移转化清单，转移转化方式和费用标准由应用方与权利人协商确定。
分句条件义务
-/
def check_e6bc2931737d_30 : Branch := ⟨.d, "自授权、批准或登记公告之日起满三年无正当理由未转移转化的", "省人民政府知识产权主管部门、管理部门和相关部门", "将其纳入公开转移转化清单，转移转化方式和费用标准由应用方与权利人协商确定", ""⟩
theorem rule_e6bc2931737d_30 (e) :
    evaluate check_e6bc2931737d_30 e = .opposed ↔ Violated check_e6bc2931737d_30 e :=
  conflict_iff _ _
example : tests check_e6bc2931737d_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第二十一条（节选）　任何单位或个人不得阻挠、破坏他人依法采矿，不得进入他人已取得采矿权的矿区范围内采矿。
两项禁止
-/
def check_b5e7776a47e1_21 : Branch := ⟨.bb, "", "任何单位或个人", "阻挠、破坏他人依法采矿", "进入他人已取得采矿权的矿区范围内采矿"⟩
theorem rule_b5e7776a47e1_21 (e) :
    evaluate check_b5e7776a47e1_21 e = .opposed ↔ Violated check_b5e7776a47e1_21 e :=
  conflict_iff _ _
example : tests check_b5e7776a47e1_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第十五条（节选）　信息提供单位、信用服务机构、行业协会和平台企业应当对其提供的信用信息的真实性、准确性负责，不得篡改、虚构信用信息。
义务与禁止
-/
def check_c80fa973b298_15 : Branch := ⟨.db, "", "信息提供单位、信用服务机构、行业协会和平台企业", "对其提供的信用信息的真实性、准确性负责", "篡改、虚构信用信息"⟩
theorem rule_c80fa973b298_15 (e) :
    evaluate check_c80fa973b298_15 e = .opposed ↔ Violated check_c80fa973b298_15 e :=
  conflict_iff _ _
example : tests check_c80fa973b298_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第二十一条（节选）　公共信用信息属于依法公开的，各级国家机关应当依照有关规定，通过政府公报、新闻发布会、互联网及报刊、广播和电视等方式发布；
分句条件义务
-/
def check_c80fa973b298_21 : Branch := ⟨.d, "公共信用信息属于依法公开的", "各级国家机关", "依照有关规定，通过政府公报、新闻发布会、互联网及报刊、广播和电视等方式发布", ""⟩
theorem rule_c80fa973b298_21 (e) :
    evaluate check_c80fa973b298_21 e = .opposed ↔ Violated check_c80fa973b298_21 e :=
  conflict_iff _ _
example : tests check_c80fa973b298_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省社区矫正若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45eb733d72d1
原文节选
第二十一条（节选）　社区矫正对象矫正期满或者被赦免的，社区矫正机构应当向社区矫正对象发放解除社区矫正证明书，并通知社区矫正决定机关、所在地的人民检察院、公安机关。
条件下的两项义务
-/
def check_6a4ee9848080_21 : Branch := ⟨.dd, "社区矫正对象矫正期满或者被赦免的", "社区矫正机构", "向社区矫正对象发放解除社区矫正证明书", "通知社区矫正决定机关、所在地的人民检察院、公安机关"⟩
theorem rule_6a4ee9848080_21 (e) :
    evaluate check_6a4ee9848080_21 e = .opposed ↔ Violated check_6a4ee9848080_21 e :=
  conflict_iff _ _
example : tests check_6a4ee9848080_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第二十七条（节选）　物业服务企业和房屋、土地的出租人、管理人发现承租人有涉毒违法犯罪活动的，应当立即报告公安机关，并协助调查取证。
条件下的两项义务
-/
def check_4797477adf6c_27 : Branch := ⟨.dd, "物业服务企业和房屋、土地的出租人、管理人发现承租人有涉毒违法犯罪活动的", "", "立即报告公安机关", "协助调查取证"⟩
theorem rule_4797477adf6c_27 (e) :
    evaluate check_4797477adf6c_27 e = .opposed ↔ Violated check_4797477adf6c_27 e :=
  conflict_iff _ _
example : tests check_4797477adf6c_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第二十四条（节选）　未经登记的，不得发布广告、推广，不得以登记品种的名义销售。
条件下的两项禁止
-/
def check_072129e34398_24 : Branch := ⟨.bb, "未经登记的", "", "发布广告、推广", "以登记品种的名义销售"⟩
theorem rule_072129e34398_24 (e) :
    evaluate check_072129e34398_24 e = .opposed ↔ Violated check_072129e34398_24 e :=
  conflict_iff _ _
example : tests check_072129e34398_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第十七条（节选）　在进行产品广告宣传时，应当增加有关科普宣传内容的公益性广告。
分句条件义务
-/
def check_a84fe293e96d_17 : Branch := ⟨.d, "在进行产品广告宣传时", "", "增加有关科普宣传内容的公益性广告", ""⟩
theorem rule_a84fe293e96d_17 (e) :
    evaluate check_a84fe293e96d_17 e = .opposed ↔ Violated check_a84fe293e96d_17 e :=
  conflict_iff _ _
example : tests check_a84fe293e96d_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文节选
第十六条（节选）　出租人以小时、以日为租期租赁房屋的，应当按照旅馆业治安管理规定即时采集承租人信息，向公安机关报送。
分句条件义务
-/
def check_4158a3f5597b_16 : Branch := ⟨.d, "出租人以小时、以日为租期租赁房屋的", "", "按照旅馆业治安管理规定即时采集承租人信息，向公安机关报送", ""⟩
theorem rule_4158a3f5597b_16 (e) :
    evaluate check_4158a3f5597b_16 e = .opposed ↔ Violated check_4158a3f5597b_16 e :=
  conflict_iff _ _
example : tests check_4158a3f5597b_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
原文节选
第十七条（节选）　制定城乡规划时，应当根据当地城乡规模、人口状况、自然环境等因素和本地易发的突发事件类别，统筹安排突发事件应对工作所需的设备和基础设施建设。
分句条件义务
-/
def check_1479882e7e1d_17 : Branch := ⟨.d, "制定城乡规划时", "", "根据当地城乡规模、人口状况、自然环境等因素和本地易发的突发事件类别，统筹安排突发事件应对工作所需的设备和基础设施建设", ""⟩
theorem rule_1479882e7e1d_17 (e) :
    evaluate check_1479882e7e1d_17 e = .opposed ↔ Violated check_1479882e7e1d_17 e :=
  conflict_iff _ _
example : tests check_1479882e7e1d_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
原文节选
第三十三条（节选）　县级以上人民政府或者其授权单位发布预警信息后，应当根据事态发展，按照规定适时调整预警级别并重新发布。
分句条件义务
-/
def check_1479882e7e1d_33 : Branch := ⟨.d, "县级以上人民政府或者其授权单位发布预警信息后", "", "根据事态发展，按照规定适时调整预警级别并重新发布", ""⟩
theorem rule_1479882e7e1d_33 (e) :
    evaluate check_1479882e7e1d_33 e = .opposed ↔ Violated check_1479882e7e1d_33 e :=
  conflict_iff _ _
example : tests check_1479882e7e1d_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第十六条（节选）　统计资料不完整或者存在明显错误的，应当依法由统计调查对象予以补充或者改正。
分句条件义务
-/
def check_874a5b5acecb_16 : Branch := ⟨.d, "统计资料不完整或者存在明显错误的", "", "依法由统计调查对象予以补充或者改正", ""⟩
theorem rule_874a5b5acecb_16 (e) :
    evaluate check_874a5b5acecb_16 e = .opposed ↔ Violated check_874a5b5acecb_16 e :=
  conflict_iff _ _
example : tests check_874a5b5acecb_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第四十一条（节选）　对实名举报的，应当在接到举报后七个工作日内将举报事项受理情况告知举报人；
分句条件义务
-/
def check_874a5b5acecb_41 : Branch := ⟨.d, "对实名举报的", "", "在接到举报后七个工作日内将举报事项受理情况告知举报人", ""⟩
theorem rule_874a5b5acecb_41 (e) :
    evaluate check_874a5b5acecb_41 e = .opposed ↔ Violated check_874a5b5acecb_41 e :=
  conflict_iff _ _
example : tests check_874a5b5acecb_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第三十四条（节选）　因城市建设、居住安全和设施安全等原因确需移植树木的，应当按照相关权限经城市绿化行政主管部门批准，并保证移植成活率。
条件下的两项义务
-/
def check_9227b2ae6c0c_34 : Branch := ⟨.dd, "因城市建设、居住安全和设施安全等原因确需移植树木的", "", "按照相关权限经城市绿化行政主管部门批准", "保证移植成活率"⟩
theorem rule_9227b2ae6c0c_34 (e) :
    evaluate check_9227b2ae6c0c_34 e = .opposed ↔ Violated check_9227b2ae6c0c_34 e :=
  conflict_iff _ _
example : tests check_9227b2ae6c0c_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第十四条（节选）　与老年人分开居住的，应当经常看望、问候老年人；
分句条件义务
-/
def check_278e2a2c3dd0_14 : Branch := ⟨.d, "与老年人分开居住的", "", "经常看望、问候老年人", ""⟩
theorem rule_278e2a2c3dd0_14 (e) :
    evaluate check_278e2a2c3dd0_14 e = .opposed ↔ Violated check_278e2a2c3dd0_14 e :=
  conflict_iff _ _
example : tests check_278e2a2c3dd0_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第十六条（节选）　调换、拆迁、改建共有房屋的，应当依法保障老年人的权益，并照顾老年人的特殊需要。
条件下的两项义务
-/
def check_278e2a2c3dd0_16 : Branch := ⟨.dd, "调换、拆迁、改建共有房屋的", "", "依法保障老年人的权益", "照顾老年人的特殊需要"⟩
theorem rule_278e2a2c3dd0_16 (e) :
    evaluate check_278e2a2c3dd0_16 e = .opposed ↔ Violated check_278e2a2c3dd0_16 e :=
  conflict_iff _ _
example : tests check_278e2a2c3dd0_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第二十二条（节选）　社会保险经办机构应当按时足额支付老年人依法享有的社会保险待遇，不得拖欠、克扣或者挪用。
义务与禁止
-/
def check_278e2a2c3dd0_22 : Branch := ⟨.db, "", "社会保险经办机构", "按时足额支付老年人依法享有的社会保险待遇", "拖欠、克扣或者挪用"⟩
theorem rule_278e2a2c3dd0_22 (e) :
    evaluate check_278e2a2c3dd0_22 e = .opposed ↔ Violated check_278e2a2c3dd0_22 e :=
  conflict_iff _ _
example : tests check_278e2a2c3dd0_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第十四条（节选）　属于政府投资项目的，依法负责审批的机关不得批准建设。
分句条件禁止
-/
def check_4c37fd95da13_14 : Branch := ⟨.b, "属于政府投资项目的", "依法负责审批的机关", "批准建设", ""⟩
theorem rule_4c37fd95da13_14 (e) :
    evaluate check_4c37fd95da13_14 e = .opposed ↔ Violated check_4c37fd95da13_14 e :=
  conflict_iff _ _
example : tests check_4c37fd95da13_14 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第二十九条（节选）　已建设施不符合照明设计标准规范的，应当进行节能改造。
分句条件义务
-/
def check_4c37fd95da13_29 : Branch := ⟨.d, "已建设施不符合照明设计标准规范的", "", "进行节能改造", ""⟩
theorem rule_4c37fd95da13_29 (e) :
    evaluate check_4c37fd95da13_29 e = .opposed ↔ Violated check_4c37fd95da13_29 e :=
  conflict_iff _ _
example : tests check_4c37fd95da13_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文节选
第十二条（节选）　行政执法部门应当建立健全行政执法信息公开保密审查机制，不得违法公开涉及国家秘密、商业秘密、个人隐私的行政执法信息。
义务与禁止
-/
def check_a9b7f9daf9b9_12 : Branch := ⟨.db, "", "行政执法部门", "建立健全行政执法信息公开保密审查机制", "违法公开涉及国家秘密、商业秘密、个人隐私的行政执法信息"⟩
theorem rule_a9b7f9daf9b9_12 (e) :
    evaluate check_a9b7f9daf9b9_12 e = .opposed ↔ Violated check_a9b7f9daf9b9_12 e :=
  conflict_iff _ _
example : tests check_a9b7f9daf9b9_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文节选
第十六条（节选）　使用真实姓名或者单位名称投诉举报的，应当为其保密，并将处理结果反馈投诉举报人。
条件下的两项义务
-/
def check_a9b7f9daf9b9_16 : Branch := ⟨.dd, "使用真实姓名或者单位名称投诉举报的", "", "为其保密", "将处理结果反馈投诉举报人"⟩
theorem rule_a9b7f9daf9b9_16 (e) :
    evaluate check_a9b7f9daf9b9_16 e = .opposed ↔ Violated check_a9b7f9daf9b9_16 e :=
  conflict_iff _ _
example : tests check_a9b7f9daf9b9_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b
原文节选
第九条（节选）　地方性法规和省人民政府规章确需设定行政许可或者临时性行政许可的，设定机关应当召开听证会、论证会，并通过新闻媒体广泛征求公民、法人和其他组织的意见和建议。
条件下的两项义务
-/
def check_2575c7f92102_9 : Branch := ⟨.dd, "地方性法规和省人民政府规章确需设定行政许可或者临时性行政许可的", "设定机关", "召开听证会、论证会", "通过新闻媒体广泛征求公民、法人和其他组织的意见和建议"⟩
theorem rule_2575c7f92102_9 (e) :
    evaluate check_2575c7f92102_9 e = .opposed ↔ Violated check_2575c7f92102_9 e :=
  conflict_iff _ _
example : tests check_2575c7f92102_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b
原文节选
第二十三条（节选）　不予修改或者废止的，应当依法予以撤销。
分句条件义务
-/
def check_2575c7f92102_23 : Branch := ⟨.d, "不予修改或者废止的", "", "依法予以撤销", ""⟩
theorem rule_2575c7f92102_23 (e) :
    evaluate check_2575c7f92102_23 e = .opposed ↔ Violated check_2575c7f92102_23 e :=
  conflict_iff _ _
example : tests check_2575c7f92102_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第二十条（节选）　未建立计量标准的，应当向计量检定机构申请周期检定。
分句条件义务
-/
def check_e319d6a5d829_20 : Branch := ⟨.d, "未建立计量标准的", "", "向计量检定机构申请周期检定", ""⟩
theorem rule_e319d6a5d829_20 (e) :
    evaluate check_e319d6a5d829_20 e = .opposed ↔ Violated check_e319d6a5d829_20 e :=
  conflict_iff _ _
example : tests check_e319d6a5d829_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第五十三条（节选）　残疾军人退出现役的，应当按照国家有关规定，向户籍迁入地县级人民政府退役军人工作主管部门申请办理抚恤关系转移接续手续。
分句条件义务
-/
def check_9542cafb405c_53 : Branch := ⟨.d, "残疾军人退出现役的", "", "按照国家有关规定，向户籍迁入地县级人民政府退役军人工作主管部门申请办理抚恤关系转移接续手续", ""⟩
theorem rule_9542cafb405c_53 (e) :
    evaluate check_9542cafb405c_53 e = .opposed ↔ Violated check_9542cafb405c_53 e :=
  conflict_iff _ _
example : tests check_9542cafb405c_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第五十五条（节选）　车辆依法解除扣押后，交通运输主管部门应当通知当事人限期领取车辆；
分句条件义务
-/
def check_58bf283e4050_55 : Branch := ⟨.d, "车辆依法解除扣押后", "交通运输主管部门", "通知当事人限期领取车辆", ""⟩
theorem rule_58bf283e4050_55 (e) :
    evaluate check_58bf283e4050_55 e = .opposed ↔ Violated check_58bf283e4050_55 e :=
  conflict_iff _ _
example : tests check_58bf283e4050_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第二十一条（节选）　坚持错误不改或者阻碍对其错误进行调查追究的，应当从重处理。
分句条件义务
-/
def check_cf68aa3299a4_21 : Branch := ⟨.d, "坚持错误不改或者阻碍对其错误进行调查追究的", "", "从重处理", ""⟩
theorem rule_cf68aa3299a4_21 (e) :
    evaluate check_cf68aa3299a4_21 e = .opposed ↔ Violated check_cf68aa3299a4_21 e :=
  conflict_iff _ _
example : tests check_cf68aa3299a4_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第二十三条（节选）　长城点段已经损毁的，应当实施遗址保护，不得在原址重建。
条件下的义务与禁止
-/
def check_ef59704e481b_23 : Branch := ⟨.db, "长城点段已经损毁的", "", "实施遗址保护", "在原址重建"⟩
theorem rule_ef59704e481b_23 (e) :
    evaluate check_ef59704e481b_23 e = .opposed ↔ Violated check_ef59704e481b_23 e :=
  conflict_iff _ _
example : tests check_ef59704e481b_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第八条（节选）　公民、法人和其他组织应当服从防汛避险人员转移命令，不得拒绝、拖延、干扰、阻挠防汛避险人员转移工作。
义务与禁止
-/
def check_959df57371de_8 : Branch := ⟨.db, "", "公民、法人和其他组织", "服从防汛避险人员转移命令", "拒绝、拖延、干扰、阻挠防汛避险人员转移工作"⟩
theorem rule_959df57371de_8 (e) :
    evaluate check_959df57371de_8 e = .opposed ↔ Violated check_959df57371de_8 e :=
  conflict_iff _ _
example : tests check_959df57371de_8 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第十九条（节选）　每年汛期前，应当对相关设备设施至少进行一次功能检查和通话测试；
分句条件义务
-/
def check_959df57371de_19 : Branch := ⟨.d, "每年汛期前", "", "对相关设备设施至少进行一次功能检查和通话测试", ""⟩
theorem rule_959df57371de_19 (e) :
    evaluate check_959df57371de_19 e = .opposed ↔ Violated check_959df57371de_19 e :=
  conflict_iff _ _
example : tests check_959df57371de_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第二十四条（节选）　当遭遇极端天气以及气象、水文监测数据达到预警阈值、发生险情异动和险情不能准确判断时，县级人民政府、乡镇人民政府、街道办事处、村民委员会、居民委员会应当提前转移受威胁人员，并优先转移老弱病残孕幼以及居住于靠山、临崖、河道两侧低洼地带的人员。
条件下的两项义务
-/
def check_959df57371de_24 : Branch := ⟨.dd, "当遭遇极端天气以及气象、水文监测数据达到预警阈值、发生险情异动和险情不能准确判断时", "县级人民政府、乡镇人民政府、街道办事处、村民委员会、居民委员会", "提前转移受威胁人员", "优先转移老弱病残孕幼以及居住于靠山、临崖、河道两侧低洼地带的人员"⟩
theorem rule_959df57371de_24 (e) :
    evaluate check_959df57371de_24 e = .opposed ↔ Violated check_959df57371de_24 e :=
  conflict_iff _ _
example : tests check_959df57371de_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第十三条（节选）　专用地震监测台网和强震动监测设施的建设工程开工前，建设单位应当将有关技术方案报县级以上人民政府地震工作主管部门，并接受其业务指导。
条件下的两项义务
-/
def check_61f683a2d737_13 : Branch := ⟨.dd, "专用地震监测台网和强震动监测设施的建设工程开工前", "建设单位", "将有关技术方案报县级以上人民政府地震工作主管部门", "接受其业务指导"⟩
theorem rule_61f683a2d737_13 (e) :
    evaluate check_61f683a2d737_13 e = .opposed ↔ Violated check_61f683a2d737_13 e :=
  conflict_iff _ _
example : tests check_61f683a2d737_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第十四条（节选）　任何单位和个人不得侵占、损毁或者擅自移动、拆除地震监测设施及其保护标志或者地震观测环境保护标志，不得危害地震观测环境。
两项禁止
-/
def check_61f683a2d737_14 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损毁或者擅自移动、拆除地震监测设施及其保护标志或者地震观测环境保护标志", "危害地震观测环境"⟩
theorem rule_61f683a2d737_14 (e) :
    evaluate check_61f683a2d737_14 e = .opposed ↔ Violated check_61f683a2d737_14 e :=
  conflict_iff _ _
example : tests check_61f683a2d737_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第十五条（节选）　不能增建抗干扰设施的，应当新建地震监测设施，并承担相关费用。
条件下的两项义务
-/
def check_61f683a2d737_15 : Branch := ⟨.dd, "不能增建抗干扰设施的", "", "新建地震监测设施", "承担相关费用"⟩
theorem rule_61f683a2d737_15 (e) :
    evaluate check_61f683a2d737_15 e = .opposed ↔ Violated check_61f683a2d737_15 e :=
  conflict_iff _ _
example : tests check_61f683a2d737_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第三十五条（节选）　省人民政府地震工作主管部门接到震情、灾情信息报告后，应当及时将对震情和灾情的初判意见报告省人民政府，并通报省人民政府抗震救灾指挥机构各成员单位。
条件下的两项义务
-/
def check_61f683a2d737_35 : Branch := ⟨.dd, "省人民政府地震工作主管部门接到震情、灾情信息报告后", "", "及时将对震情和灾情的初判意见报告省人民政府", "通报省人民政府抗震救灾指挥机构各成员单位"⟩
theorem rule_61f683a2d737_35 (e) :
    evaluate check_61f683a2d737_35 e = .opposed ↔ Violated check_61f683a2d737_35 e :=
  conflict_iff _ _
example : tests check_61f683a2d737_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文节选
第十二条（节选）　未依法进行环境影响评价的，建设单位不得开工建设。
分句条件禁止
-/
def check_7508e01623e8_12 : Branch := ⟨.b, "未依法进行环境影响评价的", "建设单位", "开工建设", ""⟩
theorem rule_7508e01623e8_12 (e) :
    evaluate check_7508e01623e8_12 e = .opposed ↔ Violated check_7508e01623e8_12 e :=
  conflict_iff _ _
example : tests check_7508e01623e8_12 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文节选
第十八条（节选）　未经验收或者验收不合格的，不得投产使用。
分句条件禁止
-/
def check_7508e01623e8_18 : Branch := ⟨.b, "未经验收或者验收不合格的", "", "投产使用", ""⟩
theorem rule_7508e01623e8_18 (e) :
    evaluate check_7508e01623e8_18 e = .opposed ↔ Violated check_7508e01623e8_18 e :=
  conflict_iff _ _
example : tests check_7508e01623e8_18 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第四十一条（节选）　县级以上人民政府审计机关在编制年度审计项目计划时，应当征求本级人大常委会预算工作机构的意见，并将计划正式文本抄送本级人大常委会预算工作机构。
条件下的两项义务
-/
def check_7de628630cf4_41 : Branch := ⟨.dd, "县级以上人民政府审计机关在编制年度审计项目计划时", "", "征求本级人大常委会预算工作机构的意见", "将计划正式文本抄送本级人大常委会预算工作机构"⟩
theorem rule_7de628630cf4_41 (e) :
    evaluate check_7de628630cf4_41 e = .opposed ↔ Violated check_7de628630cf4_41 e :=
  conflict_iff _ _
example : tests check_7de628630cf4_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第四十三条（节选）　县级以上人民代表大会常务委员会审查和批准决算时，应当听取和审议本级人民政府关于上一年度预算执行和其他财政收支的审计工作报告，并于四个月内听取和审议本级人民政府审计查出问题整改情况的报告。
条件下的两项义务
-/
def check_7de628630cf4_43 : Branch := ⟨.dd, "县级以上人民代表大会常务委员会审查和批准决算时", "", "听取和审议本级人民政府关于上一年度预算执行和其他财政收支的审计工作报告", "于四个月内听取和审议本级人民政府审计查出问题整改情况的报告"⟩
theorem rule_7de628630cf4_43 (e) :
    evaluate check_7de628630cf4_43 e = .opposed ↔ Violated check_7de628630cf4_43 e :=
  conflict_iff _ _
example : tests check_7de628630cf4_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第四条（节选）　任何组织或者个人不得教唆、胁迫、引诱未成年人实施不良行为或者严重不良行为，不得为未成年人实施上述行为提供条件。
两项禁止
-/
def check_b7359f663cf3_4 : Branch := ⟨.bb, "", "任何组织或者个人", "教唆、胁迫、引诱未成年人实施不良行为或者严重不良行为", "为未成年人实施上述行为提供条件"⟩
theorem rule_b7359f663cf3_4 (e) :
    evaluate check_b7359f663cf3_4 e = .opposed ↔ Violated check_b7359f663cf3_4 e :=
  conflict_iff _ _
example : tests check_b7359f663cf3_4 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第二十八条（节选）　情节严重的，居民委员会、村民委员会应当及时向公安机关报告。
分句条件义务
-/
def check_b7359f663cf3_28 : Branch := ⟨.d, "情节严重的", "居民委员会、村民委员会", "及时向公安机关报告", ""⟩
theorem rule_b7359f663cf3_28 (e) :
    evaluate check_b7359f663cf3_28 e = .opposed ↔ Violated check_b7359f663cf3_28 e :=
  conflict_iff _ _
example : tests check_b7359f663cf3_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第三十条（节选）　学校决定对未成年学生采取管理教育措施的，应当及时告知其父母或者其他监护人；
分句条件义务
-/
def check_b7359f663cf3_30 : Branch := ⟨.d, "学校决定对未成年学生采取管理教育措施的", "", "及时告知其父母或者其他监护人", ""⟩
theorem rule_b7359f663cf3_30 (e) :
    evaluate check_b7359f663cf3_30 e = .opposed ↔ Violated check_b7359f663cf3_30 e :=
  conflict_iff _ _
example : tests check_b7359f663cf3_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第三十一条（节选）　劝返无效的，应当及时向教育行政部门书面报告。
分句条件义务
-/
def check_b7359f663cf3_31 : Branch := ⟨.d, "劝返无效的", "", "及时向教育行政部门书面报告", ""⟩
theorem rule_b7359f663cf3_31 (e) :
    evaluate check_b7359f663cf3_31 e = .opposed ↔ Violated check_b7359f663cf3_31 e :=
  conflict_iff _ _
example : tests check_b7359f663cf3_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第三十三条（节选）　对难以判明是否是未成年人的，应当要求其出示身份证件。
分句条件义务
-/
def check_b7359f663cf3_33 : Branch := ⟨.d, "对难以判明是否是未成年人的", "", "要求其出示身份证件", ""⟩
theorem rule_b7359f663cf3_33 (e) :
    evaluate check_b7359f663cf3_33 e = .opposed ↔ Violated check_b7359f663cf3_33 e :=
  conflict_iff _ _
example : tests check_b7359f663cf3_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第四十条（节选）　有严重不良行为未成年人的父母或者其他监护人应当积极配合实施矫治教育措施，不得妨碍、阻挠矫治教育或者放任不管。
义务与禁止
-/
def check_b7359f663cf3_40 : Branch := ⟨.db, "", "有严重不良行为未成年人的父母或者其他监护人", "积极配合实施矫治教育措施", "妨碍、阻挠矫治教育或者放任不管"⟩
theorem rule_b7359f663cf3_40 (e) :
    evaluate check_b7359f663cf3_40 e = .opposed ↔ Violated check_b7359f663cf3_40 e :=
  conflict_iff _ _
example : tests check_b7359f663cf3_40 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第五十条（节选）　其法定代理人以外的成年亲属或者教师、辅导员等参与有利于感化、挽救未成年人的，公安机关、人民检察院、人民法院应当邀请其参加有关活动。
分句条件义务
-/
def check_b7359f663cf3_50 : Branch := ⟨.d, "其法定代理人以外的成年亲属或者教师、辅导员等参与有利于感化、挽救未成年人的", "公安机关、人民检察院、人民法院", "邀请其参加有关活动", ""⟩
theorem rule_b7359f663cf3_50 (e) :
    evaluate check_b7359f663cf3_50 e = .opposed ↔ Violated check_b7359f663cf3_50 e :=
  conflict_iff _ _
example : tests check_b7359f663cf3_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文节选
第二十条（节选）　已经建设的，应当按照风景名胜区规划，逐步迁出。
分句条件义务
-/
def check_f177ee929501_20 : Branch := ⟨.d, "已经建设的", "", "按照风景名胜区规划，逐步迁出", ""⟩
theorem rule_f177ee929501_20 (e) :
    evaluate check_f177ee929501_20 e = .opposed ↔ Violated check_f177ee929501_20 e :=
  conflict_iff _ _
example : tests check_f177ee929501_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第四十条（节选）　发现食品安全违法行为的，应当予以制止并报告市场监督管理等部门。
分句条件义务
-/
def check_aa22771d1c87_40 : Branch := ⟨.d, "发现食品安全违法行为的", "", "予以制止并报告市场监督管理等部门", ""⟩
theorem rule_aa22771d1c87_40 (e) :
    evaluate check_aa22771d1c87_40 e = .opposed ↔ Violated check_aa22771d1c87_40 e :=
  conflict_iff _ _
example : tests check_aa22771d1c87_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第四十八条（节选）　任何单位和个人不得对食品安全事故隐瞒、谎报、缓报，不得隐匿、伪造、毁灭有关证据。
两项禁止
-/
def check_aa22771d1c87_48 : Branch := ⟨.bb, "", "任何单位和个人", "对食品安全事故隐瞒、谎报、缓报", "隐匿、伪造、毁灭有关证据"⟩
theorem rule_aa22771d1c87_48 (e) :
    evaluate check_aa22771d1c87_48 e = .opposed ↔ Violated check_aa22771d1c87_48 e :=
  conflict_iff _ _
example : tests check_aa22771d1c87_48 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省食盐加碘消除碘缺乏危害监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7
原文节选
第十五条（节选）　碘盐批发企业从碘盐加工企业购进碘盐时，应当对所购碘盐进行检测，并索取加碘证明。
条件下的两项义务
-/
def check_47ccbc2a936c_15 : Branch := ⟨.dd, "碘盐批发企业从碘盐加工企业购进碘盐时", "", "对所购碘盐进行检测", "索取加碘证明"⟩
theorem rule_47ccbc2a936c_15 (e) :
    evaluate check_47ccbc2a936c_15 e = .opposed ↔ Violated check_47ccbc2a936c_15 e :=
  conflict_iff _ _
example : tests check_47ccbc2a936c_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第七十九条（节选）　需要暂时调整或者暂时停止适用地方性法规的，省人民政府应当依法提请省人民代表大会或者其常务委员会作出决定。
分句条件义务
-/
def check_c3cbbfd622d8_79 : Branch := ⟨.d, "需要暂时调整或者暂时停止适用地方性法规的", "省人民政府", "依法提请省人民代表大会或者其常务委员会作出决定", ""⟩
theorem rule_c3cbbfd622d8_79 (e) :
    evaluate check_c3cbbfd622d8_79 e = .opposed ↔ Violated check_c3cbbfd622d8_79 e :=
  conflict_iff _ _
example : tests check_c3cbbfd622d8_79 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第十一条（节选）　衡水市、自然保护区内县级人民政府应当严格执行生态保护红线、环境质量底线、资源利用上线和生态环境准入清单，不得变通突破、降低标准；
义务与禁止
-/
def check_98953e5f8e97_11 : Branch := ⟨.db, "", "衡水市、自然保护区内县级人民政府", "严格执行生态保护红线、环境质量底线、资源利用上线和生态环境准入清单", "变通突破、降低标准"⟩
theorem rule_98953e5f8e97_11 (e) :
    evaluate check_98953e5f8e97_11 e = .opposed ↔ Violated check_98953e5f8e97_11 e :=
  conflict_iff _ _
example : tests check_98953e5f8e97_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第四十七条（节选）　对其生产、生活造成影响的，应当作出妥善安排。
分句条件义务
-/
def check_98953e5f8e97_47 : Branch := ⟨.d, "对其生产、生活造成影响的", "", "作出妥善安排", ""⟩
theorem rule_98953e5f8e97_47 (e) :
    evaluate check_98953e5f8e97_47 e = .opposed ↔ Violated check_98953e5f8e97_47 e :=
  conflict_iff _ _
example : tests check_98953e5f8e97_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
