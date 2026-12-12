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

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文节选
第十七条（节选）　就近调整、重建中小学校、幼儿园的，应当按照先安置或者先建设的原则有序推进，保证正常教育教学秩序。
分句条件义务
-/
def check_b5a4d57e07a4_17 : Branch := ⟨.d, "就近调整、重建中小学校、幼儿园的", "", "按照先安置或者先建设的原则有序推进，保证正常教育教学秩序", ""⟩
theorem rule_b5a4d57e07a4_17 (e) :
    evaluate check_b5a4d57e07a4_17 e = .opposed ↔ Violated check_b5a4d57e07a4_17 e :=
  conflict_iff _ _
example : tests check_b5a4d57e07a4_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文节选
第二十三条（节选）　新建居住区配建中小学校、幼儿园的，自然资源和规划主管部门、产业园区管理机构应当在拟定该地块的供地方案前书面征求教育主管部门的意见，并将配建中小学校、幼儿园的建设位置、建设规模、建设标准、产权归属等主要内容纳入供地方案。
条件下的两项义务
-/
def check_b5a4d57e07a4_23 : Branch := ⟨.dd, "新建居住区配建中小学校、幼儿园的", "自然资源和规划主管部门、产业园区管理机构", "在拟定该地块的供地方案前书面征求教育主管部门的意见", "将配建中小学校、幼儿园的建设位置、建设规模、建设标准、产权归属等主要内容纳入供地方案"⟩
theorem rule_b5a4d57e07a4_23 (e) :
    evaluate check_b5a4d57e07a4_23 e = .opposed ↔ Violated check_b5a4d57e07a4_23 e :=
  conflict_iff _ _
example : tests check_b5a4d57e07a4_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文节选
第二十七条（节选）　新建居住区配建的中小学校、幼儿园验收合格后，建设单位应当按照配建协议的约定，将其配建的中小学校、幼儿园移交给教育主管部门。
分句条件义务
-/
def check_b5a4d57e07a4_27 : Branch := ⟨.d, "新建居住区配建的中小学校、幼儿园验收合格后", "建设单位", "按照配建协议的约定，将其配建的中小学校、幼儿园移交给教育主管部门", ""⟩
theorem rule_b5a4d57e07a4_27 (e) :
    evaluate check_b5a4d57e07a4_27 e = .opposed ↔ Violated check_b5a4d57e07a4_27 e :=
  conflict_iff _ _
example : tests check_b5a4d57e07a4_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文节选
第三十二条（节选）　发现乡村民宿存在违法经营行为的，应当及时报告有关部门依法处理。
分句条件义务
-/
def check_c97512fdbe0e_32 : Branch := ⟨.d, "发现乡村民宿存在违法经营行为的", "", "及时报告有关部门依法处理", ""⟩
theorem rule_c97512fdbe0e_32 (e) :
    evaluate check_c97512fdbe0e_32 e = .opposed ↔ Violated check_c97512fdbe0e_32 e :=
  conflict_iff _ _
example : tests check_c97512fdbe0e_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第十条（节选）　规章立项前，市人民政府应当征求市人民代表大会常务委员会的意见；
分句条件义务
-/
def check_f499fe853f4c_10 : Branch := ⟨.d, "规章立项前", "市人民政府", "征求市人民代表大会常务委员会的意见", ""⟩
theorem rule_f499fe853f4c_10 (e) :
    evaluate check_f499fe853f4c_10 e = .opposed ↔ Violated check_f499fe853f4c_10 e :=
  conflict_iff _ _
example : tests check_f499fe853f4c_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第二十条（节选）　市人民政府有关部门和其他单位负责起草地方性法规草案的，市人民代表大会有关专门委员会、常务委员会有关工作机构应当根据职责分工提前介入起草工作，加强对起草工作的跟踪督促和指导协调。
分句条件义务
-/
def check_f499fe853f4c_20 : Branch := ⟨.d, "市人民政府有关部门和其他单位负责起草地方性法规草案的", "市人民代表大会有关专门委员会、常务委员会有关工作机构", "根据职责分工提前介入起草工作，加强对起草工作的跟踪督促和指导协调", ""⟩
theorem rule_f499fe853f4c_20 (e) :
    evaluate check_f499fe853f4c_20 e = .opposed ↔ Violated check_f499fe853f4c_20 e :=
  conflict_iff _ _
