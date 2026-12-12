import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《山东省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9f8bb10d99
原文节选
第七条（节选）　行业协会、商会等社会组织应当加强行业自律，
加强工作
-/
def check_6e5a65df1ffb_7 : Rule := ⟨"行业协会、商会等社会组织", .strengthen, "行业自律"⟩
theorem rule_6e5a65df1ffb_7 (e : Evidence) :
    review check_6e5a65df1ffb_7 e = .missing ↔ gap check_6e5a65df1ffb_7 e :=
  gap_iff check_6e5a65df1ffb_7 e
example : tests check_6e5a65df1ffb_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第二十三条（节选）　体育、教育行政部门应当加强对各级体校的领导和管理，
加强工作
-/
def check_3c17d88d1e05_23 : Rule := ⟨"体育、教育行政部门", .strengthen, "对各级体校的领导和管理"⟩
theorem rule_3c17d88d1e05_23 (e : Evidence) :
    review check_3c17d88d1e05_23 e = .missing ↔ gap check_3c17d88d1e05_23 e :=
  gap_iff check_3c17d88d1e05_23 e
example : tests check_3c17d88d1e05_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc5d94812728
原文节选
第十一条（节选）　县级以上人民政府应当加强先进制造业领域招商引资工作的组织领导，
加强工作
-/
def check_a2d56ebfc1c5_11 : Rule := ⟨"县级以上人民政府", .strengthen, "先进制造业领域招商引资工作的组织领导"⟩
theorem rule_a2d56ebfc1c5_11 (e : Evidence) :
    review check_a2d56ebfc1c5_11 e = .missing ↔ gap check_a2d56ebfc1c5_11 e :=
  gap_iff check_a2d56ebfc1c5_11 e
example : tests check_a2d56ebfc1c5_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第三十四条（节选）　交通运输主管部门应当加强对涉路工程建设、非公路标志设置、护路林更新采伐等许可事项的监督检查，
加强工作
-/
def check_2dc39b38b2df_34 : Rule := ⟨"交通运输主管部门", .strengthen, "对涉路工程建设、非公路标志设置、护路林更新采伐等许可事项的监督检查"⟩
theorem rule_2dc39b38b2df_34 (e : Evidence) :
    review check_2dc39b38b2df_34 e = .missing ↔ gap check_2dc39b38b2df_34 e :=
  gap_iff check_2dc39b38b2df_34 e
example : tests check_2dc39b38b2df_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第五十九条（节选）　县级以上人民政府农业农村、林业、畜牧兽医部门应当加强农产品质量安全信用体系建设，
加强工作
-/
def check_f1aa2e44d4e4_59 : Rule := ⟨"县级以上人民政府农业农村、林业、畜牧兽医部门", .strengthen, "农产品质量安全信用体系建设"⟩
theorem rule_f1aa2e44d4e4_59 (e : Evidence) :
    review check_f1aa2e44d4e4_59 e = .missing ↔ gap check_f1aa2e44d4e4_59 e :=
  gap_iff check_f1aa2e44d4e4_59 e
example : tests check_f1aa2e44d4e4_59 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文节选
第二十条（节选）　县级以上人民政府应当加强农村供水应急水源、备用水源建设，
加强工作
-/
def check_dc4831d2befc_20 : Rule := ⟨"县级以上人民政府", .strengthen, "农村供水应急水源、备用水源建设"⟩
theorem rule_dc4831d2befc_20 (e : Evidence) :
    review check_dc4831d2befc_20 e = .missing ↔ gap check_dc4831d2befc_20 e :=
  gap_iff check_dc4831d2befc_20 e
example : tests check_dc4831d2befc_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省南四湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a546a72250f
原文节选
第十四条（节选）　南四湖流域所在地县级以上人民政府应当加强湿地生态保护与修复，
加强工作
-/
def check_00050e7e710a_14 : Rule := ⟨"南四湖流域所在地县级以上人民政府", .strengthen, "湿地生态保护与修复"⟩
theorem rule_00050e7e710a_14 (e : Evidence) :
    review check_00050e7e710a_14 e = .missing ↔ gap check_00050e7e710a_14 e :=
  gap_iff check_00050e7e710a_14 e
