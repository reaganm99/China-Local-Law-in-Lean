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

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第三十七条（节选）　农贸市场开办者发现场内经营者有违反法律、法规规定行为的，应当予以劝阻；
分句条件义务
-/
def check_738bdd90df0a_37 : Branch := ⟨.d, "农贸市场开办者发现场内经营者有违反法律、法规规定行为的", "", "予以劝阻", ""⟩
theorem rule_738bdd90df0a_37 (e) :
    evaluate check_738bdd90df0a_37 e = .opposed ↔ Violated check_738bdd90df0a_37 e :=
  conflict_iff _ _
example : tests check_738bdd90df0a_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第十一条（节选）　不提请常务委员会会议审议的，应当向常务委员会会议报告或者向提议案人说明。
分句条件义务
-/
def check_07f4f70e32f7_11 : Branch := ⟨.d, "不提请常务委员会会议审议的", "", "向常务委员会会议报告或者向提议案人说明", ""⟩
theorem rule_07f4f70e32f7_11 (e) :
    evaluate check_07f4f70e32f7_11 e = .opposed ↔ Violated check_07f4f70e32f7_11 e :=
  conflict_iff _ _
example : tests check_07f4f70e32f7_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第三十五条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_07f4f70e32f7_35 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_07f4f70e32f7_35 (e) :
    evaluate check_07f4f70e32f7_35 e = .opposed ↔ Violated check_07f4f70e32f7_35 e :=
  conflict_iff _ _
example : tests check_07f4f70e32f7_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第二十二条（节选）　咨询人要求提供相关书面材料的，应当提供；
分句条件义务
-/
def check_f9422a839238_22 : Branch := ⟨.d, "咨询人要求提供相关书面材料的", "", "提供", ""⟩
theorem rule_f9422a839238_22 (e) :
    evaluate check_f9422a839238_22 e = .opposed ↔ Violated check_f9422a839238_22 e :=
  conflict_iff _ _
example : tests check_f9422a839238_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c976860fa5
原文节选
第十二条（节选）　为修缮古建筑、文物保护单位等特殊建筑物需要使用的，应当将使用情况报市新型墙体材料主管部门备案。
分句条件义务
-/
def check_7bbd16edca40_12 : Branch := ⟨.d, "为修缮古建筑、文物保护单位等特殊建筑物需要使用的", "", "将使用情况报市新型墙体材料主管部门备案", ""⟩
theorem rule_7bbd16edca40_12 (e) :
    evaluate check_7bbd16edca40_12 e = .opposed ↔ Violated check_7bbd16edca40_12 e :=
  conflict_iff _ _
example : tests check_7bbd16edca40_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第二十三条（节选）　携带未在本市登记的其他犬只进入本市重点管理区的，应当持有犬只免疫证明；
分句条件义务
-/
def check_9646b249413f_23 : Branch := ⟨.d, "携带未在本市登记的其他犬只进入本市重点管理区的", "", "持有犬只免疫证明", ""⟩
theorem rule_9646b249413f_23 (e) :
    evaluate check_9646b249413f_23 e = .opposed ↔ Violated check_9646b249413f_23 e :=
  conflict_iff _ _
example : tests check_9646b249413f_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第三十七条（节选）　养犬人领回其犬只的，应当依法承担在犬只收容场所发生的饲养等相应费用；
分句条件义务
-/
def check_9646b249413f_37 : Branch := ⟨.d, "养犬人领回其犬只的", "", "依法承担在犬只收容场所发生的饲养等相应费用", ""⟩
theorem rule_9646b249413f_37 (e) :
    evaluate check_9646b249413f_37 e = .opposed ↔ Violated check_9646b249413f_37 e :=
  conflict_iff _ _
example : tests check_9646b249413f_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第四十一条（节选）　犬只诊疗机构应当依法对死亡犬只或者摘除的犬只组织、器官及诊疗、整容的废弃物进行无害化处理或者送至指定的无害化处理场所处理，不得随意抛弃。
义务与禁止
-/
def check_9646b249413f_41 : Branch := ⟨.db, "", "犬只诊疗机构", "依法对死亡犬只或者摘除的犬只组织、器官及诊疗、整容的废弃物进行无害化处理或者送至指定的无害化处理场所处理", "随意抛弃"⟩
theorem rule_9646b249413f_41 (e) :
    evaluate check_9646b249413f_41 e = .opposed ↔ Violated check_9646b249413f_41 e :=
  conflict_iff _ _
example : tests check_9646b249413f_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文节选
第三十条（节选）　对于违法行为不属本部门管理权限的，进贤县水行政主管部门应当及时移送有管理权限的部门处理；
分句条件义务
-/
def check_ec0337586ab5_30 : Branch := ⟨.d, "对于违法行为不属本部门管理权限的", "进贤县水行政主管部门", "及时移送有管理权限的部门处理", ""⟩
theorem rule_ec0337586ab5_30 (e) :
    evaluate check_ec0337586ab5_30 e = .opposed ↔ Violated check_ec0337586ab5_30 e :=
  conflict_iff _ _
