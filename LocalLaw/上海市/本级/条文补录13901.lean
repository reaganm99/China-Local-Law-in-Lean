import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文节选
第四条（节选）　市人民政府在国家有关部门的指导下，加强对本市口岸工作的领导，统筹推进上海口岸的建设和发展。
指定主体实际经办的核对
-/
def check_762eb46939fe_4 : Rule :=
  ⟨"市人民政府", "市人民政府", "在国家有关部门的指导下，加强对本市口岸工作的领导，统筹推进上海口岸的建设和发展", .routine⟩
theorem rule_762eb46939fe_4 (e : Evidence) :
    completed check_762eb46939fe_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_762eb46939fe_4.scope = .yes ∧
    e.identity check_762eb46939fe_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_762eb46939fe_4.office check_762eb46939fe_4.task = .yes ∧
    e.recorded check_762eb46939fe_4.office check_762eb46939fe_4.task = .yes ∧ routeCheck check_762eb46939fe_4.route e = .yes :=
  completed_iff check_762eb46939fe_4 e
example : tests check_762eb46939fe_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第十七条（节选）　不动产登记机构对材料是否齐全、符合法定形式进行验看，并依法进行查验、实地查看或者调查。
指定主体实际经办的核对
-/
def check_bf55877ae53a_17 : Rule :=
  ⟨"不动产登记机构", "不动产登记机构", "对材料是否齐全、符合法定形式进行验看，并依法进行查验、实地查看或者调查", .routine⟩
theorem rule_bf55877ae53a_17 (e : Evidence) :
    completed check_bf55877ae53a_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_bf55877ae53a_17.scope = .yes ∧
    e.identity check_bf55877ae53a_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bf55877ae53a_17.office check_bf55877ae53a_17.task = .yes ∧
    e.recorded check_bf55877ae53a_17.office check_bf55877ae53a_17.task = .yes ∧ routeCheck check_bf55877ae53a_17.route e = .yes :=
  completed_iff check_bf55877ae53a_17 e
example : tests check_bf55877ae53a_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第九条（节选）　市和区人民政府根据上一级人民政府的人口发展规划，结合本行政区域实际情况，编制人口发展中、长期规划和年度计划，并将其纳入国民经济和社会发展计划。
指定主体实际经办的核对
-/
def check_638d23623fa4_9 : Rule :=
  ⟨"市和区人民政府", "市和区人民政府", "根据上一级人民政府的人口发展规划，结合本行政区域实际情况，编制人口发展中、长期规划和年度计划，并将其纳入国民经济和社会发展计划", .routine⟩
theorem rule_638d23623fa4_9 (e : Evidence) :
    completed check_638d23623fa4_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_638d23623fa4_9.scope = .yes ∧
    e.identity check_638d23623fa4_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_638d23623fa4_9.office check_638d23623fa4_9.task = .yes ∧
    e.recorded check_638d23623fa4_9.office check_638d23623fa4_9.task = .yes ∧ routeCheck check_638d23623fa4_9.route e = .yes :=
  completed_iff check_638d23623fa4_9 e
example : tests check_638d23623fa4_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b
原文节选
第十二条（节选）　专门委员会对与本委员会有关的地方性法规案进行审议，提出审议意见。
指定主体实际经办的核对
-/
def check_67e45eb19923_12 : Rule :=
  ⟨"专门委员会", "专门委员会", "对与本委员会有关的地方性法规案进行审议，提出审议意见", .routine⟩
theorem rule_67e45eb19923_12 (e : Evidence) :
    completed check_67e45eb19923_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_67e45eb19923_12.scope = .yes ∧
    e.identity check_67e45eb19923_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_67e45eb19923_12.office check_67e45eb19923_12.task = .yes ∧
    e.recorded check_67e45eb19923_12.office check_67e45eb19923_12.task = .yes ∧ routeCheck check_67e45eb19923_12.route e = .yes :=
  completed_iff check_67e45eb19923_12 e
example : tests check_67e45eb19923_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b
原文节选
第十三条（节选）　专门委员会根据市人民代表大会主席团或者市人民代表大会常务委员会主任会议的决定，听取有关受质询机关对相关质询案的答复，并提交答复质询案情况报告。
指定主体实际经办的核对
-/
def check_67e45eb19923_13 : Rule :=
  ⟨"专门委员会", "专门委员会", "根据市人民代表大会主席团或者市人民代表大会常务委员会主任会议的决定，听取有关受质询机关对相关质询案的答复，并提交答复质询案情况报告", .routine⟩
theorem rule_67e45eb19923_13 (e : Evidence) :
    completed check_67e45eb19923_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_67e45eb19923_13.scope = .yes ∧
    e.identity check_67e45eb19923_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_67e45eb19923_13.office check_67e45eb19923_13.task = .yes ∧
    e.recorded check_67e45eb19923_13.office check_67e45eb19923_13.task = .yes ∧ routeCheck check_67e45eb19923_13.route e = .yes :=
  completed_iff check_67e45eb19923_13 e
example : tests check_67e45eb19923_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b
原文节选
第十七条（节选）　专门委员会对属于市人民代表大会及其常务委员会职权范围内同本委员会有关的问题，进行调查研究，提出建议。
指定主体实际经办的核对
-/
def check_67e45eb19923_17 : Rule :=
  ⟨"专门委员会", "专门委员会", "对属于市人民代表大会及其常务委员会职权范围内同本委员会有关的问题，进行调查研究，提出建议", .routine⟩
theorem rule_67e45eb19923_17 (e : Evidence) :
    completed check_67e45eb19923_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_67e45eb19923_17.scope = .yes ∧
    e.identity check_67e45eb19923_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_67e45eb19923_17.office check_67e45eb19923_17.task = .yes ∧
    e.recorded check_67e45eb19923_17.office check_67e45eb19923_17.task = .yes ∧ routeCheck check_67e45eb19923_17.route e = .yes :=
  completed_iff check_67e45eb19923_17 e
example : tests check_67e45eb19923_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第九条（节选）　根据本条例第五条第一款第一项、第六条第一项、第七条第一项、第八条第一项的规定，如代理人选不是副市长、市监察委员会副主任、市高级人民法院副院长、市人民检察院副检察长的，先由市人大常委会根据主任会议的提名,决定任命或者任命为副市长、市监察委员会副主任、市高级人民法院副院长、市人民检察院副检察长。
指定主体实际经办的核对
-/
def check_01c31fa0278a_9 : Rule :=
  ⟨"根据本条例第五条第一款第一项、第六条第一项、第七条第一项、第八条第一项的规定，如代理人选不是副市长、市监察委员会副主任、市高级人民法院副院长、市人民检察院副检察长的，先由", "市人大常委会", "根据主任会议的提名,决定任命或者任命为副市长、市监察委员会副主任、市高级人民法院副院长、市人民检察院副检察长", .routine⟩
theorem rule_01c31fa0278a_9 (e : Evidence) :
    completed check_01c31fa0278a_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_01c31fa0278a_9.scope = .yes ∧
    e.identity check_01c31fa0278a_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_01c31fa0278a_9.office check_01c31fa0278a_9.task = .yes ∧
    e.recorded check_01c31fa0278a_9.office check_01c31fa0278a_9.task = .yes ∧ routeCheck check_01c31fa0278a_9.route e = .yes :=
  completed_iff check_01c31fa0278a_9 e
example : tests check_01c31fa0278a_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第五十六条（节选）　市地方金融部门会同市民政、规划资源、市场监管等部门以及信托登记机构，配合中央金融管理部门在沪机构探索建立以不动产、股权等作为信托财产的信托财产登记及相关配套机制。
指定主体共同办理的核对
-/
def check_9f983cac7d49_56 : Rule :=
  ⟨"市地方金融部门", "市地方金融部门", "会同市民政、规划资源、市场监管等部门以及信托登记机构，配合中央金融管理部门在沪机构探索建立以不动产、股权等作为信托财产的信托财产登记及相关配套机制", .coordination⟩
theorem rule_9f983cac7d49_56 (e : Evidence) :
    completed check_9f983cac7d49_56 e = true ↔ e.sameMatter = true ∧ e.conditions check_9f983cac7d49_56.scope = .yes ∧
    e.identity check_9f983cac7d49_56.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9f983cac7d49_56.office check_9f983cac7d49_56.task = .yes ∧
    e.recorded check_9f983cac7d49_56.office check_9f983cac7d49_56.task = .yes ∧ routeCheck check_9f983cac7d49_56.route e = .yes :=
  completed_iff check_9f983cac7d49_56 e
