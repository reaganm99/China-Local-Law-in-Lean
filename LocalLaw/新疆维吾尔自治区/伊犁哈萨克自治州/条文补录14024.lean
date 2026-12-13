import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第十五条（节选）　州、地区人民政府（行政公署）组织编制本行政区域全域旅游发展规划并组织实施。
指定主体实际经办的核对
-/
def check_9fa4ed44f19b_15 : Rule :=
  ⟨"州、地区人民政府（行政公署）组织", "州、地区人民政府（行政公署）组织", "编制本行政区域全域旅游发展规划并组织实施", .routine⟩
theorem rule_9fa4ed44f19b_15 (e : Evidence) :
    completed check_9fa4ed44f19b_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_9fa4ed44f19b_15.scope = .yes ∧
    e.identity check_9fa4ed44f19b_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9fa4ed44f19b_15.office check_9fa4ed44f19b_15.task = .yes ∧
    e.recorded check_9fa4ed44f19b_15.office check_9fa4ed44f19b_15.task = .yes ∧ routeCheck check_9fa4ed44f19b_15.route e = .yes :=
  completed_iff check_9fa4ed44f19b_15 e
example : tests check_9fa4ed44f19b_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第二十三条（节选）　鼓励旅游企业设立车辆租赁点，方便游客自驾、自骑和区域内异地还车。
指定主体实际经办的核对
-/
def check_9fa4ed44f19b_23 : Rule :=
  ⟨"鼓励旅游企业", "鼓励旅游企业", "设立车辆租赁点，方便游客自驾、自骑和区域内异地还车", .routine⟩
theorem rule_9fa4ed44f19b_23 (e : Evidence) :
    completed check_9fa4ed44f19b_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_9fa4ed44f19b_23.scope = .yes ∧
    e.identity check_9fa4ed44f19b_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9fa4ed44f19b_23.office check_9fa4ed44f19b_23.task = .yes ∧
    e.recorded check_9fa4ed44f19b_23.office check_9fa4ed44f19b_23.task = .yes ∧ routeCheck check_9fa4ed44f19b_23.route e = .yes :=
  completed_iff check_9fa4ed44f19b_23 e
example : tests check_9fa4ed44f19b_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第五十一条（节选）　州、地区、县(市)人民政府（行政公署）鼓励和引导旅游经营者依法设立行业协会，制定行业规范，实行行业自律管理。
指定主体实际经办的核对
-/
def check_9fa4ed44f19b_51 : Rule :=
  ⟨"州、地区、县(市)人民政府（行政公署）鼓励和引导旅游经营者", "州、地区、县(市)人民政府（行政公署）鼓励和引导旅游经营者", "依法设立行业协会，制定行业规范，实行行业自律管理", .routine⟩
theorem rule_9fa4ed44f19b_51 (e : Evidence) :
    completed check_9fa4ed44f19b_51 e = true ↔ e.sameMatter = true ∧ e.conditions check_9fa4ed44f19b_51.scope = .yes ∧
    e.identity check_9fa4ed44f19b_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9fa4ed44f19b_51.office check_9fa4ed44f19b_51.task = .yes ∧
    e.recorded check_9fa4ed44f19b_51.office check_9fa4ed44f19b_51.task = .yes ∧ routeCheck check_9fa4ed44f19b_51.route e = .yes :=
  completed_iff check_9fa4ed44f19b_51 e
example : tests check_9fa4ed44f19b_51 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《伊犁哈萨克自治州民宿管理与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437
原文节选
第五条（节选）　村（居）民委员会在乡（镇）人民政府、街道办事处的指导下，协助做好村（居）民开办的民宿的管理与促进相关工作。
指定主体实际经办的核对
-/
def check_524ed0691548_5 : Rule :=
  ⟨"村（居）民委员会", "村（居）民委员会", "在乡（镇）人民政府、街道办事处的指导下，协助做好村（居）民开办的民宿的管理与促进相关工作", .routine⟩
theorem rule_524ed0691548_5 (e : Evidence) :
    completed check_524ed0691548_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_524ed0691548_5.scope = .yes ∧
    e.identity check_524ed0691548_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_524ed0691548_5.office check_524ed0691548_5.task = .yes ∧
    e.recorded check_524ed0691548_5.office check_524ed0691548_5.task = .yes ∧ routeCheck check_524ed0691548_5.route e = .yes :=
  completed_iff check_524ed0691548_5 e
