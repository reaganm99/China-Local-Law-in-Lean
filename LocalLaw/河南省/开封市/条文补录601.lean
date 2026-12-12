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

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第二十二条（节选）　确需更改或者取消的，地名主管部门应当采取听证会、论证会等形式听取意见，并按照相关程序申报。
条件下的两项义务
-/
def check_fdace2a45291_22 : Branch := ⟨.dd, "确需更改或者取消的", "地名主管部门", "采取听证会、论证会等形式听取意见", "按照相关程序申报"⟩
theorem rule_fdace2a45291_22 (e) :
    evaluate check_fdace2a45291_22 e = .opposed ↔ Violated check_fdace2a45291_22 e :=
  conflict_iff _ _
example : tests check_fdace2a45291_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第三十五条（节选）　现有与开封古城风貌不相协调的，应当予以改造。
分句条件义务
-/
def check_fdace2a45291_35 : Branch := ⟨.d, "现有与开封古城风貌不相协调的", "", "予以改造", ""⟩
theorem rule_fdace2a45291_35 (e) :
    evaluate check_fdace2a45291_35 e = .opposed ↔ Violated check_fdace2a45291_35 e :=
  conflict_iff _ _
example : tests check_fdace2a45291_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第九条（节选）　中小学校、幼儿园布局专项规划确需变更的，应当按照原审批程序报请批准和备案，并向社会公布。
条件下的两项义务
-/
def check_07ae270b0e0c_9 : Branch := ⟨.dd, "中小学校、幼儿园布局专项规划确需变更的", "", "按照原审批程序报请批准和备案", "向社会公布"⟩
theorem rule_07ae270b0e0c_9 (e) :
    evaluate check_07ae270b0e0c_9 e = .opposed ↔ Violated check_07ae270b0e0c_9 e :=
  conflict_iff _ _
example : tests check_07ae270b0e0c_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第十六条（节选）　不适宜直接向服务窗口授权的，应当通过在线审批或者向政务服务大厅派驻具有审批权限的工作人员等方式，推动政务服务事项当场办结。
分句条件义务
-/
def check_d65569935e14_16 : Branch := ⟨.d, "不适宜直接向服务窗口授权的", "", "通过在线审批或者向政务服务大厅派驻具有审批权限的工作人员等方式，推动政务服务事项当场办结", ""⟩
theorem rule_d65569935e14_16 (e) :
    evaluate check_d65569935e14_16 e = .opposed ↔ Violated check_d65569935e14_16 e :=
  conflict_iff _ _
example : tests check_d65569935e14_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第三十二条（节选）　破产企业进入重整的，金融机构应当及时变更、修复企业信用信息；
分句条件义务
-/
def check_d65569935e14_32 : Branch := ⟨.d, "破产企业进入重整的", "金融机构", "及时变更、修复企业信用信息", ""⟩
theorem rule_d65569935e14_32 (e) :
    evaluate check_d65569935e14_32 e = .opposed ↔ Violated check_d65569935e14_32 e :=
  conflict_iff _ _
example : tests check_d65569935e14_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第十九条（节选）　按照改变后的使用功能需要配建停车场或者提高停车位配建标准的，应当按照配建标准配建停车场或者增建停车泊位。
分句条件义务
-/
def check_222aa06450e5_19 : Branch := ⟨.d, "按照改变后的使用功能需要配建停车场或者提高停车位配建标准的", "", "按照配建标准配建停车场或者增建停车泊位", ""⟩
theorem rule_222aa06450e5_19 (e) :
    evaluate check_222aa06450e5_19 e = .opposed ↔ Violated check_222aa06450e5_19 e :=
  conflict_iff _ _
example : tests check_222aa06450e5_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第二十三条（节选）　大型公共建筑、民用建筑以及其他重大建设项目立项时，市、区人民政府应当依法组织公安机关等有关部门进行道路交通影响评价，防止出现交通拥堵和停车矛盾。
分句条件义务
-/
def check_222aa06450e5_23 : Branch := ⟨.d, "大型公共建筑、民用建筑以及其他重大建设项目立项时", "市、区人民政府", "依法组织公安机关等有关部门进行道路交通影响评价，防止出现交通拥堵和停车矛盾", ""⟩
theorem rule_222aa06450e5_23 (e) :
    evaluate check_222aa06450e5_23 e = .opposed ↔ Violated check_222aa06450e5_23 e :=
  conflict_iff _ _
