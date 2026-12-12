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

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第四十二条（节选）　集中出租用于居住的，应当设置不少于两部疏散楼梯，并保持畅通。
条件下的两项义务
-/
def check_0358d2cfdd3e_42 : Branch := ⟨.dd, "集中出租用于居住的", "", "设置不少于两部疏散楼梯", "保持畅通"⟩
theorem rule_0358d2cfdd3e_42 (e) :
    evaluate check_0358d2cfdd3e_42 e = .opposed ↔ Violated check_0358d2cfdd3e_42 e :=
  conflict_iff _ _
example : tests check_0358d2cfdd3e_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第十九条（节选）　在开标前，任何单位和个人不得以任何形式审查标底。
分句条件禁止
-/
def check_2acedd4bc502_19 : Branch := ⟨.b, "在开标前", "任何单位和个人", "以任何形式审查标底", ""⟩
theorem rule_2acedd4bc502_19 (e) :
    evaluate check_2acedd4bc502_19 e = .opposed ↔ Violated check_2acedd4bc502_19 e :=
  conflict_iff _ _
example : tests check_2acedd4bc502_19 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第三十六条（节选）　中标人确定后，招标人应当向中标人发出中标通知书，同时将中标结果书面通知所有未中标的投标人。
分句条件义务
-/
def check_2acedd4bc502_36 : Branch := ⟨.d, "中标人确定后", "招标人", "向中标人发出中标通知书，同时将中标结果书面通知所有未中标的投标人", ""⟩
theorem rule_2acedd4bc502_36 (e) :
    evaluate check_2acedd4bc502_36 e = .opposed ↔ Violated check_2acedd4bc502_36 e :=
  conflict_iff _ _
example : tests check_2acedd4bc502_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第十七条（节选）　承办单位不得将社区职责清单外的事项交由社区办理，不得将社区协助政府工作的事项交由社区作为主责办理。
两项禁止
-/
def check_d0b8878945dc_17 : Branch := ⟨.bb, "", "承办单位", "将社区职责清单外的事项交由社区办理", "将社区协助政府工作的事项交由社区作为主责办理"⟩
theorem rule_d0b8878945dc_17 (e) :
    evaluate check_d0b8878945dc_17 e = .opposed ↔ Violated check_d0b8878945dc_17 e :=
  conflict_iff _ _
example : tests check_d0b8878945dc_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第三十八条（节选）　对拒不听从劝阻的，应当及时向有关行政部门报告。
分句条件义务
-/
def check_4c578a87a59e_38 : Branch := ⟨.d, "对拒不听从劝阻的", "", "及时向有关行政部门报告", ""⟩
theorem rule_4c578a87a59e_38 (e) :
    evaluate check_4c578a87a59e_38 e = .opposed ↔ Violated check_4c578a87a59e_38 e :=
  conflict_iff _ _
example : tests check_4c578a87a59e_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第四十八条（节选）　通过网络经营旅行社业务的，应当依法取得旅行社业务经营许可，并在其网站显著位置明示旅行社名称、法定代表人、许可证编号、经营范围、经营场所和联系方式等信息。
条件下的两项义务
-/
def check_4c578a87a59e_48 : Branch := ⟨.dd, "通过网络经营旅行社业务的", "", "依法取得旅行社业务经营许可", "在其网站显著位置明示旅行社名称、法定代表人、许可证编号、经营范围、经营场所和联系方式等信息"⟩
theorem rule_4c578a87a59e_48 (e) :
    evaluate check_4c578a87a59e_48 e = .opposed ↔ Violated check_4c578a87a59e_48 e :=
  conflict_iff _ _
example : tests check_4c578a87a59e_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第十九条（节选）　经批准临时占用道路的，应当避免占用无障碍设施；
分句条件义务
-/
def check_79c697495497_19 : Branch := ⟨.d, "经批准临时占用道路的", "", "避免占用无障碍设施", ""⟩
theorem rule_79c697495497_19 (e) :
    evaluate check_79c697495497_19 e = .opposed ↔ Violated check_79c697495497_19 e :=
  conflict_iff _ _
example : tests check_79c697495497_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第五十三条（节选）　不属于本部门职权的，应当接受、记录，并按照规定移送有关部门处理。
条件下的两项义务
-/
def check_1885527c062b_53 : Branch := ⟨.dd, "不属于本部门职权的", "", "接受、记录", "按照规定移送有关部门处理"⟩
theorem rule_1885527c062b_53 (e) :
    evaluate check_1885527c062b_53 e = .opposed ↔ Violated check_1885527c062b_53 e :=
  conflict_iff _ _
example : tests check_1885527c062b_53 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第六十一条（节选）　未成年人无固定住所的，应当依托未成年人救助保护机构、专门学校、社会观护基地等实施。
分句条件义务
-/
def check_1885527c062b_61 : Branch := ⟨.d, "未成年人无固定住所的", "", "依托未成年人救助保护机构、专门学校、社会观护基地等实施", ""⟩
theorem rule_1885527c062b_61 (e) :
    evaluate check_1885527c062b_61 e = .opposed ↔ Violated check_1885527c062b_61 e :=
  conflict_iff _ _
example : tests check_1885527c062b_61 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第二十一条（节选）　整改期间，机动车排放检验机构不得向社会出具具有证明作用的检验数据和检验结果。
分句条件禁止
-/
def check_bb673a918136_21 : Branch := ⟨.b, "整改期间", "机动车排放检验机构", "向社会出具具有证明作用的检验数据和检验结果", ""⟩
theorem rule_bb673a918136_21 (e) :
    evaluate check_bb673a918136_21 e = .opposed ↔ Violated check_bb673a918136_21 e :=
  conflict_iff _ _
example : tests check_bb673a918136_21 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市查处非法客运若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301659e24e72310e0
原文节选
第十条（节选）　无法联系车辆所有人的，应当通过公共媒体公告认领。
分句条件义务
-/
def check_55e51e2ce587_10 : Branch := ⟨.d, "无法联系车辆所有人的", "", "通过公共媒体公告认领", ""⟩
theorem rule_55e51e2ce587_10 (e) :
    evaluate check_55e51e2ce587_10 e = .opposed ↔ Violated check_55e51e2ce587_10 e :=
  conflict_iff _ _
example : tests check_55e51e2ce587_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市查处非法客运若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301659e24e72310e0
原文节选
第十四条（节选）　执法部门接到举报后，应当按照规定立案调查；
分句条件义务
-/
def check_55e51e2ce587_14 : Branch := ⟨.d, "执法部门接到举报后", "", "按照规定立案调查", ""⟩
theorem rule_55e51e2ce587_14 (e) :
    evaluate check_55e51e2ce587_14 e = .opposed ↔ Violated check_55e51e2ce587_14 e :=
  conflict_iff _ _