example : tests check_9f983cac7d49_56 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第六条（节选）　区商务部门按照职责，做好本行政区域内会展业相关工作。
指定主体实际经办的核对
-/
def check_56181f5cf451_6 : Rule :=
  ⟨"区商务部门", "区商务部门", "按照职责，做好本行政区域内会展业相关工作", .routine⟩
theorem rule_56181f5cf451_6 (e : Evidence) :
    completed check_56181f5cf451_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_56181f5cf451_6.scope = .yes ∧
    e.identity check_56181f5cf451_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_56181f5cf451_6.office check_56181f5cf451_6.task = .yes ∧
    e.recorded check_56181f5cf451_6.office check_56181f5cf451_6.task = .yes ∧ routeCheck check_56181f5cf451_6.route e = .yes :=
  completed_iff check_56181f5cf451_6 e
example : tests check_56181f5cf451_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第六十一条（节选）　本市设立商务区专项发展资金，由市和四区两级财政予以保障，主要用于优化规划布局和区域功能，集聚高端产业和高端人才，完善公共设施和公共服务，提升生态环境和区域品质。
指定主体实际经办的核对
-/
def check_303415c401bf_61 : Rule :=
  ⟨"本市设立商务区专项发展资金，由", "市和四区两级财政", "予以保障，主要用于优化规划布局和区域功能，集聚高端产业和高端人才，完善公共设施和公共服务，提升生态环境和区域品质", .routine⟩
theorem rule_303415c401bf_61 (e : Evidence) :
    completed check_303415c401bf_61 e = true ↔ e.sameMatter = true ∧ e.conditions check_303415c401bf_61.scope = .yes ∧
    e.identity check_303415c401bf_61.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_303415c401bf_61.office check_303415c401bf_61.task = .yes ∧
    e.recorded check_303415c401bf_61.office check_303415c401bf_61.task = .yes ∧ routeCheck check_303415c401bf_61.route e = .yes :=
  completed_iff check_303415c401bf_61 e
example : tests check_303415c401bf_61 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9feaca952ca
原文节选
第三条（节选）　市政府办公厅与江苏省、浙江省、安徽省政务服务主管部门负责推进长三角政务服务“一网通办”具体工作，共同制定长三角政务服务“一网通办”工作计划、工作方案和政策措施，督促落实相关工作。
指定主体实际经办的核对
-/
def check_a03b36f81274_3 : Rule :=
  ⟨"市政府办公厅与江苏省、浙江省、安徽省政务服务主管部门", "市政府办公厅与江苏省、浙江省、安徽省政务服务主管部门", "负责推进长三角政务服务“一网通办”具体工作，共同制定长三角政务服务“一网通办”工作计划、工作方案和政策措施，督促落实相关工作", .routine⟩
theorem rule_a03b36f81274_3 (e : Evidence) :
    completed check_a03b36f81274_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_a03b36f81274_3.scope = .yes ∧
    e.identity check_a03b36f81274_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a03b36f81274_3.office check_a03b36f81274_3.task = .yes ∧
    e.recorded check_a03b36f81274_3.office check_a03b36f81274_3.task = .yes ∧ routeCheck check_a03b36f81274_3.route e = .yes :=
  completed_iff check_a03b36f81274_3 e
example : tests check_a03b36f81274_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9feaca952ca
原文节选
第八条（节选）　市数据部门与江苏省、浙江省、安徽省数据部门按照长三角政务服务“一网通办”事项清单和高频办事需求，建立政务数据共享清单目录，推动业务数据标准统一，提升政务数据共享效率和供给质量。
指定主体实际经办的核对
-/
def check_a03b36f81274_8 : Rule :=
  ⟨"市数据部门与江苏省、浙江省、安徽省数据部门", "市数据部门与江苏省、浙江省、安徽省数据部门", "按照长三角政务服务“一网通办”事项清单和高频办事需求，建立政务数据共享清单目录，推动业务数据标准统一，提升政务数据共享效率和供给质量", .routine⟩
theorem rule_a03b36f81274_8 (e : Evidence) :
    completed check_a03b36f81274_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_a03b36f81274_8.scope = .yes ∧
    e.identity check_a03b36f81274_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a03b36f81274_8.office check_a03b36f81274_8.task = .yes ∧
    e.recorded check_a03b36f81274_8.office check_a03b36f81274_8.task = .yes ∧ routeCheck check_a03b36f81274_8.route e = .yes :=
  completed_iff check_a03b36f81274_8 e
example : tests check_a03b36f81274_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第六十一条（节选）　市人力资源社会保障部门会同江苏省、浙江省人力资源社会保障部门在示范区建立劳动争议联合调解和协同仲裁机制，统一劳动争议调解、仲裁协同处理的区域标准。
指定主体共同办理的核对
-/
def check_5179785fa92b_61 : Rule :=
  ⟨"市人力资源社会保障部门", "市人力资源社会保障部门", "会同江苏省、浙江省人力资源社会保障部门在示范区建立劳动争议联合调解和协同仲裁机制，统一劳动争议调解、仲裁协同处理的区域标准", .coordination⟩
theorem rule_5179785fa92b_61 (e : Evidence) :
    completed check_5179785fa92b_61 e = true ↔ e.sameMatter = true ∧ e.conditions check_5179785fa92b_61.scope = .yes ∧
    e.identity check_5179785fa92b_61.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5179785fa92b_61.office check_5179785fa92b_61.task = .yes ∧
    e.recorded check_5179785fa92b_61.office check_5179785fa92b_61.task = .yes ∧ routeCheck check_5179785fa92b_61.route e = .yes :=
  completed_iff check_5179785fa92b_61 e
example : tests check_5179785fa92b_61 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第三条（节选）　信访是公民、法人和其他组织依法参与管理社会公共事务、监督国家机关依法履行职责的重要途径，是国家机关密切联系人民群众，维护公民、法人和其他组织合法权益的重要渠道。
指定主体实际经办的核对
-/
def check_aed97cad5d74_3 : Rule :=
  ⟨"信访是公民、法人和其他组织", "信访是公民、法人和其他组织", "依法参与管理社会公共事务、监督国家机关依法履行职责的重要途径，是国家机关密切联系人民群众，维护公民、法人和其他组织合法权益的重要渠道", .routine⟩
theorem rule_aed97cad5d74_3 (e : Evidence) :
    completed check_aed97cad5d74_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_aed97cad5d74_3.scope = .yes ∧
    e.identity check_aed97cad5d74_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_aed97cad5d74_3.office check_aed97cad5d74_3.task = .yes ∧
    e.recorded check_aed97cad5d74_3.office check_aed97cad5d74_3.task = .yes ∧ routeCheck check_aed97cad5d74_3.route e = .yes :=
  completed_iff check_aed97cad5d74_3 e
example : tests check_aed97cad5d74_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第六条（节选）　民政部门负责指导公共卫生事件的社区防控，以及养老服务机构、儿童福利机构、残疾人养护机构的公共卫生事件预防与处置工作，指导开展慈善捐赠、志愿服务相关活动。
指定主体实际经办的核对
-/
def check_ebc060a6c84f_6 : Rule :=
  ⟨"民政部门", "民政部门", "负责指导公共卫生事件的社区防控，以及养老服务机构、儿童福利机构、残疾人养护机构的公共卫生事件预防与处置工作，指导开展慈善捐赠、志愿服务相关活动", .routine⟩
theorem rule_ebc060a6c84f_6 (e : Evidence) :
    completed check_ebc060a6c84f_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_ebc060a6c84f_6.scope = .yes ∧
    e.identity check_ebc060a6c84f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ebc060a6c84f_6.office check_ebc060a6c84f_6.task = .yes ∧
    e.recorded check_ebc060a6c84f_6.office check_ebc060a6c84f_6.task = .yes ∧ routeCheck check_ebc060a6c84f_6.route e = .yes :=
  completed_iff check_ebc060a6c84f_6 e
example : tests check_ebc060a6c84f_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第七条（节选）　市人民政府根据国家基本公共文化服务指导标准，结合本市经济社会发展水平，制定、公布本市基本公共文化服务实施标准，并动态调整。
指定主体实际经办的核对
-/
def check_59b5edb871ff_7 : Rule :=
  ⟨"市人民政府", "市人民政府", "根据国家基本公共文化服务指导标准，结合本市经济社会发展水平，制定、公布本市基本公共文化服务实施标准，并动态调整", .routine⟩
