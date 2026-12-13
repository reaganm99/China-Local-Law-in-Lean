import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文节选
第六条（节选）　省人民政府设立省产研院理事会，作为省产研院重要事项的决策和监督机构。
指定主体实际经办的核对
-/
def check_ac22b8742974_6 : Rule :=
  ⟨"省人民政府", "省人民政府", "设立省产研院理事会，作为省产研院重要事项的决策和监督机构", .routine⟩
theorem rule_ac22b8742974_6 (e : Evidence) :
    completed check_ac22b8742974_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_ac22b8742974_6.scope = .yes ∧
    e.identity check_ac22b8742974_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ac22b8742974_6.office check_ac22b8742974_6.task = .yes ∧
    e.recorded check_ac22b8742974_6.office check_ac22b8742974_6.task = .yes ∧ routeCheck check_ac22b8742974_6.route e = .yes :=
  completed_iff check_ac22b8742974_6 e
example : tests check_ac22b8742974_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第四条（节选）　省人民代表大会常务委员会审议议案、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权。
指定主体实际经办的核对
-/
def check_4ed353778875_4 : Rule :=
  ⟨"省人民代表大会常务委员会", "省人民代表大会常务委员会", "审议议案、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权", .routine⟩
theorem rule_4ed353778875_4 (e : Evidence) :
    completed check_4ed353778875_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_4ed353778875_4.scope = .yes ∧
    e.identity check_4ed353778875_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4ed353778875_4.office check_4ed353778875_4.task = .yes ∧
    e.recorded check_4ed353778875_4.office check_4ed353778875_4.task = .yes ∧ routeCheck check_4ed353778875_4.route e = .yes :=
  completed_iff check_4ed353778875_4 e
example : tests check_4ed353778875_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第七条（节选）　基层人民法院对本辖区内人民调解委员会的调解活动进行业务指导。
指定主体实际经办的核对
-/
def check_1ea037ef26d3_7 : Rule :=
  ⟨"基层人民法院", "基层人民法院", "对本辖区内人民调解委员会的调解活动进行业务指导", .routine⟩
theorem rule_1ea037ef26d3_7 (e : Evidence) :
    completed check_1ea037ef26d3_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_1ea037ef26d3_7.scope = .yes ∧
    e.identity check_1ea037ef26d3_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1ea037ef26d3_7.office check_1ea037ef26d3_7.task = .yes ∧
    e.recorded check_1ea037ef26d3_7.office check_1ea037ef26d3_7.task = .yes ∧ routeCheck check_1ea037ef26d3_7.route e = .yes :=
  completed_iff check_1ea037ef26d3_7 e
example : tests check_1ea037ef26d3_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第六十条（节选）　有关主管部门在各自职责范围内，加强本领域科技成果转化政策协同保障，建立符合行业特点和市场规律的科技成果转移转化体系，推动本行业本领域科技成果转化机制改革，促进科技成果转化应用。
指定主体实际经办的核对
-/
def check_dffa907e08c8_60 : Rule :=
  ⟨"有关主管部门", "有关主管部门", "在各自职责范围内，加强本领域科技成果转化政策协同保障，建立符合行业特点和市场规律的科技成果转移转化体系，推动本行业本领域科技成果转化机制改革，促进科技成果转化应用", .routine⟩
theorem rule_dffa907e08c8_60 (e : Evidence) :
    completed check_dffa907e08c8_60 e = true ↔ e.sameMatter = true ∧ e.conditions check_dffa907e08c8_60.scope = .yes ∧
    e.identity check_dffa907e08c8_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dffa907e08c8_60.office check_dffa907e08c8_60.task = .yes ∧
    e.recorded check_dffa907e08c8_60.office check_dffa907e08c8_60.task = .yes ∧ routeCheck check_dffa907e08c8_60.route e = .yes :=
  completed_iff check_dffa907e08c8_60 e
example : tests check_dffa907e08c8_60 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db83440ff461b
原文节选
第三条（节选）　省政务服务主管部门与上海市、浙江省、安徽省政务服务主管部门负责推进长三角政务服务“一网通办”具体工作，共同制定长三角政务服务“一网通办”工作计划、工作方案和政策措施，督促落实相关工作。
指定主体实际经办的核对
-/
def check_1339a8b75b42_3 : Rule :=
  ⟨"省政务服务主管部门与上海市、浙江省、安徽省政务服务主管部门", "省政务服务主管部门与上海市、浙江省、安徽省政务服务主管部门", "负责推进长三角政务服务“一网通办”具体工作，共同制定长三角政务服务“一网通办”工作计划、工作方案和政策措施，督促落实相关工作", .routine⟩
theorem rule_1339a8b75b42_3 (e : Evidence) :
    completed check_1339a8b75b42_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_1339a8b75b42_3.scope = .yes ∧
    e.identity check_1339a8b75b42_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1339a8b75b42_3.office check_1339a8b75b42_3.task = .yes ∧
    e.recorded check_1339a8b75b42_3.office check_1339a8b75b42_3.task = .yes ∧ routeCheck check_1339a8b75b42_3.route e = .yes :=
  completed_iff check_1339a8b75b42_3 e
example : tests check_1339a8b75b42_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db83440ff461b
原文节选
第八条（节选）　省数据部门与上海市、浙江省、安徽省数据部门按照长三角政务服务“一网通办”事项清单和高频办事需求，建立政务数据共享清单目录，推动业务数据标准统一，提升政务数据共享效率和供给质量。
指定主体实际经办的核对
-/
def check_1339a8b75b42_8 : Rule :=
  ⟨"省数据部门与上海市、浙江省、安徽省数据部门", "省数据部门与上海市、浙江省、安徽省数据部门", "按照长三角政务服务“一网通办”事项清单和高频办事需求，建立政务数据共享清单目录，推动业务数据标准统一，提升政务数据共享效率和供给质量", .routine⟩
theorem rule_1339a8b75b42_8 (e : Evidence) :
    completed check_1339a8b75b42_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_1339a8b75b42_8.scope = .yes ∧
    e.identity check_1339a8b75b42_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1339a8b75b42_8.office check_1339a8b75b42_8.task = .yes ∧
    e.recorded check_1339a8b75b42_8.office check_1339a8b75b42_8.task = .yes ∧ routeCheck check_1339a8b75b42_8.route e = .yes :=
  completed_iff check_1339a8b75b42_8 e