example : tests check_55e51e2ce587_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第十条（节选）　外地来京人员在本市死亡后因特殊原因确需运回原籍的，必须经遗体所在区的民政部门批准；
分句条件义务
-/
def check_fcc798a40ffb_10 : Branch := ⟨.d, "外地来京人员在本市死亡后因特殊原因确需运回原籍的", "", "经遗体所在区的民政部门批准", ""⟩
theorem rule_fcc798a40ffb_10 (e) :
    evaluate check_fcc798a40ffb_10 e = .opposed ↔ Violated check_fcc798a40ffb_10 e :=
  conflict_iff _ _
example : tests check_fcc798a40ffb_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第十条（节选）　因重大自然灾害造成严重水土流失的，应当及时开展相关区域的水土流失调查。
分句条件义务
-/
def check_59c897e1fced_10 : Branch := ⟨.d, "因重大自然灾害造成严重水土流失的", "", "及时开展相关区域的水土流失调查", ""⟩
theorem rule_59c897e1fced_10 (e) :
    evaluate check_59c897e1fced_10 e = .opposed ↔ Violated check_59c897e1fced_10 e :=
  conflict_iff _ _
example : tests check_59c897e1fced_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第十七条（节选）　在集体土地上建设生态清洁小流域的，应当与村民委员会和农村村民协商一致；
分句条件义务
-/
def check_59c897e1fced_17 : Branch := ⟨.d, "在集体土地上建设生态清洁小流域的", "", "与村民委员会和农村村民协商一致", ""⟩
theorem rule_59c897e1fced_17 (e) :
    evaluate check_59c897e1fced_17 e = .opposed ↔ Violated check_59c897e1fced_17 e :=
  conflict_iff _ _
example : tests check_59c897e1fced_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第五十四条（节选）　生态环境部门接到报告后，应当及时向本级人民政府报告，并抄送有关部门。
条件下的两项义务
-/
def check_c07088b7d566_54 : Branch := ⟨.dd, "生态环境部门接到报告后", "", "及时向本级人民政府报告", "抄送有关部门"⟩
theorem rule_c07088b7d566_54 (e) :
    evaluate check_c07088b7d566_54 e = .opposed ↔ Violated check_c07088b7d566_54 e :=
  conflict_iff _ _
example : tests check_c07088b7d566_54 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第五十八条（节选）　在饮用水水源二级保护区内从事旅游等活动的，应当按照规定采取措施，防止污染饮用水水体。
分句条件义务
-/
def check_c07088b7d566_58 : Branch := ⟨.d, "在饮用水水源二级保护区内从事旅游等活动的", "", "按照规定采取措施，防止污染饮用水水体", ""⟩
theorem rule_c07088b7d566_58 (e) :
    evaluate check_c07088b7d566_58 e = .opposed ↔ Violated check_c07088b7d566_58 e :=
  conflict_iff _ _
example : tests check_c07088b7d566_58 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第六十四条（节选）　多层地下水的含水层水质差异较大的，应当分层开采；
分句条件义务
-/
def check_c07088b7d566_64 : Branch := ⟨.d, "多层地下水的含水层水质差异较大的", "", "分层开采", ""⟩
theorem rule_c07088b7d566_64 (e) :
    evaluate check_c07088b7d566_64 e = .opposed ↔ Violated check_c07088b7d566_64 e :=
  conflict_iff _ _
example : tests check_c07088b7d566_64 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第六十九条（节选）　住宅小区、单位内部景观用水和市政杂用水具备使用雨水或者再生水条件的，应当使用雨水或者再生水，不得使用地下水和自来水。
条件下的义务与禁止
-/
def check_c07088b7d566_69 : Branch := ⟨.db, "住宅小区、单位内部景观用水和市政杂用水具备使用雨水或者再生水条件的", "", "使用雨水或者再生水", "使用地下水和自来水"⟩
theorem rule_c07088b7d566_69 (e) :
    evaluate check_c07088b7d566_69 e = .opposed ↔ Violated check_c07088b7d566_69 e :=
  conflict_iff _ _
example : tests check_c07088b7d566_69 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第二十一条（节选）　洪水影响评价报告未经批准的，不得开工建设。
分句条件禁止
-/
def check_a1d28a3cc3d7_21 : Branch := ⟨.b, "洪水影响评价报告未经批准的", "", "开工建设", ""⟩
theorem rule_a1d28a3cc3d7_21 (e) :
    evaluate check_a1d28a3cc3d7_21 e = .opposed ↔ Violated check_a1d28a3cc3d7_21 e :=
  conflict_iff _ _
example : tests check_a1d28a3cc3d7_21 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第二十六条（节选）　发生洪水时，市、有关区人民政府应当按照永定河防御洪水方案、超标准洪水防御预案等要求，统筹有关部门和单位做好抗洪抢险工作。
分句条件义务
-/
def check_a1d28a3cc3d7_26 : Branch := ⟨.d, "发生洪水时", "市、有关区人民政府", "按照永定河防御洪水方案、超标准洪水防御预案等要求，统筹有关部门和单位做好抗洪抢险工作", ""⟩
theorem rule_a1d28a3cc3d7_26 (e) :
    evaluate check_a1d28a3cc3d7_26 e = .opposed ↔ Violated check_a1d28a3cc3d7_26 e :=
  conflict_iff _ _
example : tests check_a1d28a3cc3d7_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第二十七条（节选）　单位和个人应当服从防汛避险人员转移命令，不得拒绝、拖延、干扰、阻挠转移工作。
义务与禁止
-/
def check_a1d28a3cc3d7_27 : Branch := ⟨.db, "", "单位和个人", "服从防汛避险人员转移命令", "拒绝、拖延、干扰、阻挠转移工作"⟩
theorem rule_a1d28a3cc3d7_27 (e) :
    evaluate check_a1d28a3cc3d7_27 e = .opposed ↔ Violated check_a1d28a3cc3d7_27 e :=
  conflict_iff _ _
example : tests check_a1d28a3cc3d7_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第十五条（节选）　确需修改的，必须经原批准机关批准。
分句条件义务
-/
def check_67ba9cb96090_15 : Branch := ⟨.d, "确需修改的", "", "经原批准机关批准", ""⟩
theorem rule_67ba9cb96090_15 (e) :
    evaluate check_67ba9cb96090_15 e = .opposed ↔ Violated check_67ba9cb96090_15 e :=
  conflict_iff _ _
example : tests check_67ba9cb96090_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第十八条（节选）　河湖的管理范围、保护范围划定后，应当向社会公告，并标图立界。
条件下的两项义务
-/
def check_67ba9cb96090_18 : Branch := ⟨.dd, "河湖的管理范围、保护范围划定后", "", "向社会公告", "标图立界"⟩
theorem rule_67ba9cb96090_18 (e) :
    evaluate check_67ba9cb96090_18 e = .opposed ↔ Violated check_67ba9cb96090_18 e :=
  conflict_iff _ _