theorem rule_59b5edb871ff_7 (e : Evidence) :
    completed check_59b5edb871ff_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_59b5edb871ff_7.scope = .yes ∧
    e.identity check_59b5edb871ff_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_59b5edb871ff_7.office check_59b5edb871ff_7.task = .yes ∧
    e.recorded check_59b5edb871ff_7.office check_59b5edb871ff_7.task = .yes ∧ routeCheck check_59b5edb871ff_7.route e = .yes :=
  completed_iff check_59b5edb871ff_7 e
example : tests check_59b5edb871ff_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第二十一条（节选）　开展居家养老服务的机构根据老年人的需求，上门提供生活起居、卫生护理、康复辅助、环境清洁、助餐、助浴、助行等生活照料服务。
指定主体实际经办的核对
-/
def check_47edc0560861_21 : Rule :=
  ⟨"开展居家养老服务的机构", "开展居家养老服务的机构", "根据老年人的需求，上门提供生活起居、卫生护理、康复辅助、环境清洁、助餐、助浴、助行等生活照料服务", .routine⟩
theorem rule_47edc0560861_21 (e : Evidence) :
    completed check_47edc0560861_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_47edc0560861_21.scope = .yes ∧
    e.identity check_47edc0560861_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_47edc0560861_21.office check_47edc0560861_21.task = .yes ∧
    e.recorded check_47edc0560861_21.office check_47edc0560861_21.task = .yes ∧ routeCheck check_47edc0560861_21.route e = .yes :=
  completed_iff check_47edc0560861_21 e
example : tests check_47edc0560861_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第六十四条（节选）　市人民代表大会常务委员会与江苏省、浙江省、安徽省人民代表大会常务委员会建立协同立法工作机制，联合开展协同立法项目立项论证、调研起草、法规草案修改和法规通过后的新闻发布、执法检查、立法后评估等工作，提高协同立法的针对性、实效性，推动协同制定的地方性法规全面有效实施和及时修改完善。
指定主体实际经办的核对
-/
def check_46784262d050_64 : Rule :=
  ⟨"市人民代表大会常务委员会与江苏省、浙江省、安徽省人民代表大会常务委员会", "市人民代表大会常务委员会与江苏省、浙江省、安徽省人民代表大会常务委员会", "建立协同立法工作机制，联合开展协同立法项目立项论证、调研起草、法规草案修改和法规通过后的新闻发布、执法检查、立法后评估等工作，提高协同立法的针对性、实效性，推动协同制定的地方性法规全面有效实施和及时修改完善", .routine⟩
theorem rule_46784262d050_64 (e : Evidence) :
    completed check_46784262d050_64 e = true ↔ e.sameMatter = true ∧ e.conditions check_46784262d050_64.scope = .yes ∧
    e.identity check_46784262d050_64.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_46784262d050_64.office check_46784262d050_64.task = .yes ∧
    e.recorded check_46784262d050_64.office check_46784262d050_64.task = .yes ∧ routeCheck check_46784262d050_64.route e = .yes :=
  completed_iff check_46784262d050_64 e
example : tests check_46784262d050_64 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第八十四条（节选）　市人民代表大会常务委员会法制工作机构编制本市地方立法技术规范。
指定主体实际经办的核对
-/
def check_46784262d050_84 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", "市人民代表大会常务委员会法制工作机构", "编制本市地方立法技术规范", .routine⟩
theorem rule_46784262d050_84 (e : Evidence) :
    completed check_46784262d050_84 e = true ↔ e.sameMatter = true ∧ e.conditions check_46784262d050_84.scope = .yes ∧
    e.identity check_46784262d050_84.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_46784262d050_84.office check_46784262d050_84.task = .yes ∧
    e.recorded check_46784262d050_84.office check_46784262d050_84.task = .yes ∧ routeCheck check_46784262d050_84.route e = .yes :=
  completed_iff check_46784262d050_84 e
example : tests check_46784262d050_84 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第五条（节选）　市地方金融部门依照本规定承担单用途卡相关工作的统筹协调职责，负责推动市行业主管部门落实单用途卡经营活动的行业管理责任。
指定主体实际经办的核对
-/
def check_99fe222c87bb_5 : Rule :=
  ⟨"市地方金融部门", "市地方金融部门", "依照本规定承担单用途卡相关工作的统筹协调职责，负责推动市行业主管部门落实单用途卡经营活动的行业管理责任", .routine⟩
theorem rule_99fe222c87bb_5 (e : Evidence) :
    completed check_99fe222c87bb_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_99fe222c87bb_5.scope = .yes ∧
    e.identity check_99fe222c87bb_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_99fe222c87bb_5.office check_99fe222c87bb_5.task = .yes ∧
    e.recorded check_99fe222c87bb_5.office check_99fe222c87bb_5.task = .yes ∧ routeCheck check_99fe222c87bb_5.route e = .yes :=
  completed_iff check_99fe222c87bb_5 e
example : tests check_99fe222c87bb_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第十五条（节选）　市规划资源部门会同市发展改革、经济信息化、生态环境等相关部门将绿色转型的要求纳入产业用地出让全生命周期管理制度，促进土地资源集约复合高效利用。
指定主体共同办理的核对
-/
def check_0805a830aefd_15 : Rule :=
  ⟨"市规划资源部门", "市规划资源部门", "会同市发展改革、经济信息化、生态环境等相关部门将绿色转型的要求纳入产业用地出让全生命周期管理制度，促进土地资源集约复合高效利用", .coordination⟩
theorem rule_0805a830aefd_15 (e : Evidence) :
    completed check_0805a830aefd_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_0805a830aefd_15.scope = .yes ∧
    e.identity check_0805a830aefd_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0805a830aefd_15.office check_0805a830aefd_15.task = .yes ∧
    e.recorded check_0805a830aefd_15.office check_0805a830aefd_15.task = .yes ∧ routeCheck check_0805a830aefd_15.route e = .yes :=
  completed_iff check_0805a830aefd_15 e
example : tests check_0805a830aefd_15 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第三十六条（节选）　监察机关和审计机关依法对规划实施情况进行监督。
指定主体实际经办的核对
-/
def check_0cdb7b1f3301_36 : Rule :=
  ⟨"监察机关和审计机关", "监察机关和审计机关", "依法对规划实施情况进行监督", .routine⟩
theorem rule_0cdb7b1f3301_36 (e : Evidence) :
    completed check_0cdb7b1f3301_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_0cdb7b1f3301_36.scope = .yes ∧
    e.identity check_0cdb7b1f3301_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0cdb7b1f3301_36.office check_0cdb7b1f3301_36.task = .yes ∧
    e.recorded check_0cdb7b1f3301_36.office check_0cdb7b1f3301_36.task = .yes ∧ routeCheck check_0cdb7b1f3301_36.route e = .yes :=
  completed_iff check_0cdb7b1f3301_36 e
example : tests check_0cdb7b1f3301_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第五条（节选）　常务委员会在本行政区域内保证宪法、法律、行政法规和上级人民代表大会及其常务委员会决议的遵守和执行，维护国家法治统一、尊严、权威。
指定主体实际经办的核对
-/
def check_c63def2813fc_5 : Rule :=
  ⟨"常务委员会", "常务委员会", "在本行政区域内保证宪法、法律、行政法规和上级人民代表大会及其常务委员会决议的遵守和执行，维护国家法治统一、尊严、权威", .routine⟩
theorem rule_c63def2813fc_5 (e : Evidence) :
    completed check_c63def2813fc_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_c63def2813fc_5.scope = .yes ∧
    e.identity check_c63def2813fc_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c63def2813fc_5.office check_c63def2813fc_5.task = .yes ∧
    e.recorded check_c63def2813fc_5.office check_c63def2813fc_5.task = .yes ∧ routeCheck check_c63def2813fc_5.route e = .yes :=
  completed_iff check_c63def2813fc_5 e
example : tests check_c63def2813fc_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第八条（节选）　常务委员会按照民主集中制的原则，集体行使监督职权。
指定主体实际经办的核对
-/
def check_c63def2813fc_8 : Rule :=
  ⟨"常务委员会", "常务委员会", "按照民主集中制的原则，集体行使监督职权", .routine⟩
theorem rule_c63def2813fc_8 (e : Evidence) :
    completed check_c63def2813fc_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_c63def2813fc_8.scope = .yes ∧
    e.identity check_c63def2813fc_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c63def2813fc_8.office check_c63def2813fc_8.task = .yes ∧
    e.recorded check_c63def2813fc_8.office check_c63def2813fc_8.task = .yes ∧ routeCheck check_c63def2813fc_8.route e = .yes :=
  completed_iff check_c63def2813fc_8 e
