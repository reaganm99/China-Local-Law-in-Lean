import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第五条（节选）　工会牵头会同有关部门深化产业工人队伍建设改革，加强产业工人思想政治工作，提高产业工人队伍整体素质，维护产业工人合法权益，支持、督促企业履行产业工人队伍建设责任。
指定主体实际经办的核对
-/
def check_e801fdbc44eb_5 : Rule :=
  ⟨"工会", "工会", "牵头会同有关部门深化产业工人队伍建设改革，加强产业工人思想政治工作，提高产业工人队伍整体素质，维护产业工人合法权益，支持、督促企业履行产业工人队伍建设责任", .routine⟩
theorem rule_e801fdbc44eb_5 (e : Evidence) :
    completed check_e801fdbc44eb_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_e801fdbc44eb_5.scope = .yes ∧
    e.identity check_e801fdbc44eb_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e801fdbc44eb_5.office check_e801fdbc44eb_5.task = .yes ∧
    e.recorded check_e801fdbc44eb_5.office check_e801fdbc44eb_5.task = .yes ∧ routeCheck check_e801fdbc44eb_5.route e = .yes :=
  completed_iff check_e801fdbc44eb_5 e
example : tests check_e801fdbc44eb_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文节选
第四条（节选）　市和崂山区、黄岛区、城阳区及各县级市民政部门主管本行政区域的地名工作。
指定主体实际经办的核对
-/
def check_757790bf5f3e_4 : Rule :=
  ⟨"市和崂山区、黄岛区、城阳区及各县级市民政部门", "市和崂山区、黄岛区、城阳区及各县级市民政部门", "主管本行政区域的地名工作", .routine⟩
theorem rule_757790bf5f3e_4 (e : Evidence) :
    completed check_757790bf5f3e_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_757790bf5f3e_4.scope = .yes ∧
    e.identity check_757790bf5f3e_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_757790bf5f3e_4.office check_757790bf5f3e_4.task = .yes ∧
    e.recorded check_757790bf5f3e_4.office check_757790bf5f3e_4.task = .yes ∧ routeCheck check_757790bf5f3e_4.route e = .yes :=
  completed_iff check_757790bf5f3e_4 e
example : tests check_757790bf5f3e_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第八条（节选）　城市供水行政主管部门按照城市供水专业规划和城市用水需求,组织制定城市公共供水设施年度建设计划,按照规定程序报批后组织实施。
指定主体实际经办的核对
-/
def check_4b925ffb6665_8 : Rule :=
  ⟨"城市供水行政主管部门", "城市供水行政主管部门", "按照城市供水专业规划和城市用水需求,组织制定城市公共供水设施年度建设计划,按照规定程序报批后组织实施", .routine⟩
theorem rule_4b925ffb6665_8 (e : Evidence) :
    completed check_4b925ffb6665_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_4b925ffb6665_8.scope = .yes ∧
    e.identity check_4b925ffb6665_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4b925ffb6665_8.office check_4b925ffb6665_8.task = .yes ∧
    e.recorded check_4b925ffb6665_8.office check_4b925ffb6665_8.task = .yes ∧ routeCheck check_4b925ffb6665_8.route e = .yes :=
  completed_iff check_4b925ffb6665_8 e
example : tests check_4b925ffb6665_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第二十六条（节选）　供水企业按照结算水表显示的当期用水量收取水费。
指定主体实际经办的核对
-/
def check_4b925ffb6665_26 : Rule :=
  ⟨"供水企业", "供水企业", "按照结算水表显示的当期用水量收取水费", .routine⟩
theorem rule_4b925ffb6665_26 (e : Evidence) :
    completed check_4b925ffb6665_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_4b925ffb6665_26.scope = .yes ∧
    e.identity check_4b925ffb6665_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4b925ffb6665_26.office check_4b925ffb6665_26.task = .yes ∧
    e.recorded check_4b925ffb6665_26.office check_4b925ffb6665_26.task = .yes ∧ routeCheck check_4b925ffb6665_26.route e = .yes :=
  completed_iff check_4b925ffb6665_26 e
example : tests check_4b925ffb6665_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第五条（节选）　青岛市房产管理局是青岛市人民政府管理城市公有房产的行政主管部门。
指定主体实际经办的核对
-/
def check_4b8f453a6c21_5 : Rule :=
  ⟨"青岛市房产管理局是青岛市人民政府", "青岛市房产管理局是青岛市人民政府", "管理城市公有房产的行政主管部门", .routine⟩