example : tests check_524ed0691548_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《伊犁哈萨克自治州民宿管理与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437
原文节选
第二十三条（节选）　鼓励民宿经营者开展多元业态经营，拓展共享农业、手工制造、特色文化体验、农副产品加工、电商物流等一二三产综合业态。
指定主体实际经办的核对
-/
def check_524ed0691548_23 : Rule :=
  ⟨"鼓励民宿经营者", "鼓励民宿经营者", "开展多元业态经营，拓展共享农业、手工制造、特色文化体验、农副产品加工、电商物流等一二三产综合业态", .routine⟩
theorem rule_524ed0691548_23 (e : Evidence) :
    completed check_524ed0691548_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_524ed0691548_23.scope = .yes ∧
    e.identity check_524ed0691548_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_524ed0691548_23.office check_524ed0691548_23.task = .yes ∧
    e.recorded check_524ed0691548_23.office check_524ed0691548_23.task = .yes ∧ routeCheck check_524ed0691548_23.route e = .yes :=
  completed_iff check_524ed0691548_23 e
example : tests check_524ed0691548_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第四条（节选）　鼓励科研机构、社会组织和养殖企业开展渔业资源保护的科学实验和技术研究，推广先进技术的应用，加快科技成果转化。
指定主体实际经办的核对
-/
def check_44a28eeead2a_4 : Rule :=
  ⟨"鼓励科研机构、社会组织和养殖企业", "鼓励科研机构、社会组织和养殖企业", "开展渔业资源保护的科学实验和技术研究，推广先进技术的应用，加快科技成果转化", .routine⟩
theorem rule_44a28eeead2a_4 (e : Evidence) :
    completed check_44a28eeead2a_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_44a28eeead2a_4.scope = .yes ∧
    e.identity check_44a28eeead2a_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_44a28eeead2a_4.office check_44a28eeead2a_4.task = .yes ∧
    e.recorded check_44a28eeead2a_4.office check_44a28eeead2a_4.task = .yes ∧ routeCheck check_44a28eeead2a_4.route e = .yes :=
  completed_iff check_44a28eeead2a_4 e
example : tests check_44a28eeead2a_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第五条（节选）　州、地区、县（市）城市绿化主管部门负责本行政区域内城市规划区内的绿化管理工作。
指定主体实际经办的核对
-/
def check_8b92641bdabe_5 : Rule :=
  ⟨"州、地区、县（市）城市绿化主管部门", "州、地区、县（市）城市绿化主管部门", "负责本行政区域内城市规划区内的绿化管理工作", .routine⟩
theorem rule_8b92641bdabe_5 (e : Evidence) :
    completed check_8b92641bdabe_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_8b92641bdabe_5.scope = .yes ∧
    e.identity check_8b92641bdabe_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8b92641bdabe_5.office check_8b92641bdabe_5.task = .yes ∧
    e.recorded check_8b92641bdabe_5.office check_8b92641bdabe_5.task = .yes ∧ routeCheck check_8b92641bdabe_5.route e = .yes :=
  completed_iff check_8b92641bdabe_5 e
example : tests check_8b92641bdabe_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第十条（节选）　县（市）自然资源主管部门会同城市绿化主管部门，按照法律法规规定确定城市绿地范围控制线。
指定主体共同办理的核对
-/
def check_8b92641bdabe_10 : Rule :=
  ⟨"县（市）自然资源主管部门", "县（市）自然资源主管部门", "会同城市绿化主管部门，按照法律法规规定确定城市绿地范围控制线", .coordination⟩
theorem rule_8b92641bdabe_10 (e : Evidence) :
    completed check_8b92641bdabe_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_8b92641bdabe_10.scope = .yes ∧
    e.identity check_8b92641bdabe_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8b92641bdabe_10.office check_8b92641bdabe_10.task = .yes ∧
    e.recorded check_8b92641bdabe_10.office check_8b92641bdabe_10.task = .yes ∧ routeCheck check_8b92641bdabe_10.route e = .yes :=
  completed_iff check_8b92641bdabe_10 e
example : tests check_8b92641bdabe_10 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第二十四条（节选）　公民、法人和其他组织依法在国有或者集体所有的林地上植树造林，营造的林木纳入采伐限额管理。
指定主体实际经办的核对
-/
def check_8b92641bdabe_24 : Rule :=
  ⟨"公民、法人和其他组织", "公民、法人和其他组织", "依法在国有或者集体所有的林地上植树造林，营造的林木纳入采伐限额管理", .routine⟩
theorem rule_8b92641bdabe_24 (e : Evidence) :
    completed check_8b92641bdabe_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_8b92641bdabe_24.scope = .yes ∧
    e.identity check_8b92641bdabe_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8b92641bdabe_24.office check_8b92641bdabe_24.task = .yes ∧
    e.recorded check_8b92641bdabe_24.office check_8b92641bdabe_24.task = .yes ∧ routeCheck check_8b92641bdabe_24.route e = .yes :=
  completed_iff check_8b92641bdabe_24 e