example : tests check_ec0337586ab5_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0169498714a3
原文节选
第十一条（节选）　城乡规划主管部门在核发建设工程规划许可证或者乡村建设规划许可证时，应当告知城建档案馆，并向建设单位发送建设工程档案告知书。
条件下的两项义务
-/
def check_0749bcf5a78d_11 : Branch := ⟨.dd, "城乡规划主管部门在核发建设工程规划许可证或者乡村建设规划许可证时", "", "告知城建档案馆", "向建设单位发送建设工程档案告知书"⟩
theorem rule_0749bcf5a78d_11 (e) :
    evaluate check_0749bcf5a78d_11 e = .opposed ↔ Violated check_0749bcf5a78d_11 e :=
  conflict_iff _ _
example : tests check_0749bcf5a78d_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第五条（节选）　市、县城乡规划主管部门在乡、镇设立派出机构的，乡、镇人民政府应当会同其做好城乡规划的管理工作。
分句条件义务
-/
def check_452da1ed019b_5 : Branch := ⟨.d, "市、县城乡规划主管部门在乡、镇设立派出机构的", "乡、镇人民政府", "会同其做好城乡规划的管理工作", ""⟩
theorem rule_452da1ed019b_5 (e) :
    evaluate check_452da1ed019b_5 e = .opposed ↔ Violated check_452da1ed019b_5 e :=
  conflict_iff _ _
example : tests check_452da1ed019b_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第十三条（节选）　给当事人造成损失的，应当依法给予赔偿。
分句条件义务
-/
def check_452da1ed019b_13 : Branch := ⟨.d, "给当事人造成损失的", "", "依法给予赔偿", ""⟩
theorem rule_452da1ed019b_13 (e) :
    evaluate check_452da1ed019b_13 e = .opposed ↔ Violated check_452da1ed019b_13 e :=
  conflict_iff _ _
example : tests check_452da1ed019b_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第十八条（节选）　确需修改的，城乡规划主管部门应当采取听证会等形式听取利害关系人的意见；
分句条件义务
-/
def check_452da1ed019b_18 : Branch := ⟨.d, "确需修改的", "城乡规划主管部门", "采取听证会等形式听取利害关系人的意见", ""⟩
theorem rule_452da1ed019b_18 (e) :
    evaluate check_452da1ed019b_18 e = .opposed ↔ Violated check_452da1ed019b_18 e :=
  conflict_iff _ _
example : tests check_452da1ed019b_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第二十八条（节选）　在乡、村庄规划区内进行乡镇企业、乡村公共设施、公益事业建设和村民住宅建设的，应当向乡、镇人民政府提出申请，乡、镇人民政府报市、县城乡规划主管部门或者按照有关规定受市、县城乡规划主管部门委托核发乡村建设规划许可证。
分句条件义务
-/
def check_452da1ed019b_28 : Branch := ⟨.d, "在乡、村庄规划区内进行乡镇企业、乡村公共设施、公益事业建设和村民住宅建设的", "", "向乡、镇人民政府提出申请，乡、镇人民政府报市、县城乡规划主管部门或者按照有关规定受市、县城乡规划主管部门委托核发乡村建设规划许可证", ""⟩
theorem rule_452da1ed019b_28 (e) :
    evaluate check_452da1ed019b_28 e = .opposed ↔ Violated check_452da1ed019b_28 e :=
  conflict_iff _ _
example : tests check_452da1ed019b_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第三十三条（节选）　被监督检查的单位和人员应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_452da1ed019b_33 : Branch := ⟨.db, "", "被监督检查的单位和人员", "予以配合", "妨碍和阻挠依法进行的监督检查活动"⟩
theorem rule_452da1ed019b_33 (e) :
    evaluate check_452da1ed019b_33 e = .opposed ↔ Violated check_452da1ed019b_33 e :=
  conflict_iff _ _
example : tests check_452da1ed019b_33 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第三十六条（节选）　在城市、镇规划区内的，应当配合市城市管理行政执法部门或者县城乡规划主管部门依法查处。
分句条件义务
-/
def check_452da1ed019b_36 : Branch := ⟨.d, "在城市、镇规划区内的", "", "配合市城市管理行政执法部门或者县城乡规划主管部门依法查处", ""⟩
theorem rule_452da1ed019b_36 (e) :
    evaluate check_452da1ed019b_36 e = .opposed ↔ Violated check_452da1ed019b_36 e :=
  conflict_iff _ _
example : tests check_452da1ed019b_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市城市中小学校用地保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df6dce50d5c
原文节选
第七条（节选）　新住宅区开发和旧城区成片改造时，市人民政府应当对中小学校用地统筹安排，并组织建设。
条件下的两项义务
-/
def check_df496f307854_7 : Branch := ⟨.dd, "新住宅区开发和旧城区成片改造时", "市人民政府", "对中小学校用地统筹安排", "组织建设"⟩
theorem rule_df496f307854_7 (e) :
    evaluate check_df496f307854_7 e = .opposed ↔ Violated check_df496f307854_7 e :=
  conflict_iff _ _
example : tests check_df496f307854_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第十三条（节选）　城市公共供水能够满足用水需要的，用水单位不得自建设施供水；
分句条件禁止
-/
def check_76fc65901529_13 : Branch := ⟨.b, "城市公共供水能够满足用水需要的", "用水单位", "自建设施供水", ""⟩
theorem rule_76fc65901529_13 (e) :
    evaluate check_76fc65901529_13 e = .opposed ↔ Violated check_76fc65901529_13 e :=
  conflict_iff _ _