theorem rule_4b8f453a6c21_5 (e : Evidence) :
    completed check_4b8f453a6c21_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_4b8f453a6c21_5.scope = .yes ∧
    e.identity check_4b8f453a6c21_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4b8f453a6c21_5.office check_4b8f453a6c21_5.task = .yes ∧
    e.recorded check_4b8f453a6c21_5.office check_4b8f453a6c21_5.task = .yes ∧ routeCheck check_4b8f453a6c21_5.route e = .yes :=
  completed_iff check_4b8f453a6c21_5 e
example : tests check_4b8f453a6c21_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第十条（节选）　房管机关对城市公有房屋负有技术、质量鉴定的责任。
指定主体实际经办的核对
-/
def check_4b8f453a6c21_10 : Rule :=
  ⟨"房管机关", "房管机关", "对城市公有房屋负有技术、质量鉴定的责任", .routine⟩
theorem rule_4b8f453a6c21_10 (e : Evidence) :
    completed check_4b8f453a6c21_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_4b8f453a6c21_10.scope = .yes ∧
    e.identity check_4b8f453a6c21_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4b8f453a6c21_10.office check_4b8f453a6c21_10.task = .yes ∧
    e.recorded check_4b8f453a6c21_10.office check_4b8f453a6c21_10.task = .yes ∧ routeCheck check_4b8f453a6c21_10.route e = .yes :=
  completed_iff check_4b8f453a6c21_10 e
example : tests check_4b8f453a6c21_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第五条（节选）　市综合行政执法部门负责全市城市管理综合行政执法的统筹协调和指导、监督、考核等工作，并承担职责范围内的行政执法工作。
指定主体实际经办的核对
-/
def check_606dcbaa7d03_5 : Rule :=
  ⟨"市综合行政执法部门", "市综合行政执法部门", "负责全市城市管理综合行政执法的统筹协调和指导、监督、考核等工作，并承担职责范围内的行政执法工作", .routine⟩
theorem rule_606dcbaa7d03_5 (e : Evidence) :
    completed check_606dcbaa7d03_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_606dcbaa7d03_5.scope = .yes ∧
    e.identity check_606dcbaa7d03_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_606dcbaa7d03_5.office check_606dcbaa7d03_5.task = .yes ∧
    e.recorded check_606dcbaa7d03_5.office check_606dcbaa7d03_5.task = .yes ∧ routeCheck check_606dcbaa7d03_5.route e = .yes :=
  completed_iff check_606dcbaa7d03_5 e
example : tests check_606dcbaa7d03_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
原文节选
第二十八条（节选）　超计划用水单位逾期拒不缴纳加价水费,由市节水办或区(市)节水行政主管部门按日加收加价水费千分之五的滞纳金。
指定主体实际经办的核对
-/
def check_4d2331ec7b76_28 : Rule :=
  ⟨"超计划用水单位逾期拒不缴纳加价水费,由", "市节水办或区(市)节水行政主管部门", "按日加收加价水费千分之五的滞纳金", .routine⟩
theorem rule_4d2331ec7b76_28 (e : Evidence) :
    completed check_4d2331ec7b76_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_4d2331ec7b76_28.scope = .yes ∧
    e.identity check_4d2331ec7b76_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4d2331ec7b76_28.office check_4d2331ec7b76_28.task = .yes ∧
    e.recorded check_4d2331ec7b76_28.office check_4d2331ec7b76_28.task = .yes ∧ routeCheck check_4d2331ec7b76_28.route e = .yes :=
  completed_iff check_4d2331ec7b76_28 e
example : tests check_4d2331ec7b76_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第三条（节选）　各级人民政府对本辖区的大气环境质量负责。
指定主体实际经办的核对
-/
def check_1f8d1c09cb9c_3 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "对本辖区的大气环境质量负责", .routine⟩
theorem rule_1f8d1c09cb9c_3 (e : Evidence) :
    completed check_1f8d1c09cb9c_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_1f8d1c09cb9c_3.scope = .yes ∧
    e.identity check_1f8d1c09cb9c_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1f8d1c09cb9c_3.office check_1f8d1c09cb9c_3.task = .yes ∧
    e.recorded check_1f8d1c09cb9c_3.office check_1f8d1c09cb9c_3.task = .yes ∧ routeCheck check_1f8d1c09cb9c_3.route e = .yes :=
  completed_iff check_1f8d1c09cb9c_3 e
example : tests check_1f8d1c09cb9c_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
原文节选
第二十三条（节选）　民办学校在用水、用电、用气、用热、环境保护等方面享有与公办学校同等的政策待遇。
指定主体实际经办的核对
-/
def check_05729b110018_23 : Rule :=
  ⟨"民办学校", "民办学校", "在用水、用电、用气、用热、环境保护等方面享有与公办学校同等的政策待遇", .routine⟩