example : tests check_c63def2813fc_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文节选
第十七条（节选）　地面沉降监测设施和回灌井因损坏无法使用，确需报废的，由市规划资源行政管理部门和市水务行政管理部门按照各自职责，办理报废手续。
指定主体实际经办的核对
-/
def check_655bb45f217c_17 : Rule :=
  ⟨"地面沉降监测设施和回灌井因损坏无法使用，确需报废的，由", "市规划资源行政管理部门和市水务行政管理部门", "按照各自职责，办理报废手续", .routine⟩
theorem rule_655bb45f217c_17 (e : Evidence) :
    completed check_655bb45f217c_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_655bb45f217c_17.scope = .yes ∧
    e.identity check_655bb45f217c_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_655bb45f217c_17.office check_655bb45f217c_17.task = .yes ∧
    e.recorded check_655bb45f217c_17.office check_655bb45f217c_17.task = .yes ∧ routeCheck check_655bb45f217c_17.route e = .yes :=
  completed_iff check_655bb45f217c_17 e
example : tests check_655bb45f217c_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第四十二条（节选）　市住房城乡建设管理部门会同相关部门，建立全市统一的市政基础设施维护及资金保障机制，推进市政基础设施全生命周期智慧化运营和管理。
指定主体共同办理的核对
-/
def check_6b4826a0ef79_42 : Rule :=
  ⟨"市住房城乡建设管理部门", "市住房城乡建设管理部门", "会同相关部门，建立全市统一的市政基础设施维护及资金保障机制，推进市政基础设施全生命周期智慧化运营和管理", .coordination⟩
theorem rule_6b4826a0ef79_42 (e : Evidence) :
    completed check_6b4826a0ef79_42 e = true ↔ e.sameMatter = true ∧ e.conditions check_6b4826a0ef79_42.scope = .yes ∧
    e.identity check_6b4826a0ef79_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6b4826a0ef79_42.office check_6b4826a0ef79_42.task = .yes ∧
    e.recorded check_6b4826a0ef79_42.office check_6b4826a0ef79_42.task = .yes ∧ routeCheck check_6b4826a0ef79_42.route e = .yes :=
  completed_iff check_6b4826a0ef79_42 e
example : tests check_6b4826a0ef79_42 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第十条（节选）　工会依法对安全生产工作进行监督。
指定主体实际经办的核对
-/
def check_52431c4bad2c_10 : Rule :=
  ⟨"工会", "工会", "依法对安全生产工作进行监督", .routine⟩
theorem rule_52431c4bad2c_10 (e : Evidence) :
    completed check_52431c4bad2c_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_52431c4bad2c_10.scope = .yes ∧
    e.identity check_52431c4bad2c_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_52431c4bad2c_10.office check_52431c4bad2c_10.task = .yes ∧
    e.recorded check_52431c4bad2c_10.office check_52431c4bad2c_10.task = .yes ∧ routeCheck check_52431c4bad2c_10.route e = .yes :=
  completed_iff check_52431c4bad2c_10 e
example : tests check_52431c4bad2c_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文节选
第四十一条（节选）　市人民代表大会常务委员会、区人民代表大会及其常务委员会和乡、镇人民代表大会在本行政区域内保证《中华人民共和国村民委员会组织法》和本办法的实施，保障村民依法行使自治权利。
指定主体实际经办的核对
-/
def check_0fb7a48fcc14_41 : Rule :=
  ⟨"市人民代表大会常务委员会、区人民代表大会及其常务委员会和乡、镇人民代表大会", "市人民代表大会常务委员会、区人民代表大会及其常务委员会和乡、镇人民代表大会", "在本行政区域内保证《中华人民共和国村民委员会组织法》和本办法的实施，保障村民依法行使自治权利", .routine⟩
theorem rule_0fb7a48fcc14_41 (e : Evidence) :
    completed check_0fb7a48fcc14_41 e = true ↔ e.sameMatter = true ∧ e.conditions check_0fb7a48fcc14_41.scope = .yes ∧
    e.identity check_0fb7a48fcc14_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0fb7a48fcc14_41.office check_0fb7a48fcc14_41.task = .yes ∧
    e.recorded check_0fb7a48fcc14_41.office check_0fb7a48fcc14_41.task = .yes ∧ routeCheck check_0fb7a48fcc14_41.route e = .yes :=
  completed_iff check_0fb7a48fcc14_41 e
example : tests check_0fb7a48fcc14_41 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第五十一条（节选）　市和区人民政府对符合条件的重度残疾人家庭设置无障碍设施，给予适当的补贴。
指定主体实际经办的核对
-/
def check_017a46b6a220_51 : Rule :=
  ⟨"市和区人民政府", "市和区人民政府", "对符合条件的重度残疾人家庭设置无障碍设施，给予适当的补贴", .routine⟩
theorem rule_017a46b6a220_51 (e : Evidence) :
    completed check_017a46b6a220_51 e = true ↔ e.sameMatter = true ∧ e.conditions check_017a46b6a220_51.scope = .yes ∧
    e.identity check_017a46b6a220_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_017a46b6a220_51.office check_017a46b6a220_51.task = .yes ∧
    e.recorded check_017a46b6a220_51.office check_017a46b6a220_51.task = .yes ∧ routeCheck check_017a46b6a220_51.route e = .yes :=
  completed_iff check_017a46b6a220_51 e
example : tests check_017a46b6a220_51 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59
原文节选
第六条（节选）　市和区民族事务行政主管部门对本市和所辖地区贯彻、执行有关民族法律、法规和本条例负有指导、协调、督促和检查的职责。
指定主体实际经办的核对
-/
def check_6ff44c957235_6 : Rule :=
  ⟨"市和区民族事务行政主管部门", "市和区民族事务行政主管部门", "对本市和所辖地区贯彻、执行有关民族法律、法规和本条例负有指导、协调、督促和检查的职责", .routine⟩
theorem rule_6ff44c957235_6 (e : Evidence) :
    completed check_6ff44c957235_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_6ff44c957235_6.scope = .yes ∧
    e.identity check_6ff44c957235_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6ff44c957235_6.office check_6ff44c957235_6.task = .yes ∧
    e.recorded check_6ff44c957235_6.office check_6ff44c957235_6.task = .yes ∧ routeCheck check_6ff44c957235_6.route e = .yes :=
  completed_iff check_6ff44c957235_6 e
example : tests check_6ff44c957235_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第五条（节选）　用人单位依法享有自主用人的权利，履行保障劳动者合法权益的义务。
指定主体实际经办的核对
-/
def check_cec54cbf2876_5 : Rule :=
  ⟨"用人单位", "用人单位", "依法享有自主用人的权利，履行保障劳动者合法权益的义务", .routine⟩
theorem rule_cec54cbf2876_5 (e : Evidence) :
    completed check_cec54cbf2876_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_cec54cbf2876_5.scope = .yes ∧
    e.identity check_cec54cbf2876_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cec54cbf2876_5.office check_cec54cbf2876_5.task = .yes ∧
    e.recorded check_cec54cbf2876_5.office check_cec54cbf2876_5.task = .yes ∧ routeCheck check_cec54cbf2876_5.route e = .yes :=
  completed_iff check_cec54cbf2876_5 e
example : tests check_cec54cbf2876_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第三十五条（节选）　工会协助用人单位组织职工参加疗养、休养活动，办好职工集体福利事业，做好社会保险等工作。
指定主体实际经办的核对
-/
def check_104aa92e6ec7_35 : Rule :=
  ⟨"工会协助用人单位", "工会协助用人单位", "组织职工参加疗养、休养活动，办好职工集体福利事业，做好社会保险等工作", .routine⟩
theorem rule_104aa92e6ec7_35 (e : Evidence) :
    completed check_104aa92e6ec7_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_104aa92e6ec7_35.scope = .yes ∧
    e.identity check_104aa92e6ec7_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_104aa92e6ec7_35.office check_104aa92e6ec7_35.task = .yes ∧
    e.recorded check_104aa92e6ec7_35.office check_104aa92e6ec7_35.task = .yes ∧ routeCheck check_104aa92e6ec7_35.route e = .yes :=
  completed_iff check_104aa92e6ec7_35 e
example : tests check_104aa92e6ec7_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第三条（节选）　区建设行政管理部门和其他有关部门按照职责分工，负责本行政区域内建设工程质量和安全的监督管理。
指定主体实际经办的核对
-/
def check_d7062fcb715b_3 : Rule :=
  ⟨"区建设行政管理部门和其他有关部门", "区建设行政管理部门和其他有关部门", "按照职责分工，负责本行政区域内建设工程质量和安全的监督管理", .routine⟩
