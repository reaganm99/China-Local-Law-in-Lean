import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文节选
第十五条（节选）　保洁员主要承担以下职责：（一）乡村公共区域的清扫保洁；（二）生活垃圾收集、分类和清运；（三）乡村清洁设施的日常维护；（四）协助村民委员会或者村民小组收取保洁费；（五）乡村清洁的日常宣传教育；（六）制止、举报影响乡村环境卫生的行为。
清单职责适用
-/
def check_72bb4eca39cd_15 : Rule := ⟨.responsibility, "保洁员主要承担以下职责：", ["乡村公共区域的清扫保洁", "生活垃圾收集、分类和清运", "乡村清洁设施的日常维护", "协助村民委员会或者村民小组收取保洁费", "乡村清洁的日常宣传教育", "制止、举报影响乡村环境卫生的行为"]⟩
theorem rule_72bb4eca39cd_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_72bb4eca39cd_15.items[k]? = some s) (a : eligible e s) :
    review check_72bb4eca39cd_15 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_72bb4eca39cd_15 e k s h a
example : tests check_72bb4eca39cd_15 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6
原文节选
第二十三条（节选）　承储政府粮食储备的企业或者其他组织应当遵守以下规定：（一）保证政府粮食储备账实相符、账账相符，按照有关规定实行专仓储存、专人保管、专账记载；（二）实行收购、销售、轮换、动用等全过程记录，实现粮食储备信息实时采集、处理、传输、共享，确保信息可查询、可追溯；（三）入库的政府储备粮应当达到收储、轮换计划规定的质量要求；（四）粮食储存期间应当定期对政府储备粮进行质量和品质检验；（五）建立健全政府储备粮出库质量安全检验制度，未经质量安全检验的粮食不得出库；（六）法律、法规的其他规定。
清单义务适用
-/
def check_81ffe1dcd294_23 : Rule := ⟨.duty, "承储政府粮食储备的企业或者其他组织应当遵守以下规定：", ["保证政府粮食储备账实相符、账账相符，按照有关规定实行专仓储存、专人保管、专账记载", "实行收购、销售、轮换、动用等全过程记录，实现粮食储备信息实时采集、处理、传输、共享，确保信息可查询、可追溯", "入库的政府储备粮应当达到收储、轮换计划规定的质量要求", "粮食储存期间应当定期对政府储备粮进行质量和品质检验", "建立健全政府储备粮出库质量安全检验制度，未经质量安全检验的粮食不得出库", "法律、法规的其他规定"]⟩
theorem rule_81ffe1dcd294_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_81ffe1dcd294_23.items[k]? = some s) (a : eligible e s) :
    review check_81ffe1dcd294_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_81ffe1dcd294_23 e k s h a
example : tests check_81ffe1dcd294_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第七条（节选）　县级以上人民政府设立的食品安全委员会，在食品安全方面承担下列职责：（一）拟定食品安全中长期规划和年度工作计划；（二）研究部署、统筹指导食品安全工作；（三）组织开展食品安全重大问题的调查研究，拟定食品安全监督管理的政策措施；（四）督促落实食品安全监督管理责任，组织开展食品安全监督管理工作的督查考评；（五）研究、协调有关部门监督管理职责问题；（六）本级人民政府授予的其他职责。
清单职责适用
-/
def check_17b6ffb4d880_7 : Rule := ⟨.responsibility, "县级以上人民政府设立的食品安全委员会，在食品安全方面承担下列职责：", ["拟定食品安全中长期规划和年度工作计划", "研究部署、统筹指导食品安全工作", "组织开展食品安全重大问题的调查研究，拟定食品安全监督管理的政策措施", "督促落实食品安全监督管理责任，组织开展食品安全监督管理工作的督查考评", "研究、协调有关部门监督管理职责问题", "本级人民政府授予的其他职责"]⟩
theorem rule_17b6ffb4d880_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_17b6ffb4d880_7.items[k]? = some s) (a : eligible e s) :
    review check_17b6ffb4d880_7 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_17b6ffb4d880_7 e k s h a
example : tests check_17b6ffb4d880_7 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