example : tests check_00050e7e710a_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省南四湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a546a72250f
原文节选
第十七条（节选）　南四湖流域所在地设区的市、县（市、区）人民政府应当组织实施农田生态化改造，
组织实施事项
-/
def check_00050e7e710a_17 : Rule := ⟨"南四湖流域所在地设区的市、县（市、区）人民政府", .organizeImplement, "农田生态化改造"⟩
theorem rule_00050e7e710a_17 (e : Evidence) :
    review check_00050e7e710a_17 e = .missing ↔ gap check_00050e7e710a_17 e :=
  gap_iff check_00050e7e710a_17 e
example : tests check_00050e7e710a_17 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第四十四条（节选）　南水北调工程运行单位应当加强工程巡查，
加强工作
-/
def check_fc34e37477a7_44 : Rule := ⟨"南水北调工程运行单位", .strengthen, "工程巡查"⟩
theorem rule_fc34e37477a7_44 (e : Evidence) :
    review check_fc34e37477a7_44 e = .missing ↔ gap check_fc34e37477a7_44 e :=
  gap_iff check_fc34e37477a7_44 e
example : tests check_fc34e37477a7_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第四十六条（节选）　省水行政主管部门应当加强南水北调水政监察工作和队伍建设，
加强工作
-/
def check_fc34e37477a7_46 : Rule := ⟨"省水行政主管部门", .strengthen, "南水北调水政监察工作和队伍建设"⟩
theorem rule_fc34e37477a7_46 (e : Evidence) :
    review check_fc34e37477a7_46 e = .missing ↔ gap check_fc34e37477a7_46 e :=
  gap_iff check_fc34e37477a7_46 e
example : tests check_fc34e37477a7_46 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff80818182b5a6d30182c348da06118b
原文节选
第十六条（节选）　食品、餐饮等行业商会、协会应当开展行业食品浪费监测和分析评估，
开展活动
-/
def check_8eb69f845e54_16 : Rule := ⟨"食品、餐饮等行业商会、协会", .conduct, "行业食品浪费监测和分析评估"⟩
theorem rule_8eb69f845e54_16 (e : Evidence) :
    review check_8eb69f845e54_16 e = .missing ↔ gap check_8eb69f845e54_16 e :=
  gap_iff check_8eb69f845e54_16 e
example : tests check_8eb69f845e54_16 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第十五条（节选）　人民代表大会专门委员会、常务委员会工作机构应当加强对备案登记的规范性文件主动审查工作，
加强工作
-/
def check_3e603cd6703c_15 : Rule := ⟨"人民代表大会专门委员会、常务委员会工作机构", .strengthen, "对备案登记的规范性文件主动审查工作"⟩
theorem rule_3e603cd6703c_15 (e : Evidence) :
    review check_3e603cd6703c_15 e = .missing ↔ gap check_3e603cd6703c_15 e :=
  gap_iff check_3e603cd6703c_15 e
example : tests check_3e603cd6703c_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第二十七条（节选）　人民代表大会专门委员会、常务委员会工作机构应当加强调查研究，
加强工作
-/
def check_3e603cd6703c_27 : Rule := ⟨"人民代表大会专门委员会、常务委员会工作机构", .strengthen, "调查研究"⟩
theorem rule_3e603cd6703c_27 (e : Evidence) :
    review check_3e603cd6703c_27 e = .missing ↔ gap check_3e603cd6703c_27 e :=
  gap_iff check_3e603cd6703c_27 e
example : tests check_3e603cd6703c_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第十二条（节选）　商品房销售管理部门应当加强对商品房预售款用途的监管。
加强工作
-/
def check_7ee3cbba4920_12 : Rule := ⟨"商品房销售管理部门", .strengthen, "对商品房预售款用途的监管"⟩
theorem rule_7ee3cbba4920_12 (e : Evidence) :
    review check_7ee3cbba4920_12 e = .missing ↔ gap check_7ee3cbba4920_12 e :=
  gap_iff check_7ee3cbba4920_12 e
example : tests check_7ee3cbba4920_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第八条（节选）　省、设区的市人民政府应当加强固体废物污染防治，
加强工作
-/
def check_0655d78b77ae_8 : Rule := ⟨"省、设区的市人民政府", .strengthen, "固体废物污染防治"⟩
theorem rule_0655d78b77ae_8 (e : Evidence) :
    review check_0655d78b77ae_8 e = .missing ↔ gap check_0655d78b77ae_8 e :=
  gap_iff check_0655d78b77ae_8 e
