import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文节选
第三十七条（节选）　劳动保障主管部门以及劳动保障监察员违法行使职权，侵犯用人单位或者劳动者的合法权益造成直接经济损失的，应当依法赔偿。
条件履责分支核对
-/
def check_5978dd261ea6_37 : Rule := ⟨"劳动保障主管部门以及劳动保障监察员违法行使职权，侵犯用人单位或者劳动者的合法权益造成直接经济损失的", .caseFact, "", .duty, "依法赔偿"⟩
theorem rule_5978dd261ea6_37 (e : Evidence) :
    favorable (review check_5978dd261ea6_37 e) ↔ supported check_5978dd261ea6_37 e :=
  review_iff check_5978dd261ea6_37 e
example : tests check_5978dd261ea6_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵阳市南明河保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a8dd278ae29ee
原文节选
第二十三条（节选）　对南明河河道已硬化或者加盖盖板，不符合生态保护要求的，县级以上人民政府应当采取措施逐步拆除并恢复。
条件履责分支核对
-/
def check_2ff558437581_23 : Rule := ⟨"对南明河河道已硬化或者加盖盖板，不符合生态保护要求的", .caseFact, "县级以上人民政府", .duty, "采取措施逐步拆除并恢复"⟩
theorem rule_2ff558437581_23 (e : Evidence) :
    favorable (review check_2ff558437581_23 e) ↔ supported check_2ff558437581_23 e :=
  review_iff check_2ff558437581_23 e
example : tests check_2ff558437581_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第二十五条（节选）　在取得建设工程规划许可证后，建设单位或者个人应当在施工现场醒目位置设置建设工程规划公示牌，对建设工程的总体布局、效果图、单体设计和主要技术经济指标进行公示，接受公众监督。
事后履责分支核对
-/
def check_134f0ac6503e_25 : Rule := ⟨"在取得建设工程规划许可证后", .after, "建设单位或者个人", .duty, "在施工现场醒目位置设置建设工程规划公示牌，对建设工程的总体布局、效果图、单体设计和主要技术经济指标进行公示，接受公众监督"⟩
theorem rule_134f0ac6503e_25 (e : Evidence) :
    favorable (review check_134f0ac6503e_25 e) ↔ supported check_134f0ac6503e_25 e :=
  review_iff check_134f0ac6503e_25 e
example : tests check_134f0ac6503e_25 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵阳市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
原文节选
第十二条（节选）　用水单位需申请临时用水（含基建用水）计划的，应当到城市节水主管部门申请，按照批准的计划量用水。
条件履责分支核对
-/
def check_09ed195d39de_12 : Rule := ⟨"用水单位需申请临时用水（含基建用水）计划的", .caseFact, "", .duty, "到城市节水主管部门申请，按照批准的计划量用水"⟩
theorem rule_09ed195d39de_12 (e : Evidence) :
    favorable (review check_09ed195d39de_12 e) ↔ supported check_09ed195d39de_12 e :=
  review_iff check_09ed195d39de_12 e
example : tests check_09ed195d39de_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第二十四条（节选）　因城市轨道交通建设或者运营安全需要拆除控制保护区内建（构）筑物，修剪、迁移、砍伐树木等种植物的，应当依法办理手续、签订协议，给予补偿或者按照法律、法规的相关规定处理。
条件履责分支核对
-/
def check_eb030e4753ed_24 : Rule := ⟨"因城市轨道交通建设或者运营安全需要拆除控制保护区内建（构）筑物，修剪、迁移、砍伐树木等种植物的", .caseFact, "", .duty, "依法办理手续、签订协议，给予补偿或者按照法律、法规的相关规定处理"⟩
theorem rule_eb030e4753ed_24 (e : Evidence) :
    favorable (review check_eb030e4753ed_24 e) ↔ supported check_eb030e4753ed_24 e :=
  review_iff check_eb030e4753ed_24 e
example : tests check_eb030e4753ed_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵阳市大数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d46ced7a0a
原文节选
第十六条（节选）　安全责任单位服务外包业务涉及收集、存储、传输或者应用数据的，应当依法与外包服务提供商签订安全保护协议，采取安全保护措施，并对导出、复制、销毁数据等行为进行监督。
条件履责分支核对
-/
def check_ff4c707c008f_16 : Rule := ⟨"安全责任单位服务外包业务涉及收集、存储、传输或者应用数据的", .caseFact, "", .duty, "依法与外包服务提供商签订安全保护协议，采取安全保护措施，并对导出、复制、销毁数据等行为进行监督"⟩
theorem rule_ff4c707c008f_16 (e : Evidence) :
    favorable (review check_ff4c707c008f_16 e) ↔ supported check_ff4c707c008f_16 e :=
  review_iff check_ff4c707c008f_16 e
example : tests check_ff4c707c008f_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第三十七条（节选）　查处环境违法行为的行政机关或者提起环境公益诉讼的原告，认为当事人的行为可能加重对自然资源和生态、生活环境的破坏，或者可能造成难以恢复后果的，可以向人民法院申请保全措施。
条件授权分支核对
-/
def check_870b444ca203_37 : Rule := ⟨"查处环境违法行为的行政机关或者提起环境公益诉讼的原告，认为当事人的行为可能加重对自然资源和生态、生活环境的破坏，或者可能造成难以恢复后果的", .caseFact, "", .permission, "向人民法院申请保全措施"⟩
theorem rule_870b444ca203_37 (e : Evidence) :
    favorable (review check_870b444ca203_37 e) ↔ supported check_870b444ca203_37 e :=
  review_iff check_870b444ca203_37 e
