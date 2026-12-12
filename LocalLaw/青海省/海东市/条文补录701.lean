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

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第十七条（节选）　任何单位和个人都应当保持建筑物、构筑物及其附属设施的整洁、美观。
普遍义务
-/
def check_acc75c4018f7_17 : Rule := ⟨.publicActors, "任何单位和个人都", "保持建筑物、构筑物及其附属设施的整洁、美观", false⟩
theorem rule_acc75c4018f7_17 (xs : List Entry) :
    review check_acc75c4018f7_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_acc75c4018f7_17 x :=
  witness _ _
example : tests check_acc75c4018f7_17 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第三十四条（节选）　乡镇人民政府、街道办事处应当督促有关单位、社区对风险隐患组织排查，发现异常及时采取处置措施，并按照规定报告。
乡镇和街道职责
-/
def check_f0e6ee2ddbb1_34 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "督促有关单位、社区对风险隐患组织排查，发现异常及时采取处置措施，并按照规定报告", false⟩
theorem rule_f0e6ee2ddbb1_34 (xs : List Entry) :
    review check_f0e6ee2ddbb1_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0e6ee2ddbb1_34 x :=
  witness _ _
example : tests check_f0e6ee2ddbb1_34 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第三十五条（节选）　乡镇人民政府、街道办事处应当履行社区治理属地管理责任，指导监督辖区物业管理服务活动，推动物业管理调解组织建设，促进物业管理矛盾纠纷就地化解。
乡镇和街道职责
-/
def check_f0e6ee2ddbb1_35 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "履行社区治理属地管理责任，指导监督辖区物业管理服务活动，推动物业管理调解组织建设，促进物业管理矛盾纠纷就地化解", false⟩
theorem rule_f0e6ee2ddbb1_35 (xs : List Entry) :
    review check_f0e6ee2ddbb1_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0e6ee2ddbb1_35 x :=
  witness _ _
example : tests check_f0e6ee2ddbb1_35 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第四十四条（节选）　村（居）民委员会应当配合做好山洪、山体崩塌、滑坡、泥石流、森林草原火灾、暴雨雪等突发自然灾害的排查、预警和应急处置等工作。
村居委员会职责
-/
def check_f044ec505346_44 : Rule := ⟨.committees, "村（居）民委员会", "配合做好山洪、山体崩塌、滑坡、泥石流、森林草原火灾、暴雨雪等突发自然灾害的排查、预警和应急处置等工作", false⟩
theorem rule_f044ec505346_44 (xs : List Entry) :
    review check_f044ec505346_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f044ec505346_44 x :=
  witness _ _
example : tests check_f044ec505346_44 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第九条（节选）　各级人民政府应当对移风易俗促进工作给予必要的经费保障。
各级职责
-/
def check_80f7b6d93112_9 : Rule := ⟨.localLevels, "各级人民政府", "对移风易俗促进工作给予必要的经费保障", false⟩
theorem rule_80f7b6d93112_9 (xs : List Entry) :
    review check_80f7b6d93112_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_80f7b6d93112_9 x :=
  witness _ _
example : tests check_80f7b6d93112_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第二十三条（节选）　各级人民政府应当逐步建立互助型养老设施，完善养老公共服务体系。
各级职责
-/
def check_80f7b6d93112_23 : Rule := ⟨.localLevels, "各级人民政府", "逐步建立互助型养老设施，完善养老公共服务体系", false⟩
theorem rule_80f7b6d93112_23 (xs : List Entry) :
    review check_80f7b6d93112_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_80f7b6d93112_23 x :=
  witness _ _
example : tests check_80f7b6d93112_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