example : tests check_0655d78b77ae_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第五条（节选）　县级以上人民政府应当加强对土壤污染防治工作的领导，
加强工作
-/
def check_3bab600ae07f_5 : Rule := ⟨"县级以上人民政府", .strengthen, "对土壤污染防治工作的领导"⟩
theorem rule_3bab600ae07f_5 (e : Evidence) :
    review check_3bab600ae07f_5 e = .missing ↔ gap check_3bab600ae07f_5 e :=
  gap_iff check_3bab600ae07f_5 e
example : tests check_3bab600ae07f_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第二十二条（节选）　矿山企业应当加强对废物贮存设施和废弃矿场的管理，
加强工作
-/
def check_3bab600ae07f_22 : Rule := ⟨"矿山企业", .strengthen, "对废物贮存设施和废弃矿场的管理"⟩
theorem rule_3bab600ae07f_22 (e : Evidence) :
    review check_3bab600ae07f_22 e = .missing ↔ gap check_3bab600ae07f_22 e :=
  gap_iff check_3bab600ae07f_22 e
example : tests check_3bab600ae07f_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第十七条（节选）　城市、县城乡规划主管部门应当组织编制历史文化街区详细规划，
组织活动
-/
def check_7633544400d9_17 : Rule := ⟨"城市、县城乡规划主管部门", .organize, "编制历史文化街区详细规划"⟩
theorem rule_7633544400d9_17 (e : Evidence) :
    review check_7633544400d9_17 e = .missing ↔ gap check_7633544400d9_17 e :=
  gap_iff check_7633544400d9_17 e
example : tests check_7633544400d9_17 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第六十条（节选）　设区的市、县（市、区）人民政府市场监督管理等部门应当加强对幼儿园收费行为的监督检查，
加强工作
-/
def check_1aa457435d95_60 : Rule := ⟨"设区的市、县（市、区）人民政府市场监督管理等部门", .strengthen, "对幼儿园收费行为的监督检查"⟩
theorem rule_1aa457435d95_60 (e : Evidence) :
    review check_1aa457435d95_60 e = .missing ↔ gap check_1aa457435d95_60 e :=
  gap_iff check_1aa457435d95_60 e
example : tests check_1aa457435d95_60 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第十八条（节选）　县级以上人民政府渔业行政主管部门应当加强水产苗种质量管理，
加强工作
-/
def check_18009cbf8e22_18 : Rule := ⟨"县级以上人民政府渔业行政主管部门", .strengthen, "水产苗种质量管理"⟩
theorem rule_18009cbf8e22_18 (e : Evidence) :
    review check_18009cbf8e22_18 e = .missing ↔ gap check_18009cbf8e22_18 e :=
  gap_iff check_18009cbf8e22_18 e
example : tests check_18009cbf8e22_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第五十七条（节选）　邮政、快递、代驾、外卖配送等企业应当加强对使用车辆的管理，
加强工作
-/
def check_f8d99323e4e3_57 : Rule := ⟨"邮政、快递、代驾、外卖配送等企业", .strengthen, "对使用车辆的管理"⟩
theorem rule_f8d99323e4e3_57 (e : Evidence) :
    review check_f8d99323e4e3_57 e = .missing ↔ gap check_f8d99323e4e3_57 e :=
  gap_iff check_f8d99323e4e3_57 e
example : tests check_f8d99323e4e3_57 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第十一条（节选）　县级以上人民政府及其有关部门应当加强民族团结进步教育基地的建设与管理，
加强工作
-/
def check_a9a5c0a9a0a5_11 : Rule := ⟨"县级以上人民政府及其有关部门", .strengthen, "民族团结进步教育基地的建设与管理"⟩
theorem rule_a9a5c0a9a0a5_11 (e : Evidence) :
    review check_a9a5c0a9a0a5_11 e = .missing ↔ gap check_a9a5c0a9a0a5_11 e :=
  gap_iff check_a9a5c0a9a0a5_11 e
