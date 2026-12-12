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

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第二十三条（节选）　不能直接授权的，应当通过在线审批等方式办理，实现政务服务事项依法限时办结。
分句条件义务
-/
def check_17ce3eecf48b_23 : Branch := ⟨.d, "不能直接授权的", "", "通过在线审批等方式办理，实现政务服务事项依法限时办结", ""⟩
theorem rule_17ce3eecf48b_23 (e) :
    evaluate check_17ce3eecf48b_23 e = .opposed ↔ Violated check_17ce3eecf48b_23 e :=
  conflict_iff _ _
example : tests check_17ce3eecf48b_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第三十七条（节选）　同一部门对市场主体实施多项执法检查的，应当合并进行；
分句条件义务
-/
def check_17ce3eecf48b_37 : Branch := ⟨.d, "同一部门对市场主体实施多项执法检查的", "", "合并进行", ""⟩
theorem rule_17ce3eecf48b_37 (e) :
    evaluate check_17ce3eecf48b_37 e = .opposed ↔ Violated check_17ce3eecf48b_37 e :=
  conflict_iff _ _
example : tests check_17ce3eecf48b_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第三十九条（节选）　确需采取普遍停产、停业措施的，应当按照法定程序，依法审慎确定实施范围并向社会公告。
分句条件义务
-/
def check_17ce3eecf48b_39 : Branch := ⟨.d, "确需采取普遍停产、停业措施的", "", "按照法定程序，依法审慎确定实施范围并向社会公告", ""⟩
theorem rule_17ce3eecf48b_39 (e) :
    evaluate check_17ce3eecf48b_39 e = .opposed ↔ Violated check_17ce3eecf48b_39 e :=
  conflict_iff _ _
example : tests check_17ce3eecf48b_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第十三条（节选）　城市管理综合执法部门与其他行政主管部门因职责权限或者其他事项发生争议的，应当协商解决；
分句条件义务
-/
def check_510eb21a9bfa_13 : Branch := ⟨.d, "城市管理综合执法部门与其他行政主管部门因职责权限或者其他事项发生争议的", "", "协商解决", ""⟩
theorem rule_510eb21a9bfa_13 (e) :
    evaluate check_510eb21a9bfa_13 e = .opposed ↔ Violated check_510eb21a9bfa_13 e :=
  conflict_iff _ _
example : tests check_510eb21a9bfa_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第二十条（节选）　当事人拒绝的，应当由无利害关系的见证人签名；
分句条件义务
-/
def check_510eb21a9bfa_20 : Branch := ⟨.d, "当事人拒绝的", "", "由无利害关系的见证人签名", ""⟩
theorem rule_510eb21a9bfa_20 (e) :
    evaluate check_510eb21a9bfa_20 e = .opposed ↔ Violated check_510eb21a9bfa_20 e :=
  conflict_iff _ _
example : tests check_510eb21a9bfa_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文节选
第八条（节选）　城市绿线经批准后，不得擅自调整；
分句条件禁止
-/
def check_2aa627e0ad32_8 : Branch := ⟨.b, "城市绿线经批准后", "", "擅自调整", ""⟩
theorem rule_2aa627e0ad32_8 (e) :
    evaluate check_2aa627e0ad32_8 e = .opposed ↔ Violated check_2aa627e0ad32_8 e :=
  conflict_iff _ _
example : tests check_2aa627e0ad32_8 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文节选
第十二条（节选）　市、县（市）城市绿化行政主管部门或者园林绿化管理机构在确定本地适用树种时，应当向社会公开征求意见，并组织专家进行论证。
条件下的两项义务
-/
def check_2aa627e0ad32_12 : Branch := ⟨.dd, "市、县（市）城市绿化行政主管部门或者园林绿化管理机构在确定本地适用树种时", "", "向社会公开征求意见", "组织专家进行论证"⟩
theorem rule_2aa627e0ad32_12 (e) :
    evaluate check_2aa627e0ad32_12 e = .opposed ↔ Violated check_2aa627e0ad32_12 e :=
  conflict_iff _ _
example : tests check_2aa627e0ad32_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文节选
第十七条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_2aa627e0ad32_17 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_2aa627e0ad32_17 (e) :
    evaluate check_2aa627e0ad32_17 e = .opposed ↔ Violated check_2aa627e0ad32_17 e :=
  conflict_iff _ _
example : tests check_2aa627e0ad32_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第十六条（节选）　物料已经泄漏的，应当及时收集处理。
分句条件义务
-/
def check_3c1549533e0f_16 : Branch := ⟨.d, "物料已经泄漏的", "", "及时收集处理", ""⟩
theorem rule_3c1549533e0f_16 (e) :
    evaluate check_3c1549533e0f_16 e = .opposed ↔ Violated check_3c1549533e0f_16 e :=
  conflict_iff _ _