example : tests check_67ba9cb96090_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第二十七条（节选）　任何单位或者个人不得直接或者间接向河湖排放未经处理或者经处理未达到规定标准的污水，不得向路边雨水口、雨水管线及其附属设施排放或者倾倒污水、污物和其他有毒、有害物质。
两项禁止
-/
def check_67ba9cb96090_27 : Branch := ⟨.bb, "", "任何单位或者个人", "直接或者间接向河湖排放未经处理或者经处理未达到规定标准的污水", "向路边雨水口、雨水管线及其附属设施排放或者倾倒污水、污物和其他有毒、有害物质"⟩
theorem rule_67ba9cb96090_27 (e) :
    evaluate check_67ba9cb96090_27 e = .opposed ↔ Violated check_67ba9cb96090_27 e :=
  conflict_iff _ _
example : tests check_67ba9cb96090_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第八条（节选）　不采用本市统一的平面坐标系统的，应当经市测绘行政主管部门同意。
分句条件义务
-/
def check_c48ba73bd3a9_8 : Branch := ⟨.d, "不采用本市统一的平面坐标系统的", "", "经市测绘行政主管部门同意", ""⟩
theorem rule_c48ba73bd3a9_8 (e) :
    evaluate check_c48ba73bd3a9_8 e = .opposed ↔ Violated check_c48ba73bd3a9_8 e :=
  conflict_iff _ _
example : tests check_c48ba73bd3a9_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第二十七条（节选）　测绘单位不得超越其资质等级许可的范围从事测绘活动或者以其他测绘单位的名义从事测绘活动，并不得允许其他单位以本单位的名义从事测绘活动。
两项禁止
-/
def check_c48ba73bd3a9_27 : Branch := ⟨.bb, "", "测绘单位", "超越其资质等级许可的范围从事测绘活动或者以其他测绘单位的名义从事测绘活动", "允许其他单位以本单位的名义从事测绘活动"⟩
theorem rule_c48ba73bd3a9_27 (e) :
    evaluate check_c48ba73bd3a9_27 e = .opposed ↔ Violated check_c48ba73bd3a9_27 e :=
  conflict_iff _ _
example : tests check_c48ba73bd3a9_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第十九条（节选）　城乡消防安全布局不适应消防安全要求的，应当及时调整、完善；
分句条件义务
-/
def check_e9ae54ac125c_19 : Branch := ⟨.d, "城乡消防安全布局不适应消防安全要求的", "", "及时调整、完善", ""⟩
theorem rule_e9ae54ac125c_19 (e) :
    evaluate check_e9ae54ac125c_19 e = .opposed ↔ Violated check_e9ae54ac125c_19 e :=
  conflict_iff _ _
example : tests check_e9ae54ac125c_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第三十一条（节选）　在正式消防给水系统投入使用前，不得拆除或者停用临时消防供水设施。
分句条件禁止
-/
def check_e9ae54ac125c_31 : Branch := ⟨.b, "在正式消防给水系统投入使用前", "", "拆除或者停用临时消防供水设施", ""⟩
theorem rule_e9ae54ac125c_31 (e) :
    evaluate check_e9ae54ac125c_31 e = .opposed ↔ Violated check_e9ae54ac125c_31 e :=
  conflict_iff _ _
example : tests check_e9ae54ac125c_31 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第四十九条（节选）　保险机构在承保前，应当对投保单位进行火灾风险评估；
分句条件义务
-/
def check_e9ae54ac125c_49 : Branch := ⟨.d, "保险机构在承保前", "", "对投保单位进行火灾风险评估", ""⟩
theorem rule_e9ae54ac125c_49 (e) :
    evaluate check_e9ae54ac125c_49 e = .opposed ↔ Violated check_e9ae54ac125c_49 e :=
  conflict_iff _ _
example : tests check_e9ae54ac125c_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第五十三条（节选）　有关部门发现电器产品、燃气用具不符合产品标准的，应当移送市场监督管理部门依法处理。
分句条件义务
-/
def check_e9ae54ac125c_53 : Branch := ⟨.d, "有关部门发现电器产品、燃气用具不符合产品标准的", "", "移送市场监督管理部门依法处理", ""⟩
theorem rule_e9ae54ac125c_53 (e) :
    evaluate check_e9ae54ac125c_53 e = .opposed ↔ Violated check_e9ae54ac125c_53 e :=
  conflict_iff _ _
example : tests check_e9ae54ac125c_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第六十六条（节选）　国家综合性消防救援队数量和布局不能满足消防工作需要的，区人民政府应当建立专职消防队，并按照国家和本市有关规定配备消防装备。
条件下的两项义务
-/
def check_e9ae54ac125c_66 : Branch := ⟨.dd, "国家综合性消防救援队数量和布局不能满足消防工作需要的", "区人民政府", "建立专职消防队", "按照国家和本市有关规定配备消防装备"⟩
theorem rule_e9ae54ac125c_66 (e) :
    evaluate check_e9ae54ac125c_66 e = .opposed ↔ Violated check_e9ae54ac125c_66 e :=
  conflict_iff _ _
example : tests check_e9ae54ac125c_66 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第二十七条（节选）　列入名录的湿地因基础设施建设等特殊原因需要占用的，建设单位应当在办理建设项目规划审批手续前，先报湿地所在地的区人民政府；
分句条件义务
-/
def check_89753a224609_27 : Branch := ⟨.d, "列入名录的湿地因基础设施建设等特殊原因需要占用的", "建设单位", "在办理建设项目规划审批手续前，先报湿地所在地的区人民政府", ""⟩
theorem rule_89753a224609_27 (e) :
    evaluate check_89753a224609_27 e = .opposed ↔ Violated check_89753a224609_27 e :=
  conflict_iff _ _
example : tests check_89753a224609_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第三十条（节选）　对农民生产、生活造成影响的，应当作出妥善安排。
分句条件义务
-/
def check_89753a224609_30 : Branch := ⟨.d, "对农民生产、生活造成影响的", "", "作出妥善安排", ""⟩
theorem rule_89753a224609_30 (e) :
    evaluate check_89753a224609_30 e = .opposed ↔ Violated check_89753a224609_30 e :=
  conflict_iff _ _
example : tests check_89753a224609_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第三十四条（节选）　接到举报后，应当及时调查处理；
分句条件义务
-/
def check_89753a224609_34 : Branch := ⟨.d, "接到举报后", "", "及时调查处理", ""⟩
theorem rule_89753a224609_34 (e) :
    evaluate check_89753a224609_34 e = .opposed ↔ Violated check_89753a224609_34 e :=
  conflict_iff _ _
