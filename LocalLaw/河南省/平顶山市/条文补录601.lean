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

/- 《平顶山市农村自建住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4
原文节选
第八条（节选）　确需调整或者变更的，应当按照原审批程序报批。
分句条件义务
-/
def check_c797a636dfcc_8 : Branch := ⟨.d, "确需调整或者变更的", "", "按照原审批程序报批", ""⟩
theorem rule_c797a636dfcc_8 (e) :
    evaluate check_c797a636dfcc_8 e = .opposed ↔ Violated check_c797a636dfcc_8 e :=
  conflict_iff _ _
example : tests check_c797a636dfcc_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《平顶山市农村自建住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4
原文节选
第十条（节选）　乡镇人民政府应当在村庄规划中对村民自建住房标准作出统一安排，不得规划建设三层以上的住房。
义务与禁止
-/
def check_c797a636dfcc_10 : Branch := ⟨.db, "", "乡镇人民政府", "在村庄规划中对村民自建住房标准作出统一安排", "规划建设三层以上的住房"⟩
theorem rule_c797a636dfcc_10 (e) :
    evaluate check_c797a636dfcc_10 e = .opposed ↔ Violated check_c797a636dfcc_10 e :=
  conflict_iff _ _
example : tests check_c797a636dfcc_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第二十二条（节选）　居民委员会、村民委员会在其辖区内发现违法建设的，应当立即劝阻，并向处理机关举报。
条件下的两项义务
-/
def check_fc9e81568cf3_22 : Branch := ⟨.dd, "居民委员会、村民委员会在其辖区内发现违法建设的", "", "立即劝阻", "向处理机关举报"⟩
theorem rule_fc9e81568cf3_22 (e) :
    evaluate check_fc9e81568cf3_22 e = .opposed ↔ Violated check_fc9e81568cf3_22 e :=
  conflict_iff _ _
example : tests check_fc9e81568cf3_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第三十三条（节选）　处理机关对违法建筑物、构筑物、设施等依法实施强制拆除的，应当书面告知当事人到场；
分句条件义务
-/
def check_fc9e81568cf3_33 : Branch := ⟨.d, "处理机关对违法建筑物、构筑物、设施等依法实施强制拆除的", "", "书面告知当事人到场", ""⟩
theorem rule_fc9e81568cf3_33 (e) :
    evaluate check_fc9e81568cf3_33 e = .opposed ↔ Violated check_fc9e81568cf3_33 e :=
  conflict_iff _ _
example : tests check_fc9e81568cf3_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《平顶山市城区机动车停车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
原文节选
第十四条（节选）　实行政府定价的，应当按照不同区域、位置、时段和占用时长等因素，科学制定收费标准。
分句条件义务
-/
def check_93cc26c20709_14 : Branch := ⟨.d, "实行政府定价的", "", "按照不同区域、位置、时段和占用时长等因素，科学制定收费标准", ""⟩
theorem rule_93cc26c20709_14 (e) :
    evaluate check_93cc26c20709_14 e = .opposed ↔ Violated check_93cc26c20709_14 e :=
  conflict_iff _ _
example : tests check_93cc26c20709_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第七条（节选）　确需变更的，应当按照规定程序报经批准。
分句条件义务
-/
def check_010104d99d63_7 : Branch := ⟨.d, "确需变更的", "", "按照规定程序报经批准", ""⟩
theorem rule_010104d99d63_7 (e) :
    evaluate check_010104d99d63_7 e = .opposed ↔ Violated check_010104d99d63_7 e :=
  conflict_iff _ _
example : tests check_010104d99d63_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第十四条（节选）　新建、改建、扩建城市主干道路时，应当配套建设港湾式停靠站等设施；
分句条件义务
-/
def check_010104d99d63_14 : Branch := ⟨.d, "新建、改建、扩建城市主干道路时", "", "配套建设港湾式停靠站等设施", ""⟩
theorem rule_010104d99d63_14 (e) :
    evaluate check_010104d99d63_14 e = .opposed ↔ Violated check_010104d99d63_14 e :=
  conflict_iff _ _
example : tests check_010104d99d63_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第二十条（节选）　城市公共汽车客运经营者依照法定程序确定后，交通运输主管部门应当与其签订线路特许经营协议，并向社会公开。
条件下的两项义务
-/
def check_010104d99d63_20 : Branch := ⟨.dd, "城市公共汽车客运经营者依照法定程序确定后", "交通运输主管部门", "与其签订线路特许经营协议", "向社会公开"⟩
theorem rule_010104d99d63_20 (e) :
    evaluate check_010104d99d63_20 e = .opposed ↔ Violated check_010104d99d63_20 e :=
  conflict_iff _ _
