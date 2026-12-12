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

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文节选
第十三条（节选）　因自然灾害致使不可移动文物有损毁危险的，睢阳区人民政府应当组织实施可逆性的抢险加固工程，并及时报告相应的文物主管部门。
条件下的两项义务
-/
def check_a385226236e7_13 : Branch := ⟨.dd, "因自然灾害致使不可移动文物有损毁危险的", "睢阳区人民政府", "组织实施可逆性的抢险加固工程", "及时报告相应的文物主管部门"⟩
theorem rule_a385226236e7_13 (e) :
    evaluate check_a385226236e7_13 e = .opposed ↔ Violated check_a385226236e7_13 e :=
  conflict_iff _ _
example : tests check_a385226236e7_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文节选
第二十三条（节选）　商丘古城保护详细规划经依法批准公布后，任何单位和个人不得擅自修改、调整或者拒不执行；
分句条件禁止
-/
def check_a385226236e7_23 : Branch := ⟨.b, "商丘古城保护详细规划经依法批准公布后", "任何单位和个人", "擅自修改、调整或者拒不执行", ""⟩
theorem rule_a385226236e7_23 (e) :
    evaluate check_a385226236e7_23 e = .opposed ↔ Violated check_a385226236e7_23 e :=
  conflict_iff _ _
example : tests check_a385226236e7_23 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第十六条（节选）　因国家重点工程建设、公共利益等原因确需调整建设用地性质或者用途的，应当征求教育部门同意，并按照不少于原规划中小学校、幼儿园建设用地有效面积的土地予以置换。
条件下的两项义务
-/
def check_66a9bb86ca12_16 : Branch := ⟨.dd, "因国家重点工程建设、公共利益等原因确需调整建设用地性质或者用途的", "", "征求教育部门同意", "按照不少于原规划中小学校、幼儿园建设用地有效面积的土地予以置换"⟩
theorem rule_66a9bb86ca12_16 (e) :
    evaluate check_66a9bb86ca12_16 e = .opposed ↔ Violated check_66a9bb86ca12_16 e :=
  conflict_iff _ _
example : tests check_66a9bb86ca12_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第七条（节选）　办理政务服务事项能够通过政务服务在线平台提取、核验、确认的，不得要求市场主体重复提交。
分句条件禁止
-/
def check_fb1d9cc573bc_7 : Branch := ⟨.b, "办理政务服务事项能够通过政务服务在线平台提取、核验、确认的", "", "要求市场主体重复提交", ""⟩
theorem rule_fb1d9cc573bc_7 (e) :
    evaluate check_fb1d9cc573bc_7 e = .opposed ↔ Violated check_fb1d9cc573bc_7 e :=
  conflict_iff _ _
example : tests check_fb1d9cc573bc_7 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第八条（节选）　行政机关不得以备案、登记、注册、年检、监制、认定、认证或者审定等方式变相设定涉及市场主体的行政许可事项，不得变相恢复已取消的或者擅自收回已下放的行政许可事项。
两项禁止
-/
def check_fb1d9cc573bc_8 : Branch := ⟨.bb, "", "行政机关", "以备案、登记、注册、年检、监制、认定、认证或者审定等方式变相设定涉及市场主体的行政许可事项", "变相恢复已取消的或者擅自收回已下放的行政许可事项"⟩
theorem rule_fb1d9cc573bc_8 (e) :
    evaluate check_fb1d9cc573bc_8 e = .opposed ↔ Violated check_fb1d9cc573bc_8 e :=
  conflict_iff _ _
example : tests check_fb1d9cc573bc_8 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第九条（节选）　需要市场主体补正有关材料、手续的，应当一次性书面告知需要补正的内容；
分句条件义务
-/
def check_fb1d9cc573bc_9 : Branch := ⟨.d, "需要市场主体补正有关材料、手续的", "", "一次性书面告知需要补正的内容", ""⟩
theorem rule_fb1d9cc573bc_9 (e) :
    evaluate check_fb1d9cc573bc_9 e = .opposed ↔ Violated check_fb1d9cc573bc_9 e :=
  conflict_iff _ _
example : tests check_fb1d9cc573bc_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第十七条（节选）　金融机构应当按照国家有关规定规范收费行为，不得违规向服务对象收取不合理费用。
义务与禁止
-/
def check_fb1d9cc573bc_17 : Branch := ⟨.db, "", "金融机构", "按照国家有关规定规范收费行为", "违规向服务对象收取不合理费用"⟩
theorem rule_fb1d9cc573bc_17 (e) :
    evaluate check_fb1d9cc573bc_17 e = .opposed ↔ Violated check_fb1d9cc573bc_17 e :=
  conflict_iff _ _
