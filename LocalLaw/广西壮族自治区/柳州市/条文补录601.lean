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

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第四十三条（节选）　存在对传统建筑或传统格局保护不力、未及时组织编制保护发展规划、违反保护发展规划开发建设等问题的，市住房和城乡建设主管部门应当向所在地县（区）人民政府发出警示通报，明确整改要求和整改期限。
分句条件义务
-/
def check_26db3c0682d0_43 : Branch := ⟨.d, "存在对传统建筑或传统格局保护不力、未及时组织编制保护发展规划、违反保护发展规划开发建设等问题的", "市住房和城乡建设主管部门", "向所在地县（区）人民政府发出警示通报，明确整改要求和整改期限", ""⟩
theorem rule_26db3c0682d0_43 (e) :
    evaluate check_26db3c0682d0_43 e = .opposed ↔ Violated check_26db3c0682d0_43 e :=
  conflict_iff _ _
example : tests check_26db3c0682d0_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第九条（节选）　因公共利益确需修改的，应当按照原审批程序报批。
分句条件义务
-/
def check_fdcc39418e9d_9 : Branch := ⟨.d, "因公共利益确需修改的", "", "按照原审批程序报批", ""⟩
theorem rule_fdcc39418e9d_9 (e) :
    evaluate check_fdcc39418e9d_9 e = .opposed ↔ Violated check_fdcc39418e9d_9 e :=
  conflict_iff _ _
example : tests check_fdcc39418e9d_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第二十六条（节选）　利用公园广场场地或者设施举办活动的，应当取得公园广场管理机构的书面同意；
分句条件义务
-/
def check_fdcc39418e9d_26 : Branch := ⟨.d, "利用公园广场场地或者设施举办活动的", "", "取得公园广场管理机构的书面同意", ""⟩
theorem rule_fdcc39418e9d_26 (e) :
    evaluate check_fdcc39418e9d_26 e = .opposed ↔ Violated check_fdcc39418e9d_26 e :=
  conflict_iff _ _
example : tests check_fdcc39418e9d_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文节选
第十条（节选）　市、县人民政府在新城区建设和旧城区改造时，应当将农贸市场作为商业配套设施进行规划，保障农贸市场用地需求。
分句条件义务
-/
def check_6182c57cd7c0_10 : Branch := ⟨.d, "市、县人民政府在新城区建设和旧城区改造时", "", "将农贸市场作为商业配套设施进行规划，保障农贸市场用地需求", ""⟩
theorem rule_6182c57cd7c0_10 (e) :
    evaluate check_6182c57cd7c0_10 e = .opposed ↔ Violated check_6182c57cd7c0_10 e :=
  conflict_iff _ _
example : tests check_6182c57cd7c0_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第三十三条（节选）　经批准迁移或者拆除历史建筑的，建设单位应当按照规定形成历史建筑测绘、图像等资料，报市住房和城乡建设主管部门备案。
分句条件义务
-/
def check_9134ee6f3886_33 : Branch := ⟨.d, "经批准迁移或者拆除历史建筑的", "建设单位", "按照规定形成历史建筑测绘、图像等资料，报市住房和城乡建设主管部门备案", ""⟩
theorem rule_9134ee6f3886_33 (e) :
    evaluate check_9134ee6f3886_33 e = .opposed ↔ Violated check_9134ee6f3886_33 e :=
  conflict_iff _ _
example : tests check_9134ee6f3886_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《柳州市天然水域垂钓管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a7cfe604440
原文节选
第十条（节选）　垂钓人员应当服从管理，不得阻挠有关部门及其工作人员开展工作。
义务与禁止
-/
def check_c07b507d3d43_10 : Branch := ⟨.db, "", "垂钓人员", "服从管理", "阻挠有关部门及其工作人员开展工作"⟩
theorem rule_c07b507d3d43_10 (e) :
    evaluate check_c07b507d3d43_10 e = .opposed ↔ Violated check_c07b507d3d43_10 e :=
  conflict_iff _ _
example : tests check_c07b507d3d43_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《柳州市木结构房屋连片村寨消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e6a2ef6d65
原文节选
第十二条（节选）　村寨所在地的县人民政府在依法制定消防规划时，应当将村寨消防规划作为重要内容，包含村寨安全布局、消防站、消防供水、消防通信、消防车通道、消防装备等。
分句条件义务
-/
def check_adef084d0f67_12 : Branch := ⟨.d, "村寨所在地的县人民政府在依法制定消防规划时", "", "将村寨消防规划作为重要内容，包含村寨安全布局、消防站、消防供水、消防通信、消防车通道、消防装备等", ""⟩
theorem rule_adef084d0f67_12 (e) :
    evaluate check_adef084d0f67_12 e = .opposed ↔ Violated check_adef084d0f67_12 e :=
  conflict_iff _ _
example : tests check_adef084d0f67_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《柳州市木结构房屋连片村寨消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e6a2ef6d65
原文节选
第十四条（节选）　已有自来水管网的村寨但未配置消火栓的，应当按照标准配置消火栓；
分句条件义务
-/
def check_adef084d0f67_14 : Branch := ⟨.d, "已有自来水管网的村寨但未配置消火栓的", "", "按照标准配置消火栓", ""⟩
theorem rule_adef084d0f67_14 (e) :
    evaluate check_adef084d0f67_14 e = .opposed ↔ Violated check_adef084d0f67_14 e :=
  conflict_iff _ _