example : tests check_89753a224609_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第三十七条（节选）　行政执法人员进行监督检查时，应当出示执法证件；
分句条件义务
-/
def check_89753a224609_37 : Branch := ⟨.d, "行政执法人员进行监督检查时", "", "出示执法证件", ""⟩
theorem rule_89753a224609_37 (e) :
    evaluate check_89753a224609_37 e = .opposed ↔ Violated check_89753a224609_37 e :=
  conflict_iff _ _
example : tests check_89753a224609_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983
原文节选
第十七条（节选）　不符合规定的，不得采购、销售。
分句条件禁止
-/
def check_5f1c931419f0_17 : Branch := ⟨.b, "不符合规定的", "", "采购、销售", ""⟩
theorem rule_5f1c931419f0_17 (e) :
    evaluate check_5f1c931419f0_17 e = .opposed ↔ Violated check_5f1c931419f0_17 e :=
  conflict_iff _ _
example : tests check_5f1c931419f0_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第二十五条（节选）　选择直接配送方式的，燃气供应企业应当对居民用户的用气场所、燃气设施和用气设备进行安全检查。
分句条件义务
-/
def check_5f15951357a5_25 : Branch := ⟨.d, "选择直接配送方式的", "燃气供应企业", "对居民用户的用气场所、燃气设施和用气设备进行安全检查", ""⟩
theorem rule_5f15951357a5_25 (e) :
    evaluate check_5f15951357a5_25 e = .opposed ↔ Violated check_5f15951357a5_25 e :=
  conflict_iff _ _
example : tests check_5f15951357a5_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第三十二条（节选）　城市管理综合执法部门接到举报后，应当立即核查并依法处理。
分句条件义务
-/
def check_5f15951357a5_32 : Branch := ⟨.d, "城市管理综合执法部门接到举报后", "", "立即核查并依法处理", ""⟩
theorem rule_5f15951357a5_32 (e) :
    evaluate check_5f15951357a5_32 e = .opposed ↔ Violated check_5f15951357a5_32 e :=
  conflict_iff _ _
example : tests check_5f15951357a5_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第三十五条（节选）　燃气用户和物业服务人应当配合燃气供应企业对燃气设施进行的维护、抢修、入户安全检查以及查表、收费等工作，不得妨碍、阻挠。
义务与禁止
-/
def check_5f15951357a5_35 : Branch := ⟨.db, "", "燃气用户和物业服务人", "配合燃气供应企业对燃气设施进行的维护、抢修、入户安全检查以及查表、收费等工作", "妨碍、阻挠"⟩
theorem rule_5f15951357a5_35 (e) :
    evaluate check_5f15951357a5_35 e = .opposed ↔ Violated check_5f15951357a5_35 e :=
  conflict_iff _ _
example : tests check_5f15951357a5_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第三十八条（节选）　建设工程施工范围内有地下管道燃气设施的，施工单位应当将安全保护方案确定的安全保护措施纳入施工组织设计文件和工程安全措施，并按照安全保护方案进行施工；
条件下的两项义务
-/
def check_5f15951357a5_38 : Branch := ⟨.dd, "建设工程施工范围内有地下管道燃气设施的", "施工单位", "将安全保护方案确定的安全保护措施纳入施工组织设计文件和工程安全措施", "按照安全保护方案进行施工"⟩
theorem rule_5f15951357a5_38 (e) :
    evaluate check_5f15951357a5_38 e = .opposed ↔ Violated check_5f15951357a5_38 e :=
  conflict_iff _ _
example : tests check_5f15951357a5_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第三十九条（节选）　施工单位拒不停工的，燃气供应企业应当向城市管理综合执法部门报告。
分句条件义务
-/
def check_5f15951357a5_39 : Branch := ⟨.d, "施工单位拒不停工的", "燃气供应企业", "向城市管理综合执法部门报告", ""⟩
theorem rule_5f15951357a5_39 (e) :
    evaluate check_5f15951357a5_39 e = .opposed ↔ Violated check_5f15951357a5_39 e :=
  conflict_iff _ _
example : tests check_5f15951357a5_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第五十条（节选）　应急管理部门、城市管理部门或者其他有关部门在履行职责中发现燃气供应和使用的安全生产事故隐患的，应当责令立即排除；
分句条件义务
-/
def check_5f15951357a5_50 : Branch := ⟨.d, "应急管理部门、城市管理部门或者其他有关部门在履行职责中发现燃气供应和使用的安全生产事故隐患的", "", "责令立即排除", ""⟩
theorem rule_5f15951357a5_50 (e) :
    evaluate check_5f15951357a5_50 e = .opposed ↔ Violated check_5f15951357a5_50 e :=
  conflict_iff _ _
example : tests check_5f15951357a5_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第五十二条（节选）　因抢修、抢险作业损坏树木、园林设施、市政设施或者其他设施的，应当同时告知有关部门和单位；
分句条件义务
-/
def check_5f15951357a5_52 : Branch := ⟨.d, "因抢修、抢险作业损坏树木、园林设施、市政设施或者其他设施的", "", "同时告知有关部门和单位", ""⟩
theorem rule_5f15951357a5_52 (e) :
    evaluate check_5f15951357a5_52 e = .opposed ↔ Violated check_5f15951357a5_52 e :=
  conflict_iff _ _
example : tests check_5f15951357a5_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第五十三条（节选）　燃气供应企业应当按照规定报告供气范围内发生的燃气安全事故，不得迟报、漏报、谎报或者瞒报。
义务与禁止
-/
def check_5f15951357a5_53 : Branch := ⟨.db, "", "燃气供应企业", "按照规定报告供气范围内发生的燃气安全事故", "迟报、漏报、谎报或者瞒报"⟩
theorem rule_5f15951357a5_53 (e) :
    evaluate check_5f15951357a5_53 e = .opposed ↔ Violated check_5f15951357a5_53 e :=
  conflict_iff _ _
example : tests check_5f15951357a5_53 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第二十一条（节选）　资料不全的，应当补齐。
分句条件义务
-/
def check_f6387d871123_21 : Branch := ⟨.d, "资料不全的", "", "补齐", ""⟩
theorem rule_f6387d871123_21 (e) :
    evaluate check_f6387d871123_21 e = .opposed ↔ Violated check_f6387d871123_21 e :=
  conflict_iff _ _
example : tests check_f6387d871123_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第三十五条（节选）　采用互联网方式表决的，应当通过市住房和城乡建设主管部门建立的电子投票系统进行。
分句条件义务
-/
def check_f6387d871123_35 : Branch := ⟨.d, "采用互联网方式表决的", "", "通过市住房和城乡建设主管部门建立的电子投票系统进行", ""⟩
theorem rule_f6387d871123_35 (e) :
    evaluate check_f6387d871123_35 e = .opposed ↔ Violated check_f6387d871123_35 e :=
  conflict_iff _ _
