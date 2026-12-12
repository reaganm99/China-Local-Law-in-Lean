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

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第二十三条（节选）　拟新设行政许可、行政处罚、行政强制、行政收费以及其他涉及社会公众切身利益等内容的，应当通过论证会、听证会等形式公开听取意见，并向制定机关作出书面说明。
条件下的两项义务
-/
def check_ef6133525b40_23 : Branch := ⟨.dd, "拟新设行政许可、行政处罚、行政强制、行政收费以及其他涉及社会公众切身利益等内容的", "", "通过论证会、听证会等形式公开听取意见", "向制定机关作出书面说明"⟩
theorem rule_ef6133525b40_23 (e) :
    evaluate check_ef6133525b40_23 e = .opposed ↔ Violated check_ef6133525b40_23 e :=
  conflict_iff _ _
example : tests check_ef6133525b40_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第七十五条（节选）　需要对本市多部地方性法规进行集中修改、废止的，应当一并提出建议。
分句条件义务
-/
def check_ef6133525b40_75 : Branch := ⟨.d, "需要对本市多部地方性法规进行集中修改、废止的", "", "一并提出建议", ""⟩
theorem rule_ef6133525b40_75 (e) :
    evaluate check_ef6133525b40_75 e = .opposed ↔ Violated check_ef6133525b40_75 e :=
  conflict_iff _ _
example : tests check_ef6133525b40_75 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
原文节选
第四十条（节选）　运输企业或者单位接到事故报告后，应当按照本单位危险化学品道路运输事故应急救援预案组织救援，并向事故发生地应急管理和生态环境、卫生健康主管部门报告。
条件下的两项义务
-/
def check_b4388f7cdf3e_40 : Branch := ⟨.dd, "运输企业或者单位接到事故报告后", "", "按照本单位危险化学品道路运输事故应急救援预案组织救援", "向事故发生地应急管理和生态环境、卫生健康主管部门报告"⟩
theorem rule_b4388f7cdf3e_40 (e) :
    evaluate check_b4388f7cdf3e_40 e = .opposed ↔ Violated check_b4388f7cdf3e_40 e :=
  conflict_iff _ _
example : tests check_b4388f7cdf3e_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第二十三条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_7b314c82ae9d_23 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_7b314c82ae9d_23 (e) :
    evaluate check_7b314c82ae9d_23 e = .opposed ↔ Violated check_7b314c82ae9d_23 e :=
  conflict_iff _ _
example : tests check_7b314c82ae9d_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第二十六条（节选）　任何单位和个人不得占用盲道停放车辆、堆放物品，不得在盲道设置障碍物。
两项禁止
-/
def check_7b314c82ae9d_26 : Branch := ⟨.bb, "", "任何单位和个人", "占用盲道停放车辆、堆放物品", "在盲道设置障碍物"⟩
theorem rule_7b314c82ae9d_26 (e) :
    evaluate check_7b314c82ae9d_26 e = .opposed ↔ Violated check_7b314c82ae9d_26 e :=
  conflict_iff _ _
example : tests check_7b314c82ae9d_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第二十七条（节选）　任何单位和个人应当在城市道路临时泊位内有序停放车辆，不得阻碍或者设置障碍妨碍他人停车。
义务与禁止
-/
def check_7b314c82ae9d_27 : Branch := ⟨.db, "", "任何单位和个人", "在城市道路临时泊位内有序停放车辆", "阻碍或者设置障碍妨碍他人停车"⟩
theorem rule_7b314c82ae9d_27 (e) :
    evaluate check_7b314c82ae9d_27 e = .opposed ↔ Violated check_7b314c82ae9d_27 e :=
  conflict_iff _ _
example : tests check_7b314c82ae9d_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第五十六条（节选）　城市垃圾填埋场达到填埋容量的，应当在规定的期限内进行封场并采取安全防护措施，控制污染。
分句条件义务
-/
def check_7b314c82ae9d_56 : Branch := ⟨.d, "城市垃圾填埋场达到填埋容量的", "", "在规定的期限内进行封场并采取安全防护措施，控制污染", ""⟩
theorem rule_7b314c82ae9d_56 (e) :
    evaluate check_7b314c82ae9d_56 e = .opposed ↔ Violated check_7b314c82ae9d_56 e :=
  conflict_iff _ _