example : tests check_76fc65901529_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第十六条（节选）　城市供水企业维修城市供水设施影响市政、园林等设施的，应当按照规定向有关行政管理部门办理手续；
分句条件义务
-/
def check_76fc65901529_16 : Branch := ⟨.d, "城市供水企业维修城市供水设施影响市政、园林等设施的", "", "按照规定向有关行政管理部门办理手续", ""⟩
theorem rule_76fc65901529_16 (e) :
    evaluate check_76fc65901529_16 e = .opposed ↔ Violated check_76fc65901529_16 e :=
  conflict_iff _ _
example : tests check_76fc65901529_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第十九条（节选）　因城市建设确需改装、拆除或者迁移城市公共供水设施的，建设单位应当报经城乡规划主管部门、城市供水和节约用水主管部门批准，并与城市公共供水企业商定相应的补救措施；
条件下的两项义务
-/
def check_76fc65901529_19 : Branch := ⟨.dd, "因城市建设确需改装、拆除或者迁移城市公共供水设施的", "建设单位", "报经城乡规划主管部门、城市供水和节约用水主管部门批准", "与城市公共供水企业商定相应的补救措施"⟩
theorem rule_76fc65901529_19 (e) :
    evaluate check_76fc65901529_19 e = .opposed ↔ Violated check_76fc65901529_19 e :=
  conflict_iff _ _
example : tests check_76fc65901529_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第十五条（节选）　确实无法避免的，应当避开行车轮迹线。
分句条件义务
-/
def check_34d68d0bc6cb_15 : Branch := ⟨.d, "确实无法避免的", "", "避开行车轮迹线", ""⟩
theorem rule_34d68d0bc6cb_15 (e) :
    evaluate check_34d68d0bc6cb_15 e = .opposed ↔ Violated check_34d68d0bc6cb_15 e :=
  conflict_iff _ _
example : tests check_34d68d0bc6cb_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第三十七条（节选）　发生地下管线事故后，管线单位应当按照应急预案组织抢修，并及时报告相关地下管线行业主管部门、城市管理主管部门和应急管理主管部门。
条件下的两项义务
-/
def check_34d68d0bc6cb_37 : Branch := ⟨.dd, "发生地下管线事故后", "管线单位", "按照应急预案组织抢修", "及时报告相关地下管线行业主管部门、城市管理主管部门和应急管理主管部门"⟩
theorem rule_34d68d0bc6cb_37 (e) :
    evaluate check_34d68d0bc6cb_37 e = .opposed ↔ Violated check_34d68d0bc6cb_37 e :=
  conflict_iff _ _
example : tests check_34d68d0bc6cb_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第八条（节选）　一切单位和个人应当尊重市容和环境卫生工作人员的劳动，不得阻碍市容和环境卫生工作人员依法执行职务。
义务与禁止
-/
def check_839286ba6fc9_8 : Branch := ⟨.db, "", "一切单位和个人", "尊重市容和环境卫生工作人员的劳动", "阻碍市容和环境卫生工作人员依法执行职务"⟩
theorem rule_839286ba6fc9_8 (e) :
    evaluate check_839286ba6fc9_8 e = .opposed ↔ Violated check_839286ba6fc9_8 e :=
  conflict_iff _ _
example : tests check_839286ba6fc9_8 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第十六条（节选）　工程竣工后，应当及时清理和平整场地。
分句条件义务
-/
def check_839286ba6fc9_16 : Branch := ⟨.d, "工程竣工后", "", "及时清理和平整场地", ""⟩
theorem rule_839286ba6fc9_16 (e) :
    evaluate check_839286ba6fc9_16 e = .opposed ↔ Violated check_839286ba6fc9_16 e :=
  conflict_iff _ _
example : tests check_839286ba6fc9_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第八条（节选）　城市管理主管部门和有关部门收到投诉、举报后，应当及时处理，并将处理结果反馈投诉、举报人。
条件下的两项义务
-/
def check_d6e0ab594e11_8 : Branch := ⟨.dd, "城市管理主管部门和有关部门收到投诉、举报后", "", "及时处理", "将处理结果反馈投诉、举报人"⟩
theorem rule_d6e0ab594e11_8 (e) :
    evaluate check_d6e0ab594e11_8 e = .opposed ↔ Violated check_d6e0ab594e11_8 e :=
  conflict_iff _ _
example : tests check_d6e0ab594e11_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第二十四条（节选）　设置大型户外广告的，应当依法向市城市管理主管部门申请办理许可手续；
分句条件义务
-/
def check_9618c25b6bd6_24 : Branch := ⟨.d, "设置大型户外广告的", "", "依法向市城市管理主管部门申请办理许可手续", ""⟩
theorem rule_9618c25b6bd6_24 (e) :
    evaluate check_9618c25b6bd6_24 e = .opposed ↔ Violated check_9618c25b6bd6_24 e :=
  conflict_iff _ _
