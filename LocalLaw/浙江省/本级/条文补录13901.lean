import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第二十条（节选）　税务机关对市场经营户采用市场采购贸易方式出口的货物，按照规定免征增值税，不实行免税资料备查管理和备案单证管理。
指定主体实际经办的核对
-/
def check_f257573178d3_20 : Rule :=
  ⟨"税务机关", "税务机关", "对市场经营户采用市场采购贸易方式出口的货物，按照规定免征增值税，不实行免税资料备查管理和备案单证管理", .routine⟩
theorem rule_f257573178d3_20 (e : Evidence) :
    completed check_f257573178d3_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_f257573178d3_20.scope = .yes ∧
    e.identity check_f257573178d3_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f257573178d3_20.office check_f257573178d3_20.task = .yes ∧
    e.recorded check_f257573178d3_20.office check_f257573178d3_20.task = .yes ∧ routeCheck check_f257573178d3_20.route e = .yes :=
  completed_iff check_f257573178d3_20 e
example : tests check_f257573178d3_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第三十八条（节选）　设区的市、县（市、区）人民政府单独设立港口主管部门的，由港口主管部门履行本行政区域内的水运工程质量和安全生产管理职责。
指定主体实际经办的核对
-/
def check_a0174035763a_38 : Rule :=
  ⟨"设区的市、县（市、区）人民政府单独设立港口主管部门的，由", "港口主管部门", "履行本行政区域内的水运工程质量和安全生产管理职责", .routine⟩
theorem rule_a0174035763a_38 (e : Evidence) :
    completed check_a0174035763a_38 e = true ↔ e.sameMatter = true ∧ e.conditions check_a0174035763a_38.scope = .yes ∧
    e.identity check_a0174035763a_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a0174035763a_38.office check_a0174035763a_38.task = .yes ∧
    e.recorded check_a0174035763a_38.office check_a0174035763a_38.task = .yes ∧ routeCheck check_a0174035763a_38.route e = .yes :=
  completed_iff check_a0174035763a_38 e
example : tests check_a0174035763a_38 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《浙江省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdad22942959
原文节选
第三条（节选）　省政务服务主管部门与上海市、江苏省、安徽省政务服务主管部门负责推进长三角政务服务“一网通办”具体工作，共同制定长三角政务服务“一网通办”工作计划、工作方案和政策措施，督促落实相关工作。
指定主体实际经办的核对
-/
def check_37a56fd84efd_3 : Rule :=
  ⟨"省政务服务主管部门与上海市、江苏省、安徽省政务服务主管部门", "省政务服务主管部门与上海市、江苏省、安徽省政务服务主管部门", "负责推进长三角政务服务“一网通办”具体工作，共同制定长三角政务服务“一网通办”工作计划、工作方案和政策措施，督促落实相关工作", .routine⟩
theorem rule_37a56fd84efd_3 (e : Evidence) :
    completed check_37a56fd84efd_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_37a56fd84efd_3.scope = .yes ∧
    e.identity check_37a56fd84efd_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_37a56fd84efd_3.office check_37a56fd84efd_3.task = .yes ∧
    e.recorded check_37a56fd84efd_3.office check_37a56fd84efd_3.task = .yes ∧ routeCheck check_37a56fd84efd_3.route e = .yes :=
  completed_iff check_37a56fd84efd_3 e
example : tests check_37a56fd84efd_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《浙江省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdad22942959
原文节选
第八条（节选）　省数据主管部门与上海市、江苏省、安徽省数据主管部门按照长三角政务服务“一网通办”事项清单和高频办事需求，建立政务数据共享清单目录，推动业务数据标准统一，提升政务数据共享效率和供给质量。
指定主体实际经办的核对
-/
def check_37a56fd84efd_8 : Rule :=
  ⟨"省数据主管部门与上海市、江苏省、安徽省数据主管部门", "省数据主管部门与上海市、江苏省、安徽省数据主管部门", "按照长三角政务服务“一网通办”事项清单和高频办事需求，建立政务数据共享清单目录，推动业务数据标准统一，提升政务数据共享效率和供给质量", .routine⟩