example : tests check_f6387d871123_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第四十七条（节选）　在委员资格被罢免前，业主委员会应当停止该委员履行职责，并向业主公示。
条件下的两项义务
-/
def check_f6387d871123_47 : Branch := ⟨.dd, "在委员资格被罢免前", "业主委员会", "停止该委员履行职责", "向业主公示"⟩
theorem rule_f6387d871123_47 (e) :
    evaluate check_f6387d871123_47 e = .opposed ↔ Violated check_f6387d871123_47 e :=
  conflict_iff _ _
example : tests check_f6387d871123_47 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第七十九条（节选）　业主或者物业使用人未签订装饰装修服务协议或者违反相关规定及装饰装修服务协议的，物业服务人应当及时劝阻；
分句条件义务
-/
def check_f6387d871123_79 : Branch := ⟨.d, "业主或者物业使用人未签订装饰装修服务协议或者违反相关规定及装饰装修服务协议的", "物业服务人", "及时劝阻", ""⟩
theorem rule_f6387d871123_79 (e) :
    evaluate check_f6387d871123_79 e = .opposed ↔ Violated check_f6387d871123_79 e :=
  conflict_iff _ _
example : tests check_f6387d871123_79 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第八十条（节选）　用于出售的，应当优先出售给本物业管理区域内的业主；
分句条件义务
-/
def check_f6387d871123_80 : Branch := ⟨.d, "用于出售的", "", "优先出售给本物业管理区域内的业主", ""⟩
theorem rule_f6387d871123_80 (e) :
    evaluate check_f6387d871123_80 e = .opposed ↔ Violated check_f6387d871123_80 e :=
  conflict_iff _ _
example : tests check_f6387d871123_80 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第八十一条（节选）　已售公房的业主转让公房前，应当按照届时适用的商品房标准补足公房的专项维修资金；
分句条件义务
-/
def check_f6387d871123_81 : Branch := ⟨.d, "已售公房的业主转让公房前", "", "按照届时适用的商品房标准补足公房的专项维修资金", ""⟩
theorem rule_f6387d871123_81 (e) :
    evaluate check_f6387d871123_81 e = .opposed ↔ Violated check_f6387d871123_81 e :=
  conflict_iff _ _
example : tests check_f6387d871123_81 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第二十一条（节选）　建设工程竣工后，建设单位应当向城市管理部门申请验收配套生活垃圾分类设施。
分句条件义务
-/
def check_1cbc7a1b3f49_21 : Branch := ⟨.d, "建设工程竣工后", "建设单位", "向城市管理部门申请验收配套生活垃圾分类设施", ""⟩
theorem rule_1cbc7a1b3f49_21 (e) :
    evaluate check_1cbc7a1b3f49_21 e = .opposed ↔ Violated check_1cbc7a1b3f49_21 e :=
  conflict_iff _ _
example : tests check_1cbc7a1b3f49_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第二十三条（节选）　生活垃圾填埋场停止使用的，运行管理单位应当按照国家和本市相关标准、规定实施封场工程，并做好封场后的维护管理工作。
条件下的两项义务
-/
def check_1cbc7a1b3f49_23 : Branch := ⟨.dd, "生活垃圾填埋场停止使用的", "运行管理单位", "按照国家和本市相关标准、规定实施封场工程", "做好封场后的维护管理工作"⟩
theorem rule_1cbc7a1b3f49_23 (e) :
    evaluate check_1cbc7a1b3f49_23 e = .opposed ↔ Violated check_1cbc7a1b3f49_23 e :=
  conflict_iff _ _
example : tests check_1cbc7a1b3f49_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第四十一条（节选）　单位和个人应当按照生活垃圾分类管理责任人公示的时间、地点投放生活垃圾，不得随意丢弃、抛撒生活垃圾。
义务与禁止
-/
def check_1cbc7a1b3f49_41 : Branch := ⟨.db, "", "单位和个人", "按照生活垃圾分类管理责任人公示的时间、地点投放生活垃圾", "随意丢弃、抛撒生活垃圾"⟩
theorem rule_1cbc7a1b3f49_41 (e) :
    evaluate check_1cbc7a1b3f49_41 e = .opposed ↔ Violated check_1cbc7a1b3f49_41 e :=
  conflict_iff _ _
example : tests check_1cbc7a1b3f49_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第五十一条（节选）　产生生活垃圾的区跨区域处理生活垃圾的，区人民政府应当根据跨区域处理的生活垃圾量，交纳生活垃圾异地处理经济补偿费用。
分句条件义务
-/
def check_1cbc7a1b3f49_51 : Branch := ⟨.d, "产生生活垃圾的区跨区域处理生活垃圾的", "区人民政府", "根据跨区域处理的生活垃圾量，交纳生活垃圾异地处理经济补偿费用", ""⟩
theorem rule_1cbc7a1b3f49_51 (e) :
    evaluate check_1cbc7a1b3f49_51 e = .opposed ↔ Violated check_1cbc7a1b3f49_51 e :=
  conflict_iff _ _
example : tests check_1cbc7a1b3f49_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c03035b3
原文节选
第十七条（节选）　公安人员在查禁赌博活动时，应当遵纪守法，不得徇私舞弊。
条件下的义务与禁止
-/
def check_2b21dabd7d8d_17 : Branch := ⟨.db, "公安人员在查禁赌博活动时", "", "遵纪守法", "徇私舞弊"⟩
theorem rule_2b21dabd7d8d_17 (e) :
    evaluate check_2b21dabd7d8d_17 e = .opposed ↔ Violated check_2b21dabd7d8d_17 e :=
  conflict_iff _ _
example : tests check_2b21dabd7d8d_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第十七条（节选）　不具备提供条件的，应当说明理由。
分句条件义务
-/
def check_ea7d5f1b9db0_17 : Branch := ⟨.d, "不具备提供条件的", "", "说明理由", ""⟩
theorem rule_ea7d5f1b9db0_17 (e) :
    evaluate check_ea7d5f1b9db0_17 e = .opposed ↔ Violated check_ea7d5f1b9db0_17 e :=
  conflict_iff _ _
example : tests check_ea7d5f1b9db0_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第二十六条（节选）　发生或者可能发生突发公共卫生事件时，市卫生健康部门应当及时向海关、毗邻以及相关地区卫生健康部门等通报信息；
分句条件义务
-/
def check_d0d3c410d074_26 : Branch := ⟨.d, "发生或者可能发生突发公共卫生事件时", "市卫生健康部门", "及时向海关、毗邻以及相关地区卫生健康部门等通报信息", ""⟩
theorem rule_d0d3c410d074_26 (e) :
    evaluate check_d0d3c410d074_26 e = .opposed ↔ Violated check_d0d3c410d074_26 e :=
  conflict_iff _ _
