import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文
第四十条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_30f6a0731878_40 := reached 20260501
theorem rule_30f6a0731878_40 (d : Nat) (h : check_30f6a0731878_40 d) (later : Nat) (le : d ≤ later) :
    check_30f6a0731878_40 later := reached_later h le
example : ¬ check_30f6a0731878_40 20260430 ∧ check_30f6a0731878_40 20260501 := by
  unfold check_30f6a0731878_40 reached
  decide

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文
第十条　涉及同一不动产的登记，有下列情形之一的，申请人可以合并申请登记：
（一）预购商品房预告登记与预购商品房抵押预告登记；
（二）预购商品房预告登记转房屋所有权登记与预购商品房抵押预告登记转抵押权登记；
（三）建筑物所有权首次登记与在建建筑物抵押权登记转建筑物抵押权登记；
（四）不动产变更登记导致抵押权变更的，不动产变更登记与抵押权变更登记；
（五）不动产变更、转移登记致使地役权变更、转移的，不动产变更登记、转移登记与地役权变更登记、转移登记；
（六）不动产坐落位置等自然状况发生变化的，不动产变更登记可以与其他登记合并申请；
（七）不动产转移登记与抵押权登记；
（八）不动产转移登记与居住权设立登记；
（九）法律、法规等规定以及不动产登记机构认为可以合并申请登记的其他情形。
任一情形 · 「涉及同一不动产的登记，有下列情形之一的，申请人可以合并申请登记：」
-/
def check_7def60b050f4_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_7def60b050f4_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_7def60b050f4_10 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_7def60b050f4_10, and_assoc]
example : (check_7def60b050f4_10 false false false false false false false false false, check_7def60b050f4_10 false false false false false false false false true, check_7def60b050f4_10 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文
第十四条　不动产登记机构受理登记申请后，可以通过函询、现场询问、拍照、录像、实地查看等方式对申请登记的不动产有关情况进行调查。申请人、被调查人应当予以配合。
不动产登记机构审核时发现需要进一步补充材料的，应当一次性书面告知申请人。申请人超过二十个工作日未补正材料的，不动产登记机构应当作出不予登记的决定。
需要实地查看和其他调查、向有关部门核查相关情况的，不动产登记机构应当自受理登记申请之日起三十个工作日内办结不动产登记手续。
工作日数余量 · 「自受理登记申请之日起三十个工作日内」
-/
def check_7def60b050f4_14 := remaining .workday 30
theorem rule_7def60b050f4_14 (used : Nat) :
    (∃ r : Int, check_7def60b050f4_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_7def60b050f4_14 .workday 29, check_7def60b050f4_14 .workday 30, check_7def60b050f4_14 .workday 31, check_7def60b050f4_14 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文
第四十四条　当事人有下列行为之一被依法处理的，由有关部门依法将相关主体的失信信息归集至本市公共信用信息系统，并依法实施失信惩戒：
（一）伪造、变造不动产权属证书或者登记证明；
（二）买卖、使用伪造、变造的不动产权属证书或者登记证明；
（三）通过提交虚假材料、隐瞒真实情况等骗取不动产登记；
（四）不动产登记中的其他失信行为。
任一情形 · 「当事人有下列行为之一被依法处理的，由有关部门依法将相关主体的失信信息归集至本市公共信用信息系统，并依法实施失信惩戒：」
-/
def check_7def60b050f4_44 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7def60b050f4_44 (x1 x2 x3 x4 : Bool) :
    check_7def60b050f4_44 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7def60b050f4_44, and_assoc]
example : (check_7def60b050f4_44 false false false false, check_7def60b050f4_44 false false false true, check_7def60b050f4_44 true false false false) =
    (false, true, true) := by decide

/- 《广州市专利保护和促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bde2e7c170964
原文
第五条　本市登记注册的企业事业单位，可以向知识产权保护中心、快速维权中心申请备案，经初审合格并报国务院专利行政部门复核同意，成为备案主体。备案申请材料不符合要求的，知识产权保护中心、快速维权中心应当一次性告知补正要求。
知识产权保护中心、快速维权中心应当自收到复核结果后三个工作日内将备案结果告知备案主体申请人。
单位名称、统一社会信用代码等备案信息发生变更的，备案主体应当及时提出信息变更申请。备案主体注销或者注册地迁出本市的，由知识产权保护中心、快速维权中心报国务院专利行政部门审核后取消备案资格。
工作日数余量 · 「三个工作日内」
-/
def check_710ef395e3dc_5 := remaining .workday 3
theorem rule_710ef395e3dc_5 (used : Nat) :
    (∃ r : Int, check_710ef395e3dc_5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_710ef395e3dc_5 .workday 2, check_710ef395e3dc_5 .workday 3, check_710ef395e3dc_5 .workday 4, check_710ef395e3dc_5 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市专利保护和促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bde2e7c170964
原文
第七条　高等院校、科研机构利用财政性资金设立的科学技术计划项目所形成的专利成果，自授权公告之日起满三年没有实施且无正当理由的，市专利行政主管部门应当及时纳入并定期向高等院校、科研机构推送公开实施建议清单。
高等院校、科研机构自收到公开实施建议清单之日起六个月内，可以确定纳入公开实施的专利以及实施的方式和费用标准。
专利权有下列情形之一的，市专利行政主管部门应当暂缓纳入公开实施：
（一）可能损害国家利益、重大公共利益；
（二）因科技、经济、社会发展等原因尚不具备实施条件；
（三）存在专利权属纠纷；
（四）法律、法规禁止或者限制公开实施的其他情形。
任一情形 · 「专利权有下列情形之一的，市专利行政主管部门应当暂缓纳入公开实施：」
-/
def check_710ef395e3dc_7 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_710ef395e3dc_7 (x1 x2 x3 x4 : Bool) :
    check_710ef395e3dc_7 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_710ef395e3dc_7, and_assoc]
example : (check_710ef395e3dc_7 false false false false, check_710ef395e3dc_7 false false false true, check_710ef395e3dc_7 true false false false) =
    (false, true, true) := by decide

/- 《广州市专利保护和促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bde2e7c170964
原文
第十四条　展会举办地的专利行政主管部门应当对本区域内举办的展会加强专业指导和监督检查，依申请指导展会主办方开展展前专利风险排查。
展会主办方应当及时调解处理展会中发生的专利侵权纠纷，并于展会结束后十个工作日内将纠纷投诉、处理情况报送专利行政主管部门，专利行政主管部门应当开展合规督导。
经展会调解处理的专利侵权纠纷，展会主办方应当根据专利权人或者利害关系人的申请出具相关事实状态证明，或者为其查阅、复印有关材料提供便利。
工作日数余量 · 「十个工作日内」
-/
def check_710ef395e3dc_14 := remaining .workday 10
theorem rule_710ef395e3dc_14 (used : Nat) :
    (∃ r : Int, check_710ef395e3dc_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_710ef395e3dc_14 .workday 9, check_710ef395e3dc_14 .workday 10, check_710ef395e3dc_14 .workday 11, check_710ef395e3dc_14 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019304559eba6f6f
原文
第三十五条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_bdab1d75184a_35 := reached 20241101
theorem rule_bdab1d75184a_35 (d : Nat) (h : check_bdab1d75184a_35 d) (later : Nat) (le : d ≤ later) :
    check_bdab1d75184a_35 later := reached_later h le
example : ¬ check_bdab1d75184a_35 20241031 ∧ check_bdab1d75184a_35 20241101 := by
  unfold check_bdab1d75184a_35 reached
  decide

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文
第二十六条　跨区域、过境工程需要占用知识城用地或者从其地下穿过的，有关部门应当在办理建设项目的项目选址、环境影响评价手续前征求知识城管委会的意见。
知识城相邻五公里区域内的建设项目可能对知识城发展造成环境污染的，有关部门在办理建设项目的项目选址、环境影响评价手续之前，应当征求知识城管委会的意见。
知识城管委会应当在收到征求意见书之日起十五日内，以书面形式答复征求意见的部门。
日数余量 · 「十五日内」
-/
def check_49c462488d24_26 := remaining .day 15
theorem rule_49c462488d24_26 (used : Nat) :
    (∃ r : Int, check_49c462488d24_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_49c462488d24_26 .day 14, check_49c462488d24_26 .day 15, check_49c462488d24_26 .day 16, check_49c462488d24_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市临空经济区条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817
原文
第三十条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_4c678874e1e1_30 := reached 20220101
theorem rule_4c678874e1e1_30 (d : Nat) (h : check_4c678874e1e1_30 d) (later : Nat) (le : d ≤ later) :
    check_4c678874e1e1_30 later := reached_later h le
example : ¬ check_4c678874e1e1_30 20211231 ∧ check_4c678874e1e1_30 20220101 := by
  unfold check_4c678874e1e1_30 reached
  decide

/- 《广州市人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a548169c
原文
第五条　设立人才中介机构应当具备下列条件：
（一）十万元以上的注册资金；
（二）开展人才中介服务活动的场所和设施；
（三）五名以上经市人事行政管理部门培训，发给广州市人才中介服务上岗证的专职工作人员；
（四）章程；
（五）法律、法规规定的其他条件。
全部条件 · 「设立人才中介机构应当具备下列条件：」
-/
def check_ae28ce52073e_5 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_ae28ce52073e_5 (x1 x2 x3 x4 x5 : Bool) :
    check_ae28ce52073e_5 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_ae28ce52073e_5, and_assoc]
example : (check_ae28ce52073e_5 true true true true true, check_ae28ce52073e_5 true true true true false, check_ae28ce52073e_5 false true true true true) =
    (true, false, false) := by decide

/- 《广州市人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a548169c
原文
第七条　设立人才中介机构应当向人事行政管理部门提出书面申请，人事行政管理部门应当在接到申请书之日起三十日内作出批准或者不予批准的决定，对批准的发给广州市人才中介服务许可证，对不予批准的应当说明理由。许可证由市人事行政管理部门统一制发。
日数余量 · 「三十日内」
-/
def check_ae28ce52073e_7 := remaining .day 30
theorem rule_ae28ce52073e_7 (used : Nat) :
    (∃ r : Int, check_ae28ce52073e_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ae28ce52073e_7 .day 29, check_ae28ce52073e_7 .day 30, check_ae28ce52073e_7 .day 31, check_ae28ce52073e_7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a548169c
原文
第二十三条　违反本条例第六条、第七条规定，有下列情形之一的，由工商行政管理部门或者人事行政管理部门按如下规定处罚：
（一）未取得许可证，从事人才中介服务的，除责令停止营业外，没收违法所得，并处以违法所得一倍以上三倍以下罚款；
（二）超出批准的业务范围从事人才中介服务的，除责令改正外，处以一千元以上一万元以下罚款，情节严重的，吊销许可证。
任一情形 · 「违反本条例第六条、第七条规定，有下列情形之一的，由工商行政管理部门或者人事行政管理部门按如下规定处罚：」
-/
def check_ae28ce52073e_23 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_ae28ce52073e_23 (x1 x2 : Bool) :
    check_ae28ce52073e_23 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_ae28ce52073e_23]
example : (check_ae28ce52073e_23 false false, check_ae28ce52073e_23 false true, check_ae28ce52073e_23 true false) =
    (false, true, true) := by decide

/- 《广州市人民防空管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfedd039d49f6
原文
第三十条　民用建筑的新建、扩建以及涉及人民防空工程的改建，符合下列情形之一的，建设单位可以向市人民防空主管部门申请易地建设防空地下室：
（一）除第二十七条第一款第（一）项以外的民用建筑，地面总建筑面积在两千平方米以下的；
（二）按规定标准应建防空地下室面积只占地面首层建筑面积的局部，结构和基础处理困难，且建设成本过高的；
（三）在流砂、暗河、基岩埋藏深度很浅等地段的建设项目，因地质条件不适于修建防空地下室的；
（四）因建设地段地下管道设施密集，防空地下室不能施工或者难以采取措施保证施工安全的。
市人民防空主管部门应当在收到易地建设书面申请后十个工作日内作出是否批准的决定。易地建设申请经市人民防空主管部门批准的，建设单位应当在批准之日起七个工作日内，按照有关部门核定的标准缴纳防空地下室易地建设费。
防空地下室易地建设费应当全额上缴财政，实行收支两条线管理，专项用于人民防空建设。
审计部门应当加强对防空地下室易地建设费收支和使用情况的审计监督。
工作日数余量 · 「十个工作日内」
-/
def check_12a0c7c9fe66_30 := remaining .workday 10
theorem rule_12a0c7c9fe66_30 (used : Nat) :
    (∃ r : Int, check_12a0c7c9fe66_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_12a0c7c9fe66_30 .workday 9, check_12a0c7c9fe66_30 .workday 10, check_12a0c7c9fe66_30 .workday 11, check_12a0c7c9fe66_30 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市人民防空管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfedd039d49f6
原文
第三十六条　建设单位应当在单建式人民防空工程、结建防空地下室的建设工程和兼顾人民防空的建设工程竣工验收后五个工作日内，将下列资料的复印件报送人民防空主管部门备案：
（一）施工许可证；
（二）人民防空工程设计文件的专项审查意见；
（三）人民防空工程竣工图纸资料；
（四）人民防空工程质量控制资料核查记录；
（五）人民防空工程设计质量检查、面积测量报告；
（六）人民防空工程验收记录；
（七）人民防空工程平战转换预案。
人民防空主管部门应当自收到建设单位提交的人民防空工程专项验收备案资料之日起三个工作日内，出具人民防空工程专项验收备案证明。
建设单位向建设行政管理部门报送建设工程竣工验收备案时，应当提交人民防空工程专项验收备案证明。
工作日数余量 · 「五个工作日内」
-/
def check_12a0c7c9fe66_36 := remaining .workday 5
theorem rule_12a0c7c9fe66_36 (used : Nat) :
    (∃ r : Int, check_12a0c7c9fe66_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_12a0c7c9fe66_36 .workday 4, check_12a0c7c9fe66_36 .workday 5, check_12a0c7c9fe66_36 .workday 6, check_12a0c7c9fe66_36 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市人民防空管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfedd039d49f6
原文
第四十七条　确需拆除人民防空指挥工程、公用的人员掩蔽工程和疏散干道工程、医疗救护、物资储备等专用工程以及其他单位建设的人员与物资掩蔽工程的，有关单位或者个人应当根据国家规定的审批权限向人民防空主管部门提出申请。
申请拆除人民防空工程的，申请人应当补建，符合本规定第三十条第一款规定的易地建设条件的，经批准可以易地建设。经批准易地建设的，应当缴纳易地建设费。
人民防空主管部门应当自收到补建人民防空工程的立项、用地、规划报建批文或者防空地下室易地建设费缴款凭证之日起七个工作日内核对确认。
人民防空主管部门批准拆除人民防空工程的，由申请拆除的单位或者个人负责拆除。
工作日数余量 · 「自收到补建人民防空工程的立项、用地、规划报建批文或者防空地下室易地建设费缴款凭证之日起七个工作日内」
-/
def check_12a0c7c9fe66_47 := remaining .workday 7
theorem rule_12a0c7c9fe66_47 (used : Nat) :
    (∃ r : Int, check_12a0c7c9fe66_47 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_12a0c7c9fe66_47 .workday 6, check_12a0c7c9fe66_47 .workday 7, check_12a0c7c9fe66_47 .workday 8, check_12a0c7c9fe66_47 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市人民防空管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfedd039d49f6
原文
第五十一条　公民、社会团体和有关单位应当为人民防空通信、警报设施的安装提供便利条件，不得干扰阻挠。
设置在社区的人民防空通信、警报设施，由所在地居民委员会或者物业服务企业协助人民防空主管部门维护管理，保持其良好工作状态，任何组织和个人不得擅自拆除。
因建筑物拆除、改造需要拆迁人民防空通信、警报设施的，拆除、改造单位应当凭房屋行政管理部门的拆迁批准文件和规划行政管理部门的改造批准文件，向所在地区人民防空主管部门申请拆除人民防空通信、警报设施。
人民防空主管部门应当自收到拆除申请之日起十个工作日内作出决定。经审核同意拆除的，应当在作出决定后的十个工作日内由人民防空主管部门到现场予以拆除。
工作日数余量 · 「自收到拆除申请之日起十个工作日内」
-/
def check_12a0c7c9fe66_51 := remaining .workday 10
theorem rule_12a0c7c9fe66_51 (used : Nat) :
    (∃ r : Int, check_12a0c7c9fe66_51 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_12a0c7c9fe66_51 .workday 9, check_12a0c7c9fe66_51 .workday 10, check_12a0c7c9fe66_51 .workday 11, check_12a0c7c9fe66_51 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市人民防空管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfedd039d49f6
原文
第五十五条　建设单位有下列情形之一的，由人民防空主管部门责令改正，并按照以下规定予以处罚：
（一）违反本规定第三十条第一款、第二款规定，未缴纳防空地下室易地建设费的，处以五万元以上十万元以下罚款；
（二）违反本规定第三十三条规定，未修建人民防空通信、警报工作间的，处以五万元以上十万元以下罚款；
（三）违反本规定第三十三条规定，未将人民防空通信、警报工作间无偿移交人民防空主管部门使用的，处以一万元罚款；
（四）违反本规定第三十七条规定，未悬挂人民防空工程标志牌的，处以五千元以上一万元以下罚款。
任一情形 · 「建设单位有下列情形之一的，由人民防空主管部门责令改正，并按照以下规定予以处罚：」
-/
def check_12a0c7c9fe66_55 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_12a0c7c9fe66_55 (x1 x2 x3 x4 : Bool) :
    check_12a0c7c9fe66_55 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_12a0c7c9fe66_55, and_assoc]
example : (check_12a0c7c9fe66_55 false false false false, check_12a0c7c9fe66_55 false false false true, check_12a0c7c9fe66_55 true false false false) =
    (false, true, true) := by decide

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文
第四十一条　相关部门设定证明事项应当评估给市场主体造成的影响，说明设定必要性，并公布证明事项清单，列明设定依据、索要单位、开具单位等。证明事项索要单位应当在新设证明事项实施或者原有证明事项取消之日起七个工作日内完成清单更新。未纳入清单的证明事项和盖章环节，不得要求市场主体提供。
各区人民政府及其相关部门应当加强证明的互认共享，不得重复向市场主体索要证明，并按照国家和本市的要求，推行证明事项告知承诺制，进一步减证便民。
工作日数余量 · 「七个工作日内」
-/
def check_0b518ae15e59_41 := remaining .workday 7
theorem rule_0b518ae15e59_41 (used : Nat) :
    (∃ r : Int, check_0b518ae15e59_41 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_0b518ae15e59_41 .workday 6, check_0b518ae15e59_41 .workday 7, check_0b518ae15e59_41 .workday 8, check_0b518ae15e59_41 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文
第八十九条　各级人民政府和有关部门及其工作人员在优化营商环境工作中，有下列情形之一的，由上级主管机关或者监察机关责令改正，对部门给予通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反本条例第十四条第三款规定，对企业变更住所设置障碍的；
（二）违反本条例第十六条第二款规定，指定或者变相指定中介服务机构提供中介服务，强制或者变相强制市场主体接受中介服务的；
（三）违反本条例第二十条第二款规定，收取目录清单之外的涉企收费或者保证金，擅自提高收费标准、扩大收费范围、变相收取费用的；
（四）违反本条例第二十一条第二款规定，设定不合理条件，违规设立预选供应商、预选承包商名录，或者以其他形式排斥、限制潜在投标人、供应商的；
（五）违反本条例第三十四条第一款规定，未按照规定将政务服务事项纳入政务服务大厅管理的；
（六）违反本条例第五十六条规定，未按照规定向市公共信用信息管理系统报送涉企信息的；
（七）违反本条例第七十九条第一款、第二款规定，起草或者制定涉及市场主体的地方性法规、规章、规范性文件和其他政策措施，未进行合法性审核或者公平竞争审查的；
（八）违反本条例第八十条第一款规定，制定涉及市场主体活动的政府规章、行业规划、产业政策和其他政策措施，未听取市场主体和行业协会、商会的意见和建议的；
（九）违反本条例第八十五条第一款规定，拒不配合破产管理人、清算组查询案件企业相关信息、接管和处置企业财产的；
（十）其他不履行优化营商环境职责或者破坏营商环境的情形。
任一情形 · 「各级人民政府和有关部门及其工作人员在优化营商环境工作中，有下列情形之一的，由上级主管机关或者监察机关责令改正，对部门给予通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_0b518ae15e59_89 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_0b518ae15e59_89 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_0b518ae15e59_89 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_0b518ae15e59_89, and_assoc]
example : (check_0b518ae15e59_89 false false false false false false false false false false, check_0b518ae15e59_89 false false false false false false false false false true, check_0b518ae15e59_89 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文
第九十二条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_0b518ae15e59_92 := reached 20210101
theorem rule_0b518ae15e59_92 (d : Nat) (h : check_0b518ae15e59_92 d) (later : Nat) (le : d ≤ later) :
    check_0b518ae15e59_92 later := reached_later h le
example : ¬ check_0b518ae15e59_92 20201231 ∧ check_0b518ae15e59_92 20210101 := by
  unfold check_0b518ae15e59_92 reached
  decide

/- 《广州市传统风貌建筑保护规定》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892e26c908628a
原文
第二十一条　本规定自2023年7月1日起施行。
施行日 · 「本规定自2023年7月1日起施行。」
-/
def check_c6754fa86e76_21 := reached 20230701
theorem rule_c6754fa86e76_21 (d : Nat) (h : check_c6754fa86e76_21 d) (later : Nat) (le : d ≤ later) :
    check_c6754fa86e76_21 later := reached_later h le
example : ¬ check_c6754fa86e76_21 20230630 ∧ check_c6754fa86e76_21 20230701 := by
  unfold check_c6754fa86e76_21 reached
  decide

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文
第四十一条　本条例自2025年2月28日起施行。
施行日 · 「本条例自2025年2月28日起施行。」
-/
def check_565ba11932a5_41 := reached 20250228
theorem rule_565ba11932a5_41 (d : Nat) (h : check_565ba11932a5_41 d) (later : Nat) (le : d ≤ later) :
    check_565ba11932a5_41 later := reached_later h le
example : ¬ check_565ba11932a5_41 20250227 ∧ check_565ba11932a5_41 20250228 := by
  unfold check_565ba11932a5_41 reached
  decide

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文
第十三条　供水设施的勘察、设计、施工、监理，应当由具备相应资质的单位承担，并遵守国家和地方建设工程质量要求以及技术规范。禁止任何单位和个人无证或者超越资质证书规定的经营范围承担供水设施的勘察、设计、施工、监理任务。
建设单位应当将住宅项目配建的供水设施的技术设计方案，征求所在区域供水单位的意见。供水单位应当自收到征求意见材料之日起十个工作日内作出答复；逾期未答复的，视为无意见。
工作日数余量 · 「自收到征求意见材料之日起十个工作日内」
-/
def check_4e2181b9fd90_13 := remaining .workday 10
theorem rule_4e2181b9fd90_13 (used : Nat) :
    (∃ r : Int, check_4e2181b9fd90_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_4e2181b9fd90_13 .workday 9, check_4e2181b9fd90_13 .workday 10, check_4e2181b9fd90_13 .workday 11, check_4e2181b9fd90_13 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文
第十九条　任何单位或者个人不得擅自拆除、改装或者迁移公共供水设施，但因供水单位更新改造的除外。
因工程建设需要拆除、改装、迁移公共供水设施的，建设单位应当征求供水单位的意见。供水单位应当自收到征求意见材料之日起十个工作日内作出答复。
拆除、改装、迁移公共供水设施工程开工前，建设单位应当会同供水单位和施工单位商定保护方案并签订协议。建设单位负责承担拆除、改装、迁移公共供水设施所需费用，造成供水单位损失的，应当依法赔偿。公共供水设施改装、迁移后的工程状况和质量不得低于原工程。供水单位可以对施工作业实施监控。
工作日数余量 · 「自收到征求意见材料之日起十个工作日内」
-/
def check_4e2181b9fd90_19 := remaining .workday 10
theorem rule_4e2181b9fd90_19 (used : Nat) :
    (∃ r : Int, check_4e2181b9fd90_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_4e2181b9fd90_19 .workday 9, check_4e2181b9fd90_19 .workday 10, check_4e2181b9fd90_19 .workday 11, check_4e2181b9fd90_19 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文
第二十五条　供水行政主管部门应当在门户网站公布供水单位服务项目名称、内容以及经发展改革行政管理部门核准的收费项目名称、标准等事项。
供水单位应当将服务区域以及服务项目名称、办理程序、期限、需提交的资料、收费项目名称、标准等事项，在互联网以及营业场所公示。
用户申请用水、增加用水量、变更用水类别的，供水单位应当自受理之日起十五个工作日内办理完毕。用户申请变更用户名称或者暂停、终止供水的，供水单位应当自受理之日起五个工作日内办理完毕。
除法律、法规另有规定外，供水单位不得拒绝办理用水服务事项。
工作日数余量 · 「自受理之日起十五个工作日内」
-/
def check_4e2181b9fd90_25 := remaining .workday 15
theorem rule_4e2181b9fd90_25 (used : Nat) :
    (∃ r : Int, check_4e2181b9fd90_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_4e2181b9fd90_25 .workday 14, check_4e2181b9fd90_25 .workday 15, check_4e2181b9fd90_25 .workday 16, check_4e2181b9fd90_25 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文
第三十三条　供水单位应当为用户提供二十四小时不间断供水服务。
供水单位在运营过程中因工程施工、设备维修等原因确需停止供水且停水时间超过十二个小时的，应当提前十个工作日向供水行政主管部门提出申请，并提交有关停水持续时间、影响范围、临时供水措施、施工方案以及应急预案等资料。因供水管线迁改工程开关阀门需要停水的，无需报供水行政主管部门审批。
供水行政主管部门应当依法审查停水申请，并自收到停水申请之日起五个工作日内作出决定。
生态环境、城市管理综合执法等行政管理部门根据法律规定对非居民用户作出停水或者限制用水的行政决定，需要供水单位配合的，应当书面通知供水单位，告知停水或者限制用水的对象、期间、范围，并抄报供水行政主管部门。供水单位应当按照要求停水或者限制用水。
工作日数余量 · 「自收到停水申请之日起五个工作日内」
-/
def check_4e2181b9fd90_33 := remaining .workday 5
theorem rule_4e2181b9fd90_33 (used : Nat) :
    (∃ r : Int, check_4e2181b9fd90_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_4e2181b9fd90_33 .workday 4, check_4e2181b9fd90_33 .workday 5, check_4e2181b9fd90_33 .workday 6, check_4e2181b9fd90_33 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文
第四十条　供水单位应当与服务区域内的用户签订供水用水合同。供水用水合同的示范文本由市供水行政主管部门会同市市场监督行政管理部门制定公布。
供水单位应当自签订供水用水合同之日起五个工作日内向用户提供供水服务。
用户存在合法用水事实，但未与供水单位签订供水用水合同的，供水单位应当通知用户一个月内签订供水用水合同。用户逾期不签订的，可视为双方同意供水用水合同示范文本相关约定。
工作日数余量 · 「自签订供水用水合同之日起五个工作日内」
-/
def check_4e2181b9fd90_40 := remaining .workday 5
theorem rule_4e2181b9fd90_40 (used : Nat) :
    (∃ r : Int, check_4e2181b9fd90_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_4e2181b9fd90_40 .workday 4, check_4e2181b9fd90_40 .workday 5, check_4e2181b9fd90_40 .workday 6, check_4e2181b9fd90_40 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文
第四十二条　用户应当按照供水用水合同约定的期限缴纳水费。逾期未缴纳的，用户应当按照合同约定缴纳违约金；逾期六十日不缴纳水费的，供水单位可以采取限制用水措施；逾期九十日仍不缴纳水费的，供水单位可以依法经区人民政府批准在一定时间内停止供水。用户缴清水费和违约金的，供水单位应当自收到水费和违约金之时起二十四小时内恢复正常供水。
非居民用户应当按时足额缴纳超计划超定额用水累进加价费用。缴费期限届满尚未缴纳的，由供水行政主管部门责令限期缴纳；期限届满后逾期九十日仍未缴纳的，由供水行政主管部门通知供水单位停止向该用户供水。用户缴清费用后，凭缴费票据向供水行政主管部门申请恢复供水。供水行政主管部门应当在核实缴费情况后立即通知供水单位恢复供水，供水单位应当在二十四小时内予以恢复。
供水单位按照本条第一款、第二款规定限制用水或者停止供水的，应当提前七个工作日书面告知该用户限制用水或者停止供水的原因和时间。
用户对供水单位向其收取水费或者超计划超定额用水累进加价费用的数额、方式、程序或者不恢复供水的理由等有异议的，可以向所在地的区供水行政主管部门投诉。供水行政主管部门应当自收到投诉之日起五个工作日内作出处理并答复投诉人。
工作日数余量 · 「自收到投诉之日起五个工作日内」
-/
def check_4e2181b9fd90_42 := remaining .workday 5
theorem rule_4e2181b9fd90_42 (used : Nat) :
    (∃ r : Int, check_4e2181b9fd90_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_4e2181b9fd90_42 .workday 4, check_4e2181b9fd90_42 .workday 5, check_4e2181b9fd90_42 .workday 6, check_4e2181b9fd90_42 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文
第四十八条　月用水量达到五万立方米以上的非居民用户，应当至少每五年自行组织一次水量平衡测试；测试过程中发现问题的，应当及时整改。水量平衡测试和整改情况应当自测试整改完成之日起十五个工作日内报所在地的区供水行政主管部门备案。
供水行政主管部门应当根据非居民用户用水实际情况和节水管理需要，每年组织专业测试机构对非居民用户进行水量平衡测试。水量平衡测试结果作为核定用水量和节水型单位创建的技术依据。
工作日数余量 · 「自测试整改完成之日起十五个工作日内」
-/
def check_4e2181b9fd90_48 := remaining .workday 15
theorem rule_4e2181b9fd90_48 (used : Nat) :
    (∃ r : Int, check_4e2181b9fd90_48 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_4e2181b9fd90_48 .workday 14, check_4e2181b9fd90_48 .workday 15, check_4e2181b9fd90_48 .workday 16, check_4e2181b9fd90_48 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文
第六十三条　供水行政主管部门应当向社会公布受理投诉、举报的电话、电子邮箱等。用户对于供水单位受理用水服务事项、恢复供水申请、收取水费、公布用水水质和水压检测结果以及处理投诉结果等有异议的，可以向所在地的区供水行政主管部门或者其他相关行政管理部门投诉。
供水行政主管部门接到投诉、举报后应当及时处理，并自受理之日起七个工作日内将处理情况书面答复投诉、举报人。对不属于本部门职责的投诉、举报，应当及时移交有管辖权的部门处理。
工作日数余量 · 「自受理之日起七个工作日内」
-/
def check_4e2181b9fd90_63 := remaining .workday 7
theorem rule_4e2181b9fd90_63 (used : Nat) :
    (∃ r : Int, check_4e2181b9fd90_63 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_4e2181b9fd90_63 .workday 6, check_4e2181b9fd90_63 .workday 7, check_4e2181b9fd90_63 .workday 8, check_4e2181b9fd90_63 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文
第六十五条　供水行政主管部门及其工作人员有下列行为之一的，由上级主管机关或者监察机关责令改正，对部门给予通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反本条例第七条规定，未按规定组织编制、调整、实施供水专项规划的；
（二）违反本条例第八条规定，未按规定制定、实施公共供水设施年度建设计划的；
（三）违反本条例第四十条第一款规定，未按规定制定公布供水用水合同示范文本的；
（四）违反本条例第四十二条第四款规定，未按规定对用户的收费异议作出处理或者未按规定答复的；
（五）违反本条例第四十六条规定，未按规定核定并下达非居民用户用水计划的；
（六）违反本条例第四十七条第二款规定，未按规定开展节水宣传和节水知识普及的；
（七）违反本条例第五十七条第一款规定，未按规定编制、实施供水应急预案的；
（八）违反本条例第五十八条、第五十九条规定，发生供水突发事件、公共安全事故时，未按规定采取紧急措施，造成严重后果的；
（九）违反本条例第六十条第三款规定，未按规定对生活饮用水水质、水压实施监测、监督，或者未公布监测结果的；
（十）违反本条例第六十二条规定，未按规定进行监督检查的；
（十一）违反本条例第六十三条规定，未设立投诉、举报电话、邮箱或者未按规定处理投诉、举报事项的；
（十二）其他违反本条例规定的行为。
任一情形 · 「供水行政主管部门及其工作人员有下列行为之一的，由上级主管机关或者监察机关责令改正，对部门给予通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_4e2181b9fd90_65 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_4e2181b9fd90_65 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_4e2181b9fd90_65 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_4e2181b9fd90_65, and_assoc]
example : (check_4e2181b9fd90_65 false false false false false false false false false false false false, check_4e2181b9fd90_65 false false false false false false false false false false false true, check_4e2181b9fd90_65 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文
第六十六条　发展改革、公安、应急管理、供水、卫生健康、生态环境、规划和自然资源、住房和城乡建设、财政、市场监督等有关行政管理部门以及区、镇人民政府及其工作人员有下列行为之一的，由上级主管机关或者监察机关责令改正，对部门给予通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反本条例第七条第二款规定，未按规定将供水专项规划中的项目用地纳入国土空间规划的；
（二）违反本条例第十四条第二款规定，未按规定对供水设施建设材料的使用情况进行监督检查的；
（三）违反本条例第五十四条第二款规定，未按照规定开展农村集中式供水饮用水卫生监督和水质监管工作的；
（四）违反本条例第六十条第一款、第二款规定，未按规定对生活饮用水水质实施监测、监督的；
（五）其他违反本条例规定的行为。
任一情形 · 「发展改革、公安、应急管理、供水、卫生健康、生态环境、规划和自然资源、住房和城乡建设、财政、市场监督等有关行政管理部门以及区、镇人民政府及其工作人员有下列行为之一的，由上级主管机关或者监察机关责令改正，对部门给予通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_4e2181b9fd90_66 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4e2181b9fd90_66 (x1 x2 x3 x4 x5 : Bool) :
    check_4e2181b9fd90_66 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4e2181b9fd90_66, and_assoc]
example : (check_4e2181b9fd90_66 false false false false false, check_4e2181b9fd90_66 false false false false true, check_4e2181b9fd90_66 true false false false false) =
    (false, true, true) := by decide

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文
第六十七条　供水单位违反本条例规定，有下列行为之一的，由供水行政主管部门责令改正，可以处以一万元以上五万元以下罚款：
（一）违反本条例第十五条第一款规定，未按规定参加竣工验收的；
（二）违反本条例第二十三条规定，抢修供水设施不符合相关规定的；
（三）违反本条例第二十五条规定，未按规定公示供水服务事项，或者办理用户用水服务事项的；
（四）违反本条例第三十条第一款规定，未按规定购置、安装、维护或者更换服务区域内的注册水表的；
（五）违反本条例第三十三条、第三十四条、第四十二条规定，擅自中断、停止供水，未按规定提前告知用户停止供水或者限制用水的原因、时间、范围，或者未按规定恢复供水的。
违反本条例第二十三条第一款、第三十三条第二款、第三十四条和第四十二条第三款规定，检修、抢修供水设施不符合相关规定，擅自停止供水或者未履行停水通知义务，情节严重的，依照《城市供水条例》的有关规定，报经区人民政府批准，可以责令停业整顿。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_4e2181b9fd90_67 := inBand 1000000 5000000
theorem rule_4e2181b9fd90_67 (fen : Nat) :
    check_4e2181b9fd90_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4e2181b9fd90_67 999999, check_4e2181b9fd90_67 1000000, check_4e2181b9fd90_67 5000000, check_4e2181b9fd90_67 5000001) =
    (false, true, true, false) := by decide

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文
第六十八条　供水单位违反本条例规定，有下列行为之一的，由供水行政主管部门责令改正，并处以五万元以上十万元以下罚款；情节严重的，处以十万元以上三十万元以下罚款：
（一）违反本条例第九条规定，未按照供水专项规划和年度建设计划的要求，新建、改建、扩建、改造公共供水设施的；
（二）违反本条例第十五条第三款规定，使用未经验收或者验收不合格的供水设施的；
（三）违反本条例第二十六条规定，未按照规定检测、报告水质情况，或者未采取措施恢复水质的；
（四）违反本条例第二十七条规定，未按照规定设置管网测压点、未定期报送水压检测报告，或者供水管网压力不符合规定标准的；
（五）违反本条例第二十八条规定，未建立供水、用水信息库，或者未按照要求将信息、数据接入管理信息系统的；
（六）违反本条例第六十一条第一款规定，未履行核实、处理义务，或者未采取措施恢复水质的。
违反本条例第二十四条第四项、第二十六条第三款、第五十七条第二款规定，供水单位供水水质不符合国家规定标准，或者未制定突发事件应急预案、未依法履行相关应急责任的，依照《城市供水条例》《中华人民共和国水污染防治法》《中华人民共和国突发事件应对法》的有关规定予以处罚。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_4e2181b9fd90_68 := inBand 5000000 10000000
theorem rule_4e2181b9fd90_68 (fen : Nat) :
    check_4e2181b9fd90_68 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4e2181b9fd90_68 4999999, check_4e2181b9fd90_68 5000000, check_4e2181b9fd90_68 10000000, check_4e2181b9fd90_68 10000001) =
    (false, true, true, false) := by decide

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文
第六十九条　建设单位、设计单位、施工单位违反本条例规定，有下列行为之一的，由供水行政主管部门责令改正，并处以五万元以上十万元以下罚款；情节严重的，处以十万元以上三十万元以下罚款：
（一）违反本条例第十条规定，未按照要求设置集中转压、供水管道、消火栓、二次供水等设施，或者供水设施未与建筑物主体工程同时设计、同时施工、同时验收交付使用的；
（二）违反本条例第十一条第一款规定，未按照"一户一表、水表出户"的要求设计、建设住宅项目配建的供水设施的；
（三）违反本条例第十八条第二款规定，未与供水单位商定、实施保护措施，造成公共供水设施损坏的；
（四）违反本条例第十九条第二款、第三款规定，未征求供水单位的意见，未与供水单位商定保护方案，或者改装、迁移后的工程状况和质量低于原工程的。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_4e2181b9fd90_69 := inBand 5000000 10000000
theorem rule_4e2181b9fd90_69 (fen : Nat) :
    check_4e2181b9fd90_69 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4e2181b9fd90_69 4999999, check_4e2181b9fd90_69 5000000, check_4e2181b9fd90_69 10000000, check_4e2181b9fd90_69 10000001) =
    (false, true, true, false) := by decide

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文
第七十一条　违反本条例规定，有下列行为之一的，由供水行政主管部门责令改正，可以对个人处以三千元以上三万元以下罚款，对单位处以五千元以上五万元以下罚款；构成治安违法行为的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处理；构成犯罪的，依法追究刑事责任：
（一）违反本条例第十七条规定，在供水设施安全保护范围内，从事禁止性行为的；
（二）违反本条例第十九条第一款规定，擅自拆除、改装、迁移公共供水设施的；
（三）违反本条例第二十二条第一款、第二款规定，未按照规定管理维护供水设施，或者未按二次供水设施清洗保洁技术规范开展二次供水设施清洗、消毒的；
（四）违反本条例第二十三条第三款规定，妨碍供水单位抢修供水设施的；
（五）违反本条例第三十七条第二款、第三款规定，乱收水费的；
（六）违反本条例第四十三条规定，危害供水安全的。
违反本条例第十九条第一款、第四十三条第六项、第七项规定，情节严重的，依照《城市供水条例》的有关规定，经区人民政府批准，可以在一定时间内停止供水。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_4e2181b9fd90_71 := inBand 300000 3000000
theorem rule_4e2181b9fd90_71 (fen : Nat) :
    check_4e2181b9fd90_71 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_4e2181b9fd90_71 299999, check_4e2181b9fd90_71 300000, check_4e2181b9fd90_71 3000000, check_4e2181b9fd90_71 3000001) =
    (false, true, true, false) := by decide

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文
第七十二条　违反本条例第二十二条第三款、第四款规定，从事二次供水设施清洗、消毒的工作人员不符合从业要求的，由卫生健康行政管理部门责令改正，予以警告；情节严重的，对单位处以五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_4e2181b9fd90_72 := inBand 50000 500000
theorem rule_4e2181b9fd90_72 (fen : Nat) :
    check_4e2181b9fd90_72 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_4e2181b9fd90_72 49999, check_4e2181b9fd90_72 50000, check_4e2181b9fd90_72 500000, check_4e2181b9fd90_72 500001) =
    (false, true, true, false) := by decide

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文
第四十二条　违反本条例第二十四条第一款的规定，在电力设施保护区内修建建筑物、构筑物或者种植植物、堆放物品，危及电力设施安全的，由区人民政府或者镇人民政府责令强制拆除、砍伐或者清除。
违反本条例第二十四第三款规定，违规放飞无人机的，由电力行政主管部门责令改正；拒不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_29dd1a75d8ad_42 := inBand 200000 1000000
theorem rule_29dd1a75d8ad_42 (fen : Nat) :
    check_29dd1a75d8ad_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_29dd1a75d8ad_42 199999, check_29dd1a75d8ad_42 200000, check_29dd1a75d8ad_42 1000000, check_29dd1a75d8ad_42 1000001) =
    (false, true, true, false) := by decide

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文
第四十四条　违反本条例第三十九条第二款规定，重要电力用户未配备多路电源和自备应急电源，或者未编制应对突发停电事件的应急预案的，由电力行政主管部门责令改正；拒不改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_29dd1a75d8ad_44 := inBand 2000000 10000000
theorem rule_29dd1a75d8ad_44 (fen : Nat) :
    check_29dd1a75d8ad_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_29dd1a75d8ad_44 1999999, check_29dd1a75d8ad_44 2000000, check_29dd1a75d8ad_44 10000000, check_29dd1a75d8ad_44 10000001) =
    (false, true, true, false) := by decide

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文
第四十七条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_29dd1a75d8ad_47 := reached 20230501
theorem rule_29dd1a75d8ad_47 (d : Nat) (h : check_29dd1a75d8ad_47 d) (later : Nat) (le : d ≤ later) :
    check_29dd1a75d8ad_47 later := reached_later h le
example : ¬ check_29dd1a75d8ad_47 20230430 ∧ check_29dd1a75d8ad_47 20230501 := by
  unfold check_29dd1a75d8ad_47 reached
  decide

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文
第三十条　重大行政决策作出后，除依法不予公开的情形外，市、区人民政府应当自决策出台后的十个工作日内通过政府公报、政府网站或者其他互联网政务媒体、新闻发布会以及报刊、广播、电视等途径向社会公开决策事项、依据和结果。
工作日数余量 · 「十个工作日内」
-/
def check_d6ee9170b8fc_30 := remaining .workday 10
theorem rule_d6ee9170b8fc_30 (used : Nat) :
    (∃ r : Int, check_d6ee9170b8fc_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_d6ee9170b8fc_30 .workday 9, check_d6ee9170b8fc_30 .workday 10, check_d6ee9170b8fc_30 .workday 11, check_d6ee9170b8fc_30 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文
第五十五条　监察机关、审判机关、检察机关对行政机关提出监察建议、司法建议、检察建议的，行政机关应当及时将研究处理情况书面告知监察机关、审判机关、检察机关。不予采纳的，应当说明理由；无正当理由拒不采纳的，依法予以处理。
行政机关应当在收到本单位败诉的行政诉讼案件判决、裁定或者司法建议书、检察建议书之日起十个工作日内，将上述文书报同级司法行政部门备案。
市、区人民政府应当对行政机关负责人出庭应诉情况进行年度统计并向社会公开，对实施行政行为存在的问题及时整改，提高依法行政能力和水平。
工作日数余量 · 「十个工作日内」
-/
def check_d6ee9170b8fc_55 := remaining .workday 10
theorem rule_d6ee9170b8fc_55 (used : Nat) :
    (∃ r : Int, check_d6ee9170b8fc_55 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_d6ee9170b8fc_55 .workday 9, check_d6ee9170b8fc_55 .workday 10, check_d6ee9170b8fc_55 .workday 11, check_d6ee9170b8fc_55 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文
第七十条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_d6ee9170b8fc_70 := reached 20221001
theorem rule_d6ee9170b8fc_70 (d : Nat) (h : check_d6ee9170b8fc_70 d) (later : Nat) (le : d ≤ later) :
    check_d6ee9170b8fc_70 later := reached_later h le
example : ¬ check_d6ee9170b8fc_70 20220930 ∧ check_d6ee9170b8fc_70 20221001 := by
  unfold check_d6ee9170b8fc_70 reached
  decide

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文
第十五条　公共停车场、专用停车场和临时停车场经营者应当在停车场投入经营后二十个工作日内向停车场所在地的区交通运输行政主管部门提交下列材料，办理备案手续：
（一）停车场经营者依法成立的证明材料；
（二）停车位类型、数量和停车场的经营地址、平面示意图、方位图、入口位置信息；
（三）停车场场地使用权证明材料。
停车场经营者提交的材料应当真实、合法、有效，不得隐瞒有关情况或者提供虚假材料。
停车场经营者变更备案事项或者停业、歇业的，应当同时调整或者拆除停车场标志牌，并自变更或者停业、歇业之日起十个工作日内向原备案机关备案。
工作日数余量 · 「二十个工作日内」
-/
def check_bf1f06d0e7b9_15 := remaining .workday 20
theorem rule_bf1f06d0e7b9_15 (used : Nat) :
    (∃ r : Int, check_bf1f06d0e7b9_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_bf1f06d0e7b9_15 .workday 19, check_bf1f06d0e7b9_15 .workday 20, check_bf1f06d0e7b9_15 .workday 21, check_bf1f06d0e7b9_15 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文
第二十二条　区人民政府应当编制本行政区域的道路停车泊位设置方案，并每年组织优化调整。道路停车泊位设置方案应当包括拟设置泊位的路段、范围、时段、泊位数量和停放车辆类型等内容。
区人民政府编制和调整道路停车泊位设置方案应当听取市交通运输、公安机关交通管理等行政管理部门、泊位周边单位和居民的意见建议，并将方案草案在门户网站和泊位路段所在居民委员会、村民委员会公示，公示时间不得少于二十个工作日。区人民政府应当在征集意见建议结束后二十个工作日内，将征集意见建议情况、意见建议采纳情况在门户网站向社会公布。
区交通运输行政主管部门可以根据道路施工、市政建设、交通治理、交通管制、交通状况变化等情况临时调整或者取消道路停车泊位，并及时向社会公布。
工作日数余量 · 「二十个工作日内」
-/
def check_bf1f06d0e7b9_22 := remaining .workday 20
theorem rule_bf1f06d0e7b9_22 (used : Nat) :
    (∃ r : Int, check_bf1f06d0e7b9_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_bf1f06d0e7b9_22 .workday 19, check_bf1f06d0e7b9_22 .workday 20, check_bf1f06d0e7b9_22 .workday 21, check_bf1f06d0e7b9_22 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文
第二十九条　违反本条例第五条第一款规定，未按照规定将停车泊位信息接入本市停车信息管理系统的，由交通运输行政主管部门责令限期改正，逾期不改正的，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_bf1f06d0e7b9_29 := inBand 200000 500000
theorem rule_bf1f06d0e7b9_29 (fen : Nat) :
    check_bf1f06d0e7b9_29 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_bf1f06d0e7b9_29 199999, check_bf1f06d0e7b9_29 200000, check_bf1f06d0e7b9_29 500000, check_bf1f06d0e7b9_29 500001) =
    (false, true, true, false) := by decide

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文
第三十条　公共停车场、专用停车场违反本条例第十一条第一项至第三项规定，或者临时停车场违反本条例第十一条第一项、第三项规定的，由交通运输行政主管部门责令限期改正，逾期不改正的，处五千元以上三万元以下罚款。
违反本条例第十一条第四项规定，未按照规定设置安全技术防范系统，并保障其安全运行的，由公安机关给予警告，并责令限期改正，逾期不改正的，对单位处五千元以上三万元以下罚款；造成严重后果的，对单位处三万元以上十万元以下罚款，对单位直接负责的主管人员和其他直接责任人员处五千元以上一万元以下罚款。
违反本条例第十一条第五项规定，未按照规定配建电动汽车充电设施或者预留安装条件的，由工业和信息化行政管理部门责令限期改正，逾期不改正的，处五千元以上三万元以下罚款。
违反本条例第十一条第六项规定，未按照规定设置、标明无障碍停车位的，由交通运输行政主管部门责令限期改正，逾期不改正的，处一万元以上三万元以下罚款。
违反本条例第十一条第七项规定，不符合工程建设消防技术标准要求，或者未按照规定配置并保持消防设施设备正常使用，未保持消防通道、安全出口畅通，未保持消防车登高操作场地正常使用的，由住房城乡建设行政管理部门、消防救援机构依照《中华人民共和国消防法》的有关规定按照各自职权予以处罚。
违反本条例第十一条第八项规定，未按照规定对人民防空工程设施设备进行维护管理，保障其完好且正常使用的，由人民防空行政管理部门依照《中华人民共和国人民防空法》的有关规定予以处罚。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_bf1f06d0e7b9_30 := inBand 3000000 10000000
theorem rule_bf1f06d0e7b9_30 (fen : Nat) :
    check_bf1f06d0e7b9_30 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_bf1f06d0e7b9_30 2999999, check_bf1f06d0e7b9_30 3000000, check_bf1f06d0e7b9_30 10000000, check_bf1f06d0e7b9_30 10000001) =
    (false, true, true, false) := by decide

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文
第三十一条　违反本条例第十五条规定，未按照规定办理备案手续、隐瞒有关情况或者提供虚假材料取得备案回执的，由交通运输行政主管部门责令限期改正，逾期不改正的，处二千元以上五千元以下罚款；已经取得备案回执的，由原备案机关公告撤销。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_bf1f06d0e7b9_31 := inBand 200000 500000
theorem rule_bf1f06d0e7b9_31 (fen : Nat) :
    check_bf1f06d0e7b9_31 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_bf1f06d0e7b9_31 199999, check_bf1f06d0e7b9_31 200000, check_bf1f06d0e7b9_31 500000, check_bf1f06d0e7b9_31 500001) =
    (false, true, true, false) := by decide

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文
第三十二条　违反本条例第十六条第一项至第七项规定的，由交通运输行政主管部门责令限期改正，逾期不改正的，处二千元以上五千元以下罚款。
违反本条例第十六条第八项规定，未按照规定开具发票的，由税务部门依照《中华人民共和国发票管理办法》的有关规定予以处罚。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_bf1f06d0e7b9_32 := inBand 200000 500000
theorem rule_bf1f06d0e7b9_32 (fen : Nat) :
    check_bf1f06d0e7b9_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_bf1f06d0e7b9_32 199999, check_bf1f06d0e7b9_32 200000, check_bf1f06d0e7b9_32 500000, check_bf1f06d0e7b9_32 500001) =
    (false, true, true, false) := by decide

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文
第三十六条　违反本条例第二十七条第一款第一项、第三项、第四项、第五项规定的，由公安机关交通管理部门依照《中华人民共和国道路交通安全法》、《广东省道路交通安全条例》的有关规定予以处罚；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
违反本条例第二十七条第二款规定，擅自划设或者撤除道路停车泊位的，由公安机关交通管理部门责令改正，对个人处五千元罚款，对单位处二万元罚款，有违法所得的，没收违法所得；在道路停车泊位内设置障碍妨碍他人停车的，由交通运输行政主管部门责令改正，可以处二百元以上二千元以下罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_bf1f06d0e7b9_36 := inBand 20000 200000
theorem rule_bf1f06d0e7b9_36 (fen : Nat) :
    check_bf1f06d0e7b9_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_bf1f06d0e7b9_36 19999, check_bf1f06d0e7b9_36 20000, check_bf1f06d0e7b9_36 200000, check_bf1f06d0e7b9_36 200001) =
    (false, true, true, false) := by decide

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文
第三十九条　本条例自2026年2月1日起施行。
施行日 · 「本条例自2026年2月1日起施行。」
-/
def check_bf1f06d0e7b9_39 := reached 20260201
theorem rule_bf1f06d0e7b9_39 (d : Nat) (h : check_bf1f06d0e7b9_39 d) (later : Nat) (le : d ≤ later) :
    check_bf1f06d0e7b9_39 later := reached_later h le
example : ¬ check_bf1f06d0e7b9_39 20260131 ∧ check_bf1f06d0e7b9_39 20260201 := by
  unfold check_bf1f06d0e7b9_39 reached
  decide

/- 《广州市公共休闲场地安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce70e73a52ee0
原文
第八条　本规定自2024年1月1日起施行。
施行日 · 「本规定自2024年1月1日起施行。」
-/
def check_30aecd2efb42_8 := reached 20240101
theorem rule_30aecd2efb42_8 (d : Nat) (h : check_30aecd2efb42_8 d) (later : Nat) (le : d ≤ later) :
    check_30aecd2efb42_8 later := reached_later h le
example : ¬ check_30aecd2efb42_8 20231231 ∧ check_30aecd2efb42_8 20240101 := by
  unfold check_30aecd2efb42_8 reached
  decide

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文
第五十五条　违反本条例第二十一条规定，国内外自然人、法人或者其他组织未经批准擅自拆除公共图书馆（室）或者改变其使用功能、用途，或者未按规定原址重建或者迁建公共图书馆（室）的，由文化执法机构责令限期改正，并可以处以十万元以上五十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_c0555304d246_55 := inBand 10000000 50000000
theorem rule_c0555304d246_55 (fen : Nat) :
    check_c0555304d246_55 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_c0555304d246_55 9999999, check_c0555304d246_55 10000000, check_c0555304d246_55 50000000, check_c0555304d246_55 50000001) =
    (false, true, true, false) := by decide

/- 《广州市公共场所外语标识管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e65df1c0e84
原文
第十一条　本规定自2024年2月1日起施行。
施行日 · 「本规定自2024年2月1日起施行。」
-/
def check_6b5e15663763_11 := reached 20240201
theorem rule_6b5e15663763_11 (d : Nat) (h : check_6b5e15663763_11 d) (later : Nat) (le : d ≤ later) :
    check_6b5e15663763_11 later := reached_later h le
example : ¬ check_6b5e15663763_11 20240131 ∧ check_6b5e15663763_11 20240201 := by
  unfold check_6b5e15663763_11 reached
  decide

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文
第十九条　申请参加公共汽车电车线路投标的，应当具备下列条件：
（一）依法注册的企业法人；
（二）有良好的银行资信、财务状况及相应的偿债能力；
（三）有与其经营规模相适应的客运车辆或者相应的车辆购置金；
（四）有合理、可行的线路运营方案；
（五）有客运服务、行车安全等方面的运营管理制度及相应数量的驾驶人员；
（六）法律、法规规定的其他条件。
交通行政主管部门应当按照《中华人民共和国招标投标法》的有关规定确定中标人，并向中标人发出中标通知书。自中标通知书发出之日起三十日内，交通行政主管部门应当向中标人颁发线路经营许可证件，并与其签订线路经营协议。线路的经营期限每期不得超过八年。
市人民政府可以根据本条第一款所列条件制定具体的实施规定。
日数余量 · 「自中标通知书发出之日起三十日内」
-/
def check_ac70a1a9a5c4_19 := remaining .day 30
theorem rule_ac70a1a9a5c4_19 (used : Nat) :
    (∃ r : Int, check_ac70a1a9a5c4_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ac70a1a9a5c4_19 .day 29, check_ac70a1a9a5c4_19 .day 30, check_ac70a1a9a5c4_19 .day 31, check_ac70a1a9a5c4_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文
第二十三条　公共汽车电车线路经营者在经营期限内要求暂停或者终止线路经营的，应当提前六十日向交通行政主管部门提出申请，交通行政主管部门自受理申请之日起二十日内作出是否准予暂停或者终止线路经营的决定。公共汽车电车线路经营者未经批准不得擅自暂停或者终止线路经营。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_ac70a1a9a5c4_23 := remaining .day 20
theorem rule_ac70a1a9a5c4_23 (used : Nat) :
    (∃ r : Int, check_ac70a1a9a5c4_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_ac70a1a9a5c4_23 .day 19, check_ac70a1a9a5c4_23 .day 20, check_ac70a1a9a5c4_23 .day 21, check_ac70a1a9a5c4_23 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文
第二十六条　申请车辆运营证的公共汽车电车线路经营者，应当向交通行政主管部门提交下列文件：
（一）申请书；
（二）第二十五条规定条件的相关资料或者证明。
交通行政主管部门应当自受理申请之日起十五日内，对符合第二十五条规定条件的车辆，向公共汽车电车线路经营者核发车辆运营证；对不符合规定条件的车辆，应当以书面形式说明不予核发车辆运营证的理由。
日数余量 · 「自受理申请之日起十五日内」
-/
def check_ac70a1a9a5c4_26 := remaining .day 15
theorem rule_ac70a1a9a5c4_26 (used : Nat) :
    (∃ r : Int, check_ac70a1a9a5c4_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ac70a1a9a5c4_26 .day 14, check_ac70a1a9a5c4_26 .day 15, check_ac70a1a9a5c4_26 .day 16, check_ac70a1a9a5c4_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文
第二十九条　有下列情形之一的，交通行政主管部门可以要求公共汽车电车线路经营者承担政府指令性任务，公共汽车电车线路经营者应当服从交通行政主管部门的统一调度、指挥：
（一）举行全市性重大社会活动；
（二）抢险救灾；
（三）其他需要紧急疏运的情形。
任一情形 · 「有下列情形之一的，交通行政主管部门可以要求公共汽车电车线路经营者承担政府指令性任务，公共汽车电车线路经营者应当服从交通行政主管部门的统一调度、指挥：」
-/
def check_ac70a1a9a5c4_29 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ac70a1a9a5c4_29 (x1 x2 x3 : Bool) :
    check_ac70a1a9a5c4_29 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ac70a1a9a5c4_29, and_assoc]
example : (check_ac70a1a9a5c4_29 false false false, check_ac70a1a9a5c4_29 false false true, check_ac70a1a9a5c4_29 true false false) =
    (false, true, true) := by decide

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文
第四十五条　任何单位和个人不得有下列行为：
（一）擅自设置、调整、拆除、占用或者损坏客运服务设施；
（二）在电车架线杆、馈线范围内修建建筑物、构筑物或者堆放、悬挂物品；
（三）覆盖、涂改公共汽车电车站牌、标志牌或者客运交通标志；
（四）在中途站范围内停放非公共汽车电车车辆、设置摊点、摆放物品等；
（五）其他影响客运服务设施正常使用的行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_ac70a1a9a5c4_45 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ac70a1a9a5c4_45 (x1 x2 x3 x4 x5 : Bool) :
    check_ac70a1a9a5c4_45 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ac70a1a9a5c4_45, and_assoc]
example : (check_ac70a1a9a5c4_45 false false false false false, check_ac70a1a9a5c4_45 false false false false true, check_ac70a1a9a5c4_45 true false false false false) =
    (false, true, true) := by decide

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文
第五十五条　公共汽车电车线路经营者有下列行为之一的，由交通行政主管部门责令限期改正，处以三万元以上十万元以下罚款；逾期未改正的，吊销线路经营许可和车辆运营证：
（一）违反本条例第二十二条第二款规定，取得线路经营许可后，将线路经营权违法转让的；
（二）违反本条例第二十三条规定，擅自暂停、终止线路运营的。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_ac70a1a9a5c4_55 := inBand 3000000 10000000
theorem rule_ac70a1a9a5c4_55 (fen : Nat) :
    check_ac70a1a9a5c4_55 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_ac70a1a9a5c4_55 2999999, check_ac70a1a9a5c4_55 3000000, check_ac70a1a9a5c4_55 10000000, check_ac70a1a9a5c4_55 10000001) =
    (false, true, true, false) := by decide

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文
第五十六条　交通行政主管部门检查核实公共汽车电车线路经营者不具备本条例第十九条规定条件的，应当责令公共汽车电车线路经营者限期改正；逾期未改正的，吊销线路经营许可，吊销车辆运营证。
交通行政主管部门检查核实公共汽车电车车辆不具备本条例第二十五条规定条件的，责令公共汽车电车线路经营者限期改正；逾期未改正，对违反本条例第二十五条第一款第一项、第二项、第三项规定的，吊销车辆运营证，对违反本条例第二十五条第一款第四项规定的，处以三千元以上五千元以下罚款。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_ac70a1a9a5c4_56 := inBand 300000 500000
theorem rule_ac70a1a9a5c4_56 (fen : Nat) :
    check_ac70a1a9a5c4_56 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_ac70a1a9a5c4_56 299999, check_ac70a1a9a5c4_56 300000, check_ac70a1a9a5c4_56 500000, check_ac70a1a9a5c4_56 500001) =
    (false, true, true, false) := by decide

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文
第五十七条　违反本条例规定，未取得线路经营许可、车辆运营证从事公共汽车电车经营的，由交通行政主管部门责令停止经营，没收违法所得，处以三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_ac70a1a9a5c4_57 := inBand 3000000 10000000
theorem rule_ac70a1a9a5c4_57 (fen : Nat) :
    check_ac70a1a9a5c4_57 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_ac70a1a9a5c4_57 2999999, check_ac70a1a9a5c4_57 3000000, check_ac70a1a9a5c4_57 10000000, check_ac70a1a9a5c4_57 10000001) =
    (false, true, true, false) := by decide

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文
第五十八条　违反本条例第二十九条规定，公共汽车电车线路经营者不服从交通行政主管部门统一调度、指挥的，由市交通行政主管部门责令改正；拒不改正的，处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_ac70a1a9a5c4_58 := inBand 500000 1000000
theorem rule_ac70a1a9a5c4_58 (fen : Nat) :
    check_ac70a1a9a5c4_58 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_ac70a1a9a5c4_58 499999, check_ac70a1a9a5c4_58 500000, check_ac70a1a9a5c4_58 1000000, check_ac70a1a9a5c4_58 1000001) =
    (false, true, true, false) := by decide

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文
第五十九条　违反本条例第三十一条、第三十二条、第三十九条、第四十七条规定，由交通行政主管部门按照下列规定给予公共汽车电车线路经营者行政处罚：
（一）涂改、出租、出借或者转让车辆运营证的，责令改正，没收违法所得，处以一万元以上三万元以下的罚款；情节严重的，吊销车辆运营证；
（二）擅自改变线路、站点运营，拒载、中途逐客、滞留车站候客，不按照核定票价标准收费，不按照规定使用公共交通电子收费、智能调度、空调等设备的，处以二千元以上五千元以下罚款；
（三）不按照规定安排乘客免费转乘或者退回车费的，处以五百元以上一千元以下罚款；
（四）不按照国家有关规定维修、保养和检测运营车辆的，责令停止运营，暂扣车辆运营证，并按违规车辆每辆处以一万元以上三万元以下罚款；逾期未改正的，吊销车辆运营证；
（五）拒绝交通行政主管部门的监督检查，情节严重或者造成严重后果的，处以一千元以上三千元以下罚款；
（六）不受理投诉或者不按规定填报运营统计报表的，责令限期改正；拒不改正的，处以五百元以上一千元以下罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_ac70a1a9a5c4_59 := inBand 1000000 3000000
theorem rule_ac70a1a9a5c4_59 (fen : Nat) :
    check_ac70a1a9a5c4_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_ac70a1a9a5c4_59 999999, check_ac70a1a9a5c4_59 1000000, check_ac70a1a9a5c4_59 3000000, check_ac70a1a9a5c4_59 3000001) =
    (false, true, true, false) := by decide

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文
第六十一条　违反本条例第四十五条第一项规定，擅自设置、调整、拆除、占用或者损坏客运服务设施的，由交通行政主管部门责令限期改正，处以三千元以上五千元以下罚款。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_ac70a1a9a5c4_61 := inBand 300000 500000
theorem rule_ac70a1a9a5c4_61 (fen : Nat) :
    check_ac70a1a9a5c4_61 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_ac70a1a9a5c4_61 299999, check_ac70a1a9a5c4_61 300000, check_ac70a1a9a5c4_61 500000, check_ac70a1a9a5c4_61 500001) =
    (false, true, true, false) := by decide

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文
第四十三条　园林行政主管部门以及公园管理机构应当建立监督机制，向社会公布受理投诉、举报的电话，接受社会公众和新闻媒体的监督。园林行政主管部门接到投诉、举报后应当及时调查处理，并在受理之日起十五日内将处理情况书面答复投诉、举报人。公园管理机构接到投诉、举报后应当及时调查，对属于公园管理机构职权范围的，依法进行处理；对不属于公园管理机构职权范围的，及时移交相关行政管理部门处理，并配合做好处理工作。
日数余量 · 「十五日内」
-/
def check_7f49e8eb3eca_43 := remaining .day 15
theorem rule_7f49e8eb3eca_43 (used : Nat) :
    (∃ r : Int, check_7f49e8eb3eca_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7f49e8eb3eca_43 .day 14, check_7f49e8eb3eca_43 .day 15, check_7f49e8eb3eca_43 .day 16, check_7f49e8eb3eca_43 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文
第四十八条　政府管理的公园违反本条例第十五条和第十七条规定，已建成公园的绿地面积比例未达到规定标准仍新建、扩建各类建（构）筑物，或者建设与公园功能无关的建（构）筑物、商业设施和其他设施的，由园林行政主管部门责令改正，没收违法所得，并对建设单位处以十万元以上三十万元以下罚款；构成违法建设的，由城市管理综合执法机关按照《广州市违法建设查处条例》的规定予以处理。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_7f49e8eb3eca_48 := inBand 10000000 30000000
theorem rule_7f49e8eb3eca_48 (fen : Nat) :
    check_7f49e8eb3eca_48 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_7f49e8eb3eca_48 9999999, check_7f49e8eb3eca_48 10000000, check_7f49e8eb3eca_48 30000000, check_7f49e8eb3eca_48 30000001) =
    (false, true, true, false) := by decide

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文
第四十九条　违反本条例第十九条规定，公园内设置水、电、燃气、通信等管线和其他市政设施，不符合公园景观和相关安全规范要求的，由园林行政主管部门责令限期改正；逾期不改正的，处以三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_7f49e8eb3eca_49 := inBand 3000000 10000000
theorem rule_7f49e8eb3eca_49 (fen : Nat) :
    check_7f49e8eb3eca_49 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_7f49e8eb3eca_49 2999999, check_7f49e8eb3eca_49 3000000, check_7f49e8eb3eca_49 10000000, check_7f49e8eb3eca_49 10000001) =
    (false, true, true, false) := by decide

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文
第五十条　违反本条例第二十条规定，儿童公园和游乐公园内新建、改建大型游乐设施不符合有关技术、安全标准和规定的，由市场监督管理部门按照《中华人民共和国特种设备安全法》等相关规定予以处罚；在其他公园新建、改建大型游乐设施，或者在历史名园和纪念性公园设置游乐设施的，由园林行政主管部门责令限期拆除，没收违法所得，并处以三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_7f49e8eb3eca_50 := inBand 3000000 10000000
theorem rule_7f49e8eb3eca_50 (fen : Nat) :
    check_7f49e8eb3eca_50 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_7f49e8eb3eca_50 2999999, check_7f49e8eb3eca_50 3000000, check_7f49e8eb3eca_50 10000000, check_7f49e8eb3eca_50 10000001) =
    (false, true, true, false) := by decide

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文
第五十四条　违反本条例第三十三条规定，利用公园场地或者设施临时举办展览、宣传、演出、影视剧拍摄、商业摄影等活动，有下列情形之一的，按照以下规定处理：
（一）破坏公园设施或者景观的，由园林行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期不恢复原状或者不采取其他补救措施的，处以一千元以上五千元以下罚款；造成损失的，依法予以赔偿；
（二）违反安全管理许可等有关规定的，由公安机关按照《大型群众性活动安全管理条例》的有关规定予以处罚。
租用政府管理的公园场地或者设施开展营利性活动的，由园林行政主管部门责令停止违法行为，没收违法所得，对承租人处以三万元以上十万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_7f49e8eb3eca_54 := inBand 100000 500000
theorem rule_7f49e8eb3eca_54 (fen : Nat) :
    check_7f49e8eb3eca_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_7f49e8eb3eca_54 99999, check_7f49e8eb3eca_54 100000, check_7f49e8eb3eca_54 500000, check_7f49e8eb3eca_54 500001) =
    (false, true, true, false) := by decide

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文
第五十五条　违反本条例第三十四条和第三十五条规定，有下列情形之一的，按照以下规定处理：
（一）在非健身、娱乐活动区域和距离噪声敏感建筑物五十米以内的区域开展使用乐器、音响器材的活动和歌唱等产生较大音量的活动，或者在纪念性公园的主要纪念区域开展健身、娱乐活动的，由园林行政主管部门给予警告；属于集体活动的，对活动的组织者或者乐器、音响器材的携带者可以并处二百元以上一千元以下罚款；属于个人活动的，对个人可以并处五十元以上二百元以下罚款；
（二）每日十三时至十五时和二十二时至次日八时，在公园内开展使用乐器、音响器材的活动和歌唱等产生较大音量的活动的，由园林行政主管部门给予警告；属于集体活动的，对活动的组织者或者乐器、音响器材的携带者，可以并处二百元以上一千元以下罚款；属于个人活动的，对个人可以并处五十元以上二百元以下罚款；
（三）在公园内使用高音广播喇叭和广播宣传车的，由公安机关给予警告；可以并处二百元以上一千元以下罚款；
（四）违反规定的音量限值开展健身、娱乐等活动的，由公安机关给予警告；属于集体活动的，对活动的组织者或者乐器、音响器材的携带者，可以并处二百元以上一千元以下罚款；属于个人活动的，对个人可以并处二百元以上一千元以下罚款。
任一情形 · 「违反本条例第三十四条和第三十五条规定，有下列情形之一的，按照以下规定处理：」
-/
def check_7f49e8eb3eca_55 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7f49e8eb3eca_55 (x1 x2 x3 x4 : Bool) :
    check_7f49e8eb3eca_55 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7f49e8eb3eca_55, and_assoc]