example : tests check_fb1d9cc573bc_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第二十二条（节选）　对市场主体能主动消除或者减轻违法行为危害后果的，应当依法从轻、减轻罚款；
分句条件义务
-/
def check_fb1d9cc573bc_22 : Branch := ⟨.d, "对市场主体能主动消除或者减轻违法行为危害后果的", "", "依法从轻、减轻罚款", ""⟩
theorem rule_fb1d9cc573bc_22 (e) :
    evaluate check_fb1d9cc573bc_22 e = .opposed ↔ Violated check_fb1d9cc573bc_22 e :=
  conflict_iff _ _
example : tests check_fb1d9cc573bc_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第二十五条（节选）　同一部门实施的多项检查能够合并进行的，应当合并进行；
分句条件义务
-/
def check_fb1d9cc573bc_25 : Branch := ⟨.d, "同一部门实施的多项检查能够合并进行的", "", "合并进行", ""⟩
theorem rule_fb1d9cc573bc_25 (e) :
    evaluate check_fb1d9cc573bc_25 e = .opposed ↔ Violated check_fb1d9cc573bc_25 e :=
  conflict_iff _ _
example : tests check_fb1d9cc573bc_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第二十一条（节选）　不具备检测能力的，应当委托具有相应资质的水质检测机构进行检测并出具检测报告。
分句条件义务
-/
def check_ec39fe8976c3_21 : Branch := ⟨.d, "不具备检测能力的", "", "委托具有相应资质的水质检测机构进行检测并出具检测报告", ""⟩
theorem rule_ec39fe8976c3_21 (e) :
    evaluate check_ec39fe8976c3_21 e = .opposed ↔ Violated check_ec39fe8976c3_21 e :=
  conflict_iff _ _
example : tests check_ec39fe8976c3_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第二十二条（节选）　生态环境、水行政主管部门发现城市供水水源受到污染可能威胁供水安全或者水质不符合国家相关标准的，应当及时采取措施，并告知城市供水、卫生健康等行政主管部门；
条件下的两项义务
-/
def check_ec39fe8976c3_22 : Branch := ⟨.dd, "生态环境、水行政主管部门发现城市供水水源受到污染可能威胁供水安全或者水质不符合国家相关标准的", "", "及时采取措施", "告知城市供水、卫生健康等行政主管部门"⟩
theorem rule_ec39fe8976c3_22 (e) :
    evaluate check_ec39fe8976c3_22 e = .opposed ↔ Violated check_ec39fe8976c3_22 e :=
  conflict_iff _ _
example : tests check_ec39fe8976c3_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第四十条（节选）　二次供水设施委托城市公共供水企业管理、维护的，产权人应当按照二次供水设施管理、维护的指导性收费标准，承担具体费用；
分句条件义务
-/
def check_ec39fe8976c3_40 : Branch := ⟨.d, "二次供水设施委托城市公共供水企业管理、维护的", "产权人", "按照二次供水设施管理、维护的指导性收费标准，承担具体费用", ""⟩
theorem rule_ec39fe8976c3_40 (e) :
    evaluate check_ec39fe8976c3_40 e = .opposed ↔ Violated check_ec39fe8976c3_40 e :=
  conflict_iff _ _
example : tests check_ec39fe8976c3_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第十七条（节选）　利用闲置场地设置机动车临时停车场的，应当经市容环境卫生行政主管部门批准；
分句条件义务
-/
def check_a6c9aa1e22f1_17 : Branch := ⟨.d, "利用闲置场地设置机动车临时停车场的", "", "经市容环境卫生行政主管部门批准", ""⟩
theorem rule_a6c9aa1e22f1_17 (e) :
    evaluate check_a6c9aa1e22f1_17 e = .opposed ↔ Violated check_a6c9aa1e22f1_17 e :=
  conflict_iff _ _
example : tests check_a6c9aa1e22f1_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第三十一条（节选）　任何单位和个人不得侵占、损坏或者擅自关闭、闲置、拆除环境卫生设施，不得擅自改变环境卫生设施的用途。
两项禁止
-/
def check_a6c9aa1e22f1_31 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损坏或者擅自关闭、闲置、拆除环境卫生设施", "擅自改变环境卫生设施的用途"⟩
theorem rule_a6c9aa1e22f1_31 (e) :
    evaluate check_a6c9aa1e22f1_31 e = .opposed ↔ Violated check_a6c9aa1e22f1_31 e :=
  conflict_iff _ _
example : tests check_a6c9aa1e22f1_31 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《商丘市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28
原文节选
第十二条（节选）　对未按照扬尘污染防治要求施工的，监理单位应当要求施工单位立即改正；
分句条件义务
-/
def check_331a29eef70e_12 : Branch := ⟨.d, "对未按照扬尘污染防治要求施工的", "监理单位", "要求施工单位立即改正", ""⟩
theorem rule_331a29eef70e_12 (e) :
    evaluate check_331a29eef70e_12 e = .opposed ↔ Violated check_331a29eef70e_12 e :=
  conflict_iff _ _