example : tests check_7b314c82ae9d_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第二十九条（节选）　确需变更的，应当依法办理变更手续。
分句条件义务
-/
def check_666a5303770d_29 : Branch := ⟨.d, "确需变更的", "", "依法办理变更手续", ""⟩
theorem rule_666a5303770d_29 (e) :
    evaluate check_666a5303770d_29 e = .opposed ↔ Violated check_666a5303770d_29 e :=
  conflict_iff _ _
example : tests check_666a5303770d_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第三十七条（节选）　气象灾害发生地的单位和个人应当向调查人员如实提供情况，不得隐瞒、谎报气象灾害情况。
义务与禁止
-/
def check_ed55f0012df8_37 : Branch := ⟨.db, "", "气象灾害发生地的单位和个人", "向调查人员如实提供情况", "隐瞒、谎报气象灾害情况"⟩
theorem rule_ed55f0012df8_37 (e) :
    evaluate check_ed55f0012df8_37 e = .opposed ↔ Violated check_ed55f0012df8_37 e :=
  conflict_iff _ _
example : tests check_ed55f0012df8_37 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《茂名市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
原文节选
第十七条（节选）　承运人通过道路运输烟花爆竹的，应当按照《烟花爆竹道路运输许可证》指定的时间、路线行驶，并采取必要的安全措施。
条件下的两项义务
-/
def check_e8afcb552413_17 : Branch := ⟨.dd, "承运人通过道路运输烟花爆竹的", "", "按照《烟花爆竹道路运输许可证》指定的时间、路线行驶", "采取必要的安全措施"⟩
theorem rule_e8afcb552413_17 (e) :
    evaluate check_e8afcb552413_17 e = .opposed ↔ Violated check_e8afcb552413_17 e :=
  conflict_iff _ _
example : tests check_e8afcb552413_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文节选
第二十六条（节选）　水位不足或者超出范围时，生态公园管理机构应当及时报告水行政主管部门；
分句条件义务
-/
def check_1bec510dfbeb_26 : Branch := ⟨.d, "水位不足或者超出范围时", "生态公园管理机构", "及时报告水行政主管部门", ""⟩
theorem rule_1bec510dfbeb_26 (e) :
    evaluate check_1bec510dfbeb_26 e = .opposed ↔ Violated check_1bec510dfbeb_26 e :=
  conflict_iff _ _
example : tests check_1bec510dfbeb_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第十四条（节选）　在饮用水水源二级保护区内从事网箱养殖、旅游等活动的，应当按照规定采取有效措施，防止污染饮用水水体。
分句条件义务
-/
def check_a7ad57ee3bcb_14 : Branch := ⟨.d, "在饮用水水源二级保护区内从事网箱养殖、旅游等活动的", "", "按照规定采取有效措施，防止污染饮用水水体", ""⟩
theorem rule_a7ad57ee3bcb_14 (e) :
    evaluate check_a7ad57ee3bcb_14 e = .opposed ↔ Violated check_a7ad57ee3bcb_14 e :=
  conflict_iff _ _
example : tests check_a7ad57ee3bcb_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第三十三条（节选）　生态环境主管部门接到报告后，应当及时向本级人民政府报告，并抄送有关单位。
条件下的两项义务
-/
def check_a7ad57ee3bcb_33 : Branch := ⟨.dd, "生态环境主管部门接到报告后", "", "及时向本级人民政府报告", "抄送有关单位"⟩
theorem rule_a7ad57ee3bcb_33 (e) :
    evaluate check_a7ad57ee3bcb_33 e = .opposed ↔ Violated check_a7ad57ee3bcb_33 e :=
  conflict_iff _ _
example : tests check_a7ad57ee3bcb_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
