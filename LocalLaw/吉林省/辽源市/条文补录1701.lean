import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第四条（节选）　市、县（区）人民政府应当加强对冰雪产业发展工作的组织领导，
加强工作
-/
def check_da4e42fac18c_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对冰雪产业发展工作的组织领导"⟩
theorem rule_da4e42fac18c_4 (e : Evidence) :
    review check_da4e42fac18c_4 e = .missing ↔ gap check_da4e42fac18c_4 e :=
  gap_iff check_da4e42fac18c_4 e
example : tests check_da4e42fac18c_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第四条（节选）　市、县（区）人民政府应当组织编制城乡社区服务体系建设规划，
组织活动
-/
def check_81363e7a7b78_4 : Rule := ⟨"市、县（区）人民政府", .organize, "编制城乡社区服务体系建设规划"⟩
theorem rule_81363e7a7b78_4 (e : Evidence) :
    review check_81363e7a7b78_4 e = .missing ↔ gap check_81363e7a7b78_4 e :=
  gap_iff check_81363e7a7b78_4 e
example : tests check_81363e7a7b78_4 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第三十八条（节选）　市、县（区）人民政府应当加强对城乡社区治理经费使用的管理和监督，
加强工作
-/
def check_81363e7a7b78_38 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对城乡社区治理经费使用的管理和监督"⟩
theorem rule_81363e7a7b78_38 (e : Evidence) :
    review check_81363e7a7b78_38 e = .missing ↔ gap check_81363e7a7b78_38 e :=
  gap_iff check_81363e7a7b78_38 e
example : tests check_81363e7a7b78_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第五十九条（节选）　市城市供热主管部门应当组织相关部门对供热经营企业在从事供热经营活动中履行责任和义务情况进行总体评价。
组织活动
-/
def check_8899824e13c3_59 : Rule := ⟨"市城市供热主管部门", .organize, "相关部门对供热经营企业在从事供热经营活动中履行责任和义务情况进行总体评价"⟩
theorem rule_8899824e13c3_59 (e : Evidence) :
    review check_8899824e13c3_59 e = .missing ↔ gap check_8899824e13c3_59 e :=
  gap_iff check_8899824e13c3_59 e
example : tests check_8899824e13c3_59 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文节选
第五条（节选）　市、区人民政府应当加强对建筑外立面管理工作的组织和领导，
加强工作
-/
def check_6e7b49deac7d_5 : Rule := ⟨"市、区人民政府", .strengthen, "对建筑外立面管理工作的组织和领导"⟩
theorem rule_6e7b49deac7d_5 (e : Evidence) :
    review check_6e7b49deac7d_5 e = .missing ↔ gap check_6e7b49deac7d_5 e :=
  gap_iff check_6e7b49deac7d_5 e
example : tests check_6e7b49deac7d_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文节选
第四条（节选）　市、县（区）人民政府应当加强对生活垃圾分类管理工作的领导，
加强工作
-/
def check_1b2583f55ed4_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对生活垃圾分类管理工作的领导"⟩
theorem rule_1b2583f55ed4_4 (e : Evidence) :
    review check_1b2583f55ed4_4 e = .missing ↔ gap check_1b2583f55ed4_4 e :=
  gap_iff check_1b2583f55ed4_4 e
example : tests check_1b2583f55ed4_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第二十四条（节选）　市、县(区)人民政府应当加强文明行为促进工作基础设施的规划、建设、管理和经费保障。
加强工作
-/
def check_4bd7faafca9d_24 : Rule := ⟨"市、县(区)人民政府", .strengthen, "文明行为促进工作基础设施的规划、建设、管理和经费保障"⟩
theorem rule_4bd7faafca9d_24 (e : Evidence) :
    review check_4bd7faafca9d_24 e = .missing ↔ gap check_4bd7faafca9d_24 e :=
  gap_iff check_4bd7faafca9d_24 e
example : tests check_4bd7faafca9d_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽源市河道垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fcd7ca5504
原文节选
第五条（节选）　市、县（区）人民政府应当加强对河道垃圾治理工作的领导，
加强工作
-/
def check_5e7102f40bf4_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对河道垃圾治理工作的领导"⟩
theorem rule_5e7102f40bf4_5 (e : Evidence) :
    review check_5e7102f40bf4_5 e = .missing ↔ gap check_5e7102f40bf4_5 e :=
  gap_iff check_5e7102f40bf4_5 e
example : tests check_5e7102f40bf4_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽源市河道垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fcd7ca5504
原文节选
第十七条（节选）　市、县（区）人民政府应当加强对河道垃圾治理资金和设施的投入，
加强工作
-/
def check_5e7102f40bf4_17 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对河道垃圾治理资金和设施的投入"⟩
theorem rule_5e7102f40bf4_17 (e : Evidence) :
    review check_5e7102f40bf4_17 e = .missing ↔ gap check_5e7102f40bf4_17 e :=
  gap_iff check_5e7102f40bf4_17 e
example : tests check_5e7102f40bf4_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