example : tests check_8b92641bdabe_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《伊犁哈萨克自治州野生果林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e186383341
原文节选
第六条（节选）　发展和改革、自然资源、生态环境保护、文化和旅游、市场监督、水利等部门按照各自职责做好野生果林资源保护工作。
指定主体实际经办的核对
-/
def check_11aac358acc0_6 : Rule :=
  ⟨"发展和改革、自然资源、生态环境保护、文化和旅游、市场监督、水利等部门", "发展和改革、自然资源、生态环境保护、文化和旅游、市场监督、水利等部门", "按照各自职责做好野生果林资源保护工作", .routine⟩
theorem rule_11aac358acc0_6 (e : Evidence) :
    completed check_11aac358acc0_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_11aac358acc0_6.scope = .yes ∧
    e.identity check_11aac358acc0_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_11aac358acc0_6.office check_11aac358acc0_6.task = .yes ∧
    e.recorded check_11aac358acc0_6.office check_11aac358acc0_6.task = .yes ∧ routeCheck check_11aac358acc0_6.route e = .yes :=
  completed_iff check_11aac358acc0_6 e
example : tests check_11aac358acc0_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《伊犁哈萨克自治州野生果林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e186383341
原文节选
第十三条（节选）　保护点（小区）由县（市）人民政府林业和草原主管部门会同所在地乡（镇）人民政府联合组建管护队伍，明确管护职责，并设立保护标志和界桩、护栏、标牌等设施。
指定主体共同办理的核对
-/
def check_11aac358acc0_13 : Rule :=
  ⟨"保护点（小区）由", "县（市）人民政府林业和草原主管部门", "会同所在地乡（镇）人民政府联合组建管护队伍，明确管护职责，并设立保护标志和界桩、护栏、标牌等设施", .coordination⟩
theorem rule_11aac358acc0_13 (e : Evidence) :
    completed check_11aac358acc0_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_11aac358acc0_13.scope = .yes ∧
    e.identity check_11aac358acc0_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_11aac358acc0_13.office check_11aac358acc0_13.task = .yes ∧
    e.recorded check_11aac358acc0_13.office check_11aac358acc0_13.task = .yes ∧ routeCheck check_11aac358acc0_13.route e = .yes :=
  completed_iff check_11aac358acc0_13 e
example : tests check_11aac358acc0_13 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《伊犁哈萨克自治州野生果林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e186383341
原文节选
第十七条（节选）　对零散分布的野生果林资源，由县（市）人民政府林业和草原主管部门会同乡（镇）人民政府、村民委员会和林地、草原承包经营权人、使用权人依照有关法律法规规定共同做好保护工作。
指定主体共同办理的核对
-/
def check_11aac358acc0_17 : Rule :=
  ⟨"对零散分布的野生果林资源，由", "县（市）人民政府林业和草原主管部门", "会同乡（镇）人民政府、村民委员会和林地、草原承包经营权人、使用权人依照有关法律法规规定共同做好保护工作", .coordination⟩
theorem rule_11aac358acc0_17 (e : Evidence) :
    completed check_11aac358acc0_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_11aac358acc0_17.scope = .yes ∧
    e.identity check_11aac358acc0_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_11aac358acc0_17.office check_11aac358acc0_17.task = .yes ∧
    e.recorded check_11aac358acc0_17.office check_11aac358acc0_17.task = .yes ∧ routeCheck check_11aac358acc0_17.route e = .yes :=
  completed_iff check_11aac358acc0_17 e
example : tests check_11aac358acc0_17 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《伊犁哈萨克自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb94c151743b
原文节选
第三条（节选）　饮用水水源保护实行政府统一领导、分级负责、兵地统筹、属地管理和部门联动相结合的管理体制，并纳入河（湖）长制管理范畴。
指定主体实际经办的核对
-/
def check_89277aa35227_3 : Rule :=
  ⟨"饮用水水源保护实行政府", "饮用水水源保护实行政府", "统一领导、分级负责、兵地统筹、属地管理和部门联动相结合的管理体制，并纳入河（湖）长制管理范畴", .routine⟩
theorem rule_89277aa35227_3 (e : Evidence) :
    completed check_89277aa35227_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_89277aa35227_3.scope = .yes ∧
    e.identity check_89277aa35227_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_89277aa35227_3.office check_89277aa35227_3.task = .yes ∧
    e.recorded check_89277aa35227_3.office check_89277aa35227_3.task = .yes ∧ routeCheck check_89277aa35227_3.route e = .yes :=
  completed_iff check_89277aa35227_3 e