example : tests check_1339a8b75b42_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第六十一条（节选）　本省人力资源社会保障部门会同上海市、浙江省人力资源社会保障部门在示范区建立劳动争议联合调解和协同仲裁机制，统一劳动争议调解、仲裁协同处理的区域标准。
指定主体共同办理的核对
-/
def check_49cd1e9671ef_61 : Rule :=
  ⟨"本省人力资源社会保障部门", "本省人力资源社会保障部门", "会同上海市、浙江省人力资源社会保障部门在示范区建立劳动争议联合调解和协同仲裁机制，统一劳动争议调解、仲裁协同处理的区域标准", .coordination⟩
theorem rule_49cd1e9671ef_61 (e : Evidence) :
    completed check_49cd1e9671ef_61 e = true ↔ e.sameMatter = true ∧ e.conditions check_49cd1e9671ef_61.scope = .yes ∧
    e.identity check_49cd1e9671ef_61.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_49cd1e9671ef_61.office check_49cd1e9671ef_61.task = .yes ∧
    e.recorded check_49cd1e9671ef_61.office check_49cd1e9671ef_61.task = .yes ∧ routeCheck check_49cd1e9671ef_61.route e = .yes :=
  completed_iff check_49cd1e9671ef_61 e
example : tests check_49cd1e9671ef_61 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第十四条（节选）　华侨投资者及其设立的企业依法享受各项税收优惠。
指定主体实际经办的核对
-/
def check_1787c6279cac_14 : Rule :=
  ⟨"华侨投资者及其设立的企业", "华侨投资者及其设立的企业", "依法享受各项税收优惠", .routine⟩
theorem rule_1787c6279cac_14 (e : Evidence) :
    completed check_1787c6279cac_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_1787c6279cac_14.scope = .yes ∧
    e.identity check_1787c6279cac_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1787c6279cac_14.office check_1787c6279cac_14.task = .yes ∧
    e.recorded check_1787c6279cac_14.office check_1787c6279cac_14.task = .yes ∧ routeCheck check_1787c6279cac_14.route e = .yes :=
  completed_iff check_1787c6279cac_14 e
example : tests check_1787c6279cac_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第三十六条（节选）　国家机关对所受理的信访事项，按照申诉、求决、意见建议、检举控告等类别分类处理。
指定主体实际经办的核对
-/
def check_b6b5b679d27a_36 : Rule :=
  ⟨"国家机关", "国家机关", "对所受理的信访事项，按照申诉、求决、意见建议、检举控告等类别分类处理", .routine⟩
theorem rule_b6b5b679d27a_36 (e : Evidence) :
    completed check_b6b5b679d27a_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_b6b5b679d27a_36.scope = .yes ∧
    e.identity check_b6b5b679d27a_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b6b5b679d27a_36.office check_b6b5b679d27a_36.task = .yes ∧
    e.recorded check_b6b5b679d27a_36.office check_b6b5b679d27a_36.task = .yes ∧ routeCheck check_b6b5b679d27a_36.route e = .yes :=
  completed_iff check_b6b5b679d27a_36 e
example : tests check_b6b5b679d27a_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第六条（节选）　地方各级人民政府统一领导本行政区域内的公共文化服务工作，加强统筹协调，建立财政投入与保障机制。
指定主体实际经办的核对
-/
def check_17f09cc88a5e_6 : Rule :=
  ⟨"地方各级人民政府", "地方各级人民政府", "统一领导本行政区域内的公共文化服务工作，加强统筹协调，建立财政投入与保障机制", .routine⟩
theorem rule_17f09cc88a5e_6 (e : Evidence) :
    completed check_17f09cc88a5e_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_17f09cc88a5e_6.scope = .yes ∧
    e.identity check_17f09cc88a5e_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_17f09cc88a5e_6.office check_17f09cc88a5e_6.task = .yes ∧
    e.recorded check_17f09cc88a5e_6.office check_17f09cc88a5e_6.task = .yes ∧ routeCheck check_17f09cc88a5e_6.route e = .yes :=
  completed_iff check_17f09cc88a5e_6 e
example : tests check_17f09cc88a5e_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第十七条（节选）　对需要集中供养的特困供养老年人，由县（市、区）民政部门就近安排到相应的供养服务机构集中供养。
指定主体实际经办的核对
-/
def check_56e31841522b_17 : Rule :=
  ⟨"对需要集中供养的特困供养老年人，由", "县（市、区）民政部门就近安排到相应的供养服务机构", "集中供养", .routine⟩
theorem rule_56e31841522b_17 (e : Evidence) :
    completed check_56e31841522b_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_56e31841522b_17.scope = .yes ∧
    e.identity check_56e31841522b_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_56e31841522b_17.office check_56e31841522b_17.task = .yes ∧
    e.recorded check_56e31841522b_17.office check_56e31841522b_17.task = .yes ∧ routeCheck check_56e31841522b_17.route e = .yes :=
  completed_iff check_56e31841522b_17 e
example : tests check_56e31841522b_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第六十二条（节选）　常务委员会审议报请批准的地方性法规，一般经一次常务委员会会议审议即交付表决。
指定主体实际经办的核对
-/
def check_b6c8d2f959a6_62 : Rule :=
  ⟨"常务委员会", "常务委员会", "审议报请批准的地方性法规，一般经一次常务委员会会议审议即交付表决", .routine⟩
theorem rule_b6c8d2f959a6_62 (e : Evidence) :
    completed check_b6c8d2f959a6_62 e = true ↔ e.sameMatter = true ∧ e.conditions check_b6c8d2f959a6_62.scope = .yes ∧
    e.identity check_b6c8d2f959a6_62.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b6c8d2f959a6_62.office check_b6c8d2f959a6_62.task = .yes ∧
    e.recorded check_b6c8d2f959a6_62.office check_b6c8d2f959a6_62.task = .yes ∧ routeCheck check_b6c8d2f959a6_62.route e = .yes :=
  completed_iff check_b6c8d2f959a6_62 e