example : (check_7f49e8eb3eca_55 false false false false, check_7f49e8eb3eca_55 false false false true, check_7f49e8eb3eca_55 true false false false) =
    (false, true, true) := by decide

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文
第五十六条　违反本条例第三十六条规定，不符合规定的车辆进入公园，或者进入公园的车辆不按规定行驶和停放的，由园林行政主管部门对车辆驾驶人给予警告，责令改正；拒不改正的，处以二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_7f49e8eb3eca_56 := inBand 20000 100000
theorem rule_7f49e8eb3eca_56 (fen : Nat) :
    check_7f49e8eb3eca_56 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_7f49e8eb3eca_56 19999, check_7f49e8eb3eca_56 20000, check_7f49e8eb3eca_56 100000, check_7f49e8eb3eca_56 100001) =
    (false, true, true, false) := by decide

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文
第五十八条　违反本条例第四十二条规定，游人有下列行为之一的，由园林行政主管部门给予警告，责令改正；拒不改正的，按照以下规定予以处罚；构成违反治安管理行为的，由公安机关按照《中华人民共和国治安管理处罚法》的有关规定予以处罚：
（一）不遵守公园管理规定，妨碍公园管理活动；破坏公园环境卫生，随地吐痰、便溺，乱扔果皮、纸屑、烟蒂、口香糖及其他物品；破坏公园休憩环境，大声喧哗妨碍他人游憩；露宿或者在非开放时间进园，在非指定区域游泳、垂钓、营火、烧烤、投喂动物等以及乱涂写、乱刻画；未经公园管理机构允许，放生动物或者种植园外植物的，处以十元以上五十元以下罚款；
（二）破坏公园游览秩序，携带危险品入园，在禁烟区或者禁火区吸烟、使用明火，擅自散发宣传品、贩卖物品、圈占场地；损坏公园设施设备，损毁花草树木，捕捉或者伤害动物的，处以五十元以上二百元以下罚款。
罚款区间 · 「十元以上五十元以下罚款」
-/
def check_7f49e8eb3eca_58 := inBand 1000 5000
theorem rule_7f49e8eb3eca_58 (fen : Nat) :
    check_7f49e8eb3eca_58 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_7f49e8eb3eca_58 999, check_7f49e8eb3eca_58 1000, check_7f49e8eb3eca_58 5000, check_7f49e8eb3eca_58 5001) =
    (false, true, true, false) := by decide

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文
第六条　对于违法养犬行为，任何单位和个人有权进行劝阻、举报和投诉。
公安机关应当公布受理举报、投诉的电话、信箱、电子邮箱，接到举报、投诉后应当登记，及时处理，并在十个工作日内将处理情况告知举报人、投诉人。
工作日数余量 · 「十个工作日内」
-/
def check_c559b71113f0_6 := remaining .workday 10
theorem rule_c559b71113f0_6 (used : Nat) :
    (∃ r : Int, check_c559b71113f0_6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_c559b71113f0_6 .workday 9, check_c559b71113f0_6 .workday 10, check_c559b71113f0_6 .workday 11, check_c559b71113f0_6 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文
第十三条　申请养犬登记的单位，应当符合下列条件：
（一）能够独立承担法律责任；
（二）有看护财物、展览、表演等合理用途；
（三）有健全的养犬管理制度；
（四）有专人管养犬只；
（五）有犬笼、犬舍、围墙等圈养设施。
全部条件 · 「申请养犬登记的单位，应当符合下列条件：」
-/
def check_c559b71113f0_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_c559b71113f0_13 (x1 x2 x3 x4 x5 : Bool) :
    check_c559b71113f0_13 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_c559b71113f0_13, and_assoc]