example : tests check_89277aa35227_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《伊犁哈萨克自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb94c151743b
原文节选
第六条（节选）　跨行政区域的饮用水水源由其共同的上一级人民政府建立跨界饮用水水源保护议事协调机制，实行统筹管理、协同共治。
指定主体实际经办的核对
-/
def check_89277aa35227_6 : Rule :=
  ⟨"跨行政区域的饮用水水源由", "其共同的上一级人民政府", "建立跨界饮用水水源保护议事协调机制，实行统筹管理、协同共治", .routine⟩
theorem rule_89277aa35227_6 (e : Evidence) :
    completed check_89277aa35227_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_89277aa35227_6.scope = .yes ∧
    e.identity check_89277aa35227_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_89277aa35227_6.office check_89277aa35227_6.task = .yes ∧
    e.recorded check_89277aa35227_6.office check_89277aa35227_6.task = .yes ∧ routeCheck check_89277aa35227_6.route e = .yes :=
  completed_iff check_89277aa35227_6 e
example : tests check_89277aa35227_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第五条（节选）　河谷内各级生态环境保护主管部门对资源保护和环境污染防治实施监督与管理。
指定主体实际经办的核对
-/
def check_b9019dab9155_5 : Rule :=
  ⟨"河谷内各级生态环境保护主管部门", "河谷内各级生态环境保护主管部门", "对资源保护和环境污染防治实施监督与管理", .routine⟩
theorem rule_b9019dab9155_5 (e : Evidence) :
    completed check_b9019dab9155_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_b9019dab9155_5.scope = .yes ∧
    e.identity check_b9019dab9155_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b9019dab9155_5.office check_b9019dab9155_5.task = .yes ∧
    e.recorded check_b9019dab9155_5.office check_b9019dab9155_5.task = .yes ∧ routeCheck check_b9019dab9155_5.route e = .yes :=
  completed_iff check_b9019dab9155_5 e
example : tests check_b9019dab9155_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第三十一条（节选）　河道管理范围由河段所在地的县（市）人民政府确定。
指定主体实际经办的核对
-/
def check_b9019dab9155_31 : Rule :=
  ⟨"河道管理范围由", "河段所在地的县（市）人民政府", "确定", .routine⟩
theorem rule_b9019dab9155_31 (e : Evidence) :
    completed check_b9019dab9155_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_b9019dab9155_31.scope = .yes ∧
    e.identity check_b9019dab9155_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b9019dab9155_31.office check_b9019dab9155_31.task = .yes ∧
    e.recorded check_b9019dab9155_31.office check_b9019dab9155_31.task = .yes ∧ routeCheck check_b9019dab9155_31.route e = .yes :=
  completed_iff check_b9019dab9155_31 e
example : tests check_b9019dab9155_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《库鲁斯台草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d85201879e4f5f4c68f3
原文节选
第五条（节选）　塔城地区、库鲁斯台草原所在地的县（市）林业和草原主管部门主管本行政区域内林草监督管理工作。
指定主体实际经办的核对
-/
def check_29e59cab8284_5 : Rule :=
  ⟨"塔城地区、库鲁斯台草原所在地的县（市）林业和草原主管部门", "塔城地区、库鲁斯台草原所在地的县（市）林业和草原主管部门", "主管本行政区域内林草监督管理工作", .routine⟩
theorem rule_29e59cab8284_5 (e : Evidence) :
    completed check_29e59cab8284_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_29e59cab8284_5.scope = .yes ∧
    e.identity check_29e59cab8284_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_29e59cab8284_5.office check_29e59cab8284_5.task = .yes ∧
    e.recorded check_29e59cab8284_5.office check_29e59cab8284_5.task = .yes ∧ routeCheck check_29e59cab8284_5.route e = .yes :=
  completed_iff check_29e59cab8284_5 e
example : tests check_29e59cab8284_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《库鲁斯台草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d85201879e4f5f4c68f3
原文节选
第二十条（节选）　具体时限由所在地县（市）人民政府规定，并向社会公布。
指定主体实际经办的核对
-/
def check_29e59cab8284_20 : Rule :=
  ⟨"具体时限由", "所在地县（市）人民政府", "规定，并向社会公布", .routine⟩
theorem rule_29e59cab8284_20 (e : Evidence) :
    completed check_29e59cab8284_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_29e59cab8284_20.scope = .yes ∧
    e.identity check_29e59cab8284_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_29e59cab8284_20.office check_29e59cab8284_20.task = .yes ∧
    e.recorded check_29e59cab8284_20.office check_29e59cab8284_20.task = .yes ∧ routeCheck check_29e59cab8284_20.route e = .yes :=
  completed_iff check_29e59cab8284_20 e
example : tests check_29e59cab8284_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