example : tests check_9618c25b6bd6_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第二十七条（节选）　临街店面经营者应当在规定的经营场所内经营，不得超出经营场所门窗、外墙进行店外经营、作业、堆放货物或者展示商品。
义务与禁止
-/
def check_9618c25b6bd6_27 : Branch := ⟨.db, "", "临街店面经营者", "在规定的经营场所内经营", "超出经营场所门窗、外墙进行店外经营、作业、堆放货物或者展示商品"⟩
theorem rule_9618c25b6bd6_27 (e) :
    evaluate check_9618c25b6bd6_27 e = .opposed ↔ Violated check_9618c25b6bd6_27 e :=
  conflict_iff _ _
example : tests check_9618c25b6bd6_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第二十九条（节选）　从事餐厨垃圾收集、运输、处置活动的，应当依法向城市管理主管部门申请办理许可手续；
分句条件义务
-/
def check_9618c25b6bd6_29 : Branch := ⟨.d, "从事餐厨垃圾收集、运输、处置活动的", "", "依法向城市管理主管部门申请办理许可手续", ""⟩
theorem rule_9618c25b6bd6_29 (e) :
    evaluate check_9618c25b6bd6_29 e = .opposed ↔ Violated check_9618c25b6bd6_29 e :=
  conflict_iff _ _
example : tests check_9618c25b6bd6_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第三十条（节选）　未取得许可的，不得从事建筑垃圾运输活动。
分句条件禁止
-/
def check_9618c25b6bd6_30 : Branch := ⟨.b, "未取得许可的", "", "从事建筑垃圾运输活动", ""⟩
theorem rule_9618c25b6bd6_30 (e) :
    evaluate check_9618c25b6bd6_30 e = .opposed ↔ Violated check_9618c25b6bd6_30 e :=
  conflict_iff _ _
example : tests check_9618c25b6bd6_30 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第四十条（节选）　有固定经营场所的，应当安装油烟净化装置，并不得向城市排水设施排放油烟。
条件下的义务与禁止
-/
def check_9618c25b6bd6_40 : Branch := ⟨.db, "有固定经营场所的", "", "安装油烟净化装置", "向城市排水设施排放油烟"⟩
theorem rule_9618c25b6bd6_40 (e) :
    evaluate check_9618c25b6bd6_40 e = .opposed ↔ Violated check_9618c25b6bd6_40 e :=
  conflict_iff _ _
example : tests check_9618c25b6bd6_40 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第五十四条（节选）　接到举报、投诉后，应当及时处理，并将处理结果反馈举报、投诉人。
条件下的两项义务
-/
def check_9618c25b6bd6_54 : Branch := ⟨.dd, "接到举报、投诉后", "", "及时处理", "将处理结果反馈举报、投诉人"⟩
theorem rule_9618c25b6bd6_54 (e) :
    evaluate check_9618c25b6bd6_54 e = .opposed ↔ Violated check_9618c25b6bd6_54 e :=
  conflict_iff _ _
example : tests check_9618c25b6bd6_54 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第十三条（节选）　城市道路工程竣工后，建设单位应当依法组织竣工验收；
分句条件义务
-/
def check_40c423ded152_13 : Branch := ⟨.d, "城市道路工程竣工后", "建设单位", "依法组织竣工验收", ""⟩
theorem rule_40c423ded152_13 (e) :
    evaluate check_40c423ded152_13 e = .opposed ↔ Violated check_40c423ded152_13 e :=
  conflict_iff _ _
example : tests check_40c423ded152_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第二十五条（节选）　确需挖掘的，应当报经市人民政府批准。
分句条件义务
-/
def check_40c423ded152_25 : Branch := ⟨.d, "确需挖掘的", "", "报经市人民政府批准", ""⟩
theorem rule_40c423ded152_25 (e) :
    evaluate check_40c423ded152_25 e = .opposed ↔ Violated check_40c423ded152_25 e :=
  conflict_iff _ _
example : tests check_40c423ded152_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第二十九条（节选）　任何单位和个人不得擅自设置机动车临时停车泊位，不得擅自改变机动车临时停车泊位用途。
两项禁止
-/
def check_40c423ded152_29 : Branch := ⟨.bb, "", "任何单位和个人", "擅自设置机动车临时停车泊位", "擅自改变机动车临时停车泊位用途"⟩
theorem rule_40c423ded152_29 (e) :
    evaluate check_40c423ded152_29 e = .opposed ↔ Violated check_40c423ded152_29 e :=
  conflict_iff _ _
example : tests check_40c423ded152_29 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南昌市实施《中华人民共和国集会游行示威法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e
原文节选
第十一条（节选）　在决定许可后依法需要变更时间、地点、路线的，应当将变更事项通知书及时送达集会、游行、示威负责人。
分句条件义务
-/
def check_372f3d8903c5_11 : Branch := ⟨.d, "在决定许可后依法需要变更时间、地点、路线的", "", "将变更事项通知书及时送达集会、游行、示威负责人", ""⟩
theorem rule_372f3d8903c5_11 (e) :
    evaluate check_372f3d8903c5_11 e = .opposed ↔ Violated check_372f3d8903c5_11 e :=
  conflict_iff _ _