example : (check_c559b71113f0_13 true true true true true, check_c559b71113f0_13 true true true true false, check_c559b71113f0_13 false true true true true) =
    (true, false, false) := by decide

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文
第十四条　申请养犬登记的个人，应当符合下列条件：
（一）有完全民事行为能力；
（二）有独立的居所。
全部条件 · 「申请养犬登记的个人，应当符合下列条件：」
-/
def check_c559b71113f0_14 (x1 x2 : Bool) : Bool := x1 && x2
theorem rule_c559b71113f0_14 (x1 x2 : Bool) :
    check_c559b71113f0_14 x1 x2 = true ↔ x1 = true ∧ x2 = true := by
  simp [check_c559b71113f0_14]
example : (check_c559b71113f0_14 true true, check_c559b71113f0_14 true false, check_c559b71113f0_14 false true) =
    (true, false, false) := by decide

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文
第十六条　区公安机关应当在收到养犬申请之日起十五个工作日内进行审查，作出是否准予登记的决定。符合条件的，应当予以登记，并发放《养犬登记证》和犬牌，为犬只植入电子身份标识；不符合条件的，不予登记，并书面说明理由，告知申请人三日内将犬只自行处置或者送到犬只留验场所。
工作日数余量 · 「十五个工作日内」
-/
def check_c559b71113f0_16 := remaining .workday 15
theorem rule_c559b71113f0_16 (used : Nat) :
    (∃ r : Int, check_c559b71113f0_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_c559b71113f0_16 .workday 14, check_c559b71113f0_16 .workday 15, check_c559b71113f0_16 .workday 16, check_c559b71113f0_16 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文
第十九条　《养犬登记证》登记的养犬人因出国定居、死亡等原因需要变更为家庭其他成员，或者养犬人居所发生变更的，养犬人应当自变更事实发生之日起十五日内，持《养犬登记证》以及相关证明材料到居所所在地的公安派出所申请办理养犬登记变更手续。
日数余量 · 「自变更事实发生之日起十五日内」
-/
def check_c559b71113f0_19 := remaining .day 15
theorem rule_c559b71113f0_19 (used : Nat) :
    (∃ r : Int, check_c559b71113f0_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c559b71113f0_19 .day 14, check_c559b71113f0_19 .day 15, check_c559b71113f0_19 .day 16, check_c559b71113f0_19 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文
第二十条　发生下列情形之一的，养犬人应当在十五日内到居所所在地的公安派出所申请办理养犬登记注销手续：
（一）已经登记的犬只死亡的；
（二）养犬人放弃饲养已经登记的犬只，将犬只按照第三十四条的规定自行妥善处置或者送到犬只留验场所的。
日数余量 · 「十五日内」
-/
def check_c559b71113f0_20 := remaining .day 15
theorem rule_c559b71113f0_20 (used : Nat) :
    (∃ r : Int, check_c559b71113f0_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c559b71113f0_20 .day 14, check_c559b71113f0_20 .day 15, check_c559b71113f0_20 .day 16, check_c559b71113f0_20 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文
第二十一条　犬只免疫证明由市畜牧兽医行政管理部门统一印制，《养犬登记证》、犬牌、犬只的电子身份标识由市公安机关统一印制或者设置。
禁止伪造、变造或者买卖犬只免疫证明、《养犬登记证》、犬牌和犬只电子身份标识。禁止买卖或者使用伪造、变造的犬只免疫证明、《养犬登记证》、犬牌和犬只电子身份标识。
《养犬登记证》、犬牌、犬只的电子身份标识损毁或者遗失的，养犬人应当自损毁或者遗失之日起十五日内申请换发、补发或者补植。
日数余量 · 「自损毁或者遗失之日起十五日内」
-/
def check_c559b71113f0_21 := remaining .day 15
theorem rule_c559b71113f0_21 (used : Nat) :
    (∃ r : Int, check_c559b71113f0_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c559b71113f0_21 .day 14, check_c559b71113f0_21 .day 15, check_c559b71113f0_21 .day 16, check_c559b71113f0_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文
第三十二条　住宅小区内不得开设犬只销售、养殖、培训、展览、表演等经营场所。
开设犬只销售、养殖、诊疗、培训、展览、表演等经营场所的，经营者应当自开展经营之日起十五日内向所在地的区公安机关备案；举办犬只展览、表演等活动的，组织者应当在活动开始七日前向活动所在地的区公安机关备案。
进行犬只销售、养殖、诊疗、培训、展览、表演等活动的，犬只和经营场所应当符合《中华人民共和国动物防疫法》、《广东省动物防疫条例》规定的防疫条件，依法应当办理相关许可、登记、证明的，按照法律、法规的规定办理。
日数余量 · 「自开展经营之日起十五日内」
-/
def check_c559b71113f0_32 := remaining .day 15
theorem rule_c559b71113f0_32 (used : Nat) :
    (∃ r : Int, check_c559b71113f0_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c559b71113f0_32 .day 14, check_c559b71113f0_32 .day 15, check_c559b71113f0_32 .day 16, check_c559b71113f0_32 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文
第四十二条　违反本条例第九条规定，在严格管理区内饲养、销售、繁殖危险犬，或者在一般管理区内未对危险犬实行圈养的，由公安机关没收犬只，对单位并处每只犬五千元罚款，对个人并处每只犬二千元罚款。
违反本条例第九条规定，在一般管理区内饲养危险犬未设置醒目警示标志的，或者违反规定携带危险犬外出的，由公安机关责令改正，可以对单位处每只犬二千元以上五千元以下罚款，对个人处每只犬五百元以上一千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_c559b71113f0_42 := inBand 200000 500000
theorem rule_c559b71113f0_42 (fen : Nat) :
    check_c559b71113f0_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_c559b71113f0_42 199999, check_c559b71113f0_42 200000, check_c559b71113f0_42 500000, check_c559b71113f0_42 500001) =
    (false, true, true, false) := by decide

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文
第四十九条　违反本条例第二十一条第三款规定，未申请补植犬只的电子身份标识的，由公安机关责令限期改正；逾期不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_c559b71113f0_49 := inBand 20000 50000
theorem rule_c559b71113f0_49 (fen : Nat) :
    check_c559b71113f0_49 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_c559b71113f0_49 19999, check_c559b71113f0_49 20000, check_c559b71113f0_49 50000, check_c559b71113f0_49 50001) =
    (false, true, true, false) := by decide

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文
第五十条　违反本条例第二十三条规定，虐待犬只的，可以由公安机关没收犬只，吊销《养犬登记证》，收回犬牌。
违反本条例第二十三条规定，遗弃犬只的，由公安机关责令领回犬只或者将犬只送到犬只留验场所；拒不领回犬只或者拒不将犬只送到犬只留验场所的，处每只犬一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_c559b71113f0_50 := inBand 100000 200000
theorem rule_c559b71113f0_50 (fen : Nat) :
    check_c559b71113f0_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_c559b71113f0_50 99999, check_c559b71113f0_50 100000, check_c559b71113f0_50 200000, check_c559b71113f0_50 200001) =
    (false, true, true, false) := by decide

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文
第五十一条　违反本条例第二十四条、第二十五条、第二十六条规定，携带犬只进入犬只禁入区域的，由公安机关责令改正，可以处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_c559b71113f0_51 := inBand 5000 20000
theorem rule_c559b71113f0_51 (fen : Nat) :
    check_c559b71113f0_51 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_c559b71113f0_51 4999, check_c559b71113f0_51 5000, check_c559b71113f0_51 20000, check_c559b71113f0_51 20001) =
    (false, true, true, false) := by decide

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文
第五十三条　违反本条例第二十九条第一款第一、二、三、四、六项或者第二款规定的，由公安机关责令改正；拒不改正的，对单位处一千元以上二千元以下罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_c559b71113f0_53 := inBand 100000 200000
theorem rule_c559b71113f0_53 (fen : Nat) :
    check_c559b71113f0_53 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_c559b71113f0_53 99999, check_c559b71113f0_53 100000, check_c559b71113f0_53 200000, check_c559b71113f0_53 200001) =
    (false, true, true, false) := by decide

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文
第五十四条　有下列行为之一的，由城市管理综合执法部门按照《广州市市容环境卫生管理规定》的有关规定处理：
（一）违反本条例第二十九条第一款第五项规定，对犬只的粪便未即时清理的；
（二）违反本条例第三十八条第一款规定，随意抛弃犬只尸体的。
任一情形 · 「有下列行为之一的，由城市管理综合执法部门按照《广州市市容环境卫生管理规定》的有关规定处理：」
-/
def check_c559b71113f0_54 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_c559b71113f0_54 (x1 x2 : Bool) :
    check_c559b71113f0_54 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_c559b71113f0_54]
