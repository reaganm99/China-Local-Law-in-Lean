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

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文节选
第十一条（节选）　村（居）民委员会应当协助乡镇人民政府、街道办事处做好孙水河保护的有关工作。
村居委员会职责
-/
def check_eda45f650239_11 : Rule := ⟨.committees, "村（居）民委员会", "协助乡镇人民政府、街道办事处做好孙水河保护的有关工作", false⟩
theorem rule_eda45f650239_11 (xs : List Entry) :
    review check_eda45f650239_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eda45f650239_11 x :=
  witness _ _
example : tests check_eda45f650239_11 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文节选
第五条（节选）　村（居）民委员会应当加强文明行为宣传和引导，协助开展文明行为促进工作。
村居委员会职责
-/
def check_b0d5e4261d63_5 : Rule := ⟨.committees, "村（居）民委员会", "加强文明行为宣传和引导，协助开展文明行为促进工作", false⟩
theorem rule_b0d5e4261d63_5 (xs : List Entry) :
    review check_b0d5e4261d63_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b0d5e4261d63_5 x :=
  witness _ _
example : tests check_b0d5e4261d63_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《娄底市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890100ebb72178
原文节选
第二条（节选）　乡镇人民政府、街道办事处应当配合相关部门落实本辖区内机动车停车管理、共享、宣传等工作，指导村民委员会、居民委员会、业主委员会和物业服务企业等开展停车管理和服务工作。
乡镇和街道职责
-/
def check_a03aa7bff4ff_2 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合相关部门落实本辖区内机动车停车管理、共享、宣传等工作，指导村民委员会、居民委员会、业主委员会和物业服务企业等开展停车管理和服务工作", false⟩
theorem rule_a03aa7bff4ff_2 (xs : List Entry) :
    review check_a03aa7bff4ff_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a03aa7bff4ff_2 x :=
  witness _ _
example : tests check_a03aa7bff4ff_2 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《娄底市电动汽车充电设施管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301972026f44a1762
原文节选
第二条（节选）　乡镇人民政府、街道办事处应当指导、协调推进本辖区内充电设施建设，定期开展安全检查，督促整改安全隐患。
乡镇和街道职责
-/
def check_45a106cf7647_2 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导、协调推进本辖区内充电设施建设，定期开展安全检查，督促整改安全隐患", false⟩
theorem rule_45a106cf7647_2 (xs : List Entry) :
    review check_45a106cf7647_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_45a106cf7647_2 x :=
  witness _ _
example : tests check_45a106cf7647_2 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