example : tests check_3c1549533e0f_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第十七条（节选）　无法密闭的，应当采取措施减少污染物排放。
分句条件义务
-/
def check_3c1549533e0f_17 : Branch := ⟨.d, "无法密闭的", "", "采取措施减少污染物排放", ""⟩
theorem rule_3c1549533e0f_17 (e) :
    evaluate check_3c1549533e0f_17 e = .opposed ↔ Violated check_3c1549533e0f_17 e :=
  conflict_iff _ _
example : tests check_3c1549533e0f_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第十九条（节选）　任何单位和个人不得无证（照）或者证照不齐建设经营加油站（点），不得利用流动加油车等方式违法销售机动车燃油。
两项禁止
-/
def check_3c1549533e0f_19 : Branch := ⟨.bb, "", "任何单位和个人", "无证（照）或者证照不齐建设经营加油站（点）", "利用流动加油车等方式违法销售机动车燃油"⟩
theorem rule_3c1549533e0f_19 (e) :
    evaluate check_3c1549533e0f_19 e = .opposed ↔ Violated check_3c1549533e0f_19 e :=
  conflict_iff _ _
example : tests check_3c1549533e0f_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第二十五条（节选）　不符合环保要求的，应当按照市、县（市、区）人民政府的规定限期关闭；
分句条件义务
-/
def check_3c1549533e0f_25 : Branch := ⟨.d, "不符合环保要求的", "", "按照市、县（市、区）人民政府的规定限期关闭", ""⟩
theorem rule_3c1549533e0f_25 (e) :
    evaluate check_3c1549533e0f_25 e = .opposed ↔ Violated check_3c1549533e0f_25 e :=
  conflict_iff _ _
example : tests check_3c1549533e0f_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文节选
第十九条（节选）　居民住宅区涉及有关单位的，单位应当予以协助。
分句条件义务
-/
def check_70fb1203820c_19 : Branch := ⟨.d, "居民住宅区涉及有关单位的", "单位", "予以协助", ""⟩
theorem rule_70fb1203820c_19 (e) :
    evaluate check_70fb1203820c_19 e = .opposed ↔ Violated check_70fb1203820c_19 e :=
  conflict_iff _ _
example : tests check_70fb1203820c_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文节选
第二十五条（节选）　共用消防设施发生故障或者损坏的，物业服务人应当及时组织维修；
分句条件义务
-/
def check_70fb1203820c_25 : Branch := ⟨.d, "共用消防设施发生故障或者损坏的", "物业服务人", "及时组织维修", ""⟩
theorem rule_70fb1203820c_25 (e) :
    evaluate check_70fb1203820c_25 e = .opposed ↔ Violated check_70fb1203820c_25 e :=
  conflict_iff _ _
example : tests check_70fb1203820c_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文节选
第三十五条（节选）　短时期内难以消除的，应当增设消防水源、配备消防器材、规范管线敷设、开辟消防疏散通道。
分句条件义务
-/
def check_70fb1203820c_35 : Branch := ⟨.d, "短时期内难以消除的", "", "增设消防水源、配备消防器材、规范管线敷设、开辟消防疏散通道", ""⟩
theorem rule_70fb1203820c_35 (e) :
    evaluate check_70fb1203820c_35 e = .opposed ↔ Violated check_70fb1203820c_35 e :=
  conflict_iff _ _
example : tests check_70fb1203820c_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文节选
第三十七条（节选）　不能当场消除的，应当制定整改措施并在整改期限内消除。
分句条件义务
-/
def check_70fb1203820c_37 : Branch := ⟨.d, "不能当场消除的", "", "制定整改措施并在整改期限内消除", ""⟩
theorem rule_70fb1203820c_37 (e) :
    evaluate check_70fb1203820c_37 e = .opposed ↔ Violated check_70fb1203820c_37 e :=
  conflict_iff _ _
example : tests check_70fb1203820c_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第十二条（节选）　通过交叉路口、人行横道时，应当按照交通信号通行，礼让行人；
分句条件义务
-/
def check_8f3d0a0a6e65_12 : Branch := ⟨.d, "通过交叉路口、人行横道时", "", "按照交通信号通行，礼让行人", ""⟩
theorem rule_8f3d0a0a6e65_12 (e) :
    evaluate check_8f3d0a0a6e65_12 e = .opposed ↔ Violated check_8f3d0a0a6e65_12 e :=
  conflict_iff _ _
example : tests check_8f3d0a0a6e65_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文节选
第二十八条（节选）　直接或者间接向水体排放污染物的，应当符合水污染物排放标准和重点水污染物排放总量控制指标，并依法向生态环境主管部门申领排污许可证。
条件下的两项义务
-/
def check_041fa2996583_28 : Branch := ⟨.dd, "直接或者间接向水体排放污染物的", "", "符合水污染物排放标准和重点水污染物排放总量控制指标", "依法向生态环境主管部门申领排污许可证"⟩
theorem rule_041fa2996583_28 (e) :
    evaluate check_041fa2996583_28 e = .opposed ↔ Violated check_041fa2996583_28 e :=
  conflict_iff _ _
example : tests check_041fa2996583_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
