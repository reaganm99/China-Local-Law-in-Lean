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

/- 《防城港市人民代表大会常务委员会关于查处非法开采海砂的规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b080bdbb82967
原文节选
第十一条（节选）　造成生态环境损害的，应当依法承担修复责任和损害赔偿责任。
分句条件义务
-/
def check_95a4e6def065_11 : Branch := ⟨.d, "造成生态环境损害的", "", "依法承担修复责任和损害赔偿责任", ""⟩
theorem rule_95a4e6def065_11 (e) :
    evaluate check_95a4e6def065_11 e = .opposed ↔ Violated check_95a4e6def065_11 e :=
  conflict_iff _ _
example : tests check_95a4e6def065_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文节选
第三十条（节选）　交通运输主管部门作出运营线路、站点、时间或者班次临时调整决定的，应当及时通知运营企业，并向社会公告。
条件下的两项义务
-/
def check_3ef4a50c3a1c_30 : Branch := ⟨.dd, "交通运输主管部门作出运营线路、站点、时间或者班次临时调整决定的", "", "及时通知运营企业", "向社会公告"⟩
theorem rule_3ef4a50c3a1c_30 (e) :
    evaluate check_3ef4a50c3a1c_30 e = .opposed ↔ Violated check_3ef4a50c3a1c_30 e :=
  conflict_iff _ _
example : tests check_3ef4a50c3a1c_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《防城港市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286
原文节选
第十二条（节选）　携带外地犬只进入本市行政区域的，应当遵守本规定，并持有有效的犬只狂犬病免疫证明；
条件下的两项义务
-/
def check_e51e5c80cafb_12 : Branch := ⟨.dd, "携带外地犬只进入本市行政区域的", "", "遵守本规定", "持有有效的犬只狂犬病免疫证明"⟩
theorem rule_e51e5c80cafb_12 (e) :
    evaluate check_e51e5c80cafb_12 e = .opposed ↔ Violated check_e51e5c80cafb_12 e :=
  conflict_iff _ _
example : tests check_e51e5c80cafb_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《防城港市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286
原文节选
第十六条（节选）　重点管理区内养犬的，应当向养犬登记机关缴纳养犬管理服务费，收费标准按照规定报有关部门批准后施行。
分句条件义务
-/
def check_e51e5c80cafb_16 : Branch := ⟨.d, "重点管理区内养犬的", "", "向养犬登记机关缴纳养犬管理服务费，收费标准按照规定报有关部门批准后施行", ""⟩
theorem rule_e51e5c80cafb_16 (e) :
    evaluate check_e51e5c80cafb_16 e = .opposed ↔ Violated check_e51e5c80cafb_16 e :=
  conflict_iff _ _
example : tests check_e51e5c80cafb_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文节选
第九条（节选）　农贸市场专项规划经批准后，不得擅自修改；
分句条件禁止
-/
def check_46ffe9ea3ee1_9 : Branch := ⟨.b, "农贸市场专项规划经批准后", "", "擅自修改", ""⟩
theorem rule_46ffe9ea3ee1_9 (e) :
    evaluate check_46ffe9ea3ee1_9 e = .opposed ↔ Violated check_46ffe9ea3ee1_9 e :=
  conflict_iff _ _
example : tests check_46ffe9ea3ee1_9 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文节选
第十条（节选）　市、县（市、区）人民政府在新城区建设和旧城区改造时，应当将农贸市场作为服务配套设施进行规划，保障农贸市场用地需求。
分句条件义务
-/
def check_46ffe9ea3ee1_10 : Branch := ⟨.d, "市、县（市、区）人民政府在新城区建设和旧城区改造时", "", "将农贸市场作为服务配套设施进行规划，保障农贸市场用地需求", ""⟩
theorem rule_46ffe9ea3ee1_10 (e) :
    evaluate check_46ffe9ea3ee1_10 e = .opposed ↔ Violated check_46ffe9ea3ee1_10 e :=
  conflict_iff _ _
