import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第三十四条（节选）　市、区县人民政府应当采取下列措施加强养老服务人员培养、使用、评价和激励：（一）为长期在家照顾高龄、失能老年人的赡养人、扶养人或者雇用人员，提供护理培训；（二）组织养老护理人员岗前培训、在岗轮训，按照有关规定提供免费职业技能培训或者给予技能提升补贴；（三）建立养老护理人员特殊岗位津贴制度，定期发布养老护理人员职位工资指导价位；（四）定期举办养老护理人员技能竞赛，支持养老护理人员参加各类评选，推进职业道德教育和典型宣传，提升养老护理人员的职业荣誉感和社会认同感；（五）支持普通高等学校、职业院校（含技工院校）开设养老服务相关专业或者培训项目，对从事养老服务工作的毕业生按照有关规定给予奖励和补贴；（六）符合条件的养老护理人员可以优先申请公共租赁住房实物配租或者租赁补贴，具体办法由建设部门会同民政部门制定。
逐项履行核对
-/
def check_0f1d40b64078_34 : Rule := ⟨.duty, "市、区县人民政府应当采取下列措施加强养老服务人员培养、使用、评价和激励：", ["为长期在家照顾高龄、失能老年人的赡养人、扶养人或者雇用人员，提供护理培训", "组织养老护理人员岗前培训、在岗轮训，按照有关规定提供免费职业技能培训或者给予技能提升补贴", "建立养老护理人员特殊岗位津贴制度，定期发布养老护理人员职位工资指导价位", "定期举办养老护理人员技能竞赛，支持养老护理人员参加各类评选，推进职业道德教育和典型宣传，提升养老护理人员的职业荣誉感和社会认同感", "支持普通高等学校、职业院校（含技工院校）开设养老服务相关专业或者培训项目，对从事养老服务工作的毕业生按照有关规定给予奖励和补贴", "符合条件的养老护理人员可以优先申请公共租赁住房实物配租或者租赁补贴，具体办法由建设部门会同民政部门制定"]⟩
theorem rule_0f1d40b64078_34 (e : Evidence) (k : Nat) (s : String) (h : check_0f1d40b64078_34.items[k]? = some s) :
    (review check_0f1d40b64078_34 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0f1d40b64078_34 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0f1d40b64078_34 e k s h, applicable check_0f1d40b64078_34 e k s h⟩
example : probes check_0f1d40b64078_34 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《湖州市湖笔保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea
原文节选
第二十八条（节选）　湖笔生产和经营活动中禁止下列行为:（一）以假充真，以次充好，或者以不合格产品冒充合格产品；（二）进行虚假或者引人误解的商业宣传，欺骗、误导消费者；（三）侵犯他人的商标权、专利权等知识产权；（四）伪造或者冒用认证标志等质量标志；（五）伪造产地，伪造或者冒用他人的厂名、厂址；（六）其他违反法律、法规的行为。
逐项禁令核对
-/
def check_c360b4b296aa_28 : Rule := ⟨.prohibition, "湖笔生产和经营活动中禁止下列行为:", ["以假充真，以次充好，或者以不合格产品冒充合格产品", "进行虚假或者引人误解的商业宣传，欺骗、误导消费者", "侵犯他人的商标权、专利权等知识产权", "伪造或者冒用认证标志等质量标志", "伪造产地，伪造或者冒用他人的厂名、厂址", "其他违反法律、法规的行为"]⟩
theorem rule_c360b4b296aa_28 (e : Evidence) (k : Nat) (s : String) (h : check_c360b4b296aa_28.items[k]? = some s) :
    (review check_c360b4b296aa_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c360b4b296aa_28 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_c360b4b296aa_28 e k s h, applicable check_c360b4b296aa_28 e k s h⟩
example : probes check_c360b4b296aa_28 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
