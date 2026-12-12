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

/- 《河池市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c75f25b00af
原文节选
第十三条（节选）　单位或者个人在物资仓储等场所饲养看护犬只的，应当设置日夜可辨识的显著警示标志，并采取有效措施防止犬只危害场所周边人员。
条件下的两项义务
-/
def check_02590ca1111b_13 : Branch := ⟨.dd, "单位或者个人在物资仓储等场所饲养看护犬只的", "", "设置日夜可辨识的显著警示标志", "采取有效措施防止犬只危害场所周边人员"⟩
theorem rule_02590ca1111b_13 (e) :
    evaluate check_02590ca1111b_13 e = .opposed ↔ Violated check_02590ca1111b_13 e :=
  conflict_iff _ _
example : tests check_02590ca1111b_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第八条（节选）　任何单位和个人应当尊重城市市容和环境卫生作业人员的劳动，不得妨碍、阻挠其履行职责。
义务与禁止
-/
def check_95c5dd905a4d_8 : Branch := ⟨.db, "", "任何单位和个人", "尊重城市市容和环境卫生作业人员的劳动", "妨碍、阻挠其履行职责"⟩
theorem rule_95c5dd905a4d_8 (e) :
    evaluate check_95c5dd905a4d_8 e = .opposed ↔ Violated check_95c5dd905a4d_8 e :=
  conflict_iff _ _
example : tests check_95c5dd905a4d_8 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第十二条（节选）　劝说、制止无效的，应当及时报告市容和环境卫生行政主管部门；
分句条件义务
-/
def check_95c5dd905a4d_12 : Branch := ⟨.d, "劝说、制止无效的", "", "及时报告市容和环境卫生行政主管部门", ""⟩
theorem rule_95c5dd905a4d_12 (e) :
    evaluate check_95c5dd905a4d_12 e = .opposed ↔ Violated check_95c5dd905a4d_12 e :=
  conflict_iff _ _
example : tests check_95c5dd905a4d_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第十七条（节选）　任何单位和个人不得擅自在道路路缘、道路隔离带以及人行道上搭建斜坡通道，不得擅自开挖进出口或者通道。
两项禁止
-/
def check_95c5dd905a4d_17 : Branch := ⟨.bb, "", "任何单位和个人", "擅自在道路路缘、道路隔离带以及人行道上搭建斜坡通道", "擅自开挖进出口或者通道"⟩
theorem rule_95c5dd905a4d_17 (e) :
    evaluate check_95c5dd905a4d_17 e = .opposed ↔ Violated check_95c5dd905a4d_17 e :=
  conflict_iff _ _
example : tests check_95c5dd905a4d_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第二十条（节选）　任何单位和个人不得擅自占用公共区域设置停车场或者擅自施划、撤销公共停车泊位，不得在公共停车泊位上设置路障、锥筒、地锁等阻碍车辆停放的设施。
两项禁止
-/
def check_95c5dd905a4d_20 : Branch := ⟨.bb, "", "任何单位和个人", "擅自占用公共区域设置停车场或者擅自施划、撤销公共停车泊位", "在公共停车泊位上设置路障、锥筒、地锁等阻碍车辆停放的设施"⟩
theorem rule_95c5dd905a4d_20 (e) :
    evaluate check_95c5dd905a4d_20 e = .opposed ↔ Violated check_95c5dd905a4d_20 e :=
  conflict_iff _ _
example : tests check_95c5dd905a4d_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文节选
第七条（节选）　市容环境卫生主管部门收到投诉、举报后，应当及时处理，并将处理结果反馈投诉人、举报人。
条件下的两项义务
-/
def check_409349986b61_7 : Branch := ⟨.dd, "市容环境卫生主管部门收到投诉、举报后", "", "及时处理", "将处理结果反馈投诉人、举报人"⟩
theorem rule_409349986b61_7 (e) :
    evaluate check_409349986b61_7 e = .opposed ↔ Violated check_409349986b61_7 e :=
  conflict_iff _ _
example : tests check_409349986b61_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文节选
第九条（节选）　市容环境卫生主管部门发放《建筑垃圾处置（排放）许可证》时，应当根据实际承运建筑垃圾的运输车辆数量配发相应的《建筑垃圾处置（排放）许可证》副本；
分句条件义务
-/
def check_409349986b61_9 : Branch := ⟨.d, "市容环境卫生主管部门发放《建筑垃圾处置（排放）许可证》时", "", "根据实际承运建筑垃圾的运输车辆数量配发相应的《建筑垃圾处置（排放）许可证》副本", ""⟩
theorem rule_409349986b61_9 (e) :
    evaluate check_409349986b61_9 e = .opposed ↔ Violated check_409349986b61_9 e :=
  conflict_iff _ _