theorem rule_37a56fd84efd_8 (e : Evidence) :
    completed check_37a56fd84efd_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_37a56fd84efd_8.scope = .yes ∧
    e.identity check_37a56fd84efd_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_37a56fd84efd_8.office check_37a56fd84efd_8.task = .yes ∧
    e.recorded check_37a56fd84efd_8.office check_37a56fd84efd_8.task = .yes ∧ routeCheck check_37a56fd84efd_8.route e = .yes :=
  completed_iff check_37a56fd84efd_8 e
example : tests check_37a56fd84efd_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第二十二条（节选）　省自然资源主管部门根据省、嘉兴市和嘉善县国民经济和社会发展规划纲要、国土空间规划等，指导嘉善县研究制定年度用地计划。
指定主体实际经办的核对
-/
def check_e6b96dfa6709_22 : Rule :=
  ⟨"省自然资源主管部门", "省自然资源主管部门", "根据省、嘉兴市和嘉善县国民经济和社会发展规划纲要、国土空间规划等，指导嘉善县研究制定年度用地计划", .routine⟩
theorem rule_e6b96dfa6709_22 (e : Evidence) :
    completed check_e6b96dfa6709_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_e6b96dfa6709_22.scope = .yes ∧
    e.identity check_e6b96dfa6709_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e6b96dfa6709_22.office check_e6b96dfa6709_22.task = .yes ∧
    e.recorded check_e6b96dfa6709_22.office check_e6b96dfa6709_22.task = .yes ∧ routeCheck check_e6b96dfa6709_22.route e = .yes :=
  completed_iff check_e6b96dfa6709_22 e
example : tests check_e6b96dfa6709_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第六十一条（节选）　省人力资源社会保障部门会同上海市、江苏省人力资源社会保障部门在示范区建立劳动争议联合调解和协同仲裁机制，统一劳动争议调解、仲裁协同处理的区域标准。
指定主体共同办理的核对
-/
def check_e6b96dfa6709_61 : Rule :=
  ⟨"省人力资源社会保障部门", "省人力资源社会保障部门", "会同上海市、江苏省人力资源社会保障部门在示范区建立劳动争议联合调解和协同仲裁机制，统一劳动争议调解、仲裁协同处理的区域标准", .coordination⟩
theorem rule_e6b96dfa6709_61 (e : Evidence) :
    completed check_e6b96dfa6709_61 e = true ↔ e.sameMatter = true ∧ e.conditions check_e6b96dfa6709_61.scope = .yes ∧
    e.identity check_e6b96dfa6709_61.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e6b96dfa6709_61.office check_e6b96dfa6709_61.task = .yes ∧
    e.recorded check_e6b96dfa6709_61.office check_e6b96dfa6709_61.task = .yes ∧ routeCheck check_e6b96dfa6709_61.route e = .yes :=
  completed_iff check_e6b96dfa6709_61 e
example : tests check_e6b96dfa6709_61 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第十八条（节选）　县、乡两级人民代表大会代表名额，由本级选举委员会根据各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配。
指定主体实际经办的核对
-/
def check_9ec180083ac7_18 : Rule :=
  ⟨"县、乡两级人民代表大会代表名额，由", "本级选举委员会", "根据各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配", .routine⟩
theorem rule_9ec180083ac7_18 (e : Evidence) :
    completed check_9ec180083ac7_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_9ec180083ac7_18.scope = .yes ∧
    e.identity check_9ec180083ac7_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9ec180083ac7_18.office check_9ec180083ac7_18.task = .yes ∧
    e.recorded check_9ec180083ac7_18.office check_9ec180083ac7_18.task = .yes ∧ routeCheck check_9ec180083ac7_18.route e = .yes :=
  completed_iff check_9ec180083ac7_18 e