example : tests check_a9a5c0a9a0a5_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第二十八条（节选）　县级以上人民政府应当加强账款支付保障工作，
加强工作
-/
def check_84990a8038d7_28 : Rule := ⟨"县级以上人民政府", .strengthen, "账款支付保障工作"⟩
theorem rule_84990a8038d7_28 (e : Evidence) :
    review check_84990a8038d7_28 e = .missing ↔ gap check_84990a8038d7_28 e :=
  gap_iff check_84990a8038d7_28 e
example : tests check_84990a8038d7_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第六十条（节选）　设区的市和县（市、区）人民政府应当组织生态环境、水行政、自然资源、卫生健康、住房城乡建设等有关部门，
组织活动
-/
def check_8979e7549857_60 : Rule := ⟨"设区的市和县（市、区）人民政府", .organize, "生态环境、水行政、自然资源、卫生健康、住房城乡建设等有关部门"⟩
theorem rule_8979e7549857_60 (e : Evidence) :
    review check_8979e7549857_60 e = .missing ↔ gap check_8979e7549857_60 e :=
  gap_iff check_8979e7549857_60 e
example : tests check_8979e7549857_60 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第十六条（节选）　设区的市、县（市、区）人民政府应当组织水行政、生态环境、住房城乡建设、自然资源、卫生健康、城市管理等部门，
组织活动
-/
def check_c2914e3a6f34_16 : Rule := ⟨"设区的市、县（市、区）人民政府", .organize, "水行政、生态环境、住房城乡建设、自然资源、卫生健康、城市管理等部门"⟩
theorem rule_c2914e3a6f34_16 (e : Evidence) :
    review check_c2914e3a6f34_16 e = .missing ↔ gap check_c2914e3a6f34_16 e :=
  gap_iff check_c2914e3a6f34_16 e
example : tests check_c2914e3a6f34_16 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第十五条（节选）　省和沿海设区的市、县（市、区）人民政府应当加强海上搜寻救助队伍建设，
加强工作
-/
def check_b778c354ebb3_15 : Rule := ⟨"省和沿海设区的市、县（市、区）人民政府", .strengthen, "海上搜寻救助队伍建设"⟩
theorem rule_b778c354ebb3_15 (e : Evidence) :
    review check_b778c354ebb3_15 e = .missing ↔ gap check_b778c354ebb3_15 e :=
  gap_iff check_b778c354ebb3_15 e
example : tests check_b778c354ebb3_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第四十三条（节选）　单位应当组织所属人员开展经常性的消防宣传教育；
组织活动
-/
def check_ca9dd422bfcd_43 : Rule := ⟨"单位", .organize, "所属人员开展经常性的消防宣传教育"⟩
theorem rule_ca9dd422bfcd_43 (e : Evidence) :
    review check_ca9dd422bfcd_43 e = .missing ↔ gap check_ca9dd422bfcd_43 e :=
  gap_iff check_ca9dd422bfcd_43 e
example : tests check_ca9dd422bfcd_43 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第七条（节选）　县级以上人民政府及其有关部门应当组织开展电力设施和电能保护的宣传、教育活动，
组织开展活动
-/
def check_eb386d22c9e8_7 : Rule := ⟨"县级以上人民政府及其有关部门", .organizeConduct, "电力设施和电能保护的宣传、教育活动"⟩
theorem rule_eb386d22c9e8_7 (e : Evidence) :
    review check_eb386d22c9e8_7 e = .missing ↔ gap check_eb386d22c9e8_7 e :=
  gap_iff check_eb386d22c9e8_7 e
example : tests check_eb386d22c9e8_7 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第三十九条（节选）　省、设区的市人民政府和突发事件易发、多发地区的县（市、区）人民政府应当加强抢险救援物资、生活类救灾物资、救援队伍保障物资、生活必需品和应急装备等物资储备，
加强工作
-/
def check_b3e14f148fa0_39 : Rule := ⟨"省、设区的市人民政府和突发事件易发、多发地区的县（市、区）人民政府", .strengthen, "抢险救援物资、生活类救灾物资、救援队伍保障物资、生活必需品和应急装备等物资储备"⟩
theorem rule_b3e14f148fa0_39 (e : Evidence) :
    review check_b3e14f148fa0_39 e = .missing ↔ gap check_b3e14f148fa0_39 e :=
  gap_iff check_b3e14f148fa0_39 e