theorem rule_05729b110018_23 (e : Evidence) :
    completed check_05729b110018_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_05729b110018_23.scope = .yes ∧
    e.identity check_05729b110018_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_05729b110018_23.office check_05729b110018_23.task = .yes ∧
    e.recorded check_05729b110018_23.office check_05729b110018_23.task = .yes ∧ routeCheck check_05729b110018_23.route e = .yes :=
  completed_iff check_05729b110018_23 e
example : tests check_05729b110018_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第十二条（节选）　审计机关对本级人民政府指定的资产涉及社会公众利益的企业、事业单位和社会团体进行审计监督。
指定主体实际经办的核对
-/
def check_f4da8b1917eb_12 : Rule :=
  ⟨"审计机关", "审计机关", "对本级人民政府指定的资产涉及社会公众利益的企业、事业单位和社会团体进行审计监督", .routine⟩
theorem rule_f4da8b1917eb_12 (e : Evidence) :
    completed check_f4da8b1917eb_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_f4da8b1917eb_12.scope = .yes ∧
    e.identity check_f4da8b1917eb_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f4da8b1917eb_12.office check_f4da8b1917eb_12.task = .yes ∧
    e.recorded check_f4da8b1917eb_12.office check_f4da8b1917eb_12.task = .yes ∧ routeCheck check_f4da8b1917eb_12.route e = .yes :=
  completed_iff check_f4da8b1917eb_12 e
example : tests check_f4da8b1917eb_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第七条（节选）　风景区内的村（居）民委员会依法管理属于本集体所有的土地和其他财产，参与风景区经济、社会发展，维护村（居）民合法权益，并组织、引导村（居）民保护和合理利用风景区资源。
指定主体实际经办的核对
-/
def check_2825c2053589_7 : Rule :=
  ⟨"风景区内的村（居）民委员会", "风景区内的村（居）民委员会", "依法管理属于本集体所有的土地和其他财产，参与风景区经济、社会发展，维护村（居）民合法权益，并组织、引导村（居）民保护和合理利用风景区资源", .routine⟩
theorem rule_2825c2053589_7 (e : Evidence) :
    completed check_2825c2053589_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_2825c2053589_7.scope = .yes ∧
    e.identity check_2825c2053589_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2825c2053589_7.office check_2825c2053589_7.task = .yes ∧
    e.recorded check_2825c2053589_7.office check_2825c2053589_7.task = .yes ∧ routeCheck check_2825c2053589_7.route e = .yes :=
  completed_iff check_2825c2053589_7 e
example : tests check_2825c2053589_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第九条（节选）　残疾人免交残疾鉴定费和残疾人证工本费，所需费用由区（市）财政负担。
指定主体实际经办的核对
-/
def check_99d386e0fb91_9 : Rule :=
  ⟨"残疾人免交残疾鉴定费和残疾人证工本费，所需费用由", "区（市）财政", "负担", .routine⟩
theorem rule_99d386e0fb91_9 (e : Evidence) :
    completed check_99d386e0fb91_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_99d386e0fb91_9.scope = .yes ∧
    e.identity check_99d386e0fb91_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_99d386e0fb91_9.office check_99d386e0fb91_9.task = .yes ∧
    e.recorded check_99d386e0fb91_9.office check_99d386e0fb91_9.task = .yes ∧ routeCheck check_99d386e0fb91_9.route e = .yes :=
  completed_iff check_99d386e0fb91_9 e
example : tests check_99d386e0fb91_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第三十四条（节选）　市、区（市）人民政府及有关部门对在金融机构引进、金融创新发展、金融服务促进等工作中贡献突出的组织和个人给予表彰和奖励。
指定主体实际经办的核对
-/
def check_c7aa265ed432_34 : Rule :=
  ⟨"市、区（市）人民政府及有关部门", "市、区（市）人民政府及有关部门", "对在金融机构引进、金融创新发展、金融服务促进等工作中贡献突出的组织和个人给予表彰和奖励", .routine⟩
theorem rule_c7aa265ed432_34 (e : Evidence) :
    completed check_c7aa265ed432_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_c7aa265ed432_34.scope = .yes ∧
    e.identity check_c7aa265ed432_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c7aa265ed432_34.office check_c7aa265ed432_34.task = .yes ∧
    e.recorded check_c7aa265ed432_34.office check_c7aa265ed432_34.task = .yes ∧ routeCheck check_c7aa265ed432_34.route e = .yes :=
  completed_iff check_c7aa265ed432_34 e
example : tests check_c7aa265ed432_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