example : (check_c559b71113f0_54 false false, check_c559b71113f0_54 false true, check_c559b71113f0_54 true false) =
    (false, true, true) := by decide

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文
第五十五条　违反本条例第三十条规定，未送伤人犬只到犬只留验场所的，由公安机关责令改正；拒不改正的，由公安机关将伤人犬只送到犬只留验场所，处一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_c559b71113f0_55 := inBand 100000 200000
theorem rule_c559b71113f0_55 (fen : Nat) :
    check_c559b71113f0_55 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_c559b71113f0_55 99999, check_c559b71113f0_55 100000, check_c559b71113f0_55 200000, check_c559b71113f0_55 200001) =
    (false, true, true, false) := by decide

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文
第五十六条　违反本条例第三十一条规定，占用道路、桥梁、人行天桥、地下通道等公共场所饲养、经营犬只的，由城市管理综合执法部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_c559b71113f0_56 := inBand 5000 20000
theorem rule_c559b71113f0_56 (fen : Nat) :
    check_c559b71113f0_56 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_c559b71113f0_56 4999, check_c559b71113f0_56 5000, check_c559b71113f0_56 20000, check_c559b71113f0_56 20001) =
    (false, true, true, false) := by decide

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文
第五十八条　违反本条例第三十八条第一款规定，设置坟墓埋葬犬只尸体的，由城市管理综合执法部门责令改正，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_c559b71113f0_58 := inBand 100000 300000
theorem rule_c559b71113f0_58 (fen : Nat) :
    check_c559b71113f0_58 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_c559b71113f0_58 99999, check_c559b71113f0_58 100000, check_c559b71113f0_58 300000, check_c559b71113f0_58 300001) =
    (false, true, true, false) := by decide

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文
第四十六条　养老服务从业人员不得有下列行为：
（一）歧视、侮辱、虐待、遗弃老年人；
（二）偷盗、骗取、强行索要或者故意损毁老年人的财物；
（三）泄露在服务活动中知悉的老年人及相关人员的个人信息和隐私；
（四）其他违反法律、法规、公序良俗和职业道德的行为。
禁止行为 · 「养老服务从业人员不得有下列行为：」
-/
def check_9082bdd79955_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9082bdd79955_46 (x1 x2 x3 x4 : Bool) :
    check_9082bdd79955_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9082bdd79955_46, and_assoc]