example : tests check_b3e14f148fa0_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第三十条（节选）　胶东调水工程沿线县级以上人民政府水行政主管部门应当加强水政监察工作，
加强工作
-/
def check_9575b7730ced_30 : Rule := ⟨"胶东调水工程沿线县级以上人民政府水行政主管部门", .strengthen, "水政监察工作"⟩
theorem rule_9575b7730ced_30 (e : Evidence) :
    review check_9575b7730ced_30 e = .missing ↔ gap check_9575b7730ced_30 e :=
  gap_iff check_9575b7730ced_30 e
example : tests check_9575b7730ced_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287238c93042
原文节选
第二十五条（节选）　废物排放和综合利用单位应当加强废物的装卸、运输、贮存管理，
加强工作
-/
def check_6f95209abc2d_25 : Rule := ⟨"废物排放和综合利用单位", .strengthen, "废物的装卸、运输、贮存管理"⟩
theorem rule_6f95209abc2d_25 (e : Evidence) :
    review check_6f95209abc2d_25 e = .missing ↔ gap check_6f95209abc2d_25 e :=
  gap_iff check_6f95209abc2d_25 e
example : tests check_6f95209abc2d_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第二十八条（节选）　省人民政府、烟台市人民政府应当组织生态环境、应急管理、自然资源、海事等部门完善海上溢油监视监测系统，
组织活动
-/
def check_14f0b1457cd0_28 : Rule := ⟨"省人民政府、烟台市人民政府", .organize, "生态环境、应急管理、自然资源、海事等部门完善海上溢油监视监测系统"⟩
theorem rule_14f0b1457cd0_28 (e : Evidence) :
    review check_14f0b1457cd0_28 e = .missing ↔ gap check_14f0b1457cd0_28 e :=
  gap_iff check_14f0b1457cd0_28 e
example : tests check_14f0b1457cd0_28 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第四十四条（节选）　长岛试验区管理机构应当加强海洋生态保护执法工作，
加强工作
-/
def check_14f0b1457cd0_44 : Rule := ⟨"长岛试验区管理机构", .strengthen, "海洋生态保护执法工作"⟩
theorem rule_14f0b1457cd0_44 (e : Evidence) :
    review check_14f0b1457cd0_44 e = .missing ↔ gap check_14f0b1457cd0_44 e :=
  gap_iff check_14f0b1457cd0_44 e
example : tests check_14f0b1457cd0_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第四条（节选）　县级以上人民政府应当加强对防震减灾工作的领导，
加强工作
-/
def check_b9015641e74c_4 : Rule := ⟨"县级以上人民政府", .strengthen, "对防震减灾工作的领导"⟩
theorem rule_b9015641e74c_4 (e : Evidence) :
    review check_b9015641e74c_4 e = .missing ↔ gap check_b9015641e74c_4 e :=
  gap_iff check_b9015641e74c_4 e
example : tests check_b9015641e74c_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第五条（节选）　省、设区的市人民政府食品药品监督管理部门应当加强对食品小作坊、小餐饮和食品摊点食品安全监督管理工作的监督和指导。
加强工作
-/
def check_9ca261700e48_5 : Rule := ⟨"省、设区的市人民政府食品药品监督管理部门", .strengthen, "对食品小作坊、小餐饮和食品摊点食品安全监督管理工作的监督和指导"⟩
theorem rule_9ca261700e48_5 (e : Evidence) :
    review check_9ca261700e48_5 e = .missing ↔ gap check_9ca261700e48_5 e :=
  gap_iff check_9ca261700e48_5 e
example : tests check_9ca261700e48_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省黄河三角洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9cc6320d7c
原文节选
第二十一条（节选）　省人民政府生态环境、自然资源、农业农村等部门应当加强对黄河三角洲生物多样性保护工作的组织协调，
加强工作
-/
def check_f5922f2417db_21 : Rule := ⟨"省人民政府生态环境、自然资源、农业农村等部门", .strengthen, "对黄河三角洲生物多样性保护工作的组织协调"⟩
theorem rule_f5922f2417db_21 (e : Evidence) :
    review check_f5922f2417db_21 e = .missing ↔ gap check_f5922f2417db_21 e :=
  gap_iff check_f5922f2417db_21 e
