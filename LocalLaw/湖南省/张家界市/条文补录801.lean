import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文节选
第五条（节选）　市城市管理部门负责全市户外广告和招牌设置工作的指导、协调和监督。
直接负责事项
-/
def check_e14654e20914_5 : Rule := ⟨.direct, "市城市管理部门", "全市户外广告和招牌设置工作的指导、协调和监督"⟩
theorem rule_e14654e20914_5 (x : Record) :
    assess check_e14654e20914_5 x = .missing ↔
      x.inScope check_e14654e20914_5.office check_e14654e20914_5.matter = .yes ∧
      allocation check_e14654e20914_5 x = .yes ∧ x.performed check_e14654e20914_5.office check_e14654e20914_5.matter = .no :=
  missing_iff _ _
example : tests check_e14654e20914_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第六条（节选）　自然资源、交通运输、水利、人民防空、公安交通管理等主管部门在各自职责范围内对扬尘污染防治实施监督管理。
职责分工事项
-/
def check_9cc4ad6b4b80_6 : Rule := ⟨.allocated, "自然资源、交通运输、水利、人民防空、公安交通管理等主管部门", "对扬尘污染防治实施监督管理"⟩
theorem rule_9cc4ad6b4b80_6 (x : Record) :
    assess check_9cc4ad6b4b80_6 x = .missing ↔
      x.inScope check_9cc4ad6b4b80_6.office check_9cc4ad6b4b80_6.matter = .yes ∧
      allocation check_9cc4ad6b4b80_6 x = .yes ∧ x.performed check_9cc4ad6b4b80_6.office check_9cc4ad6b4b80_6.matter = .no :=
  missing_iff _ _
example : tests check_9cc4ad6b4b80_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《张家界市溶洞天坑污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8e41ed7a67
原文节选
第三条（节选）　自然资源主管部门负责溶洞天坑资源调查和涉及溶洞天坑保护开发利用相关专项规划审批。
直接负责事项
-/
def check_a98499dcb083_3 : Rule := ⟨.direct, "自然资源主管部门", "溶洞天坑资源调查和涉及溶洞天坑保护开发利用相关专项规划审批"⟩
theorem rule_a98499dcb083_3 (x : Record) :
    assess check_a98499dcb083_3 x = .missing ↔
      x.inScope check_a98499dcb083_3.office check_a98499dcb083_3.matter = .yes ∧
      allocation check_a98499dcb083_3 x = .yes ∧ x.performed check_a98499dcb083_3.office check_a98499dcb083_3.matter = .no :=
  missing_iff _ _
example : tests check_a98499dcb083_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