example : tests check_46ffe9ea3ee1_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文节选
第十四条（节选）　不符合农贸市场建设规范的，市、县（市、区）人民政府应当采取有效措施引导、鼓励、督促农贸市场开办者进行升级改造。
分句条件义务
-/
def check_46ffe9ea3ee1_14 : Branch := ⟨.d, "不符合农贸市场建设规范的", "市、县（市、区）人民政府", "采取有效措施引导、鼓励、督促农贸市场开办者进行升级改造", ""⟩
theorem rule_46ffe9ea3ee1_14 (e) :
    evaluate check_46ffe9ea3ee1_14 e = .opposed ↔ Violated check_46ffe9ea3ee1_14 e :=
  conflict_iff _ _
example : tests check_46ffe9ea3ee1_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文节选
第二十六条（节选）　车辆进入农贸市场装卸货物的，应当按照规定的路线、区域行驶和装卸；
分句条件义务
-/
def check_46ffe9ea3ee1_26 : Branch := ⟨.d, "车辆进入农贸市场装卸货物的", "", "按照规定的路线、区域行驶和装卸", ""⟩
theorem rule_46ffe9ea3ee1_26 (e) :
    evaluate check_46ffe9ea3ee1_26 e = .opposed ↔ Violated check_46ffe9ea3ee1_26 e :=
  conflict_iff _ _
example : tests check_46ffe9ea3ee1_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第十四条（节选）　劝说、制止无效的，应当及时报告市容和环境卫生行政主管部门；
分句条件义务
-/
def check_4ea739918036_14 : Branch := ⟨.d, "劝说、制止无效的", "", "及时报告市容和环境卫生行政主管部门", ""⟩
theorem rule_4ea739918036_14 (e) :
    evaluate check_4ea739918036_14 e = .opposed ↔ Violated check_4ea739918036_14 e :=
  conflict_iff _ _
example : tests check_4ea739918036_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第十六条（节选）　经批准临时占用城市道路、公共场地举办文化、体育、公益或者商业活动的，应当设置临时环境卫生设施，并在活动结束后及时清除临时设施和废弃物。
条件下的两项义务
-/
def check_4ea739918036_16 : Branch := ⟨.dd, "经批准临时占用城市道路、公共场地举办文化、体育、公益或者商业活动的", "", "设置临时环境卫生设施", "在活动结束后及时清除临时设施和废弃物"⟩
theorem rule_4ea739918036_16 (e) :
    evaluate check_4ea739918036_16 e = .opposed ↔ Violated check_4ea739918036_16 e :=
  conflict_iff _ _
example : tests check_4ea739918036_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第二十六条（节选）　任何单位和个人不得擅自占用城市公共区域设置停车场或者擅自施划、撤销停车泊位，不得阻碍或者设置障碍影响停车泊位正常使用。
两项禁止
-/
def check_4ea739918036_26 : Branch := ⟨.bb, "", "任何单位和个人", "擅自占用城市公共区域设置停车场或者擅自施划、撤销停车泊位", "阻碍或者设置障碍影响停车泊位正常使用"⟩
theorem rule_4ea739918036_26 (e) :
    evaluate check_4ea739918036_26 e = .opposed ↔ Violated check_4ea739918036_26 e :=
  conflict_iff _ _
example : tests check_4ea739918036_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文节选
第九条（节选）　城市管理等有关主管部门收到投诉、举报后，应当及时处理，并将处理结果反馈投诉人、举报人。
条件下的两项义务
-/
def check_896600d8b3fc_9 : Branch := ⟨.dd, "城市管理等有关主管部门收到投诉、举报后", "", "及时处理", "将处理结果反馈投诉人、举报人"⟩
theorem rule_896600d8b3fc_9 (e) :
    evaluate check_896600d8b3fc_9 e = .opposed ↔ Violated check_896600d8b3fc_9 e :=
  conflict_iff _ _
example : tests check_896600d8b3fc_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