example : tests check_9ec180083ac7_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第二十八条（节选）　常务委员会在听取和审议审计工作报告后的六个月内，听取和审议本级人民政府关于审计查出问题整改情况的报告。
指定主体实际经办的核对
-/
def check_7dd7269b174e_28 : Rule :=
  ⟨"常务委员会", "常务委员会", "在听取和审议审计工作报告后的六个月内，听取和审议本级人民政府关于审计查出问题整改情况的报告", .routine⟩
theorem rule_7dd7269b174e_28 (e : Evidence) :
    completed check_7dd7269b174e_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_7dd7269b174e_28.scope = .yes ∧
    e.identity check_7dd7269b174e_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7dd7269b174e_28.office check_7dd7269b174e_28.task = .yes ∧
    e.recorded check_7dd7269b174e_28.office check_7dd7269b174e_28.task = .yes ∧ routeCheck check_7dd7269b174e_28.route e = .yes :=
  completed_iff check_7dd7269b174e_28 e
example : tests check_7dd7269b174e_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《浙江省哲学社会科学工作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600
原文节选
第三十三条（节选）　省人民政府设立哲学社会科学优秀成果奖，定期开展评选。
指定主体实际经办的核对
-/
def check_847150fa57fb_33 : Rule :=
  ⟨"省人民政府", "省人民政府", "设立哲学社会科学优秀成果奖，定期开展评选", .routine⟩
theorem rule_847150fa57fb_33 (e : Evidence) :
    completed check_847150fa57fb_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_847150fa57fb_33.scope = .yes ∧
    e.identity check_847150fa57fb_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_847150fa57fb_33.office check_847150fa57fb_33.task = .yes ∧
    e.recorded check_847150fa57fb_33.office check_847150fa57fb_33.task = .yes ∧ routeCheck check_847150fa57fb_33.route e = .yes :=
  completed_iff check_847150fa57fb_33 e
example : tests check_847150fa57fb_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第六十三条（节选）　省人民代表大会有关的专门委员会、常务委员会办事机构和工作机构会同省有关部门和单位，加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
指定主体共同办理的核对
-/
def check_c36d7bfedabb_63 : Rule :=
  ⟨"省人民代表大会有关的专门委员会、常务委员会办事机构和工作机构", "省人民代表大会有关的专门委员会、常务委员会办事机构和工作机构", "会同省有关部门和单位，加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .coordination⟩
theorem rule_c36d7bfedabb_63 (e : Evidence) :
    completed check_c36d7bfedabb_63 e = true ↔ e.sameMatter = true ∧ e.conditions check_c36d7bfedabb_63.scope = .yes ∧
    e.identity check_c36d7bfedabb_63.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c36d7bfedabb_63.office check_c36d7bfedabb_63.task = .yes ∧
    e.recorded check_c36d7bfedabb_63.office check_c36d7bfedabb_63.task = .yes ∧ routeCheck check_c36d7bfedabb_63.route e = .yes :=
  completed_iff check_c36d7bfedabb_63 e
example : tests check_c36d7bfedabb_63 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第八十五条（节选）　省人民代表大会常务委员会与上海市、江苏省、安徽省人民代表大会常务委员会建立区域协同立法工作机制，联合开展区域协同立法项目立项论证、调研起草、法规草案修改和地方性法规通过后的新闻发布、执法检查、立法后评估等工作，提高区域协同立法的针对性、实效性，推动协同制定的地方性法规全面有效实施和及时修改完善。
指定主体实际经办的核对
-/
def check_c36d7bfedabb_85 : Rule :=
  ⟨"省人民代表大会常务委员会与上海市、江苏省、安徽省人民代表大会常务委员会", "省人民代表大会常务委员会与上海市、江苏省、安徽省人民代表大会常务委员会", "建立区域协同立法工作机制，联合开展区域协同立法项目立项论证、调研起草、法规草案修改和地方性法规通过后的新闻发布、执法检查、立法后评估等工作，提高区域协同立法的针对性、实效性，推动协同制定的地方性法规全面有效实施和及时修改完善", .routine⟩
