import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第二十一条（节选）　共享交通工具经营者应当按照市容和环境卫生行政主管部门要求进行运营，
行动与明示依据核对
-/
def check_95c5dd905a4d_21 : Rule := ⟨"共享交通工具经营者", .reference, "按照市容和环境卫生行政主管部门要求", "进行运营"⟩
theorem rule_95c5dd905a4d_21 (e : Evidence) :
    review check_95c5dd905a4d_21 e = .met ↔ fulfilled check_95c5dd905a4d_21 e :=
  met_iff check_95c5dd905a4d_21 e
example : tests check_95c5dd905a4d_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河池市文明行为促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e1554d6c01
原文节选
第五条（节选）　机关、团体、企事业单位和其他组织应当积极推进文明行为促进工作。
办理程度核对
-/
def check_7d17ccbfc9fd_5 : Rule := ⟨"机关、团体、企事业单位和其他组织", .quality, "积极", "推进文明行为促进工作"⟩
theorem rule_7d17ccbfc9fd_5 (e : Evidence) :
    review check_7d17ccbfc9fd_5 e = .met ↔ fulfilled check_7d17ccbfc9fd_5 e :=
  met_iff check_7d17ccbfc9fd_5 e
example : tests check_7d17ccbfc9fd_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河池市秸秆露天焚烧管理和综合利用规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2af42934ebd
原文节选
第六条（节选）　农村集体经济组织、农民专业合作经济组织、农业企业等农业生产经营主体应当科学合理设立秸秆临时堆放点，
办理程度核对
-/
def check_fff945b99c09_6 : Rule := ⟨"农村集体经济组织、农民专业合作经济组织、农业企业等农业生产经营主体", .quality, "科学合理", "设立秸秆临时堆放点"⟩
theorem rule_fff945b99c09_6 (e : Evidence) :
    review check_fff945b99c09_6 e = .met ↔ fulfilled check_fff945b99c09_6 e :=
  met_iff check_fff945b99c09_6 e
example : tests check_fff945b99c09_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第十四条（节选）　列入立法计划审议项目的法规案，提请人应当按照立法计划确定的时间及时提出，
行动与明示依据核对
-/
def check_905f717b5231_14 : Rule := ⟨"列入立法计划审议项目的法规案，提请人", .reference, "按照立法计划", "确定的时间及时提出"⟩
theorem rule_905f717b5231_14 (e : Evidence) :
    review check_905f717b5231_14 e = .met ↔ fulfilled check_905f717b5231_14 e :=
  met_iff check_905f717b5231_14 e
example : tests check_905f717b5231_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第十九条（节选）　有关专门委员会、常务委员会法制工作机构应当提前参与有关立法项目的调研、起草、论证等相关工作，
行动时效性核对
-/
def check_905f717b5231_19 : Rule := ⟨"有关专门委员会、常务委员会法制工作机构", .timing, "提前", "参与有关立法项目的调研、起草、论证等相关工作"⟩
theorem rule_905f717b5231_19 (e : Evidence) :
    review check_905f717b5231_19 e = .met ↔ fulfilled check_905f717b5231_19 e :=
  met_iff check_905f717b5231_19 e
example : tests check_905f717b5231_19 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文节选
第九条（节选）　市、县（区）、乡（镇）人民政府及有关部门应当主动开展对城乡规划实施、防控和查处违法建设工作的宣传，
办理程度核对
-/
def check_1160d2022599_9 : Rule := ⟨"市、县（区）、乡（镇）人民政府及有关部门", .quality, "主动", "开展对城乡规划实施、防控和查处违法建设工作的宣传"⟩
theorem rule_1160d2022599_9 (e : Evidence) :
    review check_1160d2022599_9 e = .met ↔ fulfilled check_1160d2022599_9 e :=
  met_iff check_1160d2022599_9 e
example : tests check_1160d2022599_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
