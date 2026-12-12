import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《清远市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
原文节选
第十条（节选）　市、县（市、区）精神文明建设指导机构的办事机构负责以下工作：（一）将文明行为促进工作纳入群众性精神文明创建活动和年度工作目标责任考核；（二）评估本行政区域文明行为促进工作情况，推广文明行为促进工作先进经验；（三）通过开展各类文化活动，宣传文明行为规范；（四）评选表彰文明行为促进工作先进典型；（五）其他文明行为促进工作职责。
清单职责适用
-/
def check_d5f9d5512713_10 : Rule := ⟨.responsibility, "市、县（市、区）精神文明建设指导机构的办事机构负责以下工作：", ["将文明行为促进工作纳入群众性精神文明创建活动和年度工作目标责任考核", "评估本行政区域文明行为促进工作情况，推广文明行为促进工作先进经验", "通过开展各类文化活动，宣传文明行为规范", "评选表彰文明行为促进工作先进典型", "其他文明行为促进工作职责"]⟩
theorem rule_d5f9d5512713_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_d5f9d5512713_10.items[k]? = some s) (a : eligible e s) :
    review check_d5f9d5512713_10 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_d5f9d5512713_10 e k s h a
example : tests check_d5f9d5512713_10 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第五条（节选）　乡镇人民政府负责本辖区内村庄规划和建设管理的组织实施，应当明确机构和人员，履行以下职责：（一）村庄规划的组织编制、修改、实施和管理；（二）村庄建设的日常监督管理工作；（三）农村村民住宅用地的审核批准、规划核实等管理工作；（四）建立村庄规划和建设管理档案；（五）村庄规划和建设管理的其他职责。
清单义务适用
-/
def check_410b59294965_5 : Rule := ⟨.duty, "乡镇人民政府负责本辖区内村庄规划和建设管理的组织实施，应当明确机构和人员，履行以下职责：", ["村庄规划的组织编制、修改、实施和管理", "村庄建设的日常监督管理工作", "农村村民住宅用地的审核批准、规划核实等管理工作", "建立村庄规划和建设管理档案", "村庄规划和建设管理的其他职责"]⟩
theorem rule_410b59294965_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_410b59294965_5.items[k]? = some s) (a : eligible e s) :
    review check_410b59294965_5 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_410b59294965_5 e k s h a
example : tests check_410b59294965_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文节选
第十三条（节选）　推荐或者申请认定市级、县级非物质文化遗产代表性项目的代表性传承人的，应当向文化主管部门提交下列材料：（一）被推荐人或者申请人的基本情况；（二）被推荐人或者申请人的传承谱系或者师承脉络、学习与实践经历；（三）被推荐人或者申请人所掌握的项目知识和核心技艺、成就以及相关证明材料；（四）被推荐人或者申请人持有该项目的相关实物、资料情况；（五）其他有助于说明被推荐人或者申请人具有代表性和影响力的材料。
清单义务适用
-/
def check_c8746c05a9b6_13 : Rule := ⟨.duty, "推荐或者申请认定市级、县级非物质文化遗产代表性项目的代表性传承人的，应当向文化主管部门提交下列材料：", ["被推荐人或者申请人的基本情况", "被推荐人或者申请人的传承谱系或者师承脉络、学习与实践经历", "被推荐人或者申请人所掌握的项目知识和核心技艺、成就以及相关证明材料", "被推荐人或者申请人持有该项目的相关实物、资料情况", "其他有助于说明被推荐人或者申请人具有代表性和影响力的材料"]⟩
theorem rule_c8746c05a9b6_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_c8746c05a9b6_13.items[k]? = some s) (a : eligible e s) :
    review check_c8746c05a9b6_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c8746c05a9b6_13 e k s h a
example : tests check_c8746c05a9b6_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