example : tests check_409349986b61_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文节选
第十四条（节选）　市政工程需要进行管线铺设、道路开挖、管道清污、绿化等施工的，施工单位应当按照市政工程围蔽标准隔离作业，采取有效防尘保洁措施；
分句条件义务
-/
def check_409349986b61_14 : Branch := ⟨.d, "市政工程需要进行管线铺设、道路开挖、管道清污、绿化等施工的", "施工单位", "按照市政工程围蔽标准隔离作业，采取有效防尘保洁措施", ""⟩
theorem rule_409349986b61_14 (e) :
    evaluate check_409349986b61_14 e = .opposed ↔ Violated check_409349986b61_14 e :=
  conflict_iff _ _
example : tests check_409349986b61_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河池市文明行为促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e1554d6c01
原文节选
第七条（节选）　劝阻无效的，应当及时报告有关主管部门。
分句条件义务
-/
def check_7d17ccbfc9fd_7 : Branch := ⟨.d, "劝阻无效的", "", "及时报告有关主管部门", ""⟩
theorem rule_7d17ccbfc9fd_7 (e) :
    evaluate check_7d17ccbfc9fd_7 e = .opposed ↔ Violated check_7d17ccbfc9fd_7 e :=
  conflict_iff _ _
example : tests check_7d17ccbfc9fd_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河池市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3772c55c08
原文节选
第七条（节选）　安装机械式立体停车设备的，应当符合相关要求和技术标准，不得影响消防安全、通行安全和建筑物的结构安全。
条件下的义务与禁止
-/
def check_73ed7a73f7ae_7 : Branch := ⟨.db, "安装机械式立体停车设备的", "", "符合相关要求和技术标准", "影响消防安全、通行安全和建筑物的结构安全"⟩
theorem rule_73ed7a73f7ae_7 (e) :
    evaluate check_73ed7a73f7ae_7 e = .opposed ↔ Violated check_73ed7a73f7ae_7 e :=
  conflict_iff _ _
example : tests check_73ed7a73f7ae_7 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第十九条（节选）　列入保护名录的民间传世铜鼓需要出境的，应当向县（区）人民政府文化行政部门报告，并依法向文物进出境审核机构、海关办理出境手续。
条件下的两项义务
-/
def check_f16056c8603f_19 : Branch := ⟨.dd, "列入保护名录的民间传世铜鼓需要出境的", "", "向县（区）人民政府文化行政部门报告", "依法向文物进出境审核机构、海关办理出境手续"⟩
theorem rule_f16056c8603f_19 (e) :
    evaluate check_f16056c8603f_19 e = .opposed ↔ Violated check_f16056c8603f_19 e :=
  conflict_iff _ _
example : tests check_f16056c8603f_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文节选
第二十四条（节选）　违法建设当事人收到限期拆除违法建设决定后，应当在决定载明的期限内自行拆除违法建设；
分句条件义务
-/
def check_1160d2022599_24 : Branch := ⟨.d, "违法建设当事人收到限期拆除违法建设决定后", "", "在决定载明的期限内自行拆除违法建设", ""⟩
theorem rule_1160d2022599_24 (e) :
    evaluate check_1160d2022599_24 e = .opposed ↔ Violated check_1160d2022599_24 e :=
  conflict_iff _ _
example : tests check_1160d2022599_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文节选
第二十九条（节选）　城市管理主管部门或者乡（镇）人民政府对违法建设实施强制拆除的，应当书面通知当事人到场；
分句条件义务
-/
def check_1160d2022599_29 : Branch := ⟨.d, "城市管理主管部门或者乡（镇）人民政府对违法建设实施强制拆除的", "", "书面通知当事人到场", ""⟩
theorem rule_1160d2022599_29 (e) :
    evaluate check_1160d2022599_29 e = .opposed ↔ Violated check_1160d2022599_29 e :=
  conflict_iff _ _
example : tests check_1160d2022599_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文节选
第三十二条（节选）　对当事人合法权益造成损害的，应当依法予以赔偿。
分句条件义务
-/
def check_1160d2022599_32 : Branch := ⟨.d, "对当事人合法权益造成损害的", "", "依法予以赔偿", ""⟩
theorem rule_1160d2022599_32 (e) :
    evaluate check_1160d2022599_32 e = .opposed ↔ Violated check_1160d2022599_32 e :=
  conflict_iff _ _
example : tests check_1160d2022599_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河池市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10
原文节选
第十七条（节选）　整改后仍不合格的，应当撤销命名并予以公告。
分句条件义务
-/
def check_7554250bfca3_17 : Branch := ⟨.d, "整改后仍不合格的", "", "撤销命名并予以公告", ""⟩
theorem rule_7554250bfca3_17 (e) :
    evaluate check_7554250bfca3_17 e = .opposed ↔ Violated check_7554250bfca3_17 e :=
  conflict_iff _ _
example : tests check_7554250bfca3_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