example : tests check_adef084d0f67_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《柳州市木结构房屋连片村寨消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e6a2ef6d65
原文节选
第十六条（节选）　因条件限制无法设置防火隔离带的，应当在木结构房屋相邻面的屋檐设置简易水灭火设施，保证初起灭火需求。
分句条件义务
-/
def check_adef084d0f67_16 : Branch := ⟨.d, "因条件限制无法设置防火隔离带的", "", "在木结构房屋相邻面的屋檐设置简易水灭火设施，保证初起灭火需求", ""⟩
theorem rule_adef084d0f67_16 (e) :
    evaluate check_adef084d0f67_16 e = .opposed ↔ Violated check_adef084d0f67_16 e :=
  conflict_iff _ _
example : tests check_adef084d0f67_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文节选
第十二条（节选）　建设工程竣工后，自然资源和规划主管部门应当就停车场建设是否符合规划条件进行核实；
分句条件义务
-/
def check_892e1d1ea7c3_12 : Branch := ⟨.d, "建设工程竣工后", "自然资源和规划主管部门", "就停车场建设是否符合规划条件进行核实", ""⟩
theorem rule_892e1d1ea7c3_12 (e) :
    evaluate check_892e1d1ea7c3_12 e = .opposed ↔ Violated check_892e1d1ea7c3_12 e :=
  conflict_iff _ _
example : tests check_892e1d1ea7c3_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第四十三条（节选）　经批准在柳江流域生态环境保护范围内从事修路、水利和电力工程等作业的，应当采取有效措施保护景观及周围的植被、水体、地貌，不得造成污染和破坏。
条件下的义务与禁止
-/
def check_ced97e37df00_43 : Branch := ⟨.db, "经批准在柳江流域生态环境保护范围内从事修路、水利和电力工程等作业的", "", "采取有效措施保护景观及周围的植被、水体、地貌", "造成污染和破坏"⟩
theorem rule_ced97e37df00_43 (e) :
    evaluate check_ced97e37df00_43 e = .opposed ↔ Violated check_ced97e37df00_43 e :=
  conflict_iff _ _
example : tests check_ced97e37df00_43 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《柳州市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e2323a9586c
原文节选
第二条（节选）　已建成的公共建筑、商业街区、住宅小区等未建设有电动车停放、充电场所及充电设施或者停放、充电场所及充电设施未达到消防安全规定和标准的，其产权人、管理人或者使用人应当根据实际情况增建或者改建电动车停放、充电场所，完善充电设施。
分句条件义务
-/
def check_75b5ee52b50e_2 : Branch := ⟨.d, "已建成的公共建筑、商业街区、住宅小区等未建设有电动车停放、充电场所及充电设施或者停放、充电场所及充电设施未达到消防安全规定和标准的", "其产权人、管理人或者使用人", "根据实际情况增建或者改建电动车停放、充电场所，完善充电设施", ""⟩
theorem rule_75b5ee52b50e_2 (e) :
    evaluate check_75b5ee52b50e_2 e = .opposed ↔ Violated check_75b5ee52b50e_2 e :=
  conflict_iff _ _
example : tests check_75b5ee52b50e_2 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文节选
第三条（节选）　市人民政府批准前，应当提请市人民代表大会常务委员会审议，并按照审议意见进行研究处理。
条件下的两项义务
-/
def check_eea38aadb2d2_3 : Branch := ⟨.dd, "市人民政府批准前", "", "提请市人民代表大会常务委员会审议", "按照审议意见进行研究处理"⟩
theorem rule_eea38aadb2d2_3 (e) :
    evaluate check_eea38aadb2d2_3 e = .opposed ↔ Violated check_eea38aadb2d2_3 e :=
  conflict_iff _ _
example : tests check_eea38aadb2d2_3 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文节选
第十条（节选）　市人民政府在批准莲花山总体规划前，应当提请市人民代表大会常务委员会审议，并按照审议意见进行研究处理。
条件下的两项义务
-/
def check_eea38aadb2d2_10 : Branch := ⟨.dd, "市人民政府在批准莲花山总体规划前", "", "提请市人民代表大会常务委员会审议", "按照审议意见进行研究处理"⟩
theorem rule_eea38aadb2d2_10 (e) :
    evaluate check_eea38aadb2d2_10 e = .opposed ↔ Violated check_eea38aadb2d2_10 e :=
  conflict_iff _ _
example : tests check_eea38aadb2d2_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《柳州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913997aab568f
原文节选
第六条（节选）　市城市管理执法主管部门会同有关部门编制环境卫生专项规划时，应当将餐厨垃圾治理内容纳入其中，统筹安排餐厨垃圾收集、处置设施的布局、用地和规模。
分句条件义务
-/
def check_fc52fb5af7e9_6 : Branch := ⟨.d, "市城市管理执法主管部门会同有关部门编制环境卫生专项规划时", "", "将餐厨垃圾治理内容纳入其中，统筹安排餐厨垃圾收集、处置设施的布局、用地和规模", ""⟩
theorem rule_fc52fb5af7e9_6 (e) :
    evaluate check_fc52fb5af7e9_6 e = .opposed ↔ Violated check_fc52fb5af7e9_6 e :=
  conflict_iff _ _
example : tests check_fc52fb5af7e9_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