example : tests check_b6c8d2f959a6_62 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第四十六条（节选）　人身安全保护令由人民法院执行。
指定主体实际经办的核对
-/
def check_dd8c7fba045f_46 : Rule :=
  ⟨"人身安全保护令由", "人民法院", "执行", .routine⟩
theorem rule_dd8c7fba045f_46 (e : Evidence) :
    completed check_dd8c7fba045f_46 e = true ↔ e.sameMatter = true ∧ e.conditions check_dd8c7fba045f_46.scope = .yes ∧
    e.identity check_dd8c7fba045f_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dd8c7fba045f_46.office check_dd8c7fba045f_46.task = .yes ∧
    e.recorded check_dd8c7fba045f_46.office check_dd8c7fba045f_46.task = .yes ∧ routeCheck check_dd8c7fba045f_46.route e = .yes :=
  completed_iff check_dd8c7fba045f_46 e
example : tests check_dd8c7fba045f_46 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第六条（节选）　设区的市司法行政部门依照本条例规定对本辖区内的司法鉴定活动进行监督管理。
指定主体实际经办的核对
-/
def check_8fa0cd95c18d_6 : Rule :=
  ⟨"设区的市司法行政部门", "设区的市司法行政部门", "依照本条例规定对本辖区内的司法鉴定活动进行监督管理", .routine⟩
theorem rule_8fa0cd95c18d_6 (e : Evidence) :
    completed check_8fa0cd95c18d_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_8fa0cd95c18d_6.scope = .yes ∧
    e.identity check_8fa0cd95c18d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8fa0cd95c18d_6.office check_8fa0cd95c18d_6.task = .yes ∧
    e.recorded check_8fa0cd95c18d_6.office check_8fa0cd95c18d_6.task = .yes ∧ routeCheck check_8fa0cd95c18d_6.route e = .yes :=
  completed_iff check_8fa0cd95c18d_6 e
example : tests check_8fa0cd95c18d_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第三十八条（节选）　司法行政部门根据鉴定人和鉴定机构执业状况和实际需要，制定本行政区域司法鉴定监督检查计划，确定监督检查的重点、方式并组织实施。
指定主体实际经办的核对
-/
def check_8fa0cd95c18d_38 : Rule :=
  ⟨"司法行政部门", "司法行政部门", "根据鉴定人和鉴定机构执业状况和实际需要，制定本行政区域司法鉴定监督检查计划，确定监督检查的重点、方式并组织实施", .routine⟩
theorem rule_8fa0cd95c18d_38 (e : Evidence) :
    completed check_8fa0cd95c18d_38 e = true ↔ e.sameMatter = true ∧ e.conditions check_8fa0cd95c18d_38.scope = .yes ∧
    e.identity check_8fa0cd95c18d_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8fa0cd95c18d_38.office check_8fa0cd95c18d_38.task = .yes ∧
    e.recorded check_8fa0cd95c18d_38.office check_8fa0cd95c18d_38.task = .yes ∧ routeCheck check_8fa0cd95c18d_38.route e = .yes :=
  completed_iff check_8fa0cd95c18d_38 e
example : tests check_8fa0cd95c18d_38 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第五十二条（节选）　备案审查人员培训、咨询论证、信息平台和数据库维护等备案审查工作经费纳入部门预算，由本级财政予以保障。
指定主体实际经办的核对
-/
def check_9e5d8d8cfb92_52 : Rule :=
  ⟨"备案审查人员培训、咨询论证、信息平台和数据库维护等备案审查工作经费纳入部门预算，由", "本级财政", "予以保障", .routine⟩
theorem rule_9e5d8d8cfb92_52 (e : Evidence) :
    completed check_9e5d8d8cfb92_52 e = true ↔ e.sameMatter = true ∧ e.conditions check_9e5d8d8cfb92_52.scope = .yes ∧
    e.identity check_9e5d8d8cfb92_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9e5d8d8cfb92_52.office check_9e5d8d8cfb92_52.task = .yes ∧
    e.recorded check_9e5d8d8cfb92_52.office check_9e5d8d8cfb92_52.task = .yes ∧ routeCheck check_9e5d8d8cfb92_52.route e = .yes :=
  completed_iff check_9e5d8d8cfb92_52 e
example : tests check_9e5d8d8cfb92_52 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第七条（节选）　省、设区的市的人民代表大会常务委员会主持本级人民代表大会代表的选举，指导本行政区域内县、乡两级人民代表大会代表的选举工作。
指定主体实际经办的核对
-/
def check_85a0262c198f_7 : Rule :=
  ⟨"省、设区的市的人民代表大会常务委员会", "省、设区的市的人民代表大会常务委员会", "主持本级人民代表大会代表的选举，指导本行政区域内县、乡两级人民代表大会代表的选举工作", .routine⟩
theorem rule_85a0262c198f_7 (e : Evidence) :
    completed check_85a0262c198f_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_85a0262c198f_7.scope = .yes ∧
    e.identity check_85a0262c198f_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_85a0262c198f_7.office check_85a0262c198f_7.task = .yes ∧
    e.recorded check_85a0262c198f_7.office check_85a0262c198f_7.task = .yes ∧ routeCheck check_85a0262c198f_7.route e = .yes :=
  completed_iff check_85a0262c198f_7 e
example : tests check_85a0262c198f_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第五条（节选）　生态环境主管部门对本行政区域固体废物污染环境防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_b3896a6eb331_5 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对本行政区域固体废物污染环境防治工作实施统一监督管理", .routine⟩
theorem rule_b3896a6eb331_5 (e : Evidence) :
    completed check_b3896a6eb331_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_b3896a6eb331_5.scope = .yes ∧
    e.identity check_b3896a6eb331_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b3896a6eb331_5.office check_b3896a6eb331_5.task = .yes ∧
    e.recorded check_b3896a6eb331_5.office check_b3896a6eb331_5.task = .yes ∧ routeCheck check_b3896a6eb331_5.route e = .yes :=
  completed_iff check_b3896a6eb331_5 e