theorem rule_d7062fcb715b_3 (e : Evidence) :
    completed check_d7062fcb715b_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_d7062fcb715b_3.scope = .yes ∧
    e.identity check_d7062fcb715b_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d7062fcb715b_3.office check_d7062fcb715b_3.task = .yes ∧
    e.recorded check_d7062fcb715b_3.office check_d7062fcb715b_3.task = .yes ∧ routeCheck check_d7062fcb715b_3.route e = .yes :=
  completed_iff check_d7062fcb715b_3 e
example : tests check_d7062fcb715b_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第五条（节选）　人民法院依法支持仲裁探索创新，优化对仲裁的司法监督与保障机制，完善仲裁司法审查标准，加强平台和信息化建设，促进仲裁与诉讼相互衔接，为推进国际商事仲裁中心建设提供优质高效的司法保障。
指定主体实际经办的核对
-/
def check_901fbde0c448_5 : Rule :=
  ⟨"人民法院", "人民法院", "依法支持仲裁探索创新，优化对仲裁的司法监督与保障机制，完善仲裁司法审查标准，加强平台和信息化建设，促进仲裁与诉讼相互衔接，为推进国际商事仲裁中心建设提供优质高效的司法保障", .routine⟩
theorem rule_901fbde0c448_5 (e : Evidence) :
    completed check_901fbde0c448_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_901fbde0c448_5.scope = .yes ∧
    e.identity check_901fbde0c448_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_901fbde0c448_5.office check_901fbde0c448_5.task = .yes ∧
    e.recorded check_901fbde0c448_5.office check_901fbde0c448_5.task = .yes ∧ routeCheck check_901fbde0c448_5.route e = .yes :=
  completed_iff check_901fbde0c448_5 e
example : tests check_901fbde0c448_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第七条（节选）　本市仲裁机构依法独立开展仲裁活动，自主管理仲裁业务。
指定主体实际经办的核对
-/
def check_901fbde0c448_7 : Rule :=
  ⟨"本市仲裁机构", "本市仲裁机构", "依法独立开展仲裁活动，自主管理仲裁业务", .routine⟩
theorem rule_901fbde0c448_7 (e : Evidence) :
    completed check_901fbde0c448_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_901fbde0c448_7.scope = .yes ∧
    e.identity check_901fbde0c448_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_901fbde0c448_7.office check_901fbde0c448_7.task = .yes ∧
    e.recorded check_901fbde0c448_7.office check_901fbde0c448_7.task = .yes ∧ routeCheck check_901fbde0c448_7.route e = .yes :=
  completed_iff check_901fbde0c448_7 e
example : tests check_901fbde0c448_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第五条（节选）　市交通部门负责协调推进上海国际航运中心建设工作，组织编制相关规划，落实有关工作任务。
指定主体实际经办的核对
-/
def check_508530a13f21_5 : Rule :=
  ⟨"市交通部门", "市交通部门", "负责协调推进上海国际航运中心建设工作，组织编制相关规划，落实有关工作任务", .routine⟩
theorem rule_508530a13f21_5 (e : Evidence) :
    completed check_508530a13f21_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_508530a13f21_5.scope = .yes ∧
    e.identity check_508530a13f21_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_508530a13f21_5.office check_508530a13f21_5.task = .yes ∧
    e.recorded check_508530a13f21_5.office check_508530a13f21_5.task = .yes ∧ routeCheck check_508530a13f21_5.route e = .yes :=
  completed_iff check_508530a13f21_5 e
example : tests check_508530a13f21_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第二十七条（节选）　市地方金融部门会同中央金融管理部门在沪机构和市民政、规划资源、市场监管等部门以及信托登记机构，探索建立以不动产、股权等作为信托财产的信托财产登记及相关配套机制。
指定主体共同办理的核对
-/
def check_7d11432b70f0_27 : Rule :=
  ⟨"市地方金融部门", "市地方金融部门", "会同中央金融管理部门在沪机构和市民政、规划资源、市场监管等部门以及信托登记机构，探索建立以不动产、股权等作为信托财产的信托财产登记及相关配套机制", .coordination⟩
theorem rule_7d11432b70f0_27 (e : Evidence) :
    completed check_7d11432b70f0_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_7d11432b70f0_27.scope = .yes ∧
    e.identity check_7d11432b70f0_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7d11432b70f0_27.office check_7d11432b70f0_27.task = .yes ∧
    e.recorded check_7d11432b70f0_27.office check_7d11432b70f0_27.task = .yes ∧ routeCheck check_7d11432b70f0_27.route e = .yes :=
  completed_iff check_7d11432b70f0_27 e
example : tests check_7d11432b70f0_27 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第五十八条（节选）　中央金融管理部门在沪机构会同市地方金融部门等支持金融机构优化内部考核规定，鼓励金融机构采取仲裁、调解、公证等方式解决纠纷，探索使用公证机构等出具的文书材料或者人民法院出具的非执行程序文书作为呆坏账核销依据，推动金融领域小额纠纷高效处置。
指定主体实际经办的核对
-/
def check_7d11432b70f0_58 : Rule :=
  ⟨"中央金融管理部门", "中央金融管理部门", "在沪机构会同市地方金融部门等支持金融机构优化内部考核规定，鼓励金融机构采取仲裁、调解、公证等方式解决纠纷，探索使用公证机构等出具的文书材料或者人民法院出具的非执行程序文书作为呆坏账核销依据，推动金融领域小额纠纷高效处置", .routine⟩
theorem rule_7d11432b70f0_58 (e : Evidence) :
    completed check_7d11432b70f0_58 e = true ↔ e.sameMatter = true ∧ e.conditions check_7d11432b70f0_58.scope = .yes ∧
    e.identity check_7d11432b70f0_58.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7d11432b70f0_58.office check_7d11432b70f0_58.task = .yes ∧
    e.recorded check_7d11432b70f0_58.office check_7d11432b70f0_58.task = .yes ∧ routeCheck check_7d11432b70f0_58.route e = .yes :=
  completed_iff check_7d11432b70f0_58 e
example : tests check_7d11432b70f0_58 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第二十七条（节选）　市经济信息化部门编制创新产品推荐目录，会同相关部门实施重大装备首台（套）、材料首批次、软件产品首版次等支持政策。
指定主体实际经办的核对
-/
def check_4201e9beaee2_27 : Rule :=
  ⟨"市经济信息化部门", "市经济信息化部门", "编制创新产品推荐目录，会同相关部门实施重大装备首台（套）、材料首批次、软件产品首版次等支持政策", .routine⟩
theorem rule_4201e9beaee2_27 (e : Evidence) :
    completed check_4201e9beaee2_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_4201e9beaee2_27.scope = .yes ∧
    e.identity check_4201e9beaee2_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4201e9beaee2_27.office check_4201e9beaee2_27.task = .yes ∧
    e.recorded check_4201e9beaee2_27.office check_4201e9beaee2_27.task = .yes ∧ routeCheck check_4201e9beaee2_27.route e = .yes :=
  completed_iff check_4201e9beaee2_27 e
example : tests check_4201e9beaee2_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第十二条（节选）　本市依法保护自然人、法人和非法人组织在使用、加工等数据处理活动中形成的法定或者约定的财产权益，以及在数字经济发展中有关数据创新活动取得的合法财产权益。
指定主体实际经办的核对
-/
def check_73ae098bb7c2_12 : Rule :=
  ⟨"本市依法保护自然人、法人和非法人组织", "本市依法保护自然人、法人和非法人组织", "在使用、加工等数据处理活动中形成的法定或者约定的财产权益，以及在数字经济发展中有关数据创新活动取得的合法财产权益", .routine⟩
theorem rule_73ae098bb7c2_12 (e : Evidence) :
    completed check_73ae098bb7c2_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_73ae098bb7c2_12.scope = .yes ∧
    e.identity check_73ae098bb7c2_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_73ae098bb7c2_12.office check_73ae098bb7c2_12.task = .yes ∧
    e.recorded check_73ae098bb7c2_12.office check_73ae098bb7c2_12.task = .yes ∧ routeCheck check_73ae098bb7c2_12.route e = .yes :=
  completed_iff check_73ae098bb7c2_12 e
example : tests check_73ae098bb7c2_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第三十七条（节选）　本市财政资金保障运行的公共管理和服务机构开展公共数据收集、归集、治理、共享、开放及其质量和安全管理等工作涉及的经费，纳入市、区财政预算。
指定主体实际经办的核对
-/
def check_73ae098bb7c2_37 : Rule :=
  ⟨"本市财政资金保障运行的公共管理和服务机构", "本市财政资金保障运行的公共管理和服务机构", "开展公共数据收集、归集、治理、共享、开放及其质量和安全管理等工作涉及的经费，纳入市、区财政预算", .routine⟩
