import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《遂宁市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042781a6a0e6c
原文节选
第三条（节选）　市、县（市、区）人民政府应当建立健全养老机构统筹协调、经费保障和综合监管机制，制定扶持政策，完善供给结构，促进养老机构规范运营。
并列四项任务
-/
def check_5c7da169b3a0_3 : Rule := ⟨"市、县（市、区）人民政府", "建立健全养老机构统筹协调、经费保障和综合监管机制", "制定扶持政策", ["完善供给结构", "促进养老机构规范运营"]⟩
theorem rule_5c7da169b3a0_3 (x : Record) :
    review check_5c7da169b3a0_3 x = .missing ↔ gap check_5c7da169b3a0_3 x :=
  missing_iff check_5c7da169b3a0_3 x
example : tests check_5c7da169b3a0_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第十二条（节选）　市、县（市、区）人民政府应当制定政策，扶持、促进农贸市场规范化建设和改造提升。
并列两项任务
-/
def check_e89975e9bbcb_12 : Rule := ⟨"市、县（市、区）人民政府", "制定政策", "扶持、促进农贸市场规范化建设和改造提升", []⟩
theorem rule_e89975e9bbcb_12 (x : Record) :
    review check_e89975e9bbcb_12 x = .missing ↔ gap check_e89975e9bbcb_12 x :=
  missing_iff check_e89975e9bbcb_12 x
example : tests check_e89975e9bbcb_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当支持智慧农贸市场建设，组织有关部门建立农贸市场智慧监管平台。
并列两项任务
-/
def check_e89975e9bbcb_26 : Rule := ⟨"市、县（市、区）人民政府", "支持智慧农贸市场建设", "组织有关部门建立农贸市场智慧监管平台", []⟩
theorem rule_e89975e9bbcb_26 (x : Record) :
    review check_e89975e9bbcb_26 x = .missing ↔ gap check_e89975e9bbcb_26 x :=
  missing_iff check_e89975e9bbcb_26 x
example : tests check_e89975e9bbcb_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当组织开展生活垃圾分类宣传，教育引导公众养成分类习惯。
并列两项任务
-/
def check_b6a3b6533ec8_24 : Rule := ⟨"市、县（市、区）人民政府", "组织开展生活垃圾分类宣传", "教育引导公众养成分类习惯", []⟩
theorem rule_b6a3b6533ec8_24 (x : Record) :
    review check_b6a3b6533ec8_24 x = .missing ↔ gap check_b6a3b6533ec8_24 x :=
  missing_iff check_b6a3b6533ec8_24 x
example : tests check_b6a3b6533ec8_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第三十三条（节选）　县（市、区）人民政府应当推动老旧小区（院落）配套设施改造，建立老旧小区（院落）物业管理长效机制。
并列两项任务
-/
def check_8fcc0df56b5b_33 : Rule := ⟨"县（市、区）人民政府", "推动老旧小区（院落）配套设施改造", "建立老旧小区（院落）物业管理长效机制", []⟩
theorem rule_8fcc0df56b5b_33 (x : Record) :
    review check_8fcc0df56b5b_33 x = .missing ↔ gap check_8fcc0df56b5b_33 x :=
  missing_iff check_8fcc0df56b5b_33 x
example : tests check_8fcc0df56b5b_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当加强集中式饮用水水源污染事故应急处理工作，组织编制污染事故应急预案，配备相应的应急救援物资。
并列三项任务
-/
def check_8b097fe53623_29 : Rule := ⟨"市、县（市、区）人民政府", "加强集中式饮用水水源污染事故应急处理工作", "组织编制污染事故应急预案", ["配备相应的应急救援物资"]⟩
theorem rule_8b097fe53623_29 (x : Record) :
    review check_8b097fe53623_29 x = .missing ↔ gap check_8b097fe53623_29 x :=
  missing_iff check_8b097fe53623_29 x
example : tests check_8b097fe53623_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