example : tests check_b3896a6eb331_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第三十六条（节选）　环境卫生主管部门会同生态环境主管部门建立有害垃圾处理管理制度，健全有害垃圾全链条收运处置体系，完善有害垃圾的规范化收集、运输、利用、处置措施，推动有害垃圾区域统筹处理。
指定主体共同办理的核对
-/
def check_b3896a6eb331_36 : Rule :=
  ⟨"环境卫生主管部门", "环境卫生主管部门", "会同生态环境主管部门建立有害垃圾处理管理制度，健全有害垃圾全链条收运处置体系，完善有害垃圾的规范化收集、运输、利用、处置措施，推动有害垃圾区域统筹处理", .coordination⟩
theorem rule_b3896a6eb331_36 (e : Evidence) :
    completed check_b3896a6eb331_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_b3896a6eb331_36.scope = .yes ∧
    e.identity check_b3896a6eb331_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b3896a6eb331_36.office check_b3896a6eb331_36.task = .yes ∧
    e.recorded check_b3896a6eb331_36.office check_b3896a6eb331_36.task = .yes ∧ routeCheck check_b3896a6eb331_36.route e = .yes :=
  completed_iff check_b3896a6eb331_36 e
example : tests check_b3896a6eb331_36 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第二十九条（节选）　省地方金融监督管理部门根据现场检查和非现场监督管理等有关情况，按照国家有关要求对地方金融组织开展监督管理评级，并根据监督管理评级情况和信用管理状况，进行分类监管，明确不同的检查频次、范围和监督管理措施。
指定主体实际经办的核对
-/
def check_76758f2bcbd7_29 : Rule :=
  ⟨"省地方金融监督管理部门", "省地方金融监督管理部门", "根据现场检查和非现场监督管理等有关情况，按照国家有关要求对地方金融组织开展监督管理评级，并根据监督管理评级情况和信用管理状况，进行分类监管，明确不同的检查频次、范围和监督管理措施", .routine⟩
theorem rule_76758f2bcbd7_29 (e : Evidence) :
    completed check_76758f2bcbd7_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_76758f2bcbd7_29.scope = .yes ∧
    e.identity check_76758f2bcbd7_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_76758f2bcbd7_29.office check_76758f2bcbd7_29.task = .yes ∧
    e.recorded check_76758f2bcbd7_29.office check_76758f2bcbd7_29.task = .yes ∧ routeCheck check_76758f2bcbd7_29.route e = .yes :=
  completed_iff check_76758f2bcbd7_29 e
example : tests check_76758f2bcbd7_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第三十八条（节选）　因工程建设、矿产开采等人为活动引发的地质灾害，由责任单位承担治理责任，限期治理。
指定主体实际经办的核对
-/
def check_e47db444bd04_38 : Rule :=
  ⟨"因工程建设、矿产开采等人为活动引发的地质灾害，由", "责任单位", "承担治理责任，限期治理", .routine⟩
theorem rule_e47db444bd04_38 (e : Evidence) :
    completed check_e47db444bd04_38 e = true ↔ e.sameMatter = true ∧ e.conditions check_e47db444bd04_38.scope = .yes ∧
    e.identity check_e47db444bd04_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e47db444bd04_38.office check_e47db444bd04_38.task = .yes ∧
    e.recorded check_e47db444bd04_38.office check_e47db444bd04_38.task = .yes ∧ routeCheck check_e47db444bd04_38.route e = .yes :=
  completed_iff check_e47db444bd04_38 e
example : tests check_e47db444bd04_38 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第三条（节选）　地方各级人民政府对本行政区域内的大气环境质量负责，保障资金投入，采取防治措施，严格控制和有计划削减重点大气污染物排放总量，实现大气环境质量改善目标，使本行政区域的大气环境质量达到国家和省规定的标准。
指定主体实际经办的核对
-/
def check_30fd59594ff7_3 : Rule :=
  ⟨"地方各级人民政府", "地方各级人民政府", "对本行政区域内的大气环境质量负责，保障资金投入，采取防治措施，严格控制和有计划削减重点大气污染物排放总量，实现大气环境质量改善目标，使本行政区域的大气环境质量达到国家和省规定的标准", .routine⟩
theorem rule_30fd59594ff7_3 (e : Evidence) :
    completed check_30fd59594ff7_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_30fd59594ff7_3.scope = .yes ∧
    e.identity check_30fd59594ff7_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_30fd59594ff7_3.office check_30fd59594ff7_3.task = .yes ∧
    e.recorded check_30fd59594ff7_3.office check_30fd59594ff7_3.task = .yes ∧ routeCheck check_30fd59594ff7_3.route e = .yes :=
  completed_iff check_30fd59594ff7_3 e
example : tests check_30fd59594ff7_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第十八条（节选）　公民、法人和其他组织依法享有获取大气环境信息、参与和监督大气环境保护的权利。
指定主体实际经办的核对
-/
def check_30fd59594ff7_18 : Rule :=
  ⟨"公民、法人和其他组织", "公民、法人和其他组织", "依法享有获取大气环境信息、参与和监督大气环境保护的权利", .routine⟩
theorem rule_30fd59594ff7_18 (e : Evidence) :
    completed check_30fd59594ff7_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_30fd59594ff7_18.scope = .yes ∧
    e.identity check_30fd59594ff7_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_30fd59594ff7_18.office check_30fd59594ff7_18.task = .yes ∧
    e.recorded check_30fd59594ff7_18.office check_30fd59594ff7_18.task = .yes ∧ routeCheck check_30fd59594ff7_18.route e = .yes :=
  completed_iff check_30fd59594ff7_18 e
example : tests check_30fd59594ff7_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第六十七条（节选）　省人民政府按照国家重点区域大气污染联合防治的要求，根据主体功能区划、区域大气环境质量状况和大气污染传输扩散规律，划定本省的大气污染防治重点区域，统筹协调区域内的大气污染防治工作。
指定主体实际经办的核对
-/
def check_30fd59594ff7_67 : Rule :=
  ⟨"省人民政府", "省人民政府", "按照国家重点区域大气污染联合防治的要求，根据主体功能区划、区域大气环境质量状况和大气污染传输扩散规律，划定本省的大气污染防治重点区域，统筹协调区域内的大气污染防治工作", .routine⟩
