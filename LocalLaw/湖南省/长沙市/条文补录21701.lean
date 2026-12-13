import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文节选
第十九条（节选）　禁止违反生态环境、风景名胜区管理和饮用水水源保护等方面法律法规及岳麓山风景名胜区总体规划的规定，在风景名胜区内建设餐饮设施、开设餐馆。
局部禁止事项与适用对象
-/
def check_b07c18552faf_19 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "违反生态环境、风景名胜区管理和饮用水水源保护等方面法律法规及岳麓山风景名胜区总体规划的规定，在风景名胜区内建设餐饮设施、开设餐馆", .ban⟩
theorem rule_b07c18552faf_19 (e : Evidence) :
    review check_b07c18552faf_19 e = outcome check_b07c18552faf_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b07c18552faf_19.context = .yes ∧ e.party check_b07c18552faf_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b07c18552faf_19.action = .yes ∧ qualification check_b07c18552faf_19 e = .yes :=
  review_iff check_b07c18552faf_19 e
example : tests check_b07c18552faf_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文节选
第八条（节选）　各级人民政府应采取多种渠道，筹集公路建设资金，鼓励、支持企业和其他组织、个人，合资或独资建设公路，依法从事公路经营。
局部规范明示行为与前置范围
-/
def check_6a80de6dc6a8_8 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "采取多种渠道，筹集公路建设资金", .duty⟩
theorem rule_6a80de6dc6a8_8 (e : Evidence) :
    review check_6a80de6dc6a8_8 e = outcome check_6a80de6dc6a8_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a80de6dc6a8_8.context = .yes ∧ e.party check_6a80de6dc6a8_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a80de6dc6a8_8.action = .yes ∧ qualification check_6a80de6dc6a8_8 e = .yes :=
  review_iff check_6a80de6dc6a8_8 e
example : tests check_6a80de6dc6a8_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第二十三条（节选）　城市建设档案馆工作人员应当具备档案管理和相关专业知识,遵守国家有关保密的法律、法规和档案管理制度,不得泄露城乡建设档案中涉及的保密内容。
局部规范明示行为与前置范围
-/
def check_f9d79e449f34_23 : Rule :=
  ⟨"本条适用范围与共同条件", "城市建设档案馆工作人员", "", "具备档案管理和相关专业知识,遵守国家有关保密的法律、法规和档案管理制度", .duty⟩
theorem rule_f9d79e449f34_23 (e : Evidence) :
    review check_f9d79e449f34_23 e = outcome check_f9d79e449f34_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9d79e449f34_23.context = .yes ∧ e.party check_f9d79e449f34_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9d79e449f34_23.action = .yes ∧ qualification check_f9d79e449f34_23 e = .yes :=
  review_iff check_f9d79e449f34_23 e
example : tests check_f9d79e449f34_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