theorem rule_73ae098bb7c2_37 (e : Evidence) :
    completed check_73ae098bb7c2_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_73ae098bb7c2_37.scope = .yes ∧
    e.identity check_73ae098bb7c2_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_73ae098bb7c2_37.office check_73ae098bb7c2_37.task = .yes ∧
    e.recorded check_73ae098bb7c2_37.office check_73ae098bb7c2_37.task = .yes ∧ routeCheck check_73ae098bb7c2_37.route e = .yes :=
  completed_iff check_73ae098bb7c2_37 e
example : tests check_73ae098bb7c2_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第四条（节选）　市和区、县人民政府负责本行政区域内的文物保护工作，并组织本条例的实施。
指定主体实际经办的核对
-/
def check_016c7267f7f9_4 : Rule :=
  ⟨"市和区、县人民政府", "市和区、县人民政府", "负责本行政区域内的文物保护工作，并组织本条例的实施", .routine⟩
theorem rule_016c7267f7f9_4 (e : Evidence) :
    completed check_016c7267f7f9_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_016c7267f7f9_4.scope = .yes ∧
    e.identity check_016c7267f7f9_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_016c7267f7f9_4.office check_016c7267f7f9_4.task = .yes ∧
    e.recorded check_016c7267f7f9_4.office check_016c7267f7f9_4.task = .yes ∧ routeCheck check_016c7267f7f9_4.route e = .yes :=
  completed_iff check_016c7267f7f9_4 e
example : tests check_016c7267f7f9_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第四条（节选）　市标准化行政主管部门统一管理本市标准化工作。
指定主体实际经办的核对
-/
def check_d4b3f4024383_4 : Rule :=
  ⟨"市标准化行政主管部门", "市标准化行政主管部门", "统一管理本市标准化工作", .routine⟩
theorem rule_d4b3f4024383_4 (e : Evidence) :
    completed check_d4b3f4024383_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_d4b3f4024383_4.scope = .yes ∧
    e.identity check_d4b3f4024383_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d4b3f4024383_4.office check_d4b3f4024383_4.task = .yes ∧
    e.recorded check_d4b3f4024383_4.office check_d4b3f4024383_4.task = .yes ∧ routeCheck check_d4b3f4024383_4.route e = .yes :=
  completed_iff check_d4b3f4024383_4 e
example : tests check_d4b3f4024383_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第四条（节选）　发展改革部门负责统筹协调促进民营经济发展工作，推进民营经济政策研究制定，开展民营经济发展运行分析，建立信息发布、决策咨询和综合服务平台，推动民营经济高质量发展。
指定主体实际经办的核对
-/
def check_c452535b2b0c_4 : Rule :=
  ⟨"发展改革部门", "发展改革部门", "负责统筹协调促进民营经济发展工作，推进民营经济政策研究制定，开展民营经济发展运行分析，建立信息发布、决策咨询和综合服务平台，推动民营经济高质量发展", .routine⟩
theorem rule_c452535b2b0c_4 (e : Evidence) :
    completed check_c452535b2b0c_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_c452535b2b0c_4.scope = .yes ∧
    e.identity check_c452535b2b0c_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c452535b2b0c_4.office check_c452535b2b0c_4.task = .yes ∧
    e.recorded check_c452535b2b0c_4.office check_c452535b2b0c_4.task = .yes ∧ routeCheck check_c452535b2b0c_4.route e = .yes :=
  completed_iff check_c452535b2b0c_4 e
example : tests check_c452535b2b0c_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第四十二条（节选）　商务部门会同有关部门支持民营经济组织巩固传统市场，拓展新兴市场，推动贸易市场多元化。
指定主体共同办理的核对
-/
def check_c452535b2b0c_42 : Rule :=
  ⟨"商务部门", "商务部门", "会同有关部门支持民营经济组织巩固传统市场，拓展新兴市场，推动贸易市场多元化", .coordination⟩
theorem rule_c452535b2b0c_42 (e : Evidence) :
    completed check_c452535b2b0c_42 e = true ↔ e.sameMatter = true ∧ e.conditions check_c452535b2b0c_42.scope = .yes ∧
    e.identity check_c452535b2b0c_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c452535b2b0c_42.office check_c452535b2b0c_42.task = .yes ∧
    e.recorded check_c452535b2b0c_42.office check_c452535b2b0c_42.task = .yes ∧ routeCheck check_c452535b2b0c_42.route e = .yes :=
  completed_iff check_c452535b2b0c_42 e
example : tests check_c452535b2b0c_42 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第十二条（节选）　市气象主管机构会同市规划资源、水务（海洋）、交通、农业农村、住房城乡建设管理、生态环境以及民航等部门，编制本市气象设施建设规划，统筹气象设施的建设和空间利用需求。
指定主体共同办理的核对
-/
def check_3d1bc764b829_12 : Rule :=
  ⟨"市气象主管机构", "市气象主管机构", "会同市规划资源、水务（海洋）、交通、农业农村、住房城乡建设管理、生态环境以及民航等部门，编制本市气象设施建设规划，统筹气象设施的建设和空间利用需求", .coordination⟩
theorem rule_3d1bc764b829_12 (e : Evidence) :
    completed check_3d1bc764b829_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_3d1bc764b829_12.scope = .yes ∧
    e.identity check_3d1bc764b829_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3d1bc764b829_12.office check_3d1bc764b829_12.task = .yes ∧
    e.recorded check_3d1bc764b829_12.office check_3d1bc764b829_12.task = .yes ∧ routeCheck check_3d1bc764b829_12.route e = .yes :=
  completed_iff check_3d1bc764b829_12 e
example : tests check_3d1bc764b829_12 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第六条（节选）　搜救中心日常管理工作由海事管理机构承担。
指定主体实际经办的核对
-/
def check_c2f81e80b2e6_6 : Rule :=
  ⟨"搜救中心日常管理工作由", "海事管理机构", "承担", .routine⟩
theorem rule_c2f81e80b2e6_6 (e : Evidence) :
    completed check_c2f81e80b2e6_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_c2f81e80b2e6_6.scope = .yes ∧
    e.identity check_c2f81e80b2e6_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c2f81e80b2e6_6.office check_c2f81e80b2e6_6.task = .yes ∧
    e.recorded check_c2f81e80b2e6_6.office check_c2f81e80b2e6_6.task = .yes ∧ routeCheck check_c2f81e80b2e6_6.route e = .yes :=
  completed_iff check_c2f81e80b2e6_6 e
example : tests check_c2f81e80b2e6_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市漕河泾新兴技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc907042cc9
原文节选
第二十条（节选）　开发区内的企业事业单位根据工作需要和本人实际能力，择优选择人员，并可按国家有关规定选择聘用离、退休科技人员和管理人员。
指定主体实际经办的核对
-/
def check_572b20767c6d_20 : Rule :=
  ⟨"开发区内的企业事业单位", "开发区内的企业事业单位", "根据工作需要和本人实际能力，择优选择人员，并可按国家有关规定选择聘用离、退休科技人员和管理人员", .routine⟩
theorem rule_572b20767c6d_20 (e : Evidence) :
    completed check_572b20767c6d_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_572b20767c6d_20.scope = .yes ∧
    e.identity check_572b20767c6d_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_572b20767c6d_20.office check_572b20767c6d_20.task = .yes ∧
    e.recorded check_572b20767c6d_20.office check_572b20767c6d_20.task = .yes ∧ routeCheck check_572b20767c6d_20.route e = .yes :=
  completed_iff check_572b20767c6d_20 e
example : tests check_572b20767c6d_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文节选
第三条（节选）　市和区、县人民政府组织本条例的实施。
指定主体实际经办的核对
-/
def check_0ff6f9b14ffd_3 : Rule :=
  ⟨"市和区、县人民政府", "市和区、县人民政府", "组织本条例的实施", .routine⟩
theorem rule_0ff6f9b14ffd_3 (e : Evidence) :
    completed check_0ff6f9b14ffd_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_0ff6f9b14ffd_3.scope = .yes ∧
    e.identity check_0ff6f9b14ffd_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0ff6f9b14ffd_3.office check_0ff6f9b14ffd_3.task = .yes ∧
    e.recorded check_0ff6f9b14ffd_3.office check_0ff6f9b14ffd_3.task = .yes ∧ routeCheck check_0ff6f9b14ffd_3.route e = .yes :=
  completed_iff check_0ff6f9b14ffd_3 e