theorem rule_30fd59594ff7_67 (e : Evidence) :
    completed check_30fd59594ff7_67 e = true ↔ e.sameMatter = true ∧ e.conditions check_30fd59594ff7_67.scope = .yes ∧
    e.identity check_30fd59594ff7_67.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_30fd59594ff7_67.office check_30fd59594ff7_67.task = .yes ∧
    e.recorded check_30fd59594ff7_67.office check_30fd59594ff7_67.task = .yes ∧ routeCheck check_30fd59594ff7_67.route e = .yes :=
  completed_iff check_30fd59594ff7_67 e
example : tests check_30fd59594ff7_67 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第六十八条（节选）　省生态环境主管部门会同省大气污染防治重点区域内有关设区的市人民政府，根据重点区域经济社会发展和大气环境承载能力，制定重点区域大气污染联合防治行动计划，明确协同控制目标，优化区域经济布局，统筹交通管理，发展清洁低碳能源，提出重点防治任务和措施，促进区域大气环境质量改善。
指定主体共同办理的核对
-/
def check_30fd59594ff7_68 : Rule :=
  ⟨"省生态环境主管部门", "省生态环境主管部门", "会同省大气污染防治重点区域内有关设区的市人民政府，根据重点区域经济社会发展和大气环境承载能力，制定重点区域大气污染联合防治行动计划，明确协同控制目标，优化区域经济布局，统筹交通管理，发展清洁低碳能源，提出重点防治任务和措施，促进区域大气环境质量改善", .coordination⟩
theorem rule_30fd59594ff7_68 (e : Evidence) :
    completed check_30fd59594ff7_68 e = true ↔ e.sameMatter = true ∧ e.conditions check_30fd59594ff7_68.scope = .yes ∧
    e.identity check_30fd59594ff7_68.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_30fd59594ff7_68.office check_30fd59594ff7_68.task = .yes ∧
    e.recorded check_30fd59594ff7_68.office check_30fd59594ff7_68.task = .yes ∧ routeCheck check_30fd59594ff7_68.route e = .yes :=
  completed_iff check_30fd59594ff7_68 e
example : tests check_30fd59594ff7_68 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第六条（节选）　省生态环境主管部门和太湖流域市、县（市、区）生态环境主管部门对本行政区域内水污染防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_f5c26ac4078e_6 : Rule :=
  ⟨"省生态环境主管部门和太湖流域市、县（市、区）生态环境主管部门", "省生态环境主管部门和太湖流域市、县（市、区）生态环境主管部门", "对本行政区域内水污染防治工作实施统一监督管理", .routine⟩
theorem rule_f5c26ac4078e_6 (e : Evidence) :
    completed check_f5c26ac4078e_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_f5c26ac4078e_6.scope = .yes ∧
    e.identity check_f5c26ac4078e_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f5c26ac4078e_6.office check_f5c26ac4078e_6.task = .yes ∧
    e.recorded check_f5c26ac4078e_6.office check_f5c26ac4078e_6.task = .yes ∧ routeCheck check_f5c26ac4078e_6.route e = .yes :=
  completed_iff check_f5c26ac4078e_6 e
example : tests check_f5c26ac4078e_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第七条（节选）　县级人民代表大会常务委员会在街道设立的工作机构，设区的市、县级人民代表大会常务委员会在国家级、省级开发区设立的代表联络机构，根据本级人民代表大会常务委员会的安排，联系服务本区域内代表。
指定主体实际经办的核对
-/
def check_082aca1a2496_7 : Rule :=
  ⟨"县级人民代表大会常务委员会", "县级人民代表大会常务委员会", "在街道设立的工作机构，设区的市、县级人民代表大会常务委员会在国家级、省级开发区设立的代表联络机构，根据本级人民代表大会常务委员会的安排，联系服务本区域内代表", .routine⟩
theorem rule_082aca1a2496_7 (e : Evidence) :
    completed check_082aca1a2496_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_082aca1a2496_7.scope = .yes ∧
    e.identity check_082aca1a2496_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_082aca1a2496_7.office check_082aca1a2496_7.task = .yes ∧
    e.recorded check_082aca1a2496_7.office check_082aca1a2496_7.task = .yes ∧ routeCheck check_082aca1a2496_7.route e = .yes :=
  completed_iff check_082aca1a2496_7 e
example : tests check_082aca1a2496_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文节选
第三条（节选）　村民委员会根据村民居住状况、人口多少，按照便于村民自治，有利于经济发展和基层治理的原则设立。
指定主体实际经办的核对
-/
def check_390bd60ff713_3 : Rule :=
  ⟨"村民委员会", "村民委员会", "根据村民居住状况、人口多少，按照便于村民自治，有利于经济发展和基层治理的原则设立", .routine⟩
theorem rule_390bd60ff713_3 (e : Evidence) :
    completed check_390bd60ff713_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_390bd60ff713_3.scope = .yes ∧
    e.identity check_390bd60ff713_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_390bd60ff713_3.office check_390bd60ff713_3.task = .yes ∧
    e.recorded check_390bd60ff713_3.office check_390bd60ff713_3.task = .yes ∧ routeCheck check_390bd60ff713_3.route e = .yes :=
  completed_iff check_390bd60ff713_3 e
example : tests check_390bd60ff713_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第十条（节选）　台湾同胞投资企业在本省参与“一带一路”建设、长江三角洲区域一体化发展、长江经济带发展、大运河文化带建设，同等享受相关鼓励政策。
指定主体实际经办的核对
-/
def check_d012392b9e7c_10 : Rule :=
  ⟨"台湾同胞投资企业", "台湾同胞投资企业", "在本省参与“一带一路”建设、长江三角洲区域一体化发展、长江经济带发展、大运河文化带建设，同等享受相关鼓励政策", .routine⟩
theorem rule_d012392b9e7c_10 (e : Evidence) :
    completed check_d012392b9e7c_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_d012392b9e7c_10.scope = .yes ∧
    e.identity check_d012392b9e7c_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d012392b9e7c_10.office check_d012392b9e7c_10.task = .yes ∧
    e.recorded check_d012392b9e7c_10.office check_d012392b9e7c_10.task = .yes ∧ routeCheck check_d012392b9e7c_10.route e = .yes :=
  completed_iff check_d012392b9e7c_10 e