example : tests check_372f3d8903c5_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第十一条（节选）　市、县人民政府自然资源主管部门对新建小区和老旧小区改造项目进行规划验线和规划条件核实时，应当以控制性详细规划中纳入的居家养老服务设施专项规划的主要内容为依据，并对规划的实施进行监督。
条件下的两项义务
-/
def check_4883b5fc2504_11 : Branch := ⟨.dd, "市、县人民政府自然资源主管部门对新建小区和老旧小区改造项目进行规划验线和规划条件核实时", "", "以控制性详细规划中纳入的居家养老服务设施专项规划的主要内容为依据", "对规划的实施进行监督"⟩
theorem rule_4883b5fc2504_11 (e) :
    evaluate check_4883b5fc2504_11 e = .opposed ↔ Violated check_4883b5fc2504_11 e :=
  conflict_iff _ _
example : tests check_4883b5fc2504_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市工业园区环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d
原文节选
第十条（节选）　补办的环境影响评价与现有工业园区的发展结论不符的，工业园区管理机构应当对工业园区规划与建设予以调整；
分句条件义务
-/
def check_6c695ef1562d_10 : Branch := ⟨.d, "补办的环境影响评价与现有工业园区的发展结论不符的", "工业园区管理机构", "对工业园区规划与建设予以调整", ""⟩
theorem rule_6c695ef1562d_10 (e) :
    evaluate check_6c695ef1562d_10 e = .opposed ↔ Violated check_6c695ef1562d_10 e :=
  conflict_iff _ _
example : tests check_6c695ef1562d_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市工业节约能源监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
原文节选
第五条（节选）　对投诉、举报属实的，应当给予奖励。
分句条件义务
-/
def check_91690f3dd64b_5 : Branch := ⟨.d, "对投诉、举报属实的", "", "给予奖励", ""⟩
theorem rule_91690f3dd64b_5 (e) :
    evaluate check_91690f3dd64b_5 e = .opposed ↔ Violated check_91690f3dd64b_5 e :=
  conflict_iff _ _
example : tests check_91690f3dd64b_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市工业节约能源监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
原文节选
第十三条（节选）　拒绝签字或者盖章的，节能监察人员应当在监察笔录中如实注明。
分句条件义务
-/
def check_91690f3dd64b_13 : Branch := ⟨.d, "拒绝签字或者盖章的", "节能监察人员", "在监察笔录中如实注明", ""⟩
theorem rule_91690f3dd64b_13 (e) :
    evaluate check_91690f3dd64b_13 e = .opposed ↔ Violated check_91690f3dd64b_13 e :=
  conflict_iff _ _
example : tests check_91690f3dd64b_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文节选
第三十条（节选）　对工会劳动法律监督员造成损失的，应当依法予以赔偿。
分句条件义务
-/
def check_e02a24ca1f51_30 : Branch := ⟨.d, "对工会劳动法律监督员造成损失的", "", "依法予以赔偿", ""⟩
theorem rule_e02a24ca1f51_30 (e) :
    evaluate check_e02a24ca1f51_30 e = .opposed ↔ Violated check_e02a24ca1f51_30 e :=
  conflict_iff _ _
example : tests check_e02a24ca1f51_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第十条（节选）　实行建设工程总承包的，总承包单位应当具备相应的资质，并建立与工程总承包业务相适应的项目管理体系。
条件下的两项义务
-/
def check_dd59a274bea0_10 : Branch := ⟨.dd, "实行建设工程总承包的", "总承包单位", "具备相应的资质", "建立与工程总承包业务相适应的项目管理体系"⟩
theorem rule_dd59a274bea0_10 (e) :
    evaluate check_dd59a274bea0_10 e = .opposed ↔ Violated check_dd59a274bea0_10 e :=
  conflict_iff _ _
example : tests check_dd59a274bea0_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第十三条（节选）　合同变更的，建设单位应当在变更后七个工作日内，将变更情况报送原备案部门备案。
分句条件义务
-/
def check_dd59a274bea0_13 : Branch := ⟨.d, "合同变更的", "建设单位", "在变更后七个工作日内，将变更情况报送原备案部门备案", ""⟩
theorem rule_dd59a274bea0_13 (e) :
    evaluate check_dd59a274bea0_13 e = .opposed ↔ Violated check_dd59a274bea0_13 e :=
  conflict_iff _ _
example : tests check_dd59a274bea0_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第十四条（节选）　全部使用国有资金投资或者国有资金投资为主的建设工程招标的，应当设有最高投标限价；
分句条件义务
-/
def check_dd59a274bea0_14 : Branch := ⟨.d, "全部使用国有资金投资或者国有资金投资为主的建设工程招标的", "", "设有最高投标限价", ""⟩
theorem rule_dd59a274bea0_14 (e) :
    evaluate check_dd59a274bea0_14 e = .opposed ↔ Violated check_dd59a274bea0_14 e :=
  conflict_iff _ _
example : tests check_dd59a274bea0_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第二十四条（节选）　施工单位需要调整施工现场专业人员的，应当征得建设单位同意，并告知建设主管部门。
条件下的两项义务
-/
def check_dd59a274bea0_24 : Branch := ⟨.dd, "施工单位需要调整施工现场专业人员的", "", "征得建设单位同意", "告知建设主管部门"⟩
theorem rule_dd59a274bea0_24 (e) :
    evaluate check_dd59a274bea0_24 e = .opposed ↔ Violated check_dd59a274bea0_24 e :=
  conflict_iff _ _