example : tests check_870b444ca203_37 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第十六条（节选）　已交存维修资金，房屋因被征收或者其他原因灭失，或者与开发建设单位签订商品房买卖合同后解除合同的，相关当事人应当持本人合法有效证件到有管理职责的住房城乡建设主管部门、经开区管委会或者业主委员会办理结余维修资金退还手续。
条件履责分支核对
-/
def check_cc57744a5e67_16 : Rule := ⟨"已交存维修资金，房屋因被征收或者其他原因灭失，或者与开发建设单位签订商品房买卖合同后解除合同的", .caseFact, "相关当事人", .duty, "持本人合法有效证件到有管理职责的住房城乡建设主管部门、经开区管委会或者业主委员会办理结余维修资金退还手续"⟩
theorem rule_cc57744a5e67_16 (e : Evidence) :
    favorable (review check_cc57744a5e67_16 e) ↔ supported check_cc57744a5e67_16 e :=
  review_iff check_cc57744a5e67_16 e
example : tests check_cc57744a5e67_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵阳市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978238d1410406
原文节选
第十九条（节选）　对整改责任不落实、整改不符合标准要求的，可以发出督办令，并督促整改达标。
条件授权分支核对
-/
def check_25bb6aea62f4_19 : Rule := ⟨"对整改责任不落实、整改不符合标准要求的", .caseFact, "", .permission, "发出督办令，并督促整改达标"⟩
theorem rule_25bb6aea62f4_19 (e : Evidence) :
    favorable (review check_25bb6aea62f4_19 e) ↔ supported check_25bb6aea62f4_19 e :=
  review_iff check_25bb6aea62f4_19 e
example : tests check_25bb6aea62f4_19 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文节选
第七条（节选）　项目建议书批准后，建设单位应当委托具有相应资质的咨询机构编制可行性研究报告，报发展和改革行政主管部门按照规定审批。
事后履责分支核对
-/
def check_de214a59729b_7 : Rule := ⟨"项目建议书批准后", .after, "建设单位", .duty, "委托具有相应资质的咨询机构编制可行性研究报告，报发展和改革行政主管部门按照规定审批"⟩
theorem rule_de214a59729b_7 (e : Evidence) :
    favorable (review check_de214a59729b_7 e) ↔ supported check_de214a59729b_7 e :=
  review_iff check_de214a59729b_7 e
example : tests check_de214a59729b_7 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文节选
第十一条（节选）　湿地公园经确认设立公布后，申请人或者湿地公园管理机构应当于一年内编制完成详细规划，按照规定报经批准实施，并且报所在地湿地公园主管部门。
事后履责分支核对
-/
def check_c73f9a51d1e1_11 : Rule := ⟨"湿地公园经确认设立公布后", .after, "申请人或者湿地公园管理机构", .duty, "于一年内编制完成详细规划，按照规定报经批准实施，并且报所在地湿地公园主管部门"⟩
theorem rule_c73f9a51d1e1_11 (e : Evidence) :
    favorable (review check_c73f9a51d1e1_11 e) ↔ supported check_c73f9a51d1e1_11 e :=
  review_iff check_c73f9a51d1e1_11 e
example : tests check_c73f9a51d1e1_11 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文节选
第三十二条（节选）　燃气企业因不可抗力或者发生突发性事故等情况不能正常供气的，应当采取相应的应急保障措施，并且报告燃气主管部门，同时告知用户。
条件履责分支核对
-/
def check_2daf069caf0e_32 : Rule := ⟨"燃气企业因不可抗力或者发生突发性事故等情况不能正常供气的", .caseFact, "", .duty, "采取相应的应急保障措施，并且报告燃气主管部门，同时告知用户"⟩
theorem rule_2daf069caf0e_32 (e : Evidence) :
    favorable (review check_2daf069caf0e_32 e) ↔ supported check_2daf069caf0e_32 e :=
  review_iff check_2daf069caf0e_32 e
example : tests check_2daf069caf0e_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵阳市违法建设查处规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f01454d04fed
原文节选
第十七条（节选）　违法建设存在安全隐患可能危及公共安全的，县级以上人民政府应当组织应急、综合行政执法、自然资源和规划、住房城乡建设等有关部门以及消防救援机构、乡镇人民政府或者街道办事处立即采取相应措施，消除隐患，排除危险。
条件履责分支核对
-/
def check_00a22f5ba829_17 : Rule := ⟨"违法建设存在安全隐患可能危及公共安全的", .caseFact, "县级以上人民政府", .duty, "组织应急、综合行政执法、自然资源和规划、住房城乡建设等有关部门以及消防救援机构、乡镇人民政府或者街道办事处立即采取相应措施，消除隐患，排除危险"⟩
theorem rule_00a22f5ba829_17 (e : Evidence) :
    favorable (review check_00a22f5ba829_17 e) ↔ supported check_00a22f5ba829_17 e :=
  review_iff check_00a22f5ba829_17 e
example : tests check_00a22f5ba829_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文节选
第十九条（节选）　在阿哈水库流域内从事生产经营活动或者项目建设的，应当符合相关规划，并采取措施防止、减少环境污染和生态破坏，对所造成的损害依法承担责任。
条件履责分支核对
-/
def check_97601d8be6a2_19 : Rule := ⟨"在阿哈水库流域内从事生产经营活动或者项目建设的", .caseFact, "", .duty, "符合相关规划，并采取措施防止、减少环境污染和生态破坏，对所造成的损害依法承担责任"⟩
theorem rule_97601d8be6a2_19 (e : Evidence) :
    favorable (review check_97601d8be6a2_19 e) ↔ supported check_97601d8be6a2_19 e :=
  review_iff check_97601d8be6a2_19 e
example : tests check_97601d8be6a2_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