example : (check_9082bdd79955_46 false false false false, check_9082bdd79955_46 false false false true, check_9082bdd79955_46 true false false false) =
    (false, true, true) := by decide

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文
第七十七条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_9082bdd79955_77 := reached 20211001
theorem rule_9082bdd79955_77 (d : Nat) (h : check_9082bdd79955_77 d) (later : Nat) (le : d ≤ later) :
    check_9082bdd79955_77 later := reached_later h le
example : ¬ check_9082bdd79955_77 20210930 ∧ check_9082bdd79955_77 20211001 := by
  unfold check_9082bdd79955_77 reached
  decide

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文
第二十五条　劳动关系争议经调停，双方达成一致意见的，调停员应当指导双方签订集体合同或者调停协议书。
经调停，争议双方无法达成一致意见的，调停员可以终止调停。
调停员应当在调停活动结束之日起五日内向三方协商会议办公室提交调停报告。调停报告应当印发争议双方。
日数余量 · 「五日内」
-/
def check_a711f98c7327_25 := remaining .day 5
theorem rule_a711f98c7327_25 (used : Nat) :
    (∃ r : Int, check_a711f98c7327_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_a711f98c7327_25 .day 4, check_a711f98c7327_25 .day 5, check_a711f98c7327_25 .day 6, check_a711f98c7327_25 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文
第十二条　市人民政府应当组织各区人民政府开展历史文化遗产的普查工作。区人民政府应当将在普查中发现并经专家论证认为具有保护价值的历史文化资源确定为预先保护对象。
任何单位和个人发现具有保护价值的历史文化资源，可以通过政务服务便民热线等途径提出申请或者建议。区人民政府应当在十五日内核实或者组织专家进行论证，具有保护价值的，应当确定为预先保护对象。
区人民政府应当对辖区内的预先保护对象实施预先保护，在确定为预先保护对象之日起五日内向其所有权人、使用人或者代管人发出预先保护通知，并在当地村民委员会、居民委员会的公示栏上公告，当地镇人民政府或者街道办事处应当派员到现场开展日常巡查和保护。预先保护期内按照拟推荐保护对象对应类别的相关管理要求执行。
被确定为预先保护对象的，由保护对象主管部门在预先保护通知发出之日起一年内按照规定开展认定工作。预先保护对象超过一年未被认定为保护对象的，预先保护决定自行失效。因预先保护对有关单位或者个人的合法权益造成损失的，区人民政府应当给予补偿。
日数余量 · 「十五日内」
-/
def check_f9130055c8cc_12 := remaining .day 15
theorem rule_f9130055c8cc_12 (used : Nat) :
    (∃ r : Int, check_f9130055c8cc_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f9130055c8cc_12 .day 14, check_f9130055c8cc_12 .day 15, check_f9130055c8cc_12 .day 16, check_f9130055c8cc_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文
第十五条　保护规划按照下列规定编制并报请批准：
（一）市人民政府组织编制历史文化名城保护规划，经市人民代表大会常务委员会审议后，报省人民政府批准。
（二）市人民政府组织编制历史文化街区保护规划，并按照国家、省、市有关规定报请批准。
（三）区人民政府组织编制辖区内的历史文化名镇保护规划、历史文化名村保护规划，经市人民政府审查同意后，报省人民政府批准。
（四）市规划和自然资源部门组织编制历史建筑保护规划和历史风貌区保护规划，报市人民政府批准。
（五）区人民政府组织编制传统村落保护发展规划，并按照国家、省、市有关规定报请批准。
（六）其他保护对象的保护规划编制审批要求按照法律、法规和保护对象主管部门的相关规定执行。
保护规划草案应当依法公示，并采取论证会、听证会等方式征求有关部门、专家和公众的意见，公示时间不得少于三十日，完成征求意见后提请历史文化名城保护委员会审议。保护规划应当自批准之日起三十日内，在政府网站和主要新闻媒体上公布。
日数余量 · 「自批准之日起三十日内」
-/
def check_f9130055c8cc_15 := remaining .day 30
theorem rule_f9130055c8cc_15 (used : Nat) :
    (∃ r : Int, check_f9130055c8cc_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f9130055c8cc_15 .day 29, check_f9130055c8cc_15 .day 30, check_f9130055c8cc_15 .day 31, check_f9130055c8cc_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文
第二十七条　有下列情形之一的，规划和自然资源部门应当在建设用地规划许可证或者规划条件的附图、附件中载明保护要求，并在当事人申请不动产登记时在不动产登记簿中予以注明：
（一）建筑物、构筑物在历史文化名镇、历史文化名村、历史文化街区、历史风貌区、传统村落、不可移动文物、历史建筑等保护对象的核心保护范围或者建设控制地带内；
（二）建筑物、构筑物已被认定为保护对象。
任一情形 · 「有下列情形之一的，规划和自然资源部门应当在建设用地规划许可证或者规划条件的附图、附件中载明保护要求，并在当事人申请不动产登记时在不动产登记簿中予以注明：」
-/
def check_f9130055c8cc_27 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_f9130055c8cc_27 (x1 x2 : Bool) :
    check_f9130055c8cc_27 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_f9130055c8cc_27]
example : (check_f9130055c8cc_27 false false, check_f9130055c8cc_27 false true, check_f9130055c8cc_27 true false) =
    (false, true, true) := by decide

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文
第五十七条　历史建筑保护责任人未按照本条例第二十三条第一项或者第四项规定履行保护责任，对历史建筑构成破坏性影响的，城市管理综合执法部门应当责令其限期履行保护责任；逾期不履行的，城市管理综合执法部门可以委托他人代为履行，费用由保护责任人承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款。
历史建筑保护责任人未按照本条例第二十三条第二项规定保障历史建筑结构使用安全，发现险情时未及时采取排险措施，对历史建筑构成破坏性影响的，由住房城乡建设部门按照本条第一款的规定进行处罚。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_f9130055c8cc_57 := inBand 5000000 10000000
theorem rule_f9130055c8cc_57 (fen : Nat) :
    check_f9130055c8cc_57 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f9130055c8cc_57 4999999, check_f9130055c8cc_57 5000000, check_f9130055c8cc_57 10000000, check_f9130055c8cc_57 10000001) =
    (false, true, true, false) := by decide

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文
第六十一条　违反本条例第二十九条第一款第四项规定，设置户外广告、招牌、雨棚、空调、连廊、雕塑、环境卫生设施等外部设施或进行装饰与历史风貌不协调的，由城市管理综合执法部门责令限期改正或者恢复原状，造成严重后果的，对单位并处五万元以上十万元以下罚款，对个人并处一万元以上五万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f9130055c8cc_61 := inBand 5000000 10000000
theorem rule_f9130055c8cc_61 (fen : Nat) :
    check_f9130055c8cc_61 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f9130055c8cc_61 4999999, check_f9130055c8cc_61 5000000, check_f9130055c8cc_61 10000000, check_f9130055c8cc_61 10000001) =
    (false, true, true, false) := by decide

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文
第六十二条　违反本条例第三十条、第三十一条规定有下列行为之一的，按下列规定处理：
（一）进行开山、采石、开矿等破坏传统格局和历史风貌活动的，由城市管理综合执法部门、镇人民政府按照有关法律、法规予以处罚；
（二）占用园林绿地的，由林业园林部门按照有关法律、法规的规定予以处罚；
（三）占用河湖水系的，由水务部门按照有关法律、法规的规定予以处罚；
（四）占用道路的，由交通运输部门或者城市管理综合执法部门按照有关法律、法规的规定予以处罚；
（五）在历史建筑上刻划、涂污的，由城市管理综合执法部门按照有关法律、法规的规定予以处罚；
（六）在历史建筑内堆放易燃、易爆和腐蚀性的物品的，由公安部门按照有关法律、法规的规定予以处罚；
（七）搭建或者占地违章搭建建筑物、构筑物的，由城市管理综合执法部门、镇人民政府按照有关法律、法规的规定予以处罚；
（八）擅自拆改院墙、改变建筑内部或者外部结构、造型或者风格的，由城市管理综合执法部门、镇人民政府按照有关法律、法规的规定予以处罚；
（九）实施损坏建筑主体承重结构或者其他危害建筑安全的行为，由住房城乡建设部门按照有关法律、法规的规定予以处罚；
（十）对保护对象造成破坏性影响的其他活动的，由城市管理综合执法部门、镇人民政府按照有关法律、法规的规定予以处罚。
任一情形 · 「违反本条例第三十条、第三十一条规定有下列行为之一的，按下列规定处理：」
-/
def check_f9130055c8cc_62 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_f9130055c8cc_62 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_f9130055c8cc_62 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_f9130055c8cc_62, and_assoc]
example : (check_f9130055c8cc_62 false false false false false false false false false false, check_f9130055c8cc_62 false false false false false false false false false true, check_f9130055c8cc_62 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文
第六十三条　违反本条例第二十三条第一款第三项、第三十七条第二款、第三十九条规定，未按照规定履行修缮义务，对历史建筑构成破坏性影响的，由城市管理综合执法部门责令改正，限期恢复原状或者采取其他补救措施；逾期不恢复原状或者不采取其他补救措施的，城市管理综合执法部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下罚款，对个人并处一万元以上五万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f9130055c8cc_63 := inBand 5000000 10000000
theorem rule_f9130055c8cc_63 (fen : Nat) :
    check_f9130055c8cc_63 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f9130055c8cc_63 4999999, check_f9130055c8cc_63 5000000, check_f9130055c8cc_63 10000000, check_f9130055c8cc_63 10000001) =
    (false, true, true, false) := by decide

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文
第六十五条　违反本条例第四十一条规定，损坏或者擅自迁移、拆除历史建筑的，由城市管理综合执法部门责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期不恢复原状或者不采取其他补救措施的，城市管理综合执法部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处二十万元以上五十万元以下罚款，对个人并处十万元以上二十万元以下罚款。
城市管理综合执法部门对前款规定的违法行为是否应当责令限期恢复原状，可以书面征求规划和自然资源部门的意见，规划和自然资源部门应当自收到征求意见之日起三十日内书面回复意见。
限期恢复原状的，当事人应当按照处理决定和经审定的复建方案规定的时限内完成，并经城市管理综合执法部门会同规划和自然资源、文化广电旅游、住房城乡建设等部门予以核实。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_f9130055c8cc_65 := inBand 20000000 50000000
theorem rule_f9130055c8cc_65 (fen : Nat) :
    check_f9130055c8cc_65 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_f9130055c8cc_65 19999999, check_f9130055c8cc_65 20000000, check_f9130055c8cc_65 50000000, check_f9130055c8cc_65 50000001) =
    (false, true, true, false) := by decide

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文
第六十六条　违反本条例第二十六条规定，擅自设置、移动、涂改或者损毁保护标志的，由城市管理综合执法部门责令限期改正，逾期不改正的，对单位处以一万元以上五万元以下的罚款，对个人处以一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f9130055c8cc_66 := inBand 1000000 5000000
theorem rule_f9130055c8cc_66 (fen : Nat) :
    check_f9130055c8cc_66 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f9130055c8cc_66 999999, check_f9130055c8cc_66 1000000, check_f9130055c8cc_66 5000000, check_f9130055c8cc_66 5000001) =
    (false, true, true, false) := by decide

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文
第六十七条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_f9130055c8cc_67 := reached 20240101
theorem rule_f9130055c8cc_67 (d : Nat) (h : check_f9130055c8cc_67 d) (later : Nat) (le : d ≤ later) :
    check_f9130055c8cc_67 later := reached_later h le