example : tests check_d0d3c410d074_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第十二条（节选）　对调查对象、调查内容相同或者相近的，应当合并。
分句条件义务
-/
def check_a87a2afb3323_12 : Branch := ⟨.d, "对调查对象、调查内容相同或者相近的", "", "合并", ""⟩
theorem rule_a87a2afb3323_12 (e) :
    evaluate check_a87a2afb3323_12 e = .opposed ↔ Violated check_a87a2afb3323_12 e :=
  conflict_iff _ _
example : tests check_a87a2afb3323_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第十五条（节选）　没有国家统计标准和部门统计标准的，应当执行本市统计标准化指导性技术文件。
分句条件义务
-/
def check_a87a2afb3323_15 : Branch := ⟨.d, "没有国家统计标准和部门统计标准的", "", "执行本市统计标准化指导性技术文件", ""⟩
theorem rule_a87a2afb3323_15 (e) :
    evaluate check_a87a2afb3323_15 e = .opposed ↔ Violated check_a87a2afb3323_15 e :=
  conflict_iff _ _
example : tests check_a87a2afb3323_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第四十五条（节选）　市政、交通、电力、通讯等建设工程项目影响绿化的，建设单位应当按照有关规定采取保护绿地和树木的措施，并在施工前告知管护单位。
条件下的两项义务
-/
def check_0073d439641f_45 : Branch := ⟨.dd, "市政、交通、电力、通讯等建设工程项目影响绿化的", "建设单位", "按照有关规定采取保护绿地和树木的措施", "在施工前告知管护单位"⟩
theorem rule_0073d439641f_45 (e) :
    evaluate check_0073d439641f_45 e = .opposed ↔ Violated check_0073d439641f_45 e :=
  conflict_iff _ _
example : tests check_0073d439641f_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第四十六条（节选）　开发利用绿地地下空间的，应当符合国家和本市有关建设规范，不得影响树木正常生长和绿地使用功能。
条件下的义务与禁止
-/
def check_0073d439641f_46 : Branch := ⟨.db, "开发利用绿地地下空间的", "", "符合国家和本市有关建设规范", "影响树木正常生长和绿地使用功能"⟩
theorem rule_0073d439641f_46 (e) :
    evaluate check_0073d439641f_46 e = .opposed ↔ Violated check_0073d439641f_46 e :=
  conflict_iff _ _
example : tests check_0073d439641f_46 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第四十七条（节选）　矿山、砂石开采场、砖瓦窑的生产经营活动造成地表植被破坏的，责任单位应当负责植树造林、恢复植被，不得造成地表裸露。
条件下的义务与禁止
-/
def check_0073d439641f_47 : Branch := ⟨.db, "矿山、砂石开采场、砖瓦窑的生产经营活动造成地表植被破坏的", "责任单位", "负责植树造林、恢复植被", "造成地表裸露"⟩
theorem rule_0073d439641f_47 (e) :
    evaluate check_0073d439641f_47 e = .opposed ↔ Violated check_0073d439641f_47 e :=
  conflict_iff _ _
example : tests check_0073d439641f_47 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第二十条（节选）　有关部门和单位应当按时支付老年人依法享有的养老金和各项补贴，不得拖延、克扣和挪用。
义务与禁止
-/
def check_e5aafec255f5_20 : Branch := ⟨.db, "", "有关部门和单位", "按时支付老年人依法享有的养老金和各项补贴", "拖延、克扣和挪用"⟩
theorem rule_e5aafec255f5_20 (e) :
    evaluate check_e5aafec255f5_20 e = .opposed ↔ Violated check_e5aafec255f5_20 e :=
  conflict_iff _ _
example : tests check_e5aafec255f5_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第二十九条（节选）　上路行驶时，应当监控车辆运行状态和周围环境，并开启车辆自动驾驶模式安全提示。
条件下的两项义务
-/
def check_ef82b6b0f7fb_29 : Branch := ⟨.dd, "上路行驶时", "", "监控车辆运行状态和周围环境", "开启车辆自动驾驶模式安全提示"⟩
theorem rule_ef82b6b0f7fb_29 (e) :
    evaluate check_ef82b6b0f7fb_29 e = .opposed ↔ Violated check_ef82b6b0f7fb_29 e :=
  conflict_iff _ _
example : tests check_ef82b6b0f7fb_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第三十二条（节选）　自动驾驶汽车发生交通事故的，相关企业和个人应当配合公安机关交通管理部门的调查处理，并按照要求提供相应证据材料。
条件下的两项义务
-/
def check_ef82b6b0f7fb_32 : Branch := ⟨.dd, "自动驾驶汽车发生交通事故的", "相关企业和个人", "配合公安机关交通管理部门的调查处理", "按照要求提供相应证据材料"⟩
theorem rule_ef82b6b0f7fb_32 (e) :
    evaluate check_ef82b6b0f7fb_32 e = .opposed ↔ Violated check_ef82b6b0f7fb_32 e :=
  conflict_iff _ _
example : tests check_ef82b6b0f7fb_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第四十条（节选）　发生或者可能发生突发事件的，应当立即采取措施，并及时向有关部门报告。
条件下的两项义务
-/
def check_ef82b6b0f7fb_40 : Branch := ⟨.dd, "发生或者可能发生突发事件的", "", "立即采取措施", "及时向有关部门报告"⟩
theorem rule_ef82b6b0f7fb_40 (e) :
    evaluate check_ef82b6b0f7fb_40 e = .opposed ↔ Violated check_ef82b6b0f7fb_40 e :=
  conflict_iff _ _
example : tests check_ef82b6b0f7fb_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第三十八条（节选）　位于再生水输配管网覆盖范围内的，应当使用再生水，并按照要求向水务部门提供再生水供水合同。
条件下的两项义务
-/
def check_a06122e15e49_38 : Branch := ⟨.dd, "位于再生水输配管网覆盖范围内的", "", "使用再生水", "按照要求向水务部门提供再生水供水合同"⟩
theorem rule_a06122e15e49_38 (e) :
    evaluate check_a06122e15e49_38 e = .opposed ↔ Violated check_a06122e15e49_38 e :=
  conflict_iff _ _
example : tests check_a06122e15e49_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第五十四条（节选）　需要有关部门配合的，应当实行联合检查。
分句条件义务
-/
def check_a06122e15e49_54 : Branch := ⟨.d, "需要有关部门配合的", "", "实行联合检查", ""⟩
theorem rule_a06122e15e49_54 (e) :
    evaluate check_a06122e15e49_54 e = .opposed ↔ Violated check_a06122e15e49_54 e :=
  conflict_iff _ _
