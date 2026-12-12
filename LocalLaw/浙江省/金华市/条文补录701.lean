import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《金华市“后陈经验”传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be49115af212c
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当指导村级组织梳理村级事务流程，将公开的要求纳入会议决议、村级采购、宅基地审批、补助救助等权力运行关键环节，确保村务全过程公开。
乡镇和街道职责
-/
def check_57f679e08763_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "指导村级组织梳理村级事务流程，将公开的要求纳入会议决议、村级采购、宅基地审批、补助救助等权力运行关键环节，确保村务全过程公开", false⟩
theorem rule_57f679e08763_6 (xs : List Entry) :
    review check_57f679e08763_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_57f679e08763_6 x :=
  witness _ _
example : tests check_57f679e08763_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《金华市“后陈经验”传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be49115af212c
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当指导村级组织建立村级财产管理唱账监督机制。
乡镇和街道职责
-/
def check_57f679e08763_7 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "指导村级组织建立村级财产管理唱账监督机制", false⟩
theorem rule_57f679e08763_7 (xs : List Entry) :
    review check_57f679e08763_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_57f679e08763_7 x :=
  witness _ _
example : tests check_57f679e08763_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《金华市“后陈经验”传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be49115af212c
原文节选
第八条（节选）　乡（镇）人民政府、街道办事处应当指导村级组织健全村务监督委员会履职报告的规范和程序，保障村民的知情权、参与权和监督权。
乡镇和街道职责
-/
def check_57f679e08763_8 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "指导村级组织健全村务监督委员会履职报告的规范和程序，保障村民的知情权、参与权和监督权", false⟩
theorem rule_57f679e08763_8 (xs : List Entry) :
    review check_57f679e08763_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_57f679e08763_8 x :=
  witness _ _
example : tests check_57f679e08763_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《金华市“后陈经验”传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be49115af212c
原文节选
第九条（节选）　乡（镇）人民政府、街道办事处应当指导村级组织畅通村民参与渠道、明确参与程序、完善意见反馈机制。
乡镇和街道职责
-/
def check_57f679e08763_9 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "指导村级组织畅通村民参与渠道、明确参与程序、完善意见反馈机制", false⟩
theorem rule_57f679e08763_9 (xs : List Entry) :
    review check_57f679e08763_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_57f679e08763_9 x :=
  witness _ _
example : tests check_57f679e08763_9 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第三十二条（节选）　乡（镇）人民政府、街道办事处应当加强对传统村落内村民生产经营活动的指导。
乡镇和街道职责
-/
def check_caf39de3900f_32 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强对传统村落内村民生产经营活动的指导", false⟩
theorem rule_caf39de3900f_32 (xs : List Entry) :
    review check_caf39de3900f_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_caf39de3900f_32 x :=
  witness _ _
example : tests check_caf39de3900f_32 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助做好婺剧保护传承发展相关工作。
乡镇和街道职责
-/
def check_cf9ac6fcf076_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好婺剧保护传承发展相关工作", false⟩
theorem rule_cf9ac6fcf076_5 (xs : List Entry) :
    review check_cf9ac6fcf076_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cf9ac6fcf076_5 x :=
  witness _ _
example : tests check_cf9ac6fcf076_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第十三条（节选）　乡（镇）人民政府、街道办事处应当自接收居家养老服务用房之日起一年内组织投入使用。
乡镇和街道职责
-/
def check_1c4d12b4644d_13 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "自接收居家养老服务用房之日起一年内组织投入使用", false⟩
theorem rule_1c4d12b4644d_13 (xs : List Entry) :
    review check_1c4d12b4644d_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1c4d12b4644d_13 x :=
  witness _ _
example : tests check_1c4d12b4644d_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第二十九条（节选）　乡（镇）人民政府、街道办事处应当至少确定一人专门负责居家养老服务工作。
乡镇和街道职责
-/
def check_1c4d12b4644d_29 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "至少确定一人专门负责居家养老服务工作", false⟩
theorem rule_1c4d12b4644d_29 (xs : List Entry) :
    review check_1c4d12b4644d_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1c4d12b4644d_29 x :=
  witness _ _
example : tests check_1c4d12b4644d_29 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第六条（节选）　居民委员会、村民委员会应当加强文明行为宣传和引导，依法组织制定文明行为居民公约、村规民约，协助做好文明行为促进相关工作。
村居委员会职责
-/
def check_801df106f9dd_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "加强文明行为宣传和引导，依法组织制定文明行为居民公约、村规民约，协助做好文明行为促进相关工作", false⟩
theorem rule_801df106f9dd_6 (xs : List Entry) :
    review check_801df106f9dd_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_801df106f9dd_6 x :=
  witness _ _
example : tests check_801df106f9dd_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
原文节选
第二十四条（节选）　任何单位和个人不得损毁、涂改和擅自移动地理界标、警示标志或者隔离设施。
普遍禁止
-/
def check_9e23f9250b2d_24 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、涂改和擅自移动地理界标、警示标志或者隔离设施", true⟩
theorem rule_9e23f9250b2d_24 (xs : List Entry) :
    review check_9e23f9250b2d_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9e23f9250b2d_24 x :=
  witness _ _
example : tests check_9e23f9250b2d_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