example : ¬ check_f9130055c8cc_67 20231231 ∧ check_f9130055c8cc_67 20240101 := by
  unfold check_f9130055c8cc_67 reached
  decide

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文
第二十五条　餐饮服务经营者违反本条例第十一条第一款第二项、第六项规定，未张贴、摆放反餐饮浪费标识标牌或者拒绝提供打包服务的，由市场监督管理部门责令限期改正，给予警告；拒不改正的，处以一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_dda2d2695802_25 := inBand 10000 100000
theorem rule_dda2d2695802_25 (fen : Nat) :
    check_dda2d2695802_25 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_dda2d2695802_25 9999, check_dda2d2695802_25 10000, check_dda2d2695802_25 100000, check_dda2d2695802_25 100001) =
    (false, true, true, false) := by decide

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文
第二十六条　餐饮服务经营者违反本条例第十一条第一款第五项规定，误导、诱导消费者过量点餐的，由市场监督管理部门责令限期改正，给予警告；拒不改正的，处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_dda2d2695802_26 := inBand 100000 1000000
theorem rule_dda2d2695802_26 (fen : Nat) :
    check_dda2d2695802_26 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_dda2d2695802_26 99999, check_dda2d2695802_26 100000, check_dda2d2695802_26 1000000, check_dda2d2695802_26 1000001) =
    (false, true, true, false) := by decide

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文
第二十七条　餐饮服务经营者违反本条例第十一条第一款第七项规定，设置最低消费额的，由市场监督管理部门责令限期改正，给予警告；拒不改正的，处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_dda2d2695802_27 := inBand 100000 1000000
theorem rule_dda2d2695802_27 (fen : Nat) :
    check_dda2d2695802_27 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_dda2d2695802_27 99999, check_dda2d2695802_27 100000, check_dda2d2695802_27 1000000, check_dda2d2695802_27 1000001) =
    (false, true, true, false) := by decide

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文
第三十一条　本条例自2020年12月15日起施行。
施行日 · 「本条例自2020年12月15日起施行。」
-/
def check_dda2d2695802_31 := reached 20201215
theorem rule_dda2d2695802_31 (d : Nat) (h : check_dda2d2695802_31 d) (later : Nat) (le : d ≤ later) :
    check_dda2d2695802_31 later := reached_later h le
example : ¬ check_dda2d2695802_31 20201214 ∧ check_dda2d2695802_31 20201215 := by
  unfold check_dda2d2695802_31 reached
  decide

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文
第十三条　因上级国土空间规划变更提出修改要求的，或者因国家重大战略调整、重大项目建设、行政区划调整等需要修改市级总体规划的，市人民政府经原批准机关同意后，按照本条例第十二条第一款规定的程序进行修改。
有下列情形之一需要修改区级总体规划的，区人民政府经市人民政府同意后，由区人民政府按照本条例第十二条第二款规定的程序进行修改：
（一）上级国土空间规划发生变更；
（二）行政区划调整；
（三）国家重大战略调整；
（四）省级以上人民政府批准的重大项目建设；
（五）经国土空间规划城市体检评估需要修改总体规划；
（六）符合国家、省有关规定或者市人民政府认为需要修改总体规划的其他情形。
任一情形 · 「有下列情形之一需要修改区级总体规划的，区人民政府经市人民政府同意后，由区人民政府按照本条例第十二条第二款规定的程序进行修改：」
-/
def check_394abda6a156_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_394abda6a156_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_394abda6a156_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_394abda6a156_13, and_assoc]
example : (check_394abda6a156_13 false false false false false false, check_394abda6a156_13 false false false false false true, check_394abda6a156_13 true false false false false false) =
    (false, true, true) := by decide

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文
第二十四条　有下列情形之一的，组织编制机关按照本条例第二十三条规定的编制、审批程序修改专项规划：
（一）所依据的有关国土空间规划发生变更需要修改的；
（二）因行政区划调整需要修改的；
（三）因国家重大战略调整、重大项目建设需要修改的；
（四）特定领域、特定区域、特定功能发生变化需要修改的。
任一情形 · 「有下列情形之一的，组织编制机关按照本条例第二十三条规定的编制、审批程序修改专项规划：」
-/
def check_394abda6a156_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_394abda6a156_24 (x1 x2 x3 x4 : Bool) :
    check_394abda6a156_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_394abda6a156_24, and_assoc]