example : tests check_d012392b9e7c_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第十二条（节选）　省人民政府标准化主管部门会同相关部门制定严于国家标准、行业标准的单位产品能耗限额标准。
指定主体共同办理的核对
-/
def check_e3de8dab7a2d_12 : Rule :=
  ⟨"省人民政府标准化主管部门", "省人民政府标准化主管部门", "会同相关部门制定严于国家标准、行业标准的单位产品能耗限额标准", .coordination⟩
theorem rule_e3de8dab7a2d_12 (e : Evidence) :
    completed check_e3de8dab7a2d_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_e3de8dab7a2d_12.scope = .yes ∧
    e.identity check_e3de8dab7a2d_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e3de8dab7a2d_12.office check_e3de8dab7a2d_12.task = .yes ∧
    e.recorded check_e3de8dab7a2d_12.office check_e3de8dab7a2d_12.task = .yes ∧ routeCheck check_e3de8dab7a2d_12.route e = .yes :=
  completed_iff check_e3de8dab7a2d_12 e
example : tests check_e3de8dab7a2d_12 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第十条（节选）　各相关部门按照分工履行职责，落实河长制有关工作。
指定主体实际经办的核对
-/
def check_8acff79b0580_10 : Rule :=
  ⟨"各相关部门", "各相关部门", "按照分工履行职责，落实河长制有关工作", .routine⟩
theorem rule_8acff79b0580_10 (e : Evidence) :
    completed check_8acff79b0580_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_8acff79b0580_10.scope = .yes ∧
    e.identity check_8acff79b0580_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8acff79b0580_10.office check_8acff79b0580_10.task = .yes ∧
    e.recorded check_8acff79b0580_10.office check_8acff79b0580_10.task = .yes ∧ routeCheck check_8acff79b0580_10.route e = .yes :=
  completed_iff check_8acff79b0580_10 e
example : tests check_8acff79b0580_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第三十三条（节选）　相关设区的市、县（区）、乡镇人民政府按照规定的职责对本行政区域内的水生态环境质量负责，加大洪泽湖集水汇水区域的水污染防治力度，推进城市内涝治理，合理规划建设城乡污水集中处理设施以及配套管网，并保障其正常运行，预防、控制和减少水环境污染和生态破坏。
指定主体实际经办的核对
-/
def check_5e510dac9013_33 : Rule :=
  ⟨"相关设区的市、县（区）、乡镇人民政府", "相关设区的市、县（区）、乡镇人民政府", "按照规定的职责对本行政区域内的水生态环境质量负责，加大洪泽湖集水汇水区域的水污染防治力度，推进城市内涝治理，合理规划建设城乡污水集中处理设施以及配套管网，并保障其正常运行，预防、控制和减少水环境污染和生态破坏", .routine⟩
theorem rule_5e510dac9013_33 (e : Evidence) :
    completed check_5e510dac9013_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_5e510dac9013_33.scope = .yes ∧
    e.identity check_5e510dac9013_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5e510dac9013_33.office check_5e510dac9013_33.task = .yes ∧
    e.recorded check_5e510dac9013_33.office check_5e510dac9013_33.task = .yes ∧ routeCheck check_5e510dac9013_33.route e = .yes :=
  completed_iff check_5e510dac9013_33 e
example : tests check_5e510dac9013_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第六条（节选）　燃气经营企业和用气单位主要负责人对本单位燃气安全工作全面负责。
指定主体实际经办的核对
-/
def check_bd58f25bb91e_6 : Rule :=
  ⟨"燃气经营企业和用气单位主要负责人", "燃气经营企业和用气单位主要负责人", "对本单位燃气安全工作全面负责", .routine⟩
theorem rule_bd58f25bb91e_6 (e : Evidence) :
    completed check_bd58f25bb91e_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_bd58f25bb91e_6.scope = .yes ∧
    e.identity check_bd58f25bb91e_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bd58f25bb91e_6.office check_bd58f25bb91e_6.task = .yes ∧
    e.recorded check_bd58f25bb91e_6.office check_bd58f25bb91e_6.task = .yes ∧ routeCheck check_bd58f25bb91e_6.route e = .yes :=
  completed_iff check_bd58f25bb91e_6 e
example : tests check_bd58f25bb91e_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第四条（节选）　地方各级人民政府统一领导本行政区域内的爱国卫生工作，将爱国卫生工作纳入国民经济和社会发展规划，爱国卫生工作经费列入本级财政预算，实行目标管理责任制。
指定主体实际经办的核对
-/
def check_2229c3ad0e74_4 : Rule :=
  ⟨"地方各级人民政府", "地方各级人民政府", "统一领导本行政区域内的爱国卫生工作，将爱国卫生工作纳入国民经济和社会发展规划，爱国卫生工作经费列入本级财政预算，实行目标管理责任制", .routine⟩
theorem rule_2229c3ad0e74_4 (e : Evidence) :
    completed check_2229c3ad0e74_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_2229c3ad0e74_4.scope = .yes ∧
    e.identity check_2229c3ad0e74_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2229c3ad0e74_4.office check_2229c3ad0e74_4.task = .yes ∧
    e.recorded check_2229c3ad0e74_4.office check_2229c3ad0e74_4.task = .yes ∧ routeCheck check_2229c3ad0e74_4.route e = .yes :=
  completed_iff check_2229c3ad0e74_4 e
example : tests check_2229c3ad0e74_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第二十三条（节选）　业主大会议事规则和管理规约自业主大会审议通过之日起生效。
指定主体实际经办的核对
-/
def check_4ba1afce5484_23 : Rule :=
  ⟨"业主大会议事规则和管理规约自业主大会", "业主大会议事规则和管理规约自业主大会", "审议通过之日起生效", .routine⟩
theorem rule_4ba1afce5484_23 (e : Evidence) :
    completed check_4ba1afce5484_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_4ba1afce5484_23.scope = .yes ∧
    e.identity check_4ba1afce5484_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4ba1afce5484_23.office check_4ba1afce5484_23.task = .yes ∧
    e.recorded check_4ba1afce5484_23.office check_4ba1afce5484_23.task = .yes ∧ routeCheck check_4ba1afce5484_23.route e = .yes :=
  completed_iff check_4ba1afce5484_23 e
