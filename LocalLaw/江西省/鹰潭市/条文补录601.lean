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

/- 《江西阳际峰国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658
原文节选
第十二条（节选）　确需改变的，应当按照法定程序报国务院批准。
分句条件义务
-/
def check_af16bb8c4a13_12 : Branch := ⟨.d, "确需改变的", "", "按照法定程序报国务院批准", ""⟩
theorem rule_af16bb8c4a13_12 (e) :
    evaluate check_af16bb8c4a13_12 e = .opposed ↔ Violated check_af16bb8c4a13_12 e :=
  conflict_iff _ _
example : tests check_af16bb8c4a13_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文节选
第四条（节选）　市、区（市）人民政府每年向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时，应当报告本行政区域内信江饮用水水源保护情况，并向社会公开。
条件下的两项义务
-/
def check_b61346a612a5_4 : Branch := ⟨.dd, "市、区（市）人民政府每年向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时", "", "报告本行政区域内信江饮用水水源保护情况", "向社会公开"⟩
theorem rule_b61346a612a5_4 (e) :
    evaluate check_b61346a612a5_4 e = .opposed ↔ Violated check_b61346a612a5_4 e :=
  conflict_iff _ _
example : tests check_b61346a612a5_4 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文节选
第十二条（节选）　因取水口变化等原因确需调整的，应当及时提出调整方案，并按照规定的程序报请批准。
条件下的两项义务
-/
def check_b61346a612a5_12 : Branch := ⟨.dd, "因取水口变化等原因确需调整的", "", "及时提出调整方案", "按照规定的程序报请批准"⟩
theorem rule_b61346a612a5_12 (e) :
    evaluate check_b61346a612a5_12 e = .opposed ↔ Violated check_b61346a612a5_12 e :=
  conflict_iff _ _
example : tests check_b61346a612a5_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文节选
第三十三条（节选）　不属于本部门职责范围的，应当及时移交有处理权限的部门处理。
分句条件义务
-/
def check_b61346a612a5_33 : Branch := ⟨.d, "不属于本部门职责范围的", "", "及时移交有处理权限的部门处理", ""⟩
theorem rule_b61346a612a5_33 (e) :
    evaluate check_b61346a612a5_33 e = .opposed ↔ Violated check_b61346a612a5_33 e :=
  conflict_iff _ _
example : tests check_b61346a612a5_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹰潭市建设工地扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62cd5f250baa
原文节选
第八条（节选）　2.发现施工单位违反扬尘污染防治实施方案的，应当要求施工单位立即整改；
分句条件义务
-/
def check_344396f4155e_8 : Branch := ⟨.d, "2.发现施工单位违反扬尘污染防治实施方案的", "", "要求施工单位立即整改", ""⟩
theorem rule_344396f4155e_8 (e) :
    evaluate check_344396f4155e_8 e = .opposed ↔ Violated check_344396f4155e_8 e :=
  conflict_iff _ _
example : tests check_344396f4155e_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹰潭市建设工地扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62cd5f250baa
原文节选
第十二条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_344396f4155e_12 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_344396f4155e_12 (e) :
    evaluate check_344396f4155e_12 e = .opposed ↔ Violated check_344396f4155e_12 e :=
  conflict_iff _ _
example : tests check_344396f4155e_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹰潭市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181983198da01985ab043e67a7e
原文节选
第十四条（节选）　农业农村、生态环境主管部门和其他有关部门接到报告后，应当及时向本级人民政府报告，并启动应急预案。
条件下的两项义务
-/
def check_b9c1d544fdb0_14 : Branch := ⟨.dd, "农业农村、生态环境主管部门和其他有关部门接到报告后", "", "及时向本级人民政府报告", "启动应急预案"⟩
theorem rule_b9c1d544fdb0_14 (e) :
    evaluate check_b9c1d544fdb0_14 e = .opposed ↔ Violated check_b9c1d544fdb0_14 e :=
  conflict_iff _ _
example : tests check_b9c1d544fdb0_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