example : (check_394abda6a156_24 false false false false, check_394abda6a156_24 false false false true, check_394abda6a156_24 true false false false) =
    (false, true, true) := by decide

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文
第六十八条　本市建立贯穿规划制定、实施、监督、治理全过程的公众参与制度，采取公示、展览、问卷调查、座谈会、听证会等多种方式推动公众参与。
国土空间规划组织编制机关、许可审批机关可以通过线上、线下等方式开展宣传讲解，为社会公众学习规划知识、查询有关信息，参与规划制定、实施、监督、治理提供便利。
国土空间规划组织编制机关、许可审批机关应当及时处理公众意见，并在处理结束后七个工作日内将处理情况向提出意见的单位和个人反馈。
工作日数余量 · 「七个工作日内」
-/
def check_394abda6a156_68 := remaining .workday 7
theorem rule_394abda6a156_68 (used : Nat) :
    (∃ r : Int, check_394abda6a156_68 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_394abda6a156_68 .workday 6, check_394abda6a156_68 .workday 7, check_394abda6a156_68 .workday 8, check_394abda6a156_68 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文
第六十九条　市规划和自然资源行政主管部门应当建立国土空间规划监督投诉举报管理平台，向社会公布国土空间违法行为投诉举报电话、信箱和电子邮箱。接到投诉举报后，市规划和自然资源行政主管部门应当依法登记，及时跟进调查处理，投诉举报属于其他部门职责的，应当及时转送相关部门。
有明确投诉、举报人的，市规划和自然资源行政主管部门应当在受理投诉、举报后十个工作日内将处理情况书面告知投诉、举报人，处理结束后七日内将处理结果书面告知投诉、举报人。
对查证属实的严重违法行为举报，可以给予举报人适当奖励。
工作日数余量 · 「十个工作日内」
-/
def check_394abda6a156_69 := remaining .workday 10
theorem rule_394abda6a156_69 (used : Nat) :
    (∃ r : Int, check_394abda6a156_69 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_394abda6a156_69 .workday 9, check_394abda6a156_69 .workday 10, check_394abda6a156_69 .workday 11, check_394abda6a156_69 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文
第七条　有下列情形之一的，相关主体可以申请地名更名：
（一）因行政区划调整需要变更行政区划名称；
（二）因地名指称的地理实体属性、范围、外部环境等发生变化需要更名；
（三）因所有权人提出申请需要变更建筑物、住宅区名称；
（四）其他法律、法规规定的情形。
任一情形 · 「有下列情形之一的，相关主体可以申请地名更名：」
-/
def check_0bddd17f4d7f_7 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0bddd17f4d7f_7 (x1 x2 x3 x4 : Bool) :
    check_0bddd17f4d7f_7 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0bddd17f4d7f_7, and_assoc]
example : (check_0bddd17f4d7f_7 false false false false, check_0bddd17f4d7f_7 false false false true, check_0bddd17f4d7f_7 true false false false) =
    (false, true, true) := by decide

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文
第三十九条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_b0f3d1000090_39 := reached 20240501
theorem rule_b0f3d1000090_39 (d : Nat) (h : check_b0f3d1000090_39 d) (later : Nat) (le : d ≤ later) :
    check_b0f3d1000090_39 later := reached_later h le
example : ¬ check_b0f3d1000090_39 20240430 ∧ check_b0f3d1000090_39 20240501 := by
  unfold check_b0f3d1000090_39 reached
  decide

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文
第十七条　城市管理综合执法机关应当建立和完善举报制度，向社会公布统一受理举报的电话、信箱、电子邮箱。城市管理综合执法机关收到举报应当登记并及时核实处理，对不属于本机关职责范围的，应当告知举报人向相关行政机关举报或者在七日内移送相关行政机关处理。
城市管理综合执法机关应当为举报人保密。有明确举报人的，应当在受理举报之日起六十日内将处理意见书面告知举报人。
城市管理综合执法机关对相关行政机关移送的行政执法案件，应当及时登记、核实处理并书面反馈处理意见。
日数余量 · 「六十日内」
-/
def check_cc21165aaf13_17 := remaining .day 60
theorem rule_cc21165aaf13_17 (used : Nat) :
    (∃ r : Int, check_cc21165aaf13_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_cc21165aaf13_17 .day 59, check_cc21165aaf13_17 .day 60, check_cc21165aaf13_17 .day 61, check_cc21165aaf13_17 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文
第二十一条　对先行登记保存的证据，城市管理综合执法机关应当在七日内作出处理决定，逾期不作出处理决定的，先行登记保存措施自动解除。
日数余量 · 「七日内」
-/
def check_cc21165aaf13_21 := remaining .day 7
theorem rule_cc21165aaf13_21 (used : Nat) :
    (∃ r : Int, check_cc21165aaf13_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_cc21165aaf13_21 .day 6, check_cc21165aaf13_21 .day 7, check_cc21165aaf13_21 .day 8, check_cc21165aaf13_21 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文
第二十六条　城市管理综合执法机关实施第十八条、第二十条和第二十四条规定的行为时，当事人拒绝签名、盖章或者不在现场的，应当由无利害关系的见证人签名、盖章见证或者由公证机构进行现场公证；见证人拒绝签名、盖章或者无见证人的，城市管理综合执法人员应当注明情况。
城市管理综合执法机关实施第二十条和第二十四条规定的行为时，当事人拒绝接受清单、查封决定书、扣押决定书或者不在现场的，城市管理综合执法机关应当在七日内邮寄送达、留置送达或者在其网站和公告栏公告送达。城市管理综合执法机关应当向社会公布其网址和公告栏地址。
日数余量 · 「七日内」
-/
def check_cc21165aaf13_26 := remaining .day 7
theorem rule_cc21165aaf13_26 (used : Nat) :
    (∃ r : Int, check_cc21165aaf13_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_cc21165aaf13_26 .day 6, check_cc21165aaf13_26 .day 7, check_cc21165aaf13_26 .day 8, check_cc21165aaf13_26 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文
第二十八条　先行登记保存、查封、扣押措施已被解除或者自动解除的，城市管理综合执法机关应当在解除之日起三日内通知当事人领回工具和其他物品；无法通知的，应当在城市管理综合执法机关的网站和公告栏公告。通知或者公告领回的期限届满，当事人未领回的，城市管理综合执法机关应当及时发布招领公告，当事人应当在发布招领公告之日起六十日内领回。因逾期未领回所造成的损失，由当事人自行承担。
日数余量 · 「三日内」
-/
def check_cc21165aaf13_28 := remaining .day 3
theorem rule_cc21165aaf13_28 (used : Nat) :
    (∃ r : Int, check_cc21165aaf13_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_cc21165aaf13_28 .day 2, check_cc21165aaf13_28 .day 3, check_cc21165aaf13_28 .day 4, check_cc21165aaf13_28 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文
第三十九条　城市管理综合执法机关应当将职责范围、执法依据、执法程序、处罚标准以及监督电话等对外公开，接受社会监督。
公民、法人和其他组织发现城市管理综合执法人员在执法中有不当或者违法行为的，有权向其所在单位、上级行政机关或者监察机关检举、控告，接到检举、控告的机关应当及时核实处理，并在六十日内反馈处理意见。
日数余量 · 「六十日内」
-/
def check_cc21165aaf13_39 := remaining .day 60
theorem rule_cc21165aaf13_39 (used : Nat) :
    (∃ r : Int, check_cc21165aaf13_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_cc21165aaf13_39 .day 59, check_cc21165aaf13_39 .day 60, check_cc21165aaf13_39 .day 61, check_cc21165aaf13_39 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文
第八条　城市轨道交通建设使用地面以下空间的，不受其上方土地使用权的限制，但不得损害已设立的物权。因城市轨道交通建设下穿、上跨或者邻近江河湖海、铁路、道路、管线、加油加气站、不可移动文物和历史建筑、学校等需要征求意见的，由城市轨道交通经营单位书面提出，相关部门、权属人和运营管理单位应当在收到征求意见之日起十个工作日内与城市轨道交通经营单位协商，协助提出实施方案。
在城市轨道交通工程建设期间，城市轨道交通经营单位和作业单位应当对城市轨道交通沿线已有建（构）筑物进行调查、记录和动态监测，采取措施防止和减少对上方和周边建（构）筑物以及其他设施的不利影响。造成损害的，城市轨道交通经营单位和作业单位应当依法承担法律责任。
工作日数余量 · 「十个工作日内」
-/
def check_bd6d64d17615_8 := remaining .workday 10
theorem rule_bd6d64d17615_8 (used : Nat) :
    (∃ r : Int, check_bd6d64d17615_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_bd6d64d17615_8 .workday 9, check_bd6d64d17615_8 .workday 10, check_bd6d64d17615_8 .workday 11, check_bd6d64d17615_8 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文
第十三条　在城市轨道交通控制保护区内进行下列活动的，有关部门依照法律、法规实施行政许可时，应当书面征求城市轨道交通经营单位的意见。城市轨道交通经营单位应当自收到征求意见之日起十五日内给予书面答复：
（一）建造、拆卸建（构）筑物；
（二）取土、地面堆载、钻探作业、基坑开挖、爆破、桩基础施工、顶进、灌浆、锚杆作业；
（三）修建塘堰、开挖河道水渠、采石挖砂、打井取水；
（四）敷设管线或者设置跨线等架空作业；
（五）在过江隧道段疏浚河道；
（六）其他可能危害城市轨道交通设施的作业。
在城市轨道交通控制保护区内进行本条第一款所列活动不需要有关部门行政许可的，作业单位或者个人应当在施工前书面告知城市轨道交通经营单位。
日数余量 · 「自收到征求意见之日起十五日内」
-/
def check_bd6d64d17615_13 := remaining .day 15
theorem rule_bd6d64d17615_13 (used : Nat) :
    (∃ r : Int, check_bd6d64d17615_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_bd6d64d17615_13 .day 14, check_bd6d64d17615_13 .day 15, check_bd6d64d17615_13 .day 16, check_bd6d64d17615_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文
第二十六条　禁止下列危害城市轨道交通安全的行为：
（一）擅自操作有警示标志的按钮、开关装置，非紧急状态下动用紧急或者安全装置；
（二）损坏或者擅自移动、遮盖安全消防警示标志、疏散导向标志、测量设施以及安全防护设备；
（三）在城市轨道交通车站出入口五米范围内停放车辆、乱设摊点等，妨碍乘客通行和救援疏散；
（四）在通风口、车站出入口五十米范围内存放有毒、有害、易燃、易爆、放射性和腐蚀性等物品；
（五）损坏轨道、隧道、车站、车辆、电缆、机电设备、路基、护坡、排水沟、护栏、护网、护篱等设施；
（六）在城市轨道交通地面线路或者高架线路轨道两侧修建妨碍行车瞭望的建（构）筑物或者种植妨碍行车瞭望的树木；
（七）在城市轨道交通地面线路或者高架桥线路轨道两侧各一百米范围内升放风筝、气球等低空飘浮物体和无人机等低空飞行器；
（八）在轨道上放置、丢弃障碍物，向城市轨道交通列车、维修工程车等设施投掷物品；
（九）在城市轨道交通的地面线路轨道上擅自铺设平交道口、平交人行道；
（十）在城市轨道交通过江隧道控制保护区内的水域抛锚、拖锚；
（十一）擅自开展临近有轨电车线路的起重作业，且影响范围与地面以及高架线路结构外边线六米内范围重叠；
（十二）其他危害城市轨道交通安全的行为。
禁止行为 · 「禁止下列危害城市轨道交通安全的行为：」
-/
def check_bd6d64d17615_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_bd6d64d17615_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_bd6d64d17615_26 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_bd6d64d17615_26, and_assoc]
example : (check_bd6d64d17615_26 false false false false false false false false false false false false, check_bd6d64d17615_26 false false false false false false false false false false false true, check_bd6d64d17615_26 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文
第三十六条　城市轨道交通经营单位违反本条例规定，有下列行为之一，由市交通运输行政主管部门责令限期改正；逾期未改正的，处五千元以上三万元以下罚款，并可对其主要负责人处一万元以下罚款：
（一）违反本条例第十七条第一项规定，未向社会公布运营服务质量承诺，或者未定期报告履行承诺情况的；
（二）违反本条例第十七条第二项规定，未做好城市轨道交通设施设备的检查维护的；
（三）违反本条例第十七条第五项规定，未保持出入口、通道畅通，或者未按规定设置各类指引、警示标志的；
（四）违反本条例第十七条第六项规定，未按规定公布首末班车行车时间、列车运行状况提示、换乘指示，或者列车因故延误、调整首末班车行车时间未及时告示的；
（五）违反本条例第二十三条规定，未按规定处理乘客投诉的；
（六）违反本条例第二十四条第四项规定，未采取有关技术保护和监测措施，或者未进行有关评估、检查、评价的；
（七）违反本条例第二十七条、第二十八条规定，未及时排除故障，尽快恢复运营或者采取相应的组织疏散、换乘、限制客流等措施的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_bd6d64d17615_36 := inBand 500000 3000000
theorem rule_bd6d64d17615_36 (fen : Nat) :
    check_bd6d64d17615_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_bd6d64d17615_36 499999, check_bd6d64d17615_36 500000, check_bd6d64d17615_36 3000000, check_bd6d64d17615_36 3000001) =
    (false, true, true, false) := by decide

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文
第三十七条　违反本条例第十四条规定，在城市轨道交通控制保护区内施工，有下列行为之一的，由市交通运输行政主管部门责令限期改正，对单位处一万元以上三万元以下罚款，对个人处一千元罚款；逾期未改正的，对单位处三万元以上十万元以下罚款，对个人处一千元以上一万元以下罚款；造成安全事故的，依法承担法律责任：
（一）拒绝城市轨道交通经营单位进入施工现场查看的；
（二）拒不停止作业或者不采取安全保护或者应急措施的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_bd6d64d17615_37 := inBand 1000000 3000000
theorem rule_bd6d64d17615_37 (fen : Nat) :
    check_bd6d64d17615_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_bd6d64d17615_37 999999, check_bd6d64d17615_37 1000000, check_bd6d64d17615_37 3000000, check_bd6d64d17615_37 3000001) =
    (false, true, true, false) := by decide

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文
第三十九条　违反本条例第二十二条规定，影响城市轨道交通公共场所容貌和环境卫生的，由城市轨道交通经营单位责令改正，采取补救措施，并可按下列规定予以罚款：
（一）违反该条第一项规定擅自堆放杂物、摆设摊档、派发印刷品的，处五十元以上二百元以下罚款；
（二）违反该条第二项规定随地吐痰，便溺，吐口香糖，乱扔果皮、纸屑等废弃物的，处一百元以上五百元以下罚款；
（三）违反该条第三项规定刻画、涂写，擅自张贴、悬挂物品的，处二百元以上五百元以下罚款；
（四）违反该条第四项规定携带宠物、家禽等动物乘车的，处五十元以上二百元以下罚款；
（五）违反该条第五项规定吸烟（含电子烟）的，处五十元罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_bd6d64d17615_39 := inBand 10000 50000
theorem rule_bd6d64d17615_39 (fen : Nat) :
    check_bd6d64d17615_39 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_bd6d64d17615_39 9999, check_bd6d64d17615_39 10000, check_bd6d64d17615_39 50000, check_bd6d64d17615_39 50001) =
    (false, true, true, false) := by decide

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文
第四十条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_bd6d64d17615_40 := reached 20240101
theorem rule_bd6d64d17615_40 (d : Nat) (h : check_bd6d64d17615_40 d) (later : Nat) (le : d ≤ later) :
    check_bd6d64d17615_40 later := reached_later h le
example : ¬ check_bd6d64d17615_40 20231231 ∧ check_bd6d64d17615_40 20240101 := by
  unfold check_bd6d64d17615_40 reached
  decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文
第十二条　有下列情形之一，申请房地产登记的，由权利人申请：
（一）以划拨或者出让方式取得土地使用权的初始登记；
（二）新建房屋的初始登记；
（三）继承或者遗赠；
（四）经登记的房地产权终止；
（五）因人民政府已经发生法律效力的土地使用权争议处理决定而取得房地产权利；
（六）因人民法院、仲裁机构已经发生法律效力的判决、裁定、裁决或者调解而取得房地产权利；
（七）有本办法第三十一条所列变更登记的情形之一；
（八）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一，申请房地产登记的，由权利人申请：」
-/
def check_05334fdfe300_12 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_05334fdfe300_12 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_05334fdfe300_12 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_05334fdfe300_12, and_assoc]
example : (check_05334fdfe300_12 false false false false false false false false, check_05334fdfe300_12 false false false false false false false true, check_05334fdfe300_12 true false false false false false false false) =
    (false, true, true) := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文
第十七条　自然资源行政主管部门在审核阶段发现申请人提交的申请登记材料不齐备或者不符合法定形式的，应当一次性书面告知申请人补正；认为申请登记的房地产的有关情况需要进一步证明的，可以实地查看。
申请人应当在书面补正通知送达之日起十日内补正申请登记材料。逾期未补正的，房地产行政主管部门应当作出不予登记决定。申请人补正申请登记材料的期间不计入登记期限。
日数余量 · 「十日内」
-/
def check_05334fdfe300_17 := remaining .day 10
theorem rule_05334fdfe300_17 (used : Nat) :
    (∃ r : Int, check_05334fdfe300_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_05334fdfe300_17 .day 9, check_05334fdfe300_17 .day 10, check_05334fdfe300_17 .day 11, check_05334fdfe300_17 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文
第二十一条　有下列情形之一的，有关国家机关应当提供已经发生法律效力的文件，由自然资源行政主管部门予以登记：
（一）司法机关、行政机关依法查封或者以其他形式限制房地产权利的；
（二）行政机关依法作出征收集体所有土地、批准建设用地、房屋拆迁许可、商品房预售许可等与房地产权利有关的决定的。
任一情形 · 「有下列情形之一的，有关国家机关应当提供已经发生法律效力的文件，由自然资源行政主管部门予以登记：」
-/
def check_05334fdfe300_21 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_05334fdfe300_21 (x1 x2 : Bool) :
    check_05334fdfe300_21 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_05334fdfe300_21]
example : (check_05334fdfe300_21 false false, check_05334fdfe300_21 false true, check_05334fdfe300_21 true false) =
    (false, true, true) := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文
第二十二条　有下列情形之一的，自然资源行政主管部门应当出具房地产权利的相关证明：
（一）自然人死亡，其权利承受人申请证明死者享有的房地产权利的；
（二）法人或者其他组织终止，其权利承受人申请证明已终止的法人或者其他组织享有的房地产权利的；
（三）房地产灭失，原房地产权利人申请证明原房地产权利的；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，自然资源行政主管部门应当出具房地产权利的相关证明：」
-/
def check_05334fdfe300_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_05334fdfe300_22 (x1 x2 x3 x4 : Bool) :
    check_05334fdfe300_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_05334fdfe300_22, and_assoc]
example : (check_05334fdfe300_22 false false false false, check_05334fdfe300_22 false false false true, check_05334fdfe300_22 true false false false) =
    (false, true, true) := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文
第二十四条　房地产权证书破损的，权利人提交以下文件，可以申请换证：
（一）申请书；
（二）身份证明；
（三）房地产权证书；
（四）房地产测绘附图。
自然资源行政主管部门应当自受理申请之日起十五日内完成审核，准予换证的，应当将有关事项记载于房地产登记簿，收回原房地产权证书，发给新的房地产权证书。
日数余量 · 「自然资源行政主管部门应当自受理申请之日起十五日内」
-/
def check_05334fdfe300_24 := remaining .day 15
theorem rule_05334fdfe300_24 (used : Nat) :
    (∃ r : Int, check_05334fdfe300_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_05334fdfe300_24 .day 14, check_05334fdfe300_24 .day 15, check_05334fdfe300_24 .day 16, check_05334fdfe300_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文
第二十五条　房地产权证书灭失的，权利人可以申请补发。申请补发房地产权证书的，权利人应当向自然资源行政主管部门报失，并在房地产行政主管部门门户网站刊登灭失声明。
权利人申请补发房地产权证书的，应当提交下列材料：
（一）申请书；
（二）身份证明；
（三）灭失声明；
（四）房地产测绘附图。
申请补发房地产权证书，在自然资源行政主管部门门户网站刊登灭失声明十五个工作日后，自然资源行政主管部门应当在十五日内完成审核，将有关事项记载于房地产登记簿，补发房地产权证书。
日数余量 · 「十五日内」
-/
def check_05334fdfe300_25 := remaining .day 15
theorem rule_05334fdfe300_25 (used : Nat) :
    (∃ r : Int, check_05334fdfe300_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_05334fdfe300_25 .day 14, check_05334fdfe300_25 .day 15, check_05334fdfe300_25 .day 16, check_05334fdfe300_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文
第二十七条　房地产开发经营企业应当自新建商品房屋通过建设工程规划条件核实之日起九十日内，提交下列材料，申请首次登记，办理《房地产权权属证明书》：
（一）申请书；
（二）申请人身份证明；
（三）土地权属来源证明；
（四）建设工程规划条件核实材料；
（五）房屋测量成果报告；
（六）房屋门牌证明。
新建非商品房屋，由权利人提交前款规定的材料，申请首次登记。
日数余量 · 「自新建商品房屋通过建设工程规划条件核实之日起九十日内」
-/
def check_05334fdfe300_27 := remaining .day 90
theorem rule_05334fdfe300_27 (used : Nat) :
    (∃ r : Int, check_05334fdfe300_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_05334fdfe300_27 .day 89, check_05334fdfe300_27 .day 90, check_05334fdfe300_27 .day 91, check_05334fdfe300_27 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文
第二十八条　自然资源行政主管部门办理首次登记，应当自受理申请之日起三十个工作日内完成审核，核准登记的，应当将有关事项记载于房地产登记簿，发给房地产权证书。
在新建商品房核准首次登记前，市房屋行政主管部门不得取消对商品房预售款的监管。
工作日数余量 · 「自受理申请之日起三十个工作日内」
-/
def check_05334fdfe300_28 := remaining .workday 30
theorem rule_05334fdfe300_28 (used : Nat) :
    (∃ r : Int, check_05334fdfe300_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_05334fdfe300_28 .workday 29, check_05334fdfe300_28 .workday 30, check_05334fdfe300_28 .workday 31, check_05334fdfe300_28 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文
第二十九条　经登记的房地产有下列情形之一的，由当事人在有关法律文件生效或者事实发生后申请转移登记：
（一）买卖；
（二）交换；
（三）赠与；
（四）继承、遗赠；
（五）其他应当办理房地产权属转移登记的情形。
房地产开发经营企业销售商品房的，应当与买受人在房地产买卖合同生效之日起三十日内或者双方约定的期限内申请办理转移登记。
日数余量 · 「三十日内」
-/
def check_05334fdfe300_29 := remaining .day 30
theorem rule_05334fdfe300_29 (used : Nat) :
    (∃ r : Int, check_05334fdfe300_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_05334fdfe300_29 .day 29, check_05334fdfe300_29 .day 30, check_05334fdfe300_29 .day 31, check_05334fdfe300_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文
第三十条　申请房地产转移登记，应当提交下列材料：
（一）申请书；
（二）身份证明；
（三）房地产权证书；
（四）证明房地产权属发生转移的文件；
（五）房地产测绘附图；
（六）缴纳有关税费的证明。
自然资源行政主管部门应当自受理申请之日起三十日内完成审核，核准登记的，应当将有关事项记载于房地产登记簿，发给房地产权证书。
日数余量 · 「自然资源行政主管部门应当自受理申请之日起三十日内」
-/
def check_05334fdfe300_30 := remaining .day 30
theorem rule_05334fdfe300_30 (used : Nat) :
    (∃ r : Int, check_05334fdfe300_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_05334fdfe300_30 .day 29, check_05334fdfe300_30 .day 30, check_05334fdfe300_30 .day 31, check_05334fdfe300_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文
第三十一条　经登记的房地产有下列情形之一的，由权利人申请变更登记：
（一）房地产权利人更改姓名或者名称的；
（二）房地产用途发生变化的；
（三）房屋坐落的街道、门牌号或者房屋名称发生变更的；
（四）土地、房屋面积增加或者减少的；
（五）房地产分割、合并的；
（六）房屋结构发生改变的；
（七）其他应当办理房地产变更登记的情形。
任一情形 · 「经登记的房地产有下列情形之一的，由权利人申请变更登记：」
-/
def check_05334fdfe300_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_05334fdfe300_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_05334fdfe300_31 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_05334fdfe300_31, and_assoc]
example : (check_05334fdfe300_31 false false false false false false false, check_05334fdfe300_31 false false false false false false true, check_05334fdfe300_31 true false false false false false false) =
    (false, true, true) := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文
第三十二条　申请房地产变更登记，应当提交下列材料：
（一）申请书；
（二）身份证明；
（三）房地产权证书；
（四）证明发生变更事实的文件。
申请房地产变更登记，除本办法第三十一条第（一）、（二）项规定的情形外，申请人还应当提供房地产测量成果报告。
自然资源行政主管部门应当自受理申请之日起三十日内完成审核，核准登记的，应当将有关事项记载于房地产登记簿，发给房地产权证书。
因城市建设、行政区划调整等政府行为导致第三十一条第（三）项的情形发生，权利人申请变更登记的，自然资源行政主管部门应当免收房地产登记费；权利人向相关政府部门申请出具发生变更事实的证明文件的，相关政府部门应当出具。
日数余量 · 「自然资源行政主管部门应当自受理申请之日起三十日内」
-/
def check_05334fdfe300_32 := remaining .day 30
theorem rule_05334fdfe300_32 (used : Nat) :
    (∃ r : Int, check_05334fdfe300_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_05334fdfe300_32 .day 29, check_05334fdfe300_32 .day 30, check_05334fdfe300_32 .day 31, check_05334fdfe300_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文
第三十三条　房地产权利因房屋灭失、土地使用权消灭等情形终止的，原权利人应当提交下列材料，在事实发生之日起三十日内申请注销登记：
（一）申请书；
（二）身份证明；
（三）原房地产权证书；
（四）相关的合同、协议、证明等文件。
申请注销登记的，自然资源行政主管部门应当自受理申请之日起十五日内完成审核，核准登记的，应当将注销事项记载于房地产登记簿，原房地产权证书作废。
日数余量 · 「三十日内」
-/
def check_05334fdfe300_33 := remaining .day 30
theorem rule_05334fdfe300_33 (used : Nat) :
    (∃ r : Int, check_05334fdfe300_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_05334fdfe300_33 .day 29, check_05334fdfe300_33 .day 30, check_05334fdfe300_33 .day 31, check_05334fdfe300_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文
第三十八条　申请房地产他项权设定、转移、变更或者注销登记的，自然资源行政主管部门应当自受理申请之日起十五日内完成审核。核准设定、转移、变更登记的，应当将有关事项记载于房地产登记簿，发给房地产他项权证；核准注销登记的，应当将有关事项记载于房地产登记簿，并书面通知当事人，原房地产他项权证作废。
日数余量 · 「自然资源行政主管部门应当自受理申请之日起十五日内」
-/
def check_05334fdfe300_38 := remaining .day 15
theorem rule_05334fdfe300_38 (used : Nat) :
    (∃ r : Int, check_05334fdfe300_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_05334fdfe300_38 .day 14, check_05334fdfe300_38 .day 15, check_05334fdfe300_38 .day 16, check_05334fdfe300_38 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文
第四十条　预售人与预购人签订商品房买卖合同后，应当自合同签订之日起三十日内或者在双方约定的期限内提交下列材料，申请预购商品房预告登记：
（一）申请书；
（二）身份证明；
（三）商品房买卖合同。
预购人委托预售人代为申请办理登记的，预售人应当依照前款规定的期限申请办理。
预售人未在规定或者双方约定的期限内与预购人申请预告登记或者未依预购人委托代为申请预告登记的，预购人提交第一款规定的材料，可以单方申请预告登记。
已经预告登记的预购商品房不得重复办理预告登记。
日数余量 · 「自合同签订之日起三十日内」
-/
def check_05334fdfe300_40 := remaining .day 30
theorem rule_05334fdfe300_40 (used : Nat) :
    (∃ r : Int, check_05334fdfe300_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_05334fdfe300_40 .day 29, check_05334fdfe300_40 .day 30, check_05334fdfe300_40 .day 31, check_05334fdfe300_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文
第四十四条　申请预购商品房抵押权预告登记或者预购商品房抵押权转让预告登记的，自然资源行政主管部门应当自受理申请之日起十五日内完成审核，核准登记的，应当将有关事项记载于房地产登记簿，发给预告登记证明书。
日数余量 · 「自然资源行政主管部门应当自受理申请之日起十五日内」
-/
def check_05334fdfe300_44 := remaining .day 15
theorem rule_05334fdfe300_44 (used : Nat) :
    (∃ r : Int, check_05334fdfe300_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_05334fdfe300_44 .day 14, check_05334fdfe300_44 .day 15, check_05334fdfe300_44 .day 16, check_05334fdfe300_44 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文
第四十五条　经预告登记的新建商品房，其所有权初始登记后，预售人和预购人应当自初始登记之日起三十日内或者在双方约定的期限内，依照本办法第三十一条的规定，申请房地产转移登记。
预购人委托预售人代为申请办理登记的，预售人应当依照前款规定的期限申请办理。
预售人未在规定或者双方约定的时间内与预购人申请转移登记或者未依预购人委托代为申请转移登记的，预购人提交下列材料，可以单方申请转移登记：
（一）申请书；
（二）身份证明；
（三）预告登记证明书；
（四）缴清房款的证明；
（五）完税证明。
经预告登记的预购商品房因未通过规划条件核实等原因而未办理初始登记，进而不能办理转移登记的，规划、建设、自然资源、房屋等行政管理部门应当依法及时作出处理。处理后依法已办理初始登记，当事人申请转移登记的，自然资源行政主管部门应当及时办理。
日数余量 · 「自初始登记之日起三十日内」
-/
def check_05334fdfe300_45 := remaining .day 30
theorem rule_05334fdfe300_45 (used : Nat) :
    (∃ r : Int, check_05334fdfe300_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_05334fdfe300_45 .day 29, check_05334fdfe300_45 .day 30, check_05334fdfe300_45 .day 31, check_05334fdfe300_45 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文
第四十七条　权利人认为房地产权证书或者房地产登记簿记载的事项错误的，提交下列材料，可以申请更正登记：
（一）申请书；
（二）身份证明；
（三）证明房地产权证书或者房地产登记簿记载错误的材料。
自然资源行政主管部门应当自受理申请之日起十五日内完成审核。核准更正时，应当将有关事项记载于房地产登记簿。可以在原房地产权证书上进行更正的，在原房地产权证书上更正，不发给新的房地产权证书；不宜在原房地产权证书上更正或者申请人要求发给新的房地产权证书的，收回记载有误的房地产权证书，发给新的房地产权证书。不予更正的，应当书面告知申请人并说明理由。
日数余量 · 「自然资源行政主管部门应当自受理申请之日起十五日内」
-/
def check_05334fdfe300_47 := remaining .day 15
theorem rule_05334fdfe300_47 (used : Nat) :
    (∃ r : Int, check_05334fdfe300_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_05334fdfe300_47 .day 14, check_05334fdfe300_47 .day 15, check_05334fdfe300_47 .day 16, check_05334fdfe300_47 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6
原文
第六条　有下列情形之一的，确认为见义勇为人员：
（一）在国家的、社会的、集体的利益和公民的生命财产受到正在进行的不法侵害时，挺身而出、积极保护或者设法救援的；
（二）协助公安、司法机关追捕脱逃犯或者犯罪嫌疑人，事迹突出的；
（三）在排除治安灾害事故中，不顾个人安危，挺身而出，保护国家的、社会的、集体的利益和公民的生命财产，表现突出的；
（四）其他在维护社会治安秩序和制止犯罪中表现突出的。
任一情形 · 「有下列情形之一的，确认为见义勇为人员：」
-/
def check_c3c0c3cf606d_6 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c3c0c3cf606d_6 (x1 x2 x3 x4 : Bool) :
    check_c3c0c3cf606d_6 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c3c0c3cf606d_6, and_assoc]
example : (check_c3c0c3cf606d_6 false false false false, check_c3c0c3cf606d_6 false false false true, check_c3c0c3cf606d_6 true false false false) =
    (false, true, true) := by decide

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文
第七条　对侵害妇女合法权益的行为，各级妇女联合会可以根据不同情况以书面意见的形式，要求下列单位采取措施维护或者协助维护妇女权益：
（一）被侵害妇女所在单位或者其居住地的居民委员会、村民委员会；
（二）侵权行为人所在单位或者其居住地的居民委员会、村民委员会；
（三）侵权单位的上级主管部门。
有关单位收到妇女联合会的意见后，应当调查处理侵害妇女合法权益的行为，并且在收到意见之日起三十日内将处理情况书面答复妇女联合会。
日数余量 · 「三十日内」
-/
def check_9b8b8c0ce158_7 := remaining .day 30
theorem rule_9b8b8c0ce158_7 (used : Nat) :
    (∃ r : Int, check_9b8b8c0ce158_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9b8b8c0ce158_7 .day 29, check_9b8b8c0ce158_7 .day 30, check_9b8b8c0ce158_7 .day 31, check_9b8b8c0ce158_7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文
第八条　有关行政管理部门对侵害妇女合法权益的行为不依法制止或者查处的，同级妇女联合会可以发出维权意见书要求该行政管理部门依法处理，或者建议同级妇女儿童工作委员会督促该行政管理部门依法履行职责。
有关行政管理部门应当在收到同级妇女联合会的维权意见书或者妇女儿童工作委员会的书面督促意见之日起十五日内依法处理，并且书面回复处理情况。
日数余量 · 「十五日内」
-/
def check_9b8b8c0ce158_8 := remaining .day 15
theorem rule_9b8b8c0ce158_8 (used : Nat) :
    (∃ r : Int, check_9b8b8c0ce158_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9b8b8c0ce158_8 .day 14, check_9b8b8c0ce158_8 .day 15, check_9b8b8c0ce158_8 .day 16, check_9b8b8c0ce158_8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文
第五十七条　学校、校车服务提供者违反本条例第十六条第一、二、五款规定，未对校车进行安全维护，未为校车安装实时监控装置或者使用未取得校车标牌的车辆提供校车服务的，由公安机关交通管理部门依照《校车安全管理条例》有关规定予以处罚。
学校和校车服务提供者违反本条例第十六条第四款规定，未依法按照许可的路线、停靠站点等事项运营校车且未按照规定程序办理变更许可事项的，由许可机关责令改正，处一千元以上两千元以下罚款。
罚款区间 · 「一千元以上两千元以下罚款」
-/
def check_ae4730b3c2da_57 := inBand 100000 200000
theorem rule_ae4730b3c2da_57 (fen : Nat) :
    check_ae4730b3c2da_57 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_ae4730b3c2da_57 99999, check_ae4730b3c2da_57 100000, check_ae4730b3c2da_57 200000, check_ae4730b3c2da_57 200001) =
    (false, true, true, false) := by decide

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文
第六十条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_ae4730b3c2da_60 := reached 20220501
theorem rule_ae4730b3c2da_60 (d : Nat) (h : check_ae4730b3c2da_60 d) (later : Nat) (le : d ≤ later) :
    check_ae4730b3c2da_60 later := reached_later h le
example : ¬ check_ae4730b3c2da_60 20220430 ∧ check_ae4730b3c2da_60 20220501 := by
  unfold check_ae4730b3c2da_60 reached
  decide

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文
第二十六条　生产经营单位应当按照下列规定由具有相应资质的机构进行安全评价：
（一）矿山、金属冶炼、建筑施工安装、城镇燃气企业每三年进行一次评价；
（二）发生人员死亡生产安全事故的生产经营单位，在事故发生之日或者事故抢险结束之日起七日内进行评价，并在三个月内完成评价；
（三）法律、法规对安全评价的其他规定。
生产经营单位应当根据评价结果采取相应的安全防范措施，并报负有安全生产监督管理职责的部门备案。
生产、储存、使用危险化学品的单位，应当按照《危险化学品安全管理条例》的规定进行安全评价。
日数余量 · 「七日内」
-/
def check_bf01e52da037_26 := remaining .day 7
theorem rule_bf01e52da037_26 (used : Nat) :
    (∃ r : Int, check_bf01e52da037_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_bf01e52da037_26 .day 6, check_bf01e52da037_26 .day 7, check_bf01e52da037_26 .day 8, check_bf01e52da037_26 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文
第四十七条　负有安全生产监督管理职责的部门发现生产经营单位有安全生产违法行为的，应当立案查处；对于不属于本部门职责范围的，应当及时书面移交有关主管部门立案查处。
对举报的安全生产违法行为，负有安全生产监督管理职责的部门应当在三日内作出是否立案的决定，并告知举报人；对于不属于本部门职责范围的，应当及时书面移交有关主管部门立案查处，并告知举报人。
负有安全生产监督管理职责的部门应当为举报人保密。
日数余量 · 「三日内」
-/
def check_bf01e52da037_47 := remaining .day 3
theorem rule_bf01e52da037_47 (used : Nat) :
    (∃ r : Int, check_bf01e52da037_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_bf01e52da037_47 .day 2, check_bf01e52da037_47 .day 3, check_bf01e52da037_47 .day 4, check_bf01e52da037_47 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文
第五十二条　市、区人民政府及其有关部门对本行政区域内发生的较大、重大、特别重大生产安全事故或者其他社会影响较大的生产安全事故，应当在事故发生之日起七日内组织召开事故现场会，总结事故教训，提出防范和整改措施，防范类似事故的发生。
日数余量 · 「七日内」
-/
def check_bf01e52da037_52 := remaining .day 7
theorem rule_bf01e52da037_52 (used : Nat) :
    (∃ r : Int, check_bf01e52da037_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_bf01e52da037_52 .day 6, check_bf01e52da037_52 .day 7, check_bf01e52da037_52 .day 8, check_bf01e52da037_52 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文
第五十八条　生产经营单位违反本条例第二十二条第一款第五项、第六项规定，未建立从业人员安全生产教育和培训档案或者未承担安全生产教育和培训费用的，责令限期改正；逾期未改正的，处以五千元以上二万元以下的罚款。
生产经营单位违反本条例第二十二条第一款第六项规定，未照常支付培训期间工资的，由劳动部门责令限期支付工资；逾期不支付的，责令生产经营单位按应付金额百分之五十以上百分之一百以下的标准向从业人员加付赔偿金。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_bf01e52da037_58 := inBand 500000 2000000
theorem rule_bf01e52da037_58 (fen : Nat) :
    check_bf01e52da037_58 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_bf01e52da037_58 499999, check_bf01e52da037_58 500000, check_bf01e52da037_58 2000000, check_bf01e52da037_58 2000001) =
    (false, true, true, false) := by decide

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文
第五十九条　生产经营单位违反本条例第二十五条规定，未进行安全预评价的，责令限期改正；逾期未改正的，责令停止建设或者停产停业整顿，可以并处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_bf01e52da037_59 := inBand 500000 5000000
theorem rule_bf01e52da037_59 (fen : Nat) :
    check_bf01e52da037_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_bf01e52da037_59 499999, check_bf01e52da037_59 500000, check_bf01e52da037_59 5000000, check_bf01e52da037_59 5000001) =
    (false, true, true, false) := by decide

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文
第六十一条　生产经营单位违反本条例第三十四条规定，未采取防护措施或者未配备劳动防护用品的，责令限期改正；逾期未改正的，责令停产停业整顿，可以并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_bf01e52da037_61 := inBand 1000000 5000000
theorem rule_bf01e52da037_61 (fen : Nat) :
    check_bf01e52da037_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_bf01e52da037_61 999999, check_bf01e52da037_61 1000000, check_bf01e52da037_61 5000000, check_bf01e52da037_61 5000001) =
    (false, true, true, false) := by decide

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文
第六十二条　生产经营单位违反本条例第三十五条规定，未在醒目位置设置安全警示标志、安全警示说明的，责令限期改正；逾期未改正的，责令停产停业整顿，可以并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_bf01e52da037_62 := inBand 1000000 5000000
theorem rule_bf01e52da037_62 (fen : Nat) :
    check_bf01e52da037_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_bf01e52da037_62 999999, check_bf01e52da037_62 1000000, check_bf01e52da037_62 5000000, check_bf01e52da037_62 5000001) =
    (false, true, true, false) := by decide

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文
第六十三条　施工单位违反本条例第三十七条规定进行爆破、大型设备（构件）吊装、建设工程拆除、危险化学品设备装卸等危险作业以及临近高压输变电线路作业的，责令限期改正；逾期未改正的，责令停产停业整顿，可以并处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_bf01e52da037_63 := inBand 2000000 10000000
theorem rule_bf01e52da037_63 (fen : Nat) :
    check_bf01e52da037_63 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_bf01e52da037_63 1999999, check_bf01e52da037_63 2000000, check_bf01e52da037_63 10000000, check_bf01e52da037_63 10000001) =
    (false, true, true, false) := by decide

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文
第十条　宗教团体的成立、变更和注销，由申请人向宗教事务部门提出申请。宗教事务部门应当自收到申请之日起三十日内提出审查意见。经宗教事务部门审查同意，申请人应当依照国家关于社会团体管理的有关规定，到同级民政部门办理登记。
未经宗教事务部门审查同意，未在民政部门登记，不得以宗教团体的名义开展活动。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_e73e734fcea9_10 := remaining .day 30
theorem rule_e73e734fcea9_10 (used : Nat) :
    (∃ r : Int, check_e73e734fcea9_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e73e734fcea9_10 .day 29, check_e73e734fcea9_10 .day 30, check_e73e734fcea9_10 .day 31, check_e73e734fcea9_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文
第十六条　有下列情形之一的，宗教教职人员所属的宗教团体应当到宗教事务部门办理注销备案手续，并以适当方式公告：
（一）宗教团体依照本宗教的有关规定解除宗教教职人员身份的；
（二）宗教事务部门依法建议宗教团体取消宗教教职人员身份的；
（三）宗教教职人员自愿放弃、死亡或者因其他原因丧失宗教教职人员身份的。
任一情形 · 「有下列情形之一的，宗教教职人员所属的宗教团体应当到宗教事务部门办理注销备案手续，并以适当方式公告：」
-/
def check_e73e734fcea9_16 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e73e734fcea9_16 (x1 x2 x3 : Bool) :
    check_e73e734fcea9_16 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e73e734fcea9_16, and_assoc]
example : (check_e73e734fcea9_16 false false false, check_e73e734fcea9_16 false false true, check_e73e734fcea9_16 true false false) =
    (false, true, true) := by decide

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文
第二十一条　宗教活动场所应当建立管理组织，实行民主管理。宗教活动场所管理组织的成员，经民主协商推选或者改选产生后，应当在十五日内报该场所登记的宗教事务部门备案。
宗教活动场所管理组织应当履行以下职责：
（一）遵守宪法、法律、法规、规章和政策，团结和教育信教公民；
（二）建立健全人员、资产、财务、会计、治安、消防、文物保护、卫生防疫、食品安全、工程建设等管理制度并组织落实；
（三）管理本场所的教务活动和日常事务；
（四）维护本场所的合法权益和正常秩序；
（五）教育、培养和管理本场所宗教教职人员；
（六）规范对宗教教职人员以外的其他用工人员的管理；
（七）管理本场所财产，定期上报、公布收支情况；
（八）负责本场所建筑设施的修缮、文物的保护和环境绿化；
（九）法律、法规、规章规定的其他职责。
日数余量 · 「十五日内」
-/
def check_e73e734fcea9_21 := remaining .day 15
theorem rule_e73e734fcea9_21 (used : Nat) :
    (∃ r : Int, check_e73e734fcea9_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e73e734fcea9_21 .day 14, check_e73e734fcea9_21 .day 15, check_e73e734fcea9_21 .day 16, check_e73e734fcea9_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文
第三十二条　宗教团体、宗教院校、宗教活动场所可以依法接受境内外组织和个人的捐赠。
宗教团体、宗教活动场所接受境外组织和个人捐赠金额超过人民币十万元的，应当报主管的宗教事务部门审批，宗教事务部门应当自受理申请之日起二十日内，作出批准或者不予批准的决定。区宗教事务部门作出批准决定的，由批准部门向市宗教事务部门备案。
宗教院校接受捐赠，按照有关法律、法规、规章的规定办理。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_e73e734fcea9_32 := remaining .day 20
theorem rule_e73e734fcea9_32 (used : Nat) :
    (∃ r : Int, check_e73e734fcea9_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_e73e734fcea9_32 .day 19, check_e73e734fcea9_32 .day 20, check_e73e734fcea9_32 .day 21, check_e73e734fcea9_32 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文
第三十四条　宗教团体、宗教院校、宗教活动场所所有的房屋和使用的土地等不动产，应当依法办理不动产登记。
涉及宗教团体、宗教院校、宗教活动场所土地使用权，房屋等建筑物、构筑物所有权变更或者转移登记申请时，不动产登记机构应当征求宗教事务部门的意见，宗教事务部门应当于三个工作日内向不动产登记机构出具相关意见。
市、区人民政府应当妥善处理宗教团体、宗教活动场所的土地使用、房产等历史遗留问题。
工作日数余量 · 「三个工作日内」
-/
def check_e73e734fcea9_34 := remaining .workday 3
theorem rule_e73e734fcea9_34 (used : Nat) :
    (∃ r : Int, check_e73e734fcea9_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_e73e734fcea9_34 .workday 2, check_e73e734fcea9_34 .workday 3, check_e73e734fcea9_34 .workday 4, check_e73e734fcea9_34 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文
第四十四条　本条例自2022年2月1日起施行。
施行日 · 「本条例自2022年2月1日起施行。」
-/
def check_e73e734fcea9_44 := reached 20220201
theorem rule_e73e734fcea9_44 (d : Nat) (h : check_e73e734fcea9_44 d) (later : Nat) (le : d ≤ later) :
    check_e73e734fcea9_44 later := reached_later h le
example : ¬ check_e73e734fcea9_44 20220131 ∧ check_e73e734fcea9_44 20220201 := by
  unfold check_e73e734fcea9_44 reached
  decide

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文
第十五条　工会代表职工与企业、实行企业化管理的事业单位、社会组织就劳动报酬、工作时间、休息休假、劳动安全卫生、职业培训、保险和福利、女职工及未成年工特殊保护措施等涉及职工切身利益的重要事项进行集体协商。用人单位收到工会书面协商要求之日起三十日内应当与工会进行协商，不得拒绝或者无正当理由故意拖延。协商内容以及协商结果应当及时对职工公开。协商一致后，由用人单位制作集体合同草案，提交职工代表大会或者全体职工讨论通过后签订。
区域性、行业性工会联合会代表职工与相应的企业代表组织或者企业建立集体协商机制，签订集体合同。新就业形态行业工会联合会应当与行业协会、平台企业、平台合作用工企业等建立健全集体协商机制，推动用人单位与职工就计件单价、抽成比例、报酬构成、支付办法、劳动量与劳动强度、劳动工具、补充保险等涉及新就业形态劳动者权益的事项开展行业集体协商。
工会代表职工与企业、实行企业化管理的事业单位、社会组织签订的集体合同中的劳动报酬和劳动条件等标准不得低于当地区域性、行业性集体合同的标准。
日数余量 · 「三十日内」
-/
def check_74b8b6e1b7e0_15 := remaining .day 30
theorem rule_74b8b6e1b7e0_15 (used : Nat) :
    (∃ r : Int, check_74b8b6e1b7e0_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_74b8b6e1b7e0_15 .day 29, check_74b8b6e1b7e0_15 .day 30, check_74b8b6e1b7e0_15 .day 31, check_74b8b6e1b7e0_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文
第三十条　本办法自2025年1月1日起施行。
施行日 · 「本办法自2025年1月1日起施行。」
-/
def check_74b8b6e1b7e0_30 := reached 20250101
theorem rule_74b8b6e1b7e0_30 (d : Nat) (h : check_74b8b6e1b7e0_30 d) (later : Nat) (le : d ≤ later) :
    check_74b8b6e1b7e0_30 later := reached_later h le
example : ¬ check_74b8b6e1b7e0_30 20241231 ∧ check_74b8b6e1b7e0_30 20250101 := by
  unfold check_74b8b6e1b7e0_30 reached
  decide

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文
第十五条　企业取得《道路运输经营许可证》，应当具备下列条件：
（一）有三十个以上巡游出租汽车经营权或者运力指标；
（二）有三十个以上已取得《巡游出租汽车驾驶员证》的驾驶员，或者书面承诺自取得许可之日起一百八十日内安排相应数量的已注册驾驶员上岗；
（三）有完备的管理机构和运营、安全生产、服务管理等方面的管理制度；
（四）有与经营规模相适应的经营场所、车辆停放地。
交通行政主管部门核发《道路运输经营许可证》后，应当对巡游出租汽车经营者落实承诺的情况进行检查，发现巡游出租汽车经营者的实际情况与承诺内容不符的，依法撤销其经营许可并注销《道路运输经营许可证》。
巡游出租汽车经营者因前款规定被撤销经营许可，再次申请的，不适用承诺审批的方式。
日数余量 · 「自取得许可之日起一百八十日内」
-/
def check_78c65d315673_15 := remaining .day 180
theorem rule_78c65d315673_15 (used : Nat) :
    (∃ r : Int, check_78c65d315673_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 180 :=
  remaining_iff .day 180 used
example : (check_78c65d315673_15 .day 179, check_78c65d315673_15 .day 180, check_78c65d315673_15 .day 181, check_78c65d315673_15 .workday 180) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文
第十七条　企业取得巡游出租汽车《道路运输证》，应当具有相应的巡游出租汽车运力指标或者经营权，车辆应当具备下列条件：
（一）具有本市公安机关核发的有效机动车号牌和行驶证，并在机动车交通事故责任强制保险和机动车安全技术检验的有效期内；
（二）取得行驶证未满一年；
（三）符合国家、省、市关于使用新能源的要求，排气污染物符合本市依法执行的排放标准；
（四）配置具备驾驶员从业资格信息显示、电子支付、卫星定位、调度管理、电召、视频监控、录音、应急报警、服务评价等功能的车载终端；
（五）安装符合规定的计价器或者其他计程与计价设备；
（六）设置顶灯以及具备车辆防盗、防伪等功能的装置；
（七）配置消防器材；
（八）设置或者张贴价目表、告示帖、企业名称、监督电话和其他服务标志；
（九）外观、颜色和服务标志样式等符合市交通行政主管部门的规定。
全部条件 · 「企业取得巡游出租汽车《道路运输证》，应当具有相应的巡游出租汽车运力指标或者经营权，车辆应当具备下列条件：」
-/
def check_78c65d315673_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7 && x8 && x9
theorem rule_78c65d315673_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_78c65d315673_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true ∧ x8 = true ∧ x9 = true := by
  simp [check_78c65d315673_17, and_assoc]
example : (check_78c65d315673_17 true true true true true true true true true, check_78c65d315673_17 true true true true true true true true false, check_78c65d315673_17 false true true true true true true true true) =
    (true, false, false) := by decide

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文
第十九条　有下列情形之一的，巡游出租汽车经营者应当将相关车辆退出运营，并于三十日内向交通行政主管部门申请注销《道路运输证》：
车辆自取得《道路运输证》之日起满五年的；
车辆已达到机动车强制报废标准的；
车辆使用性质发生变更的；
运力指标被依法收回的。
巡游出租汽车经营者应当对退出运营的巡游出租汽车清除巡游出租汽车颜色，拆除服务设施。
日数余量 · 「三十日内」
-/
def check_78c65d315673_19 := remaining .day 30
theorem rule_78c65d315673_19 (used : Nat) :
    (∃ r : Int, check_78c65d315673_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_78c65d315673_19 .day 29, check_78c65d315673_19 .day 30, check_78c65d315673_19 .day 31, check_78c65d315673_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文
第二十一条　申请《道路运输经营许可证》《道路运输证》，运营区域为全市的，应当按照本条例第十五条、第十七条的规定，持相应的材料向市交通行政主管部门申请；运营区域为花都区、番禺区、南沙区、从化区、增城区的，应当持相应的材料向所在区的交通行政主管部门申请。
申请《巡游出租汽车驾驶员证》的，应当按照本条例第二十条的规定，持相应的材料向市交通行政主管部门申请。
交通行政主管部门通过政府信息共享平台可以获取的材料，不得要求申请人另行提交。
交通行政主管部门应当自收到申请材料之日起二十个工作日内审查完毕，符合条件的，向申请人核发相应的证件；不符合条件的，作出不予许可的决定，并书面向申请人说明理由。
工作日数余量 · 「自收到申请材料之日起二十个工作日内」
-/
def check_78c65d315673_21 := remaining .workday 20
theorem rule_78c65d315673_21 (used : Nat) :
    (∃ r : Int, check_78c65d315673_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_78c65d315673_21 .workday 19, check_78c65d315673_21 .workday 20, check_78c65d315673_21 .workday 21, check_78c65d315673_21 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文
第三十条　巡游出租汽车驾驶员不得有下列行为：
（一）损坏、遮挡或者擅自改动车载终端、摄像头、顶灯等服务设施，改变计程与计价设备中与计量有关的部位结构，破坏计程与计价设备的准确度，或者使用擅自改动、拆装的计程与计价设备；
（二）伪造、变造、买卖、挪用、转借、出租、涂改《道路运输证》《巡游出租汽车驾驶员证》，或者使用失效、伪造、变造的《道路运输证》《巡游出租汽车驾驶员证》；
（三）未经乘客同意加载他人；
（四）在巡游出租汽车内吸烟；
（五）驾车时操作手机等妨碍安全驾驶的行为；
（六）法律、法规禁止的其他行为。
禁止行为 · 「巡游出租汽车驾驶员不得有下列行为：」
-/
def check_78c65d315673_30 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_78c65d315673_30 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_78c65d315673_30 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_78c65d315673_30, and_assoc]
example : (check_78c65d315673_30 false false false false false false, check_78c65d315673_30 false false false false false true, check_78c65d315673_30 true false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