example : tests check_dd59a274bea0_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第二十五条（节选）　不符合民用建筑节能强制性标准、绿色建筑评价标准的，不得出具竣工验收合格报告，不得交付使用。
条件下的两项禁止
-/
def check_dd59a274bea0_25 : Branch := ⟨.bb, "不符合民用建筑节能强制性标准、绿色建筑评价标准的", "", "出具竣工验收合格报告", "交付使用"⟩
theorem rule_dd59a274bea0_25 (e) :
    evaluate check_dd59a274bea0_25 e = .opposed ↔ Violated check_dd59a274bea0_25 e :=
  conflict_iff _ _
example : tests check_dd59a274bea0_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第二十六条（节选）　工程竣工验收合格后，建设单位应当在建筑物明显部位设置永久性质量责任标牌，载明建设、勘察、设计、施工、监理单位的单位名称和项目负责人姓名。
分句条件义务
-/
def check_dd59a274bea0_26 : Branch := ⟨.d, "工程竣工验收合格后", "建设单位", "在建筑物明显部位设置永久性质量责任标牌，载明建设、勘察、设计、施工、监理单位的单位名称和项目负责人姓名", ""⟩
theorem rule_dd59a274bea0_26 (e) :
    evaluate check_dd59a274bea0_26 e = .opposed ↔ Violated check_dd59a274bea0_26 e :=
  conflict_iff _ _
example : tests check_dd59a274bea0_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第十三条（节选）　房屋建筑工程交付时，建设单位应当向受让人提交房屋质量保证书、房屋使用说明书，明确告知受让人房屋的基本情况、承重结构、性能指标、设计使用年限、使用与维护保养要求、保修范围和期限等事项。
分句条件义务
-/
def check_b95c3b1f5bf4_13 : Branch := ⟨.d, "房屋建筑工程交付时", "建设单位", "向受让人提交房屋质量保证书、房屋使用说明书，明确告知受让人房屋的基本情况、承重结构、性能指标、设计使用年限、使用与维护保养要求、保修范围和期限等事项", ""⟩
theorem rule_b95c3b1f5bf4_13 (e) :
    evaluate check_b95c3b1f5bf4_13 e = .opposed ↔ Violated check_b95c3b1f5bf4_13 e :=
  conflict_iff _ _
example : tests check_b95c3b1f5bf4_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第十五条（节选）　没有设计方案的，不得施工。
分句条件禁止
-/
def check_b95c3b1f5bf4_15 : Branch := ⟨.b, "没有设计方案的", "", "施工", ""⟩
theorem rule_b95c3b1f5bf4_15 (e) :
    evaluate check_b95c3b1f5bf4_15 e = .opposed ↔ Violated check_b95c3b1f5bf4_15 e :=
  conflict_iff _ _
example : tests check_b95c3b1f5bf4_15 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第十八条（节选）　建筑幕墙工程自竣工验收交付使用后，房屋使用安全责任人应当至少每十年进行一次安全性检测；
分句条件义务
-/
def check_b95c3b1f5bf4_18 : Branch := ⟨.d, "建筑幕墙工程自竣工验收交付使用后", "房屋使用安全责任人", "至少每十年进行一次安全性检测", ""⟩
theorem rule_b95c3b1f5bf4_18 (e) :
    evaluate check_b95c3b1f5bf4_18 e = .opposed ↔ Violated check_b95c3b1f5bf4_18 e :=
  conflict_iff _ _
example : tests check_b95c3b1f5bf4_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第二十一条（节选）　超过白蚁预防包治期限的房屋发生蚁害的，房屋使用安全责任人应当委托白蚁灭治单位进行灭治。
分句条件义务
-/
def check_b95c3b1f5bf4_21 : Branch := ⟨.d, "超过白蚁预防包治期限的房屋发生蚁害的", "房屋使用安全责任人", "委托白蚁灭治单位进行灭治", ""⟩
theorem rule_b95c3b1f5bf4_21 (e) :
    evaluate check_b95c3b1f5bf4_21 e = .opposed ↔ Violated check_b95c3b1f5bf4_21 e :=
  conflict_iff _ _
example : tests check_b95c3b1f5bf4_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第三十七条（节选）　属于违法行为的，应当及时制止，并通知有关行政执法部门和协助取证。
条件下的两项义务
-/
def check_ba6bf778f9ca_37 : Branch := ⟨.dd, "属于违法行为的", "", "及时制止", "通知有关行政执法部门和协助取证"⟩
theorem rule_ba6bf778f9ca_37 (e) :
    evaluate check_ba6bf778f9ca_37 e = .opposed ↔ Violated check_ba6bf778f9ca_37 e :=
  conflict_iff _ _
example : tests check_ba6bf778f9ca_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第十二条（节选）　取用水总量已达到或者超过取用水总量控制指标的，水行政主管部门应当暂停审批建设项目的新增取水；
分句条件义务
-/
def check_05eb593f5e0d_12 : Branch := ⟨.d, "取用水总量已达到或者超过取用水总量控制指标的", "水行政主管部门", "暂停审批建设项目的新增取水", ""⟩
theorem rule_05eb593f5e0d_12 (e) :
    evaluate check_05eb593f5e0d_12 e = .opposed ↔ Violated check_05eb593f5e0d_12 e :=
  conflict_iff _ _