theorem rule_c36d7bfedabb_85 (e : Evidence) :
    completed check_c36d7bfedabb_85 e = true ↔ e.sameMatter = true ∧ e.conditions check_c36d7bfedabb_85.scope = .yes ∧
    e.identity check_c36d7bfedabb_85.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c36d7bfedabb_85.office check_c36d7bfedabb_85.task = .yes ∧
    e.recorded check_c36d7bfedabb_85.office check_c36d7bfedabb_85.task = .yes ∧ routeCheck check_c36d7bfedabb_85.route e = .yes :=
  completed_iff check_c36d7bfedabb_85 e
example : tests check_c36d7bfedabb_85 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第五条（节选）　省地方金融监督管理部门负责全省地方金融组织监督管理工作，组织、协调、指导金融风险防范与处置工作。
指定主体实际经办的核对
-/
def check_2aa226d2ee0f_5 : Rule :=
  ⟨"省地方金融监督管理部门", "省地方金融监督管理部门", "负责全省地方金融组织监督管理工作，组织、协调、指导金融风险防范与处置工作", .routine⟩
theorem rule_2aa226d2ee0f_5 (e : Evidence) :
    completed check_2aa226d2ee0f_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_2aa226d2ee0f_5.scope = .yes ∧
    e.identity check_2aa226d2ee0f_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2aa226d2ee0f_5.office check_2aa226d2ee0f_5.task = .yes ∧
    e.recorded check_2aa226d2ee0f_5.office check_2aa226d2ee0f_5.task = .yes ∧ routeCheck check_2aa226d2ee0f_5.route e = .yes :=
  completed_iff check_2aa226d2ee0f_5 e
example : tests check_2aa226d2ee0f_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第七条（节选）　教育行政部门主管本行政区域内学前教育工作。
指定主体实际经办的核对
-/
def check_0c1cdcfae74b_7 : Rule :=
  ⟨"教育行政部门", "教育行政部门", "主管本行政区域内学前教育工作", .routine⟩
theorem rule_0c1cdcfae74b_7 (e : Evidence) :
    completed check_0c1cdcfae74b_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_0c1cdcfae74b_7.scope = .yes ∧
    e.identity check_0c1cdcfae74b_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0c1cdcfae74b_7.office check_0c1cdcfae74b_7.task = .yes ∧
    e.recorded check_0c1cdcfae74b_7.office check_0c1cdcfae74b_7.task = .yes ∧ routeCheck check_0c1cdcfae74b_7.route e = .yes :=
  completed_iff check_0c1cdcfae74b_7 e
example : tests check_0c1cdcfae74b_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第四条（节选）　金融、电信、网信、市场监督管理等部门按照职责履行监督管理主体责任，负责本行业领域反电信网络诈骗工作。
指定主体实际经办的核对
-/
def check_45d0e196758b_4 : Rule :=
  ⟨"金融、电信、网信、市场监督管理等部门", "金融、电信、网信、市场监督管理等部门", "按照职责履行监督管理主体责任，负责本行业领域反电信网络诈骗工作", .routine⟩
theorem rule_45d0e196758b_4 (e : Evidence) :
    completed check_45d0e196758b_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_45d0e196758b_4.scope = .yes ∧
    e.identity check_45d0e196758b_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_45d0e196758b_4.office check_45d0e196758b_4.task = .yes ∧
    e.recorded check_45d0e196758b_4.office check_45d0e196758b_4.task = .yes ∧ routeCheck check_45d0e196758b_4.route e = .yes :=
  completed_iff check_45d0e196758b_4 e
example : tests check_45d0e196758b_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第四十条（节选）　各级工会建立经费审查委员会。
指定主体实际经办的核对
-/
def check_685ed0246023_40 : Rule :=
  ⟨"各级工会", "各级工会", "建立经费审查委员会", .routine⟩
theorem rule_685ed0246023_40 (e : Evidence) :
    completed check_685ed0246023_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_685ed0246023_40.scope = .yes ∧
    e.identity check_685ed0246023_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_685ed0246023_40.office check_685ed0246023_40.task = .yes ∧
    e.recorded check_685ed0246023_40.office check_685ed0246023_40.task = .yes ∧ routeCheck check_685ed0246023_40.route e = .yes :=
  completed_iff check_685ed0246023_40 e