example : tests check_0ff6f9b14ffd_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第四条（节选）　各级人民政府领导本行政区域内的社区公共文化服务工作，制定公共文化服务发展规划，将其纳入本级国民经济和社会发展规划，并将社区公共文化服务工作所需经费列入本级财政预算。
指定主体实际经办的核对
-/
def check_4634fbdddd88_4 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "领导本行政区域内的社区公共文化服务工作，制定公共文化服务发展规划，将其纳入本级国民经济和社会发展规划，并将社区公共文化服务工作所需经费列入本级财政预算", .routine⟩
theorem rule_4634fbdddd88_4 (e : Evidence) :
    completed check_4634fbdddd88_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_4634fbdddd88_4.scope = .yes ∧
    e.identity check_4634fbdddd88_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4634fbdddd88_4.office check_4634fbdddd88_4.task = .yes ∧
    e.recorded check_4634fbdddd88_4.office check_4634fbdddd88_4.task = .yes ∧ routeCheck check_4634fbdddd88_4.route e = .yes :=
  completed_iff check_4634fbdddd88_4 e
example : tests check_4634fbdddd88_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第三条（节选）　乡、镇人民政府和街道办事处根据本地区的实际情况，组织开展预防精神障碍发生、促进精神障碍患者康复等工作。
指定主体实际经办的核对
-/
def check_fa1fa3a5574d_3 : Rule :=
  ⟨"乡、镇人民政府和街道办事处", "乡、镇人民政府和街道办事处", "根据本地区的实际情况，组织开展预防精神障碍发生、促进精神障碍患者康复等工作", .routine⟩
theorem rule_fa1fa3a5574d_3 (e : Evidence) :
    completed check_fa1fa3a5574d_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_fa1fa3a5574d_3.scope = .yes ∧
    e.identity check_fa1fa3a5574d_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fa1fa3a5574d_3.office check_fa1fa3a5574d_3.task = .yes ∧
    e.recorded check_fa1fa3a5574d_3.office check_fa1fa3a5574d_3.task = .yes ∧ routeCheck check_fa1fa3a5574d_3.route e = .yes :=
  completed_iff check_fa1fa3a5574d_3 e
example : tests check_fa1fa3a5574d_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第十三条（节选）　社区卫生服务机构开展精神障碍的社区预防和康复服务。
指定主体实际经办的核对
-/
def check_fa1fa3a5574d_13 : Rule :=
  ⟨"社区卫生服务机构", "社区卫生服务机构", "开展精神障碍的社区预防和康复服务", .routine⟩
theorem rule_fa1fa3a5574d_13 (e : Evidence) :
    completed check_fa1fa3a5574d_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_fa1fa3a5574d_13.scope = .yes ∧
    e.identity check_fa1fa3a5574d_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fa1fa3a5574d_13.office check_fa1fa3a5574d_13.task = .yes ∧
    e.recorded check_fa1fa3a5574d_13.office check_fa1fa3a5574d_13.task = .yes ∧ routeCheck check_fa1fa3a5574d_13.route e = .yes :=
  completed_iff check_fa1fa3a5574d_13 e
example : tests check_fa1fa3a5574d_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第二十四条（节选）　心理咨询师实习考核管理办法，由市卫生计生部门另行制定。
指定主体实际经办的核对
-/
def check_fa1fa3a5574d_24 : Rule :=
  ⟨"心理咨询师实习考核管理办法，由", "市卫生计生部门", "另行制定", .routine⟩
theorem rule_fa1fa3a5574d_24 (e : Evidence) :
    completed check_fa1fa3a5574d_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_fa1fa3a5574d_24.scope = .yes ∧
    e.identity check_fa1fa3a5574d_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fa1fa3a5574d_24.office check_fa1fa3a5574d_24.task = .yes ∧
    e.recorded check_fa1fa3a5574d_24.office check_fa1fa3a5574d_24.task = .yes ∧ routeCheck check_fa1fa3a5574d_24.route e = .yes :=
  completed_iff check_fa1fa3a5574d_24 e
example : tests check_fa1fa3a5574d_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第五十一条（节选）　区、县民政部门会同残疾人联合会指导街道、乡、镇精神障碍患者社区康复机构和养护机构的组建和管理，组织开展精神障碍患者生活技能、职业技能康复及护理和照料服务等工作。
指定主体共同办理的核对
-/
def check_fa1fa3a5574d_51 : Rule :=
  ⟨"区、县民政部门", "区、县民政部门", "会同残疾人联合会指导街道、乡、镇精神障碍患者社区康复机构和养护机构的组建和管理，组织开展精神障碍患者生活技能、职业技能康复及护理和照料服务等工作", .coordination⟩
theorem rule_fa1fa3a5574d_51 (e : Evidence) :
    completed check_fa1fa3a5574d_51 e = true ↔ e.sameMatter = true ∧ e.conditions check_fa1fa3a5574d_51.scope = .yes ∧
    e.identity check_fa1fa3a5574d_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fa1fa3a5574d_51.office check_fa1fa3a5574d_51.task = .yes ∧
    e.recorded check_fa1fa3a5574d_51.office check_fa1fa3a5574d_51.task = .yes ∧ routeCheck check_fa1fa3a5574d_51.route e = .yes :=
  completed_iff check_fa1fa3a5574d_51 e
example : tests check_fa1fa3a5574d_51 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第八条（节选）　市、区、乡镇、街道按照行政区域建立地方红十字会。
指定主体实际经办的核对
-/
def check_ed8919f13dc8_8 : Rule :=
  ⟨"市、区、乡镇、街道", "市、区、乡镇、街道", "按照行政区域建立地方红十字会", .routine⟩
theorem rule_ed8919f13dc8_8 (e : Evidence) :
    completed check_ed8919f13dc8_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_ed8919f13dc8_8.scope = .yes ∧
    e.identity check_ed8919f13dc8_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ed8919f13dc8_8.office check_ed8919f13dc8_8.task = .yes ∧
    e.recorded check_ed8919f13dc8_8.office check_ed8919f13dc8_8.task = .yes ∧ routeCheck check_ed8919f13dc8_8.route e = .yes :=
  completed_iff check_ed8919f13dc8_8 e
example : tests check_ed8919f13dc8_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第四十三条（节选）　本市推动长三角区域宣传、文化旅游、电影、教育等部门和文艺表演团体、演出场所经营单位等相关单位在红色主题文艺作品的选题、培育、研发、传播等领域加强合作，共同在文学、影视、舞台、美术、音乐、群众文艺和网络文艺等领域推出精品力作。
指定主体实际经办的核对
-/
def check_37432314a98e_43 : Rule :=
  ⟨"本市推动长三角区域宣传、文化旅游、电影、教育等部门和文艺表演团体、演出场所经营单位等相关单位", "本市推动长三角区域宣传、文化旅游、电影、教育等部门和文艺表演团体、演出场所经营单位等相关单位", "在红色主题文艺作品的选题、培育、研发、传播等领域加强合作，共同在文学、影视、舞台、美术、音乐、群众文艺和网络文艺等领域推出精品力作", .routine⟩
theorem rule_37432314a98e_43 (e : Evidence) :
    completed check_37432314a98e_43 e = true ↔ e.sameMatter = true ∧ e.conditions check_37432314a98e_43.scope = .yes ∧
    e.identity check_37432314a98e_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_37432314a98e_43.office check_37432314a98e_43.task = .yes ∧
    e.recorded check_37432314a98e_43.office check_37432314a98e_43.task = .yes ∧ routeCheck check_37432314a98e_43.route e = .yes :=
  completed_iff check_37432314a98e_43 e
example : tests check_37432314a98e_43 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310
原文节选
第二十六条（节选）　教育、人力资源和社会保障等部门按照法律法规和国家有关规定对终身教育相关培训机构的设立、日常运行、变更与终止等加强管理，健全常态化检查和收费监管制度，维护受培训者和从业人员的合法权益。
指定主体实际经办的核对
-/
def check_8d9c19d30985_26 : Rule :=
  ⟨"教育、人力资源和社会保障等部门", "教育、人力资源和社会保障等部门", "按照法律法规和国家有关规定对终身教育相关培训机构的设立、日常运行、变更与终止等加强管理，健全常态化检查和收费监管制度，维护受培训者和从业人员的合法权益", .routine⟩
theorem rule_8d9c19d30985_26 (e : Evidence) :
    completed check_8d9c19d30985_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_8d9c19d30985_26.scope = .yes ∧
    e.identity check_8d9c19d30985_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8d9c19d30985_26.office check_8d9c19d30985_26.task = .yes ∧
    e.recorded check_8d9c19d30985_26.office check_8d9c19d30985_26.task = .yes ∧ routeCheck check_8d9c19d30985_26.route e = .yes :=
  completed_iff check_8d9c19d30985_26 e