example : tests check_05eb593f5e0d_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第三十八条（节选）　接到投诉、举报后，应当及时处理，并将处理结果及时反馈。
条件下的两项义务
-/
def check_05eb593f5e0d_38 : Branch := ⟨.dd, "接到投诉、举报后", "", "及时处理", "将处理结果及时反馈"⟩
theorem rule_05eb593f5e0d_38 (e) :
    evaluate check_05eb593f5e0d_38 e = .opposed ↔ Violated check_05eb593f5e0d_38 e :=
  conflict_iff _ _
example : tests check_05eb593f5e0d_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第十三条（节选）　农村设有生产生活供水管网的，应当设置室外消火栓；
分句条件义务
-/
def check_41fd782ea5b0_13 : Branch := ⟨.d, "农村设有生产生活供水管网的", "", "设置室外消火栓", ""⟩
theorem rule_41fd782ea5b0_13 (e) :
    evaluate check_41fd782ea5b0_13 e = .opposed ↔ Violated check_41fd782ea5b0_13 e :=
  conflict_iff _ _
example : tests check_41fd782ea5b0_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第二十八条（节选）　建筑物承包、租赁或者委托经营、管理的，当事人应当约定各自的消防安全责任；
分句条件义务
-/
def check_41fd782ea5b0_28 : Branch := ⟨.d, "建筑物承包、租赁或者委托经营、管理的", "当事人", "约定各自的消防安全责任", ""⟩
theorem rule_41fd782ea5b0_28 (e) :
    evaluate check_41fd782ea5b0_28 e = .opposed ↔ Violated check_41fd782ea5b0_28 e :=
  conflict_iff _ _
example : tests check_41fd782ea5b0_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第三十八条（节选）　有关单位开展灭火和应急疏散演练时，应当设置明显标识，并事先告知演练范围内的人员；
条件下的两项义务
-/
def check_41fd782ea5b0_38 : Branch := ⟨.dd, "有关单位开展灭火和应急疏散演练时", "", "设置明显标识", "事先告知演练范围内的人员"⟩
theorem rule_41fd782ea5b0_38 (e) :
    evaluate check_41fd782ea5b0_38 e = .opposed ↔ Violated check_41fd782ea5b0_38 e :=
  conflict_iff _ _
example : tests check_41fd782ea5b0_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b
原文节选
第十条（节选）　申请材料齐全的，市国家安全机关应当当场受理；
分句条件义务
-/
def check_34ea27415a29_10 : Branch := ⟨.d, "申请材料齐全的", "市国家安全机关", "当场受理", ""⟩
theorem rule_34ea27415a29_10 (e) :
    evaluate check_34ea27415a29_10 e = .opposed ↔ Violated check_34ea27415a29_10 e :=
  conflict_iff _ _
example : tests check_34ea27415a29_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b
原文节选
第十四条（节选）　涉及国家安全事项建设项目竣工验收时，建设单位应当通知市国家安全机关对该建设项目安全技术防范设施进行检查；
分句条件义务
-/
def check_34ea27415a29_14 : Branch := ⟨.d, "涉及国家安全事项建设项目竣工验收时", "建设单位", "通知市国家安全机关对该建设项目安全技术防范设施进行检查", ""⟩
theorem rule_34ea27415a29_14 (e) :
    evaluate check_34ea27415a29_14 e = .opposed ↔ Violated check_34ea27415a29_14 e :=
  conflict_iff _ _
example : tests check_34ea27415a29_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第四十二条（节选）　燃气经营企业或者有关部门接到报告后，应当立即处理，不得推诿。
条件下的义务与禁止
-/
def check_dfc427545f59_42 : Branch := ⟨.db, "燃气经营企业或者有关部门接到报告后", "", "立即处理", "推诿"⟩
theorem rule_dfc427545f59_42 (e) :
    evaluate check_dfc427545f59_42 e = .opposed ↔ Violated check_dfc427545f59_42 e :=
  conflict_iff _ _
example : tests check_dfc427545f59_42 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第四十三条（节选）　用户整改到位后向燃气经营企业申请恢复用气的，燃气经营企业应当在二十四小时内进行确认，并恢复供气。
条件下的两项义务
-/
def check_dfc427545f59_43 : Branch := ⟨.dd, "用户整改到位后向燃气经营企业申请恢复用气的", "燃气经营企业", "在二十四小时内进行确认", "恢复供气"⟩
theorem rule_dfc427545f59_43 (e) :
    evaluate check_dfc427545f59_43 e = .opposed ↔ Violated check_dfc427545f59_43 e :=
  conflict_iff _ _
example : tests check_dfc427545f59_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第二十八条（节选）　对难以判明是否已成年的，应当要求其出示身份证件。
分句条件义务
-/
def check_467c592e8ec3_28 : Branch := ⟨.d, "对难以判明是否已成年的", "", "要求其出示身份证件", ""⟩
theorem rule_467c592e8ec3_28 (e) :
    evaluate check_467c592e8ec3_28 e = .opposed ↔ Violated check_467c592e8ec3_28 e :=
  conflict_iff _ _
