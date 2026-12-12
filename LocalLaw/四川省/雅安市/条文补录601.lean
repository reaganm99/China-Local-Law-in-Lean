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

/- 《雅安市农村生活垃圾分类处理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570360aa4b8a
原文节选
第十三条（节选）　垃圾清运员发现单位或者个人投放生活垃圾不符合初步分类规定的，应当及时劝导；
分句条件义务
-/
def check_e2921eecb814_13 : Branch := ⟨.d, "垃圾清运员发现单位或者个人投放生活垃圾不符合初步分类规定的", "", "及时劝导", ""⟩
theorem rule_e2921eecb814_13 (e) :
    evaluate check_e2921eecb814_13 e = .opposed ↔ Violated check_e2921eecb814_13 e :=
  conflict_iff _ _
example : tests check_e2921eecb814_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《雅安市城区公共停车场管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca56c3102049a
原文节选
第十条（节选）　利用广场、公园绿地等公共设施的地下空间建设公共停车场的，应当符合有关建设标准和规范，不得影响广场、公园绿地等公共设施原有使用功能和安全。
条件下的义务与禁止
-/
def check_27469e382ad1_10 : Branch := ⟨.db, "利用广场、公园绿地等公共设施的地下空间建设公共停车场的", "", "符合有关建设标准和规范", "影响广场、公园绿地等公共设施原有使用功能和安全"⟩
theorem rule_27469e382ad1_10 (e) :
    evaluate check_27469e382ad1_10 e = .opposed ↔ Violated check_27469e382ad1_10 e :=
  conflict_iff _ _
example : tests check_27469e382ad1_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《雅安市城区公共停车场管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca56c3102049a
原文节选
第十一条（节选）　公安机关交通管理部门在设置和调整道路临时停车泊位前，应当充分听取公众意见，并向社会公告。
条件下的两项义务
-/
def check_27469e382ad1_11 : Branch := ⟨.dd, "公安机关交通管理部门在设置和调整道路临时停车泊位前", "", "充分听取公众意见", "向社会公告"⟩
theorem rule_27469e382ad1_11 (e) :
    evaluate check_27469e382ad1_11 e = .opposed ↔ Violated check_27469e382ad1_11 e :=
  conflict_iff _ _
example : tests check_27469e382ad1_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《雅安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba
原文节选
第十八条（节选）　不听劝阻或者制止无效的，应当及时报告有关主管部门。
分句条件义务
-/
def check_b9cd9e1204d7_18 : Branch := ⟨.d, "不听劝阻或者制止无效的", "", "及时报告有关主管部门", ""⟩
theorem rule_b9cd9e1204d7_18 (e) :
    evaluate check_b9cd9e1204d7_18 e = .opposed ↔ Violated check_b9cd9e1204d7_18 e :=
  conflict_iff _ _
example : tests check_b9cd9e1204d7_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《雅安市自然灾害应急避险若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b26f6e53eff
原文节选
第十条（节选）　情况紧急时，乡（镇）人民政府、街道办事处和村（居）民委员会应当根据应急预案，组织应急避险。
分句条件义务
-/
def check_fadea460627b_10 : Branch := ⟨.d, "情况紧急时", "乡（镇）人民政府、街道办事处和村（居）民委员会", "根据应急预案，组织应急避险", ""⟩
theorem rule_fadea460627b_10 (e) :
    evaluate check_fadea460627b_10 e = .opposed ↔ Violated check_fadea460627b_10 e :=
  conflict_iff _ _
example : tests check_fadea460627b_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《雅安市自然灾害应急避险若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b26f6e53eff
原文节选
第十四条（节选）　市、县（区）人民政府在组织自然灾害应急避险时，应当根据实际情况，及时组织人员撤离自然灾害威胁区域；
分句条件义务
-/
def check_fadea460627b_14 : Branch := ⟨.d, "市、县（区）人民政府在组织自然灾害应急避险时", "", "根据实际情况，及时组织人员撤离自然灾害威胁区域", ""⟩
theorem rule_fadea460627b_14 (e) :
    evaluate check_fadea460627b_14 e = .opposed ↔ Violated check_fadea460627b_14 e :=
  conflict_iff _ _
example : tests check_fadea460627b_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第二十条（节选）　施工结束后，项目施工单位应当及时恢复原状，并报请水行政主管部门组织验收。
条件下的两项义务
-/
def check_8eb83104e554_20 : Branch := ⟨.dd, "施工结束后", "项目施工单位", "及时恢复原状", "报请水行政主管部门组织验收"⟩
theorem rule_8eb83104e554_20 (e) :
    evaluate check_8eb83104e554_20 e = .opposed ↔ Violated check_8eb83104e554_20 e :=
  conflict_iff _ _
example : tests check_8eb83104e554_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第二十九条（节选）　劝阻、制止无效的，应当及时向城镇排水主管部门举报。
分句条件义务
-/
def check_8eb83104e554_29 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时向城镇排水主管部门举报", ""⟩
theorem rule_8eb83104e554_29 (e) :
    evaluate check_8eb83104e554_29 e = .opposed ↔ Violated check_8eb83104e554_29 e :=
  conflict_iff _ _
example : tests check_8eb83104e554_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