example : tests check_685ed0246023_40 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文节选
第七条（节选）　人力资源和社会保障部门会同地方总工会和企业联合会、工商业联合会等企业方面代表组织，建立健全协调劳动关系三方机制，共同研究解决有关劳动关系的重大问题。
指定主体共同办理的核对
-/
def check_27b8b8410cb3_7 : Rule :=
  ⟨"人力资源和社会保障部门", "人力资源和社会保障部门", "会同地方总工会和企业联合会、工商业联合会等企业方面代表组织，建立健全协调劳动关系三方机制，共同研究解决有关劳动关系的重大问题", .coordination⟩
theorem rule_27b8b8410cb3_7 (e : Evidence) :
    completed check_27b8b8410cb3_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_27b8b8410cb3_7.scope = .yes ∧
    e.identity check_27b8b8410cb3_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_27b8b8410cb3_7.office check_27b8b8410cb3_7.task = .yes ∧
    e.recorded check_27b8b8410cb3_7.office check_27b8b8410cb3_7.task = .yes ∧ routeCheck check_27b8b8410cb3_7.route e = .yes :=
  completed_iff check_27b8b8410cb3_7 e
example : tests check_27b8b8410cb3_7 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第六条（节选）　建筑业行业协会根据章程维护建筑业企事业单位的合法权益，督促建筑业企事业单位遵守法律、法规和职业道德。
指定主体实际经办的核对
-/
def check_f1f575bc8621_6 : Rule :=
  ⟨"建筑业行业协会", "建筑业行业协会", "根据章程维护建筑业企事业单位的合法权益，督促建筑业企事业单位遵守法律、法规和职业道德", .routine⟩
theorem rule_f1f575bc8621_6 (e : Evidence) :
    completed check_f1f575bc8621_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_f1f575bc8621_6.scope = .yes ∧
    e.identity check_f1f575bc8621_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f1f575bc8621_6.office check_f1f575bc8621_6.task = .yes ∧
    e.recorded check_f1f575bc8621_6.office check_f1f575bc8621_6.task = .yes ∧ routeCheck check_f1f575bc8621_6.route e = .yes :=
  completed_iff check_f1f575bc8621_6 e
example : tests check_f1f575bc8621_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第四条（节选）　省发展和改革行政主管部门对国家和省重点建设工程质量实施监督检查，并可会同有关部门处理质量问题。
指定主体实际经办的核对
-/
def check_8ef5f872e704_4 : Rule :=
  ⟨"省发展和改革行政主管部门", "省发展和改革行政主管部门", "对国家和省重点建设工程质量实施监督检查，并可会同有关部门处理质量问题", .routine⟩
theorem rule_8ef5f872e704_4 (e : Evidence) :
    completed check_8ef5f872e704_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_8ef5f872e704_4.scope = .yes ∧
    e.identity check_8ef5f872e704_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8ef5f872e704_4.office check_8ef5f872e704_4.task = .yes ∧
    e.recorded check_8ef5f872e704_4.office check_8ef5f872e704_4.task = .yes ∧ routeCheck check_8ef5f872e704_4.route e = .yes :=
  completed_iff check_8ef5f872e704_4 e
example : tests check_8ef5f872e704_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第十八条（节选）　业主对施工组织设计提出的合理意见，施工承包商应予采纳。
指定主体实际经办的核对
-/
def check_8ef5f872e704_18 : Rule :=
  ⟨"业主", "业主", "对施工组织设计提出的合理意见，施工承包商应予采纳", .routine⟩
theorem rule_8ef5f872e704_18 (e : Evidence) :
    completed check_8ef5f872e704_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_8ef5f872e704_18.scope = .yes ∧
    e.identity check_8ef5f872e704_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8ef5f872e704_18.office check_8ef5f872e704_18.task = .yes ∧
    e.recorded check_8ef5f872e704_18.office check_8ef5f872e704_18.task = .yes ∧ routeCheck check_8ef5f872e704_18.route e = .yes :=
  completed_iff check_8ef5f872e704_18 e