example : tests check_f499fe853f4c_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第二十八条（节选）　属于市人民政府提出的，应当经市人民政府常务会议或者全体会议审议通过；
分句条件义务
-/
def check_f499fe853f4c_28 : Branch := ⟨.d, "属于市人民政府提出的", "", "经市人民政府常务会议或者全体会议审议通过", ""⟩
theorem rule_f499fe853f4c_28 (e) :
    evaluate check_f499fe853f4c_28 e = .opposed ↔ Violated check_f499fe853f4c_28 e :=
  conflict_iff _ _
example : tests check_f499fe853f4c_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第六十三条（节选）　地方性法规施行后，主管法规实施的部门或者单位应当按照规定，向市人民代表大会常务委员会书面报告地方性法规年度实施情况。
分句条件义务
-/
def check_f499fe853f4c_63 : Branch := ⟨.d, "地方性法规施行后", "主管法规实施的部门或者单位", "按照规定，向市人民代表大会常务委员会书面报告地方性法规年度实施情况", ""⟩
theorem rule_f499fe853f4c_63 (e) :
    evaluate check_f499fe853f4c_63 e = .opposed ↔ Violated check_f499fe853f4c_63 e :=
  conflict_iff _ _
example : tests check_f499fe853f4c_63 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文节选
第十五条（节选）　广告、店牌店招、显示牌等户外设施与历史文化名镇、名村整体风貌不协调的，应当进行整治。
分句条件义务
-/
def check_f3a2a7d50f39_15 : Branch := ⟨.d, "广告、店牌店招、显示牌等户外设施与历史文化名镇、名村整体风貌不协调的", "", "进行整治", ""⟩
theorem rule_f3a2a7d50f39_15 (e) :
    evaluate check_f3a2a7d50f39_15 e = .opposed ↔ Violated check_f3a2a7d50f39_15 e :=
  conflict_iff _ _
example : tests check_f3a2a7d50f39_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文节选
第二十三条（节选）　对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当经市自然资源和规划主管部门会同市旅游文化主管部门批准，并依照有关法律、法规的规定办理相关手续。
条件下的两项义务
-/
def check_f3a2a7d50f39_23 : Branch := ⟨.dd, "对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的", "", "经市自然资源和规划主管部门会同市旅游文化主管部门批准", "依照有关法律、法规的规定办理相关手续"⟩
theorem rule_f3a2a7d50f39_23 (e) :
    evaluate check_f3a2a7d50f39_23 e = .opposed ↔ Violated check_f3a2a7d50f39_23 e :=
  conflict_iff _ _
example : tests check_f3a2a7d50f39_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文节选
第十七条（节选）　不能开工超过三十日的，应当采取绿化、铺装或者遮盖等扬尘污染防治措施。
分句条件义务
-/
def check_b054d8ec9ad5_17 : Branch := ⟨.d, "不能开工超过三十日的", "", "采取绿化、铺装或者遮盖等扬尘污染防治措施", ""⟩
theorem rule_b054d8ec9ad5_17 (e) :
    evaluate check_b054d8ec9ad5_17 e = .opposed ↔ Violated check_b054d8ec9ad5_17 e :=
  conflict_iff _ _
example : tests check_b054d8ec9ad5_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三亚市旅游市场严重失信联合惩戒若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e444a81e71156
原文节选
第十二条（节选）　社会信用主管部门收到信用修复结果后，应当将旅游经营者及其从业人员移出旅游市场严重失信主体名单，停止公示相关失信信息。
分句条件义务
-/
def check_d585718991e0_12 : Branch := ⟨.d, "社会信用主管部门收到信用修复结果后", "", "将旅游经营者及其从业人员移出旅游市场严重失信主体名单，停止公示相关失信信息", ""⟩
theorem rule_d585718991e0_12 (e) :
    evaluate check_d585718991e0_12 e = .opposed ↔ Violated check_d585718991e0_12 e :=
  conflict_iff _ _
