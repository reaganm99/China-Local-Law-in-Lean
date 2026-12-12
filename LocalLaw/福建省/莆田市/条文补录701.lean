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

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文节选
第二十三条（节选）　任何单位和个人不得擅自改变东圳库区内生态公益林的用途。
普遍禁止
-/
def check_e06f906e2bcf_23 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变东圳库区内生态公益林的用途", true⟩
theorem rule_e06f906e2bcf_23 (xs : List Entry) :
    review check_e06f906e2bcf_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e06f906e2bcf_23 x :=
  witness _ _
example : tests check_e06f906e2bcf_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当按照有关要求，落实本行政区域内的文明行为促进工作。
乡镇和街道职责
-/
def check_cbbd90c03a4a_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照有关要求，落实本行政区域内的文明行为促进工作", false⟩
theorem rule_cbbd90c03a4a_4 (xs : List Entry) :
    review check_cbbd90c03a4a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cbbd90c03a4a_4 x :=
  witness _ _
example : tests check_cbbd90c03a4a_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第十八条（节选）　乡（镇）人民政府、街道办事处应当健全村规民约、居民公约合法性审查和监督制度，指导村（居）民委员会在村规民约、居民公约中纳入移风易俗有关内容。
乡镇和街道职责
-/
def check_cbbd90c03a4a_18 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "健全村规民约、居民公约合法性审查和监督制度，指导村（居）民委员会在村规民约、居民公约中纳入移风易俗有关内容", false⟩
theorem rule_cbbd90c03a4a_18 (xs : List Entry) :
    review check_cbbd90c03a4a_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cbbd90c03a4a_18 x :=
  witness _ _
example : tests check_cbbd90c03a4a_18 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《莆田市莆仙戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21bfbb410f03
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当协助做好保护传承工作。
乡镇和街道职责
-/
def check_17ec0f94fb37_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助做好保护传承工作", false⟩
theorem rule_17ec0f94fb37_4 (xs : List Entry) :
    review check_17ec0f94fb37_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_17ec0f94fb37_4 x :=
  witness _ _
example : tests check_17ec0f94fb37_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