example : tests check_8ef5f872e704_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《浙江省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822
原文节选
第二十一条（节选）　技术合同认定登记机构由省科技主管部门确认，并予以公告。
指定主体实际经办的核对
-/
def check_ab5d506e1e08_21 : Rule :=
  ⟨"技术合同认定登记机构由", "省科技主管部门", "确认，并予以公告", .routine⟩
theorem rule_ab5d506e1e08_21 (e : Evidence) :
    completed check_ab5d506e1e08_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_ab5d506e1e08_21.scope = .yes ∧
    e.identity check_ab5d506e1e08_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ab5d506e1e08_21.office check_ab5d506e1e08_21.task = .yes ∧
    e.recorded check_ab5d506e1e08_21.office check_ab5d506e1e08_21.task = .yes ∧ routeCheck check_ab5d506e1e08_21.route e = .yes :=
  completed_iff check_ab5d506e1e08_21 e
example : tests check_ab5d506e1e08_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第二十五条（节选）　政府非税收入票据是执收单位依法向缴款义务人执收政府非税收入时开具的收款凭证。
指定主体实际经办的核对
-/
def check_bfbeabfd8dc9_25 : Rule :=
  ⟨"政府非税收入票据是执收单位", "政府非税收入票据是执收单位", "依法向缴款义务人执收政府非税收入时开具的收款凭证", .routine⟩
theorem rule_bfbeabfd8dc9_25 (e : Evidence) :
    completed check_bfbeabfd8dc9_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_bfbeabfd8dc9_25.scope = .yes ∧
    e.identity check_bfbeabfd8dc9_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bfbeabfd8dc9_25.office check_bfbeabfd8dc9_25.task = .yes ∧
    e.recorded check_bfbeabfd8dc9_25.office check_bfbeabfd8dc9_25.task = .yes ∧ routeCheck check_bfbeabfd8dc9_25.route e = .yes :=
  completed_iff check_bfbeabfd8dc9_25 e
example : tests check_bfbeabfd8dc9_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第十一条（节选）　设区的市、县（市、区）人民政府文物行政部门依法承担本行政区域内的文物保护工作。
指定主体实际经办的核对
-/
def check_50e39c7537f2_11 : Rule :=
  ⟨"设区的市、县（市、区）人民政府文物行政部门", "设区的市、县（市、区）人民政府文物行政部门", "依法承担本行政区域内的文物保护工作", .routine⟩
theorem rule_50e39c7537f2_11 (e : Evidence) :
    completed check_50e39c7537f2_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_50e39c7537f2_11.scope = .yes ∧
    e.identity check_50e39c7537f2_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_50e39c7537f2_11.office check_50e39c7537f2_11.task = .yes ∧
    e.recorded check_50e39c7537f2_11.office check_50e39c7537f2_11.task = .yes ∧ routeCheck check_50e39c7537f2_11.route e = .yes :=
  completed_iff check_50e39c7537f2_11 e
example : tests check_50e39c7537f2_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第五条（节选）　海事管理机构、交通运输主管部门按照国家和省确定的职责权限负责管辖通航水域的水上交通安全监督管理。
指定主体实际经办的核对
-/
def check_b99909327e05_5 : Rule :=
  ⟨"海事管理机构、交通运输主管部门", "海事管理机构、交通运输主管部门", "按照国家和省确定的职责权限负责管辖通航水域的水上交通安全监督管理", .routine⟩
theorem rule_b99909327e05_5 (e : Evidence) :
    completed check_b99909327e05_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_b99909327e05_5.scope = .yes ∧
    e.identity check_b99909327e05_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b99909327e05_5.office check_b99909327e05_5.task = .yes ∧
    e.recorded check_b99909327e05_5.office check_b99909327e05_5.task = .yes ∧ routeCheck check_b99909327e05_5.route e = .yes :=
  completed_iff check_b99909327e05_5 e