example : tests check_d585718991e0_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文节选
第十四条（节选）　市自然资源和规划主管部门在编制控制性详细规划时，应当规划公共停车场用地，并优先利用政府已储备土地规划停车场。
条件下的两项义务
-/
def check_1c2267857186_14 : Branch := ⟨.dd, "市自然资源和规划主管部门在编制控制性详细规划时", "", "规划公共停车场用地", "优先利用政府已储备土地规划停车场"⟩
theorem rule_1c2267857186_14 (e) :
    evaluate check_1c2267857186_14 e = .opposed ↔ Violated check_1c2267857186_14 e :=
  conflict_iff _ _
example : tests check_1c2267857186_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文节选
第十九条（节选）　涉及业主或者其他利害关系人利益的，应当征求其意见，不得损害其合法权益。
条件下的义务与禁止
-/
def check_1c2267857186_19 : Branch := ⟨.db, "涉及业主或者其他利害关系人利益的", "", "征求其意见", "损害其合法权益"⟩
theorem rule_1c2267857186_19 (e) :
    evaluate check_1c2267857186_19 e = .opposed ↔ Violated check_1c2267857186_19 e :=
  conflict_iff _ _
example : tests check_1c2267857186_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文节选
第十二条（节选）　受委托单位不得违法转委托或者变相转委托电梯安装、改造、修理业务，不得设置技术障碍影响电梯正常运行。
两项禁止
-/
def check_c81e1785719e_12 : Branch := ⟨.bb, "", "受委托单位", "违法转委托或者变相转委托电梯安装、改造、修理业务", "设置技术障碍影响电梯正常运行"⟩
theorem rule_c81e1785719e_12 (e) :
    evaluate check_c81e1785719e_12 e = .opposed ↔ Violated check_c81e1785719e_12 e :=
  conflict_iff _ _
example : tests check_c81e1785719e_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文节选
第十七条（节选）　确有必要关闭、闲置或者拆除的，应当经市环境卫生主管部门商市生态环境主管部门同意后核准，并采取防止污染环境的措施。
条件下的两项义务
-/
def check_fcd175a53953_17 : Branch := ⟨.dd, "确有必要关闭、闲置或者拆除的", "", "经市环境卫生主管部门商市生态环境主管部门同意后核准", "采取防止污染环境的措施"⟩
theorem rule_fcd175a53953_17 (e) :
    evaluate check_fcd175a53953_17 e = .opposed ↔ Violated check_fcd175a53953_17 e :=
  conflict_iff _ _
example : tests check_fcd175a53953_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文节选
第二十条（节选）　有关单位和个人应当支持配合监督检查并提供工作方便，不得妨碍、阻挠监督检查人员依法执行公务。
义务与禁止
-/
def check_fcd175a53953_20 : Branch := ⟨.db, "", "有关单位和个人", "支持配合监督检查并提供工作方便", "妨碍、阻挠监督检查人员依法执行公务"⟩
theorem rule_fcd175a53953_20 (e) :
    evaluate check_fcd175a53953_20 e = .opposed ↔ Violated check_fcd175a53953_20 e :=
  conflict_iff _ _
example : tests check_fcd175a53953_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文节选
第十三条（节选）　餐饮业经营者应当将油烟经净化设施处理后通过专用烟道排放，不得通过城市市政雨水或者污水管道等设施排放油烟。
义务与禁止
-/
def check_314e030b4cd6_13 : Branch := ⟨.db, "", "餐饮业经营者", "将油烟经净化设施处理后通过专用烟道排放", "通过城市市政雨水或者污水管道等设施排放油烟"⟩
theorem rule_314e030b4cd6_13 (e) :
    evaluate check_314e030b4cd6_13 e = .opposed ↔ Violated check_314e030b4cd6_13 e :=
  conflict_iff _ _
example : tests check_314e030b4cd6_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文节选
第十六条（节选）　餐饮业经营者应当优先使用天然气、电、太阳能等清洁能源，不得使用煤炭等高污染燃料。
义务与禁止
-/
def check_314e030b4cd6_16 : Branch := ⟨.db, "", "餐饮业经营者", "优先使用天然气、电、太阳能等清洁能源", "使用煤炭等高污染燃料"⟩
theorem rule_314e030b4cd6_16 (e) :
    evaluate check_314e030b4cd6_16 e = .opposed ↔ Violated check_314e030b4cd6_16 e :=
  conflict_iff _ _
example : tests check_314e030b4cd6_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