example : tests check_4ba1afce5484_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第十九条（节选）　中国人民银行分支机构对社会保险基金银行结算账户的开立、管理和使用情况进行监督。
指定主体实际经办的核对
-/
def check_c4ffbea6240c_19 : Rule :=
  ⟨"中国人民银行分支机构", "中国人民银行分支机构", "对社会保险基金银行结算账户的开立、管理和使用情况进行监督", .routine⟩
theorem rule_c4ffbea6240c_19 (e : Evidence) :
    completed check_c4ffbea6240c_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_c4ffbea6240c_19.scope = .yes ∧
    e.identity check_c4ffbea6240c_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c4ffbea6240c_19.office check_c4ffbea6240c_19.task = .yes ∧
    e.recorded check_c4ffbea6240c_19.office check_c4ffbea6240c_19.task = .yes ∧ routeCheck check_c4ffbea6240c_19.route e = .yes :=
  completed_iff check_c4ffbea6240c_19 e
example : tests check_c4ffbea6240c_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第五条（节选）　地方各级人民政府依法设立的社区矫正委员会，负责统筹协调和指导本行政区域内的社区矫正工作，贯彻落实社区矫正法律、法规和政策，督促有关部门依法履行职责，定期向同级党委政府报告工作。
指定主体实际经办的核对
-/
def check_a6691669b07e_5 : Rule :=
  ⟨"地方各级人民政府", "地方各级人民政府", "依法设立的社区矫正委员会，负责统筹协调和指导本行政区域内的社区矫正工作，贯彻落实社区矫正法律、法规和政策，督促有关部门依法履行职责，定期向同级党委政府报告工作", .routine⟩
theorem rule_a6691669b07e_5 (e : Evidence) :
    completed check_a6691669b07e_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_a6691669b07e_5.scope = .yes ∧
    e.identity check_a6691669b07e_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a6691669b07e_5.office check_a6691669b07e_5.task = .yes ∧
    e.recorded check_a6691669b07e_5.office check_a6691669b07e_5.task = .yes ∧ routeCheck check_a6691669b07e_5.route e = .yes :=
  completed_iff check_a6691669b07e_5 e
example : tests check_a6691669b07e_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第五十七条（节选）　鼓励县级人民政府开展创新型县（市、区）建设，探索县域科技体制改革，集聚创新资源，优化创新创业生态，培育发展新动能，促进县域创新驱动发展和经济转型升级。
指定主体实际经办的核对
-/
def check_1ee820d50066_57 : Rule :=
  ⟨"鼓励县级人民政府", "鼓励县级人民政府", "开展创新型县（市、区）建设，探索县域科技体制改革，集聚创新资源，优化创新创业生态，培育发展新动能，促进县域创新驱动发展和经济转型升级", .routine⟩
theorem rule_1ee820d50066_57 (e : Evidence) :
    completed check_1ee820d50066_57 e = true ↔ e.sameMatter = true ∧ e.conditions check_1ee820d50066_57.scope = .yes ∧
    e.identity check_1ee820d50066_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1ee820d50066_57.office check_1ee820d50066_57.task = .yes ∧
    e.recorded check_1ee820d50066_57.office check_1ee820d50066_57.task = .yes ∧ routeCheck check_1ee820d50066_57.route e = .yes :=
  completed_iff check_1ee820d50066_57 e
example : tests check_1ee820d50066_57 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第五条（节选）　乡镇人民政府、街道办事处根据本地区的实际情况，组织开展预防精神障碍发生、促进精神障碍患者康复等工作。
指定主体实际经办的核对
-/
def check_ac36e71ba5c1_5 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "根据本地区的实际情况，组织开展预防精神障碍发生、促进精神障碍患者康复等工作", .routine⟩
theorem rule_ac36e71ba5c1_5 (e : Evidence) :
    completed check_ac36e71ba5c1_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_ac36e71ba5c1_5.scope = .yes ∧
    e.identity check_ac36e71ba5c1_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ac36e71ba5c1_5.office check_ac36e71ba5c1_5.task = .yes ∧
    e.recorded check_ac36e71ba5c1_5.office check_ac36e71ba5c1_5.task = .yes ∧ routeCheck check_ac36e71ba5c1_5.route e = .yes :=
  completed_iff check_ac36e71ba5c1_5 e
example : tests check_ac36e71ba5c1_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文节选
第二十七条（节选）　具体实施办法由省人民政府依照国家有关规定制定。
指定主体实际经办的核对
-/
def check_bad29c58b597_27 : Rule :=
  ⟨"具体实施办法由", "省人民政府", "依照国家有关规定制定", .routine⟩
theorem rule_bad29c58b597_27 (e : Evidence) :
    completed check_bad29c58b597_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_bad29c58b597_27.scope = .yes ∧
    e.identity check_bad29c58b597_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bad29c58b597_27.office check_bad29c58b597_27.task = .yes ∧
    e.recorded check_bad29c58b597_27.office check_bad29c58b597_27.task = .yes ∧ routeCheck check_bad29c58b597_27.route e = .yes :=
  completed_iff check_bad29c58b597_27 e
example : tests check_bad29c58b597_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c
原文节选
第四十七条（节选）　省人民政府对能源消费实行有利于节能的价格和收费政策，引导用能单位节约能源。
指定主体实际经办的核对
-/
def check_aab5993d91c1_47 : Rule :=
  ⟨"省人民政府", "省人民政府", "对能源消费实行有利于节能的价格和收费政策，引导用能单位节约能源", .routine⟩
theorem rule_aab5993d91c1_47 (e : Evidence) :
    completed check_aab5993d91c1_47 e = true ↔ e.sameMatter = true ∧ e.conditions check_aab5993d91c1_47.scope = .yes ∧
    e.identity check_aab5993d91c1_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_aab5993d91c1_47.office check_aab5993d91c1_47.task = .yes ∧
    e.recorded check_aab5993d91c1_47.office check_aab5993d91c1_47.task = .yes ∧ routeCheck check_aab5993d91c1_47.route e = .yes :=
  completed_iff check_aab5993d91c1_47 e