example : tests check_a06122e15e49_54 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第二十六条（节选）　属于街道办事处职责范围的，应当及时查处；
分句条件义务
-/
def check_bb64a57ec8c1_26 : Branch := ⟨.d, "属于街道办事处职责范围的", "", "及时查处", ""⟩
theorem rule_bb64a57ec8c1_26 (e) :
    evaluate check_bb64a57ec8c1_26 e = .opposed ↔ Violated check_bb64a57ec8c1_26 e :=
  conflict_iff _ _
example : tests check_bb64a57ec8c1_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第三十条（节选）　辖区单位有条件的，应当予以支持。
分句条件义务
-/
def check_bb64a57ec8c1_30 : Branch := ⟨.d, "辖区单位有条件的", "", "予以支持", ""⟩
theorem rule_bb64a57ec8c1_30 (e) :
    evaluate check_bb64a57ec8c1_30 e = .opposed ↔ Violated check_bb64a57ec8c1_30 e :=
  conflict_iff _ _
example : tests check_bb64a57ec8c1_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第四十一条（节选）　街道办事处经市、区人民政府批准承担市、区人民政府工作部门交办的临时性事项的，市、区人民政府工作部门应当提供必要的人员、经费、技术等保障，并明确事项办理的要求、标准和流程。
条件下的两项义务
-/
def check_bb64a57ec8c1_41 : Branch := ⟨.dd, "街道办事处经市、区人民政府批准承担市、区人民政府工作部门交办的临时性事项的", "市、区人民政府工作部门", "提供必要的人员、经费、技术等保障", "明确事项办理的要求、标准和流程"⟩
theorem rule_bb64a57ec8c1_41 (e) :
    evaluate check_bb64a57ec8c1_41 e = .opposed ↔ Violated check_bb64a57ec8c1_41 e :=
  conflict_iff _ _
example : tests check_bb64a57ec8c1_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第二十六条（节选）　新建、改建建筑物、构筑物或者新栽种植物的，不得妨碍行车瞭望，不得侵入轨道交通线路限界。
条件下的两项禁止
-/
def check_74c873796ae2_26 : Branch := ⟨.bb, "新建、改建建筑物、构筑物或者新栽种植物的", "", "妨碍行车瞭望", "侵入轨道交通线路限界"⟩
theorem rule_74c873796ae2_26 (e) :
    evaluate check_74c873796ae2_26 e = .opposed ↔ Violated check_74c873796ae2_26 e :=
  conflict_iff _ _
example : tests check_74c873796ae2_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第三十四条（节选）　需要对运营计划做调整的，应当报告轨道交通网络管理机构；
分句条件义务
-/
def check_74c873796ae2_34 : Branch := ⟨.d, "需要对运营计划做调整的", "", "报告轨道交通网络管理机构", ""⟩
theorem rule_74c873796ae2_34 (e) :
    evaluate check_74c873796ae2_34 e = .opposed ↔ Violated check_74c873796ae2_34 e :=
  conflict_iff _ _
example : tests check_74c873796ae2_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第四十八条（节选）　轨道交通发生自然灾害、事故灾难、社会安全事件等突发事件时，市交通行政主管部门、轨道交通网络管理机构、运营单位应当及时启动应急预案，并按照应急预案规定的级别、职责、措施、程序开展救援工作。
条件下的两项义务
-/
def check_74c873796ae2_48 : Branch := ⟨.dd, "轨道交通发生自然灾害、事故灾难、社会安全事件等突发事件时", "市交通行政主管部门、轨道交通网络管理机构、运营单位", "及时启动应急预案", "按照应急预案规定的级别、职责、措施、程序开展救援工作"⟩
theorem rule_74c873796ae2_48 (e) :
    evaluate check_74c873796ae2_48 e = .opposed ↔ Violated check_74c873796ae2_48 e :=
  conflict_iff _ _
example : tests check_74c873796ae2_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第四十九条（节选）　造成乘客大量积压的，市交通行政主管部门应当及时协调增加其他客运运力。
分句条件义务
-/
def check_74c873796ae2_49 : Branch := ⟨.d, "造成乘客大量积压的", "市交通行政主管部门", "及时协调增加其他客运运力", ""⟩
theorem rule_74c873796ae2_49 (e) :
    evaluate check_74c873796ae2_49 e = .opposed ↔ Violated check_74c873796ae2_49 e :=
  conflict_iff _ _
example : tests check_74c873796ae2_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第四条（节选）　从事道路运输经营以及道路运输相关业务的，应当依法经营、诚实守信、公平竞争，为服务对象提供安全、便捷的服务。
分句条件义务
-/
def check_80728dd05c7f_4 : Branch := ⟨.d, "从事道路运输经营以及道路运输相关业务的", "", "依法经营、诚实守信、公平竞争，为服务对象提供安全、便捷的服务", ""⟩
theorem rule_80728dd05c7f_4 (e) :
    evaluate check_80728dd05c7f_4 e = .opposed ↔ Violated check_80728dd05c7f_4 e :=
  conflict_iff _ _
example : tests check_80728dd05c7f_4 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第十四条（节选）　道路运输车辆运输旅客的，不得超过核定的人数，不得违反规定载货；
条件下的两项禁止
-/
def check_80728dd05c7f_14 : Branch := ⟨.bb, "道路运输车辆运输旅客的", "", "超过核定的人数", "违反规定载货"⟩
theorem rule_80728dd05c7f_14 (e) :
    evaluate check_80728dd05c7f_14 e = .opposed ↔ Violated check_80728dd05c7f_14 e :=
  conflict_iff _ _
example : tests check_80728dd05c7f_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第十七条（节选）　道路运输管理机构接到举报后，应当及时调查处理，并将处理结果告知举报人。
条件下的两项义务
-/
def check_80728dd05c7f_17 : Branch := ⟨.dd, "道路运输管理机构接到举报后", "", "及时调查处理", "将处理结果告知举报人"⟩
theorem rule_80728dd05c7f_17 (e) :
    evaluate check_80728dd05c7f_17 e = .opposed ↔ Violated check_80728dd05c7f_17 e :=
  conflict_iff _ _
example : tests check_80728dd05c7f_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第二十九条（节选）　外省市货运经营者驻京从事道路货物运输的，应当按照国家和本市有关规定向经营所在地的道路运输管理机构备案，并接受备案机构的监督管理。
条件下的两项义务
-/
def check_80728dd05c7f_29 : Branch := ⟨.dd, "外省市货运经营者驻京从事道路货物运输的", "", "按照国家和本市有关规定向经营所在地的道路运输管理机构备案", "接受备案机构的监督管理"⟩
theorem rule_80728dd05c7f_29 (e) :
    evaluate check_80728dd05c7f_29 e = .opposed ↔ Violated check_80728dd05c7f_29 e :=
  conflict_iff _ _
