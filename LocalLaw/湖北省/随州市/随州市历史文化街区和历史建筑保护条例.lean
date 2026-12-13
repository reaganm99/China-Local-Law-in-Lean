import Std

/- 《随州市历史文化街区和历史建筑保护条例》
随州市人民代表大会常务委员会 · 索引公布日 2020-06-16，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
-/

namespace LocalLaw.«湖北省».«随州市».«随州市历史文化街区和历史建筑保护条例»

/- 原文
第六条　本市设立历史文化街区和历史建筑保护专家委员会（以下简称专家委员会），负责历史文化街区和历史建筑的确定、保护、调整及撤销等有关事项的论证和评审，为市人民政府及其相关部门决策提供咨询意见。专家委员会由规划、土地、建筑、文物、历史、文化、法律、经济、档案等方面的专家组成，具体组成办法和工作规则由市人民政府制定。
-/

/- 专家委员会咨询。专家委员会为市政府及相关部门在保护等事项上提供咨询。 -/
def expert_consultation_requires_covered_matter_applies (coveredMatter cityDecisionBody : Bool) : Bool := coveredMatter && cityDecisionBody
theorem expert_consultation_requires_covered_matter (b : Bool) : expert_consultation_requires_covered_matter_applies false b = false := by simp [expert_consultation_requires_covered_matter_applies]
example : expert_consultation_requires_covered_matter_applies true true = true := by decide
example : expert_consultation_requires_covered_matter_applies false true = false := by decide

/- 原文
第十四条　具有保护价值但尚未确定为历史建筑的建（构）筑物，市住房和城乡建设部门发现或者接到报告后，应当立即到现场进行查勘，经初步确认符合本条例规定的历史建筑确定条件的，可以参照本条例的有关规定采取预先保护措施，再按照本条例第十一条规定的程序报批为历史建筑。
-/

/- 现场查勘。发现或收到保护线索后，住建部门立即现场查勘。 -/
def report_triggers_inspection_applies (discovered reported : Bool) : Bool := discovered || reported
theorem report_triggers_inspection  : report_triggers_inspection_applies false true = true := by simp [report_triggers_inspection_applies]
example : report_triggers_inspection_applies false true = true := by decide
example : report_triggers_inspection_applies false false = false := by decide

/- 原文
第十八条　在历史文化街区核心保护范围内进行建设活动，应当符合历史文化街区保护规划以及下列规定：
（一）不得进行新建、扩建活动，但新建、扩建必要的基础设施和公共服务设施除外；
（二）不得擅自改变历史文化街区空间格局，不得擅自改变其相互依存的自然景观和空间环境以及建筑的外部风貌和使用性质;
（三）对道路、供水、排水等基础设施进行改建的，应当保持或者延续历史文化街区原有的传统格局；
（四）拆除不属于历史建筑的其他建（构）筑物的，应当经住房和城乡建设部门会同自然资源和规划部门批准。
-/

/- 拆除审批。核心保护范围内拆除非历史建筑须经住建部门会同自然资源和规划部门批准。 -/
def demolition_requires_joint_approval_applies (housingApproval planningApproval : Bool) : Bool := housingApproval && planningApproval
theorem demolition_requires_joint_approval (h : Bool) : demolition_requires_joint_approval_applies h false = false := by simp [demolition_requires_joint_approval_applies]
example : demolition_requires_joint_approval_applies true true = true := by decide
example : demolition_requires_joint_approval_applies true false = false := by decide

/- 原文
第二十五条　实行历史建筑保护责任人制度。历史建筑保护责任人按照下列规定确定：
（一）国有历史建筑，由县级以上人民政府指定保护责任人；
（二）非国有历史建筑，其所有权人为保护责任人；所有权人下落不明或者权属不清晰的，由县级以上人民政府指定保护责任人。
-/

/- 政府指定保护责任人。国有历史建筑或非国有建筑所有权人下落不明、权属不清时，由县级以上政府指定。 -/
def unclear_title_triggers_designation_applies (stateOwned ownerMissing unclearTitle : Bool) : Bool := stateOwned || ownerMissing || unclearTitle
theorem unclear_title_triggers_designation (s m : Bool) : unclear_title_triggers_designation_applies s m true = true := by simp [unclear_title_triggers_designation_applies]
example : unclear_title_triggers_designation_applies false false true = true := by decide
example : unclear_title_triggers_designation_applies false false false = false := by decide

end LocalLaw.«湖北省».«随州市».«随州市历史文化街区和历史建筑保护条例»