example : tests check_331a29eef70e_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商丘市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28
原文节选
第十七条（节选）　重污染天气预警发布后，企事业单位和其他生产经营者应当根据所在地人民政府发布的大气污染预警等级和应急预案，执行相应的扬尘管理和控制应急措施。
分句条件义务
-/
def check_331a29eef70e_17 : Branch := ⟨.d, "重污染天气预警发布后", "企事业单位和其他生产经营者", "根据所在地人民政府发布的大气污染预警等级和应急预案，执行相应的扬尘管理和控制应急措施", ""⟩
theorem rule_331a29eef70e_17 (e) :
    evaluate check_331a29eef70e_17 e = .opposed ↔ Violated check_331a29eef70e_17 e :=
  conflict_iff _ _
example : tests check_331a29eef70e_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
原文节选
第十三条（节选）　居民住宅区涉及有关单位的，单位应当予以协助。
分句条件义务
-/
def check_a8c97fc4fc55_13 : Branch := ⟨.d, "居民住宅区涉及有关单位的", "单位", "予以协助", ""⟩
theorem rule_a8c97fc4fc55_13 (e) :
    evaluate check_a8c97fc4fc55_13 e = .opposed ↔ Violated check_a8c97fc4fc55_13 e :=
  conflict_iff _ _
example : tests check_a8c97fc4fc55_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
原文节选
第十八条（节选）　不能当场消除的，应当制定整改措施并在整改期限内消除。
分句条件义务
-/
def check_a8c97fc4fc55_18 : Branch := ⟨.d, "不能当场消除的", "", "制定整改措施并在整改期限内消除", ""⟩
theorem rule_a8c97fc4fc55_18 (e) :
    evaluate check_a8c97fc4fc55_18 e = .opposed ↔ Violated check_a8c97fc4fc55_18 e :=
  conflict_iff _ _
example : tests check_a8c97fc4fc55_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第十五条（节选）　淮海战役红色资源中属于不可移动文物、历史建筑、烈士纪念设施或者场所的，应当依法划定保护范围、建设控制地带，并采取相应的保护措施。
条件下的两项义务
-/
def check_797cf8e6ff6f_15 : Branch := ⟨.dd, "淮海战役红色资源中属于不可移动文物、历史建筑、烈士纪念设施或者场所的", "", "依法划定保护范围、建设控制地带", "采取相应的保护措施"⟩
theorem rule_797cf8e6ff6f_15 (e) :
    evaluate check_797cf8e6ff6f_15 e = .opposed ↔ Violated check_797cf8e6ff6f_15 e :=
  conflict_iff _ _
example : tests check_797cf8e6ff6f_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文节选
第十一条（节选）　市、县（区）人民政府及其有关部门应当严格执行黄河故道湿地保护专项规划，不得违反规划批准建设项目或者进行其他开发建设活动。
义务与禁止
-/
def check_7594c013bc0d_11 : Branch := ⟨.db, "", "市、县（区）人民政府及其有关部门", "严格执行黄河故道湿地保护专项规划", "违反规划批准建设项目或者进行其他开发建设活动"⟩
theorem rule_7594c013bc0d_11 (e) :
    evaluate check_7594c013bc0d_11 e = .opposed ↔ Violated check_7594c013bc0d_11 e :=
  conflict_iff _ _
example : tests check_7594c013bc0d_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文节选
第十八条（节选）　因湿地保护和管理致使相关权利人的合法权益受到损害的，应当依法给予补偿；
分句条件义务
-/
def check_7594c013bc0d_18 : Branch := ⟨.d, "因湿地保护和管理致使相关权利人的合法权益受到损害的", "", "依法给予补偿", ""⟩
theorem rule_7594c013bc0d_18 (e) :
    evaluate check_7594c013bc0d_18 e = .opposed ↔ Violated check_7594c013bc0d_18 e :=
  conflict_iff _ _
example : tests check_7594c013bc0d_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《商丘市黄河故道生态林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08046e8a01a53
原文节选
第九条（节选）　因黄河故道生态林保护和管理致使相关权利人的合法权益受到损害的，应当依法给予补偿；
分句条件义务
-/
def check_aba14773c211_9 : Branch := ⟨.d, "因黄河故道生态林保护和管理致使相关权利人的合法权益受到损害的", "", "依法给予补偿", ""⟩
theorem rule_aba14773c211_9 (e) :
    evaluate check_aba14773c211_9 e = .opposed ↔ Violated check_aba14773c211_9 e :=
  conflict_iff _ _
example : tests check_aba14773c211_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