example : tests check_467c592e8ec3_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第二十七条（节选）　任何单位和个人不得擅自改变电动自行车停放场所的用途，不得擅自撤除电动自行车停放场所。
两项禁止
-/
def check_fc47150c1b83_27 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变电动自行车停放场所的用途", "擅自撤除电动自行车停放场所"⟩
theorem rule_fc47150c1b83_27 (e) :
    evaluate check_fc47150c1b83_27 e = .opposed ↔ Violated check_fc47150c1b83_27 e :=
  conflict_iff _ _
example : tests check_fc47150c1b83_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南昌市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281955d75a2c
原文节选
第四条（节选）　由此给已经取得许可销售烟花爆竹的经营者造成财产损失的，应当依法给予补偿，具体补偿办法由市人民政府制定。
分句条件义务
-/
def check_615cfa1435e9_4 : Branch := ⟨.d, "由此给已经取得许可销售烟花爆竹的经营者造成财产损失的", "", "依法给予补偿，具体补偿办法由市人民政府制定", ""⟩
theorem rule_615cfa1435e9_4 (e) :
    evaluate check_615cfa1435e9_4 e = .opposed ↔ Violated check_615cfa1435e9_4 e :=
  conflict_iff _ _
example : tests check_615cfa1435e9_4 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281955d75a2c
原文节选
第八条（节选）　接到举报、投诉后，应当及时处理，并将处理结果反馈举报、投诉人。
条件下的两项义务
-/
def check_615cfa1435e9_8 : Branch := ⟨.dd, "接到举报、投诉后", "", "及时处理", "将处理结果反馈举报、投诉人"⟩
theorem rule_615cfa1435e9_8 (e) :
    evaluate check_615cfa1435e9_8 e = .opposed ↔ Violated check_615cfa1435e9_8 e :=
  conflict_iff _ _
example : tests check_615cfa1435e9_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281955d75a2c
原文节选
第十一条（节选）　对拒不听从劝阻的，应当及时向所在地公安机关报告。
分句条件义务
-/
def check_615cfa1435e9_11 : Branch := ⟨.d, "对拒不听从劝阻的", "", "及时向所在地公安机关报告", ""⟩
theorem rule_615cfa1435e9_11 (e) :
    evaluate check_615cfa1435e9_11 e = .opposed ↔ Violated check_615cfa1435e9_11 e :=
  conflict_iff _ _
example : tests check_615cfa1435e9_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第十条（节选）　未经批准，任何单位和个人不得设立职业学校和职业培训机构。
分句条件禁止
-/
def check_d4e08f31507b_10 : Branch := ⟨.b, "未经批准", "任何单位和个人", "设立职业学校和职业培训机构", ""⟩
theorem rule_d4e08f31507b_10 (e) :
    evaluate check_d4e08f31507b_10 e = .opposed ↔ Violated check_d4e08f31507b_10 e :=
  conflict_iff _ _
example : tests check_d4e08f31507b_10 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f405769b436ec
原文节选
第八条（节选）　作出授予荣誉市民称号决定的，应当向社会公告。
分句条件义务
-/
def check_84a2604601ac_8 : Branch := ⟨.d, "作出授予荣誉市民称号决定的", "", "向社会公告", ""⟩
theorem rule_84a2604601ac_8 (e) :
    evaluate check_84a2604601ac_8 e = .opposed ↔ Violated check_84a2604601ac_8 e :=
  conflict_iff _ _
example : tests check_84a2604601ac_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第三十三条（节选）　乘客要求出具延误证明的，轨道交通经营单位应当当场出具。
分句条件义务
-/
def check_28c96519ed73_33 : Branch := ⟨.d, "乘客要求出具延误证明的", "轨道交通经营单位", "当场出具", ""⟩
theorem rule_28c96519ed73_33 (e) :
    evaluate check_28c96519ed73_33 e = .opposed ↔ Violated check_28c96519ed73_33 e :=
  conflict_iff _ _
example : tests check_28c96519ed73_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第四十三条（节选）　作业单位拒不采取安全措施的，轨道交通经营单位应当报告市建设主管部门或者有关部门。
分句条件义务
-/
def check_28c96519ed73_43 : Branch := ⟨.d, "作业单位拒不采取安全措施的", "轨道交通经营单位", "报告市建设主管部门或者有关部门", ""⟩
theorem rule_28c96519ed73_43 (e) :
    evaluate check_28c96519ed73_43 e = .opposed ↔ Violated check_28c96519ed73_43 e :=
  conflict_iff _ _
example : tests check_28c96519ed73_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第三十二条（节选）　饮用水水源受到污染可能威胁供水安全的，生态环境主管部门应当责令有关企业事业单位和其他生产经营者采取停止排放水污染物等措施，并通报饮用水供水单位和供水、卫生健康、水行政等有关部门；
条件下的两项义务
-/
def check_acf80030145a_32 : Branch := ⟨.dd, "饮用水水源受到污染可能威胁供水安全的", "生态环境主管部门", "责令有关企业事业单位和其他生产经营者采取停止排放水污染物等措施", "通报饮用水供水单位和供水、卫生健康、水行政等有关部门"⟩
theorem rule_acf80030145a_32 (e) :
    evaluate check_acf80030145a_32 e = .opposed ↔ Violated check_acf80030145a_32 e :=
  conflict_iff _ _
example : tests check_acf80030145a_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