example : tests check_f5922f2417db_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省黄河三角洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9cc6320d7c
原文节选
第三十七条（节选）　黄河三角洲所在地县（市、区）人民政府应当加强荒滩荒地、重点风沙区、盐碱地以及主要河流、道路沿线等重要生态区域生态修复工作，
加强工作
-/
def check_f5922f2417db_37 : Rule := ⟨"黄河三角洲所在地县（市、区）人民政府", .strengthen, "荒滩荒地、重点风沙区、盐碱地以及主要河流、道路沿线等重要生态区域生态修复工作"⟩
theorem rule_f5922f2417db_37 (e : Evidence) :
    review check_f5922f2417db_37 e = .missing ↔ gap check_f5922f2417db_37 e :=
  gap_iff check_f5922f2417db_37 e
example : tests check_f5922f2417db_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省黄河三角洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9cc6320d7c
原文节选
第三十八条（节选）　黄河三角洲所在地县（市、区）人民政府应当组织对本行政区域河道、湖泊的排污口开展排查整治，
组织活动
-/
def check_f5922f2417db_38 : Rule := ⟨"黄河三角洲所在地县（市、区）人民政府", .organize, "对本行政区域河道、湖泊的排污口开展排查整治"⟩
theorem rule_f5922f2417db_38 (e : Evidence) :
    review check_f5922f2417db_38 e = .missing ↔ gap check_f5922f2417db_38 e :=
  gap_iff check_f5922f2417db_38 e
example : tests check_f5922f2417db_38 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第四十条（节选）　黄河流域县级以上人民政府应当加强黄河防汛工作的统筹协调，
加强工作
-/
def check_74cfe4940d55_40 : Rule := ⟨"黄河流域县级以上人民政府", .strengthen, "黄河防汛工作的统筹协调"⟩
theorem rule_74cfe4940d55_40 (e : Evidence) :
    review check_74cfe4940d55_40 e = .missing ↔ gap check_74cfe4940d55_40 e :=
  gap_iff check_74cfe4940d55_40 e
example : tests check_74cfe4940d55_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第五十条（节选）　省人民政府有关部门和黄河河务部门应当加强东平湖防洪、蓄洪、分洪、退水工程建设和运行管护，
加强工作
-/
def check_74cfe4940d55_50 : Rule := ⟨"省人民政府有关部门和黄河河务部门", .strengthen, "东平湖防洪、蓄洪、分洪、退水工程建设和运行管护"⟩
theorem rule_74cfe4940d55_50 (e : Evidence) :
    review check_74cfe4940d55_50 e = .missing ↔ gap check_74cfe4940d55_50 e :=
  gap_iff check_74cfe4940d55_50 e
example : tests check_74cfe4940d55_50 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第七十二条（节选）　黄河流域县级以上人民政府应当组织文化和旅游、住房城乡建设、文物、农业农村、民政等部门，
组织活动
-/
def check_74cfe4940d55_72 : Rule := ⟨"黄河流域县级以上人民政府", .organize, "文化和旅游、住房城乡建设、文物、农业农村、民政等部门"⟩
theorem rule_74cfe4940d55_72 (e : Evidence) :
    review check_74cfe4940d55_72 e = .missing ↔ gap check_74cfe4940d55_72 e :=
  gap_iff check_74cfe4940d55_72 e
example : tests check_74cfe4940d55_72 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第六条（节选）　泰安市、济南市人民政府和泰山风景名胜区管理机构应当加强对泰山山体、历史遗迹、文物古迹、古树名木、泰山石等风景名胜资源保护的宣传教育，
加强工作
-/
def check_d05e811d8f05_6 : Rule := ⟨"泰安市、济南市人民政府和泰山风景名胜区管理机构", .strengthen, "对泰山山体、历史遗迹、文物古迹、古树名木、泰山石等风景名胜资源保护的宣传教育"⟩
theorem rule_d05e811d8f05_6 (e : Evidence) :
    review check_d05e811d8f05_6 e = .missing ↔ gap check_d05e811d8f05_6 e :=
  gap_iff check_d05e811d8f05_6 e
example : tests check_d05e811d8f05_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