example : tests check_010104d99d63_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第二十三条（节选）　任何单位和个人不得在树木、地面、电线杆、建筑物、构筑物或者其他设施上涂写、刻画，不得擅自张贴、悬挂宣传品或者标语。
两项禁止
-/
def check_f98936faa82b_23 : Branch := ⟨.bb, "", "任何单位和个人", "在树木、地面、电线杆、建筑物、构筑物或者其他设施上涂写、刻画", "擅自张贴、悬挂宣传品或者标语"⟩
theorem rule_f98936faa82b_23 (e) :
    evaluate check_f98936faa82b_23 e = .opposed ↔ Violated check_f98936faa82b_23 e :=
  conflict_iff _ _
example : tests check_f98936faa82b_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第十二条（节选）　建设单位在建设工程规划许可证核发前，应当按照所缺的绿地面积易地绿化建设；
分句条件义务
-/
def check_64d87ce544c6_12 : Branch := ⟨.d, "建设单位在建设工程规划许可证核发前", "", "按照所缺的绿地面积易地绿化建设", ""⟩
theorem rule_64d87ce544c6_12 (e) :
    evaluate check_64d87ce544c6_12 e = .opposed ↔ Violated check_64d87ce544c6_12 e :=
  conflict_iff _ _
example : tests check_64d87ce544c6_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《平顶山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c
原文节选
第二十三条（节选）　共用消防设施的维护、更新、改造期间，物业服务企业或者管理单位应当采取确保消防安全的有效措施，并在物业服务区域内的显著位置告知。
条件下的两项义务
-/
def check_9665922ead78_23 : Branch := ⟨.dd, "共用消防设施的维护、更新、改造期间", "物业服务企业或者管理单位", "采取确保消防安全的有效措施", "在物业服务区域内的显著位置告知"⟩
theorem rule_9665922ead78_23 (e) :
    evaluate check_9665922ead78_23 e = .opposed ↔ Violated check_9665922ead78_23 e :=
  conflict_iff _ _
example : tests check_9665922ead78_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《平顶山市建设工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e
原文节选
第十一条（节选）　施工单位拒不整改或者不停止施工的，监理单位应当向工程所在地相关行业主管部门报告。
分句条件义务
-/
def check_a44181cdb2bd_11 : Branch := ⟨.d, "施工单位拒不整改或者不停止施工的", "监理单位", "向工程所在地相关行业主管部门报告", ""⟩
theorem rule_a44181cdb2bd_11 (e) :
    evaluate check_a44181cdb2bd_11 e = .opposed ↔ Violated check_a44181cdb2bd_11 e :=
  conflict_iff _ _
example : tests check_a44181cdb2bd_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《平顶山市建设工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e
原文节选
第十二条（节选）　确因生态和耕种等原因不能硬化的，应当采取其他有效的扬尘污染防治措施；
分句条件义务
-/
def check_a44181cdb2bd_12 : Branch := ⟨.d, "确因生态和耕种等原因不能硬化的", "", "采取其他有效的扬尘污染防治措施", ""⟩
theorem rule_a44181cdb2bd_12 (e) :
    evaluate check_a44181cdb2bd_12 e = .opposed ↔ Violated check_a44181cdb2bd_12 e :=
  conflict_iff _ _
example : tests check_a44181cdb2bd_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第十七条（节选）　被列入汝瓷文化资源保护名录的窑址、作坊仍在使用的，其所有人、管理人和使用人应当合理利用，并采取有效措施进行保护。
条件下的两项义务
-/
def check_501c16c9925d_17 : Branch := ⟨.dd, "被列入汝瓷文化资源保护名录的窑址、作坊仍在使用的", "其所有人、管理人和使用人", "合理利用", "采取有效措施进行保护"⟩
theorem rule_501c16c9925d_17 (e) :
    evaluate check_501c16c9925d_17 e = .opposed ↔ Violated check_501c16c9925d_17 e :=
  conflict_iff _ _
example : tests check_501c16c9925d_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第九条（节选）　有关国家机关和单位接到投诉举报后，应当依法处理，并将处理结果反馈投诉人、举报人。
条件下的两项义务
-/
def check_64c74ade5b74_9 : Branch := ⟨.dd, "有关国家机关和单位接到投诉举报后", "", "依法处理", "将处理结果反馈投诉人、举报人"⟩
theorem rule_64c74ade5b74_9 (e) :
    evaluate check_64c74ade5b74_9 e = .opposed ↔ Violated check_64c74ade5b74_9 e :=
  conflict_iff _ _
example : tests check_64c74ade5b74_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第十一条（节选）　确需调整的，应当按照原报批程序批准，并向社会公布。
条件下的两项义务
-/
def check_64c74ade5b74_11 : Branch := ⟨.dd, "确需调整的", "", "按照原报批程序批准", "向社会公布"⟩
theorem rule_64c74ade5b74_11 (e) :
    evaluate check_64c74ade5b74_11 e = .opposed ↔ Violated check_64c74ade5b74_11 e :=
  conflict_iff _ _
example : tests check_64c74ade5b74_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