example : tests check_b99909327e05_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第二十二条（节选）　渔业船舶所有者或者经营者对渔业船舶的安全生产负全面责任，负责建立健全安全生产责任制，按照规定配备职务船员和经过专业技术训练的其他船员，保证渔业船舶符合适航要求，全面履行安全生产法律、法规规定的职责。
指定主体实际经办的核对
-/
def check_1ff1733f35b3_22 : Rule :=
  ⟨"渔业船舶所有者或者经营者", "渔业船舶所有者或者经营者", "对渔业船舶的安全生产负全面责任，负责建立健全安全生产责任制，按照规定配备职务船员和经过专业技术训练的其他船员，保证渔业船舶符合适航要求，全面履行安全生产法律、法规规定的职责", .routine⟩
theorem rule_1ff1733f35b3_22 (e : Evidence) :
    completed check_1ff1733f35b3_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_1ff1733f35b3_22.scope = .yes ∧
    e.identity check_1ff1733f35b3_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1ff1733f35b3_22.office check_1ff1733f35b3_22.task = .yes ∧
    e.recorded check_1ff1733f35b3_22.office check_1ff1733f35b3_22.task = .yes ∧ routeCheck check_1ff1733f35b3_22.route e = .yes :=
  completed_iff check_1ff1733f35b3_22 e
example : tests check_1ff1733f35b3_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第五条（节选）　各级人民政府统一领导本行政区域内的爱国卫生工作，将爱国卫生工作纳入国民经济和社会发展规划及年度工作计划，逐级实行目标管理责任制考核，加强卫生基础设施和爱国卫生工作队伍建设，提高公共卫生服务和管理水平。
指定主体实际经办的核对
-/
def check_798d0aa54709_5 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "统一领导本行政区域内的爱国卫生工作，将爱国卫生工作纳入国民经济和社会发展规划及年度工作计划，逐级实行目标管理责任制考核，加强卫生基础设施和爱国卫生工作队伍建设，提高公共卫生服务和管理水平", .routine⟩
theorem rule_798d0aa54709_5 (e : Evidence) :
    completed check_798d0aa54709_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_798d0aa54709_5.scope = .yes ∧
    e.identity check_798d0aa54709_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_798d0aa54709_5.office check_798d0aa54709_5.task = .yes ∧
    e.recorded check_798d0aa54709_5.office check_798d0aa54709_5.task = .yes ∧ routeCheck check_798d0aa54709_5.route e = .yes :=
  completed_iff check_798d0aa54709_5 e
example : tests check_798d0aa54709_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文节选
第四条（节选）　温州市人民政府和辖区内县级人民政府依法履行本行政区域内地方金融监督管理职责，建立民间融资服务、监督管理和风险监测、处置机制以及与驻温州的国家金融监督管理派出机构的沟通协调机制，制定支持政策和配套措施，鼓励和引导民间资金重点投向实体经济，优化民间融资环境。
指定主体实际经办的核对
-/
def check_4dca232a2ed6_4 : Rule :=
  ⟨"温州市人民政府和辖区内县级人民政府", "温州市人民政府和辖区内县级人民政府", "依法履行本行政区域内地方金融监督管理职责，建立民间融资服务、监督管理和风险监测、处置机制以及与驻温州的国家金融监督管理派出机构的沟通协调机制，制定支持政策和配套措施，鼓励和引导民间资金重点投向实体经济，优化民间融资环境", .routine⟩
theorem rule_4dca232a2ed6_4 (e : Evidence) :
    completed check_4dca232a2ed6_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_4dca232a2ed6_4.scope = .yes ∧
    e.identity check_4dca232a2ed6_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4dca232a2ed6_4.office check_4dca232a2ed6_4.task = .yes ∧
    e.recorded check_4dca232a2ed6_4.office check_4dca232a2ed6_4.task = .yes ∧ routeCheck check_4dca232a2ed6_4.route e = .yes :=
  completed_iff check_4dca232a2ed6_4 e
example : tests check_4dca232a2ed6_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