example : tests check_222aa06450e5_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第三十六条（节选）　未设置非机动车停放区的，不得妨碍其他车辆和行人通行，不得影响市容环境。
条件下的两项禁止
-/
def check_222aa06450e5_36 : Branch := ⟨.bb, "未设置非机动车停放区的", "", "妨碍其他车辆和行人通行", "影响市容环境"⟩
theorem rule_222aa06450e5_36 (e) :
    evaluate check_222aa06450e5_36 e = .opposed ↔ Violated check_222aa06450e5_36 e :=
  conflict_iff _ _
example : tests check_222aa06450e5_36 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文节选
第二十条（节选）　不具备检测能力的，应当委托具有相应资质的水质检测机构进行检测并出具检测报告。
分句条件义务
-/
def check_d585e90fe0a9_20 : Branch := ⟨.d, "不具备检测能力的", "", "委托具有相应资质的水质检测机构进行检测并出具检测报告", ""⟩
theorem rule_d585e90fe0a9_20 (e) :
    evaluate check_d585e90fe0a9_20 e = .opposed ↔ Violated check_d585e90fe0a9_20 e :=
  conflict_iff _ _
example : tests check_d585e90fe0a9_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文节选
第二十九条（节选）　使用城市公共供水的，应当在指定地点从标有特定标记的取水设施取水，按量计费。
分句条件义务
-/
def check_d585e90fe0a9_29 : Branch := ⟨.d, "使用城市公共供水的", "", "在指定地点从标有特定标记的取水设施取水，按量计费", ""⟩
theorem rule_d585e90fe0a9_29 (e) :
    evaluate check_d585e90fe0a9_29 e = .opposed ↔ Violated check_d585e90fe0a9_29 e :=
  conflict_iff _ _
example : tests check_d585e90fe0a9_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第十条（节选）　确需变更的，城乡规划行政主管部门应当征询城市绿化行政主管部门的意见，并按照原批准程序重新审批。
条件下的两项义务
-/
def check_025ff1eca78b_10 : Branch := ⟨.dd, "确需变更的", "城乡规划行政主管部门", "征询城市绿化行政主管部门的意见", "按照原批准程序重新审批"⟩
theorem rule_025ff1eca78b_10 (e) :
    evaluate check_025ff1eca78b_10 e = .opposed ↔ Violated check_025ff1eca78b_10 e :=
  conflict_iff _ _
example : tests check_025ff1eca78b_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文节选
第十三条（节选）　破坏或者影响文物保护单位历史风貌的，应当逐步拆迁或者改造。
分句条件义务
-/
def check_fa2ed1f8c149_13 : Branch := ⟨.d, "破坏或者影响文物保护单位历史风貌的", "", "逐步拆迁或者改造", ""⟩
theorem rule_fa2ed1f8c149_13 (e) :
    evaluate check_fa2ed1f8c149_13 e = .opposed ↔ Violated check_fa2ed1f8c149_13 e :=
  conflict_iff _ _
example : tests check_fa2ed1f8c149_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第十三条（节选）　确需变更的，必须按照原报批程序批准，并向社会公布。
条件下的两项义务
-/
def check_f8defeea56dd_13 : Branch := ⟨.dd, "确需变更的", "", "按照原报批程序批准", "向社会公布"⟩
theorem rule_f8defeea56dd_13 (e) :
    evaluate check_f8defeea56dd_13 e = .opposed ↔ Violated check_f8defeea56dd_13 e :=
  conflict_iff _ _
example : tests check_f8defeea56dd_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第三十四条（节选）　被检查单位应当给予配合，不得拒绝或者阻碍水行政主管部门监督检查人员依法执行职务。
义务与禁止
-/
def check_f8defeea56dd_34 : Branch := ⟨.db, "", "被检查单位", "给予配合", "拒绝或者阻碍水行政主管部门监督检查人员依法执行职务"⟩
theorem rule_f8defeea56dd_34 (e) :
    evaluate check_f8defeea56dd_34 e = .opposed ↔ Violated check_f8defeea56dd_34 e :=
  conflict_iff _ _
example : tests check_f8defeea56dd_34 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