example : tests check_aab5993d91c1_47 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第九条（节选）　省生态环境主管部门配合国务院生态环境主管部门对本省行政区域内铀（钍）矿的开发利用和退役进行监督管理。
指定主体实际经办的核对
-/
def check_b2882868ba6d_9 : Rule :=
  ⟨"省生态环境主管部门配合国务院生态环境主管部门", "省生态环境主管部门配合国务院生态环境主管部门", "对本省行政区域内铀（钍）矿的开发利用和退役进行监督管理", .routine⟩
theorem rule_b2882868ba6d_9 (e : Evidence) :
    completed check_b2882868ba6d_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_b2882868ba6d_9.scope = .yes ∧
    e.identity check_b2882868ba6d_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b2882868ba6d_9.office check_b2882868ba6d_9.task = .yes ∧
    e.recorded check_b2882868ba6d_9.office check_b2882868ba6d_9.task = .yes ∧ routeCheck check_b2882868ba6d_9.route e = .yes :=
  completed_iff check_b2882868ba6d_9 e
example : tests check_b2882868ba6d_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第三十八条（节选）　确因特殊原因未予拆除、关闭或者搬迁的城镇污水集中处理设施排污口，由生态环境主管部门会同有关部门组织严格论证，开展定期评估，加强日常监管和执法检查，确保出水水质达到省城镇污水处理厂污染物排放标准规定的重点保护区域排放限值，并持续稳定达标排放。
指定主体共同办理的核对
-/
def check_0da37261e464_38 : Rule :=
  ⟨"确因特殊原因未予拆除、关闭或者搬迁的城镇污水集中处理设施排污口，由", "生态环境主管部门", "会同有关部门组织严格论证，开展定期评估，加强日常监管和执法检查，确保出水水质达到省城镇污水处理厂污染物排放标准规定的重点保护区域排放限值，并持续稳定达标排放", .coordination⟩
theorem rule_0da37261e464_38 (e : Evidence) :
    completed check_0da37261e464_38 e = true ↔ e.sameMatter = true ∧ e.conditions check_0da37261e464_38.scope = .yes ∧
    e.identity check_0da37261e464_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0da37261e464_38.office check_0da37261e464_38.task = .yes ∧
    e.recorded check_0da37261e464_38.office check_0da37261e464_38.task = .yes ∧ routeCheck check_0da37261e464_38.route e = .yes :=
  completed_iff check_0da37261e464_38 e
example : tests check_0da37261e464_38 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第三十八条（节选）　铁路车站周边地区具体范围由所在地设区的市、县（市、区）人民政府商铁路运输企业确定。
指定主体实际经办的核对
-/
def check_3dd2126df802_38 : Rule :=
  ⟨"铁路车站周边地区具体范围由", "所在地设区的市、县（市、区）人民政府商铁路运输企业", "确定", .routine⟩
theorem rule_3dd2126df802_38 (e : Evidence) :
    completed check_3dd2126df802_38 e = true ↔ e.sameMatter = true ∧ e.conditions check_3dd2126df802_38.scope = .yes ∧
    e.identity check_3dd2126df802_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3dd2126df802_38.office check_3dd2126df802_38.task = .yes ∧
    e.recorded check_3dd2126df802_38.office check_3dd2126df802_38.task = .yes ∧ routeCheck check_3dd2126df802_38.route e = .yes :=
  completed_iff check_3dd2126df802_38 e
example : tests check_3dd2126df802_38 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文节选
第六条（节选）　风景名胜资源的开发利用，由地方各级人民政府纳入国民经济和社会发展计划。
指定主体实际经办的核对
-/
def check_2f536304f663_6 : Rule :=
  ⟨"风景名胜资源的开发利用，由", "地方各级人民政府", "纳入国民经济和社会发展计划", .routine⟩
theorem rule_2f536304f663_6 (e : Evidence) :
    completed check_2f536304f663_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_2f536304f663_6.scope = .yes ∧
    e.identity check_2f536304f663_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2f536304f663_6.office check_2f536304f663_6.task = .yes ∧
    e.recorded check_2f536304f663_6.office check_2f536304f663_6.task = .yes ∧ routeCheck check_2f536304f663_6.route e = .yes :=
  completed_iff check_2f536304f663_6 e
example : tests check_2f536304f663_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第三十三条（节选）　产业技术研究开发机构在政府项目承担、职称评审、人才引进、投融资等方面享受国有科研机构同等待遇。
指定主体实际经办的核对
-/
def check_b469cd6bb122_33 : Rule :=
  ⟨"产业技术研究开发机构", "产业技术研究开发机构", "在政府项目承担、职称评审、人才引进、投融资等方面享受国有科研机构同等待遇", .routine⟩
theorem rule_b469cd6bb122_33 (e : Evidence) :
    completed check_b469cd6bb122_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_b469cd6bb122_33.scope = .yes ∧
    e.identity check_b469cd6bb122_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b469cd6bb122_33.office check_b469cd6bb122_33.task = .yes ∧
    e.recorded check_b469cd6bb122_33.office check_b469cd6bb122_33.task = .yes ∧ routeCheck check_b469cd6bb122_33.route e = .yes :=
  completed_iff check_b469cd6bb122_33 e
example : tests check_b469cd6bb122_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第五十三条（节选）　国家高新区管理机构根据精简、统一、效能的原则，按照国家规定科学合理设置职能机构。
指定主体实际经办的核对
-/
def check_b469cd6bb122_53 : Rule :=
  ⟨"国家高新区管理机构", "国家高新区管理机构", "根据精简、统一、效能的原则，按照国家规定科学合理设置职能机构", .routine⟩
theorem rule_b469cd6bb122_53 (e : Evidence) :
    completed check_b469cd6bb122_53 e = true ↔ e.sameMatter = true ∧ e.conditions check_b469cd6bb122_53.scope = .yes ∧
    e.identity check_b469cd6bb122_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b469cd6bb122_53.office check_b469cd6bb122_53.task = .yes ∧
    e.recorded check_b469cd6bb122_53.office check_b469cd6bb122_53.task = .yes ∧ routeCheck check_b469cd6bb122_53.route e = .yes :=
  completed_iff check_b469cd6bb122_53 e
example : tests check_b469cd6bb122_53 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