example : tests check_80728dd05c7f_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第十五条（节选）　在长城保护范围和建设控制地带内进行建设工程的，应当开展相关文物影响评估，并依法对工程范围内有可能埋藏文物的地方进行考古调查、勘探。
条件下的两项义务
-/
def check_d89de885c8e2_15 : Branch := ⟨.dd, "在长城保护范围和建设控制地带内进行建设工程的", "", "开展相关文物影响评估", "依法对工程范围内有可能埋藏文物的地方进行考古调查、勘探"⟩
theorem rule_d89de885c8e2_15 (e) :
    evaluate check_d89de885c8e2_15 e = .opposed ↔ Violated check_d89de885c8e2_15 e :=
  conflict_iff _ _
example : tests check_d89de885c8e2_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第二十条（节选）　长城点段已经损毁的，应当严格实施遗址保护，不得在原址重建。
条件下的义务与禁止
-/
def check_d89de885c8e2_20 : Branch := ⟨.db, "长城点段已经损毁的", "", "严格实施遗址保护", "在原址重建"⟩
theorem rule_d89de885c8e2_20 (e) :
    evaluate check_d89de885c8e2_20 e = .opposed ↔ Violated check_d89de885c8e2_20 e :=
  conflict_iff _ _
example : tests check_d89de885c8e2_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第二十三条（节选）　患者被送达院内医疗急救机构后，急救人员应当与接诊医生、护士交接患者病情、初步诊疗及用药情况等信息，并按照规定填写、保存病情交接单。
条件下的两项义务
-/
def check_07bdbb0617bb_23 : Branch := ⟨.dd, "患者被送达院内医疗急救机构后", "急救人员", "与接诊医生、护士交接患者病情、初步诊疗及用药情况等信息", "按照规定填写、保存病情交接单"⟩
theorem rule_07bdbb0617bb_23 (e) :
    evaluate check_07bdbb0617bb_23 e = .opposed ↔ Violated check_07bdbb0617bb_23 e :=
  conflict_iff _ _
example : tests check_07bdbb0617bb_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第二十八条（节选）　任何单位和个人不得违反规定擅自配置、使用院前救护车提供院前医疗急救服务，不得设置、使用标志灯具、警报器。
两项禁止
-/
def check_07bdbb0617bb_28 : Branch := ⟨.bb, "", "任何单位和个人", "违反规定擅自配置、使用院前救护车提供院前医疗急救服务", "设置、使用标志灯具、警报器"⟩
theorem rule_07bdbb0617bb_28 (e) :
    evaluate check_07bdbb0617bb_28 e = .opposed ↔ Violated check_07bdbb0617bb_28 e :=
  conflict_iff _ _
example : tests check_07bdbb0617bb_28 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第三十三条（节选）　未经考核合格的，不得聘用。
分句条件禁止
-/
def check_07bdbb0617bb_33 : Branch := ⟨.b, "未经考核合格的", "", "聘用", ""⟩
theorem rule_07bdbb0617bb_33 (e) :
    evaluate check_07bdbb0617bb_33 e = .opposed ↔ Violated check_07bdbb0617bb_33 e :=
  conflict_iff _ _
example : tests check_07bdbb0617bb_33 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第五十二条（节选）　造成损害的，应当承担赔偿责任。
分句条件义务
-/
def check_6c4a53bd9021_52 : Branch := ⟨.d, "造成损害的", "", "承担赔偿责任", ""⟩
theorem rule_6c4a53bd9021_52 (e) :
    evaluate check_6c4a53bd9021_52 e = .opposed ↔ Violated check_6c4a53bd9021_52 e :=
  conflict_iff _ _
example : tests check_6c4a53bd9021_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第五十三条（节选）　给职工一方协商代表造成损害的，应当承担赔偿责任。
分句条件义务
-/
def check_6c4a53bd9021_53 : Branch := ⟨.d, "给职工一方协商代表造成损害的", "", "承担赔偿责任", ""⟩
theorem rule_6c4a53bd9021_53 (e) :
    evaluate check_6c4a53bd9021_53 e = .opposed ↔ Violated check_6c4a53bd9021_53 e :=
  conflict_iff _ _
example : tests check_6c4a53bd9021_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第五十五条（节选）　给另一方造成损失的，应当按照法律、法规、规章的规定和集体合同的约定承担相应责任。
分句条件义务
-/
def check_6c4a53bd9021_55 : Branch := ⟨.d, "给另一方造成损失的", "", "按照法律、法规、规章的规定和集体合同的约定承担相应责任", ""⟩
theorem rule_6c4a53bd9021_55 (e) :
    evaluate check_6c4a53bd9021_55 e = .opposed ↔ Violated check_6c4a53bd9021_55 e :=
  conflict_iff _ _
example : tests check_6c4a53bd9021_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第二十七条（节选）　在允许自行车骑行的绿道上行驶的，应当遵守限速和停放规定，不得扶身并行、互相追逐或者曲折竞驶。
条件下的义务与禁止
-/
def check_3b6d4c5db074_27 : Branch := ⟨.db, "在允许自行车骑行的绿道上行驶的", "", "遵守限速和停放规定", "扶身并行、互相追逐或者曲折竞驶"⟩
theorem rule_3b6d4c5db074_27 (e) :
    evaluate check_3b6d4c5db074_27 e = .opposed ↔ Violated check_3b6d4c5db074_27 e :=
  conflict_iff _ _
example : tests check_3b6d4c5db074_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第三十九条（节选）　承租人申请退还押金时，应当及时退还。
分句条件义务
-/
def check_3b6d4c5db074_39 : Branch := ⟨.d, "承租人申请退还押金时", "", "及时退还", ""⟩
theorem rule_3b6d4c5db074_39 (e) :
    evaluate check_3b6d4c5db074_39 e = .opposed ↔ Violated check_3b6d4c5db074_39 e :=
  conflict_iff _ _
example : tests check_3b6d4c5db074_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第二十六条（节选）　经评估发现代表性传承人不履行义务的，文化和旅游主管部门应当予以提示；
分句条件义务
-/
def check_b5d83e6244aa_26 : Branch := ⟨.d, "经评估发现代表性传承人不履行义务的", "文化和旅游主管部门", "予以提示", ""⟩
theorem rule_b5d83e6244aa_26 (e) :
    evaluate check_b5d83e6244aa_26 e = .opposed ↔ Violated check_b5d83e6244aa_26 e :=
  conflict_iff _ _
example : tests check_b5d83e6244aa_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb
原文节选
第十三条（节选）　不能按期投入资本或者动工建设的，应当提前申请批准延期；
分句条件义务
-/
def check_a4db9d566f2a_13 : Branch := ⟨.d, "不能按期投入资本或者动工建设的", "", "提前申请批准延期", ""⟩
theorem rule_a4db9d566f2a_13 (e) :
    evaluate check_a4db9d566f2a_13 e = .opposed ↔ Violated check_a4db9d566f2a_13 e :=
  conflict_iff _ _
example : tests check_a4db9d566f2a_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
