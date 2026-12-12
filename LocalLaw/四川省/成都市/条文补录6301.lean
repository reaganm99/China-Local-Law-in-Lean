import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文节选
第十四条（节选）　出租人应当按规定如实登记并报送承租人及实际居住人信息，
明示办理依据核对
-/
def check_5fd4f1b8ea7f_14 : Rule :=
  ⟨"出租人应当", false, "按规定", "如实登记并报送承租人及实际居住人信息", .rules, false⟩
theorem rule_5fd4f1b8ea7f_14 (e : Evidence) :
    review check_5fd4f1b8ea7f_14 e = .met ↔ observed check_5fd4f1b8ea7f_14 e :=
  met_iff check_5fd4f1b8ea7f_14 e
example : tests check_5fd4f1b8ea7f_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第二十九条（节选）　新建排放大气污染物的工业项目，应当按照规定进入产业功能区或者其他指定区域。
明示办理依据核对
-/
def check_e5d34c41c2db_29 : Rule :=
  ⟨"新建排放大气污染物的工业项目，应当", false, "按照规定", "进入产业功能区或者其他指定区域", .rules, false⟩
theorem rule_e5d34c41c2db_29 (e : Evidence) :
    review check_e5d34c41c2db_29 e = .met ↔ observed check_e5d34c41c2db_29 e :=
  met_iff check_e5d34c41c2db_29 e
example : tests check_e5d34c41c2db_29 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第二十五条（节选）　因特殊情况需要挖掘的，应当按照相关规定，经市或者区（市）县人民政府批准，
明示办理依据核对
-/
def check_9d62371b0773_25 : Rule :=
  ⟨"因特殊情况需要挖掘的，应当", false, "按照相关规定", "经市或者区（市）县人民政府批准", .rules, false⟩
theorem rule_9d62371b0773_25 (e : Evidence) :
    review check_9d62371b0773_25 e = .met ↔ observed check_9d62371b0773_25 e :=
  met_iff check_9d62371b0773_25 e
example : tests check_9d62371b0773_25 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文节选
第四十一条（节选）　网信部门以及有关部门在履行数据安全监管职责中，发现数据处理活动存在较大安全风险的，应当按照规定督促有关组织、个人采取整改措施，
明示办理依据核对
-/
def check_d102e837a934_41 : Rule :=
  ⟨"网信部门以及有关部门在履行数据安全监管职责中，发现数据处理活动存在较大安全风险的，应当", false, "按照规定", "督促有关组织、个人采取整改措施", .rules, false⟩
theorem rule_d102e837a934_41 (e : Evidence) :
    review check_d102e837a934_41 e = .met ↔ observed check_d102e837a934_41 e :=
  met_iff check_d102e837a934_41 e
example : tests check_d102e837a934_41 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文节选
第三十二条（节选）　船舶应当按照规定设置或者改造生活污水存储设施、船舶垃圾储存容器，
明示办理依据核对
-/
def check_709a0cf85ff7_32 : Rule :=
  ⟨"船舶应当", false, "按照规定", "设置或者改造生活污水存储设施、船舶垃圾储存容器", .rules, false⟩
theorem rule_709a0cf85ff7_32 (e : Evidence) :
    review check_709a0cf85ff7_32 e = .met ↔ observed check_709a0cf85ff7_32 e :=
  met_iff check_709a0cf85ff7_32 e
example : tests check_709a0cf85ff7_32 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