example : tests check_8d9c19d30985_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第二十二条（节选）　外商投资企业在开发区内自建的房屋或者购置的新建房屋，自建成或购置的月份起，免征房产税五年。
指定主体实际经办的核对
-/
def check_7e9c7fa3b794_22 : Rule :=
  ⟨"外商投资企业", "外商投资企业", "在开发区内自建的房屋或者购置的新建房屋，自建成或购置的月份起，免征房产税五年", .routine⟩
theorem rule_7e9c7fa3b794_22 (e : Evidence) :
    completed check_7e9c7fa3b794_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_7e9c7fa3b794_22.scope = .yes ∧
    e.identity check_7e9c7fa3b794_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7e9c7fa3b794_22.office check_7e9c7fa3b794_22.task = .yes ∧
    e.recorded check_7e9c7fa3b794_22.office check_7e9c7fa3b794_22.task = .yes ∧ routeCheck check_7e9c7fa3b794_22.route e = .yes :=
  completed_iff check_7e9c7fa3b794_22 e
example : tests check_7e9c7fa3b794_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第七条（节选）　各级工会对职业病防治工作实行群众监督，维护劳动者的合法权益。
指定主体实际经办的核对
-/
def check_7e65e32e17f3_7 : Rule :=
  ⟨"各级工会", "各级工会", "对职业病防治工作实行群众监督，维护劳动者的合法权益", .routine⟩
theorem rule_7e65e32e17f3_7 (e : Evidence) :
    completed check_7e65e32e17f3_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_7e65e32e17f3_7.scope = .yes ∧
    e.identity check_7e65e32e17f3_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7e65e32e17f3_7.office check_7e65e32e17f3_7.task = .yes ∧
    e.recorded check_7e65e32e17f3_7.office check_7e65e32e17f3_7.task = .yes ∧ routeCheck check_7e65e32e17f3_7.route e = .yes :=
  completed_iff check_7e65e32e17f3_7 e
example : tests check_7e65e32e17f3_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第九条（节选）　职工代表大会依法行使审议建议、审议通过、审查监督、民主选举、民主评议等职权。
指定主体实际经办的核对
-/
def check_2e3e8cbd58a1_9 : Rule :=
  ⟨"职工代表大会", "职工代表大会", "依法行使审议建议、审议通过、审查监督、民主选举、民主评议等职权", .routine⟩
theorem rule_2e3e8cbd58a1_9 (e : Evidence) :
    completed check_2e3e8cbd58a1_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_2e3e8cbd58a1_9.scope = .yes ∧
    e.identity check_2e3e8cbd58a1_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2e3e8cbd58a1_9.office check_2e3e8cbd58a1_9.task = .yes ∧
    e.recorded check_2e3e8cbd58a1_9.office check_2e3e8cbd58a1_9.task = .yes ∧ routeCheck check_2e3e8cbd58a1_9.route e = .yes :=
  completed_iff check_2e3e8cbd58a1_9 e
example : tests check_2e3e8cbd58a1_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第二十七条（节选）　职工代表大会的经费由企事业单位在管理费用中列支。
指定主体实际经办的核对
-/
def check_2e3e8cbd58a1_27 : Rule :=
  ⟨"职工代表大会的经费由", "企事业单位", "在管理费用中列支", .routine⟩
theorem rule_2e3e8cbd58a1_27 (e : Evidence) :
    completed check_2e3e8cbd58a1_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_2e3e8cbd58a1_27.scope = .yes ∧
    e.identity check_2e3e8cbd58a1_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2e3e8cbd58a1_27.office check_2e3e8cbd58a1_27.task = .yes ∧
    e.recorded check_2e3e8cbd58a1_27.office check_2e3e8cbd58a1_27.task = .yes ∧ routeCheck check_2e3e8cbd58a1_27.route e = .yes :=
  completed_iff check_2e3e8cbd58a1_27 e
example : tests check_2e3e8cbd58a1_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第三十条（节选）　市经济信息化行政管理部门根据本市工业领域耗能状况，推动电力、钢铁、石油加工、化工、建材、装备制造等主要耗能行业节能技术改造，提升行业能源效率水平，推进有利于节能的行业结构调整，优化用能结构。
指定主体实际经办的核对
-/
def check_0ed908e1adff_30 : Rule :=
  ⟨"市经济信息化行政管理部门", "市经济信息化行政管理部门", "根据本市工业领域耗能状况，推动电力、钢铁、石油加工、化工、建材、装备制造等主要耗能行业节能技术改造，提升行业能源效率水平，推进有利于节能的行业结构调整，优化用能结构", .routine⟩
theorem rule_0ed908e1adff_30 (e : Evidence) :
    completed check_0ed908e1adff_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_0ed908e1adff_30.scope = .yes ∧
    e.identity check_0ed908e1adff_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0ed908e1adff_30.office check_0ed908e1adff_30.task = .yes ∧
    e.recorded check_0ed908e1adff_30.office check_0ed908e1adff_30.task = .yes ∧ routeCheck check_0ed908e1adff_30.route e = .yes :=
  completed_iff check_0ed908e1adff_30 e
example : tests check_0ed908e1adff_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第六条（节选）　市交通行政管理部门根据城市总体规划和综合交通发展规划，组织编制道路交通专业规划，纳入相应的城乡规划。
指定主体实际经办的核对
-/
def check_6554fedcb342_6 : Rule :=
  ⟨"市交通行政管理部门", "市交通行政管理部门", "根据城市总体规划和综合交通发展规划，组织编制道路交通专业规划，纳入相应的城乡规划", .routine⟩
theorem rule_6554fedcb342_6 (e : Evidence) :
    completed check_6554fedcb342_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_6554fedcb342_6.scope = .yes ∧
    e.identity check_6554fedcb342_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6554fedcb342_6.office check_6554fedcb342_6.task = .yes ∧
    e.recorded check_6554fedcb342_6.office check_6554fedcb342_6.task = .yes ∧ routeCheck check_6554fedcb342_6.route e = .yes :=
  completed_iff check_6554fedcb342_6 e
example : tests check_6554fedcb342_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第七条（节选）　区级层面的道路交通基础设施专项规划，由区交通行政管理部门会同区规划国土资源行政管理部门组织编制，并报市交通行政管理部门与市规划国土资源行政管理部门备案。
指定主体共同办理的核对
-/
def check_6554fedcb342_7 : Rule :=
  ⟨"区级层面的道路交通基础设施专项规划，由", "区交通行政管理部门", "会同区规划国土资源行政管理部门组织编制，并报市交通行政管理部门与市规划国土资源行政管理部门备案", .coordination⟩
theorem rule_6554fedcb342_7 (e : Evidence) :
    completed check_6554fedcb342_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_6554fedcb342_7.scope = .yes ∧
    e.identity check_6554fedcb342_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6554fedcb342_7.office check_6554fedcb342_7.task = .yes ∧
    e.recorded check_6554fedcb342_7.office check_6554fedcb342_7.task = .yes ∧ routeCheck check_6554fedcb342_7.route e = .yes :=
  completed_iff check_6554fedcb342_7 e
example : tests check_6554fedcb342_7 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第八条（节选）　市住房城乡建设管理部门设立一江一河沿岸地区专家委员会，为市、区人民政府统筹推进一江一河沿岸地区发展有关工作以及滨水公共空间规划、建设、开放和管理有关事项的决策提供咨询意见。
指定主体实际经办的核对
-/
def check_4eb9d9312d05_8 : Rule :=
  ⟨"市住房城乡建设管理部门", "市住房城乡建设管理部门", "设立一江一河沿岸地区专家委员会，为市、区人民政府统筹推进一江一河沿岸地区发展有关工作以及滨水公共空间规划、建设、开放和管理有关事项的决策提供咨询意见", .routine⟩
theorem rule_4eb9d9312d05_8 (e : Evidence) :
    completed check_4eb9d9312d05_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_4eb9d9312d05_8.scope = .yes ∧
    e.identity check_4eb9d9312d05_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4eb9d9312d05_8.office check_4eb9d9312d05_8.task = .yes ∧
    e.recorded check_4eb9d9312d05_8.office check_4eb9d9312d05_8.task = .yes ∧ routeCheck check_4eb9d9312d05_8.route e = .yes :=
  completed_iff check_4eb9d9312d05_8 e
example : tests check_4eb9d9312d05_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
