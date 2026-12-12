import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文节选
第八条（节选）　火葬区域和允许土葬区域的变更，由市人民政府报请省人民政府批准后公布。
报批后单项程序核对
-/
def check_1bbf353f357e_8 : Rule := ⟨"火葬区域和允许土葬区域的变更，由市人民政府", "报请", "省人民政府", .approval, .publish, none⟩
theorem rule_1bbf353f357e_8 (e : Evidence) : review check_1bbf353f357e_8 e = .met ↔ inOrder check_1bbf353f357e_8 e :=
  ordered_iff check_1bbf353f357e_8 e
example : tests check_1bbf353f357e_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第五十四条（节选）　市、区（县）住房和城乡建设行政主管部门应当做好物业服务人物业服务管理事中和事后的监督管理，对物业服务人实行动态测评，测评的具体办法由市住房和城乡建设行政主管部门会同市发展改革行政主管部门制定，报市人民政府批准后施行。
报批后单项程序核对
-/
def check_1688784fbd3c_54 : Rule := ⟨"市、区（县）住房和城乡建设行政主管部门应当做好物业服务人物业服务管理事中和事后的监督管理，对物业服务人实行动态测评，测评的具体办法由市住房和城乡建设行政主管部门会同市发展改革行政主管部门制定，", "报", "市人民政府", .approval, .commence, none⟩
theorem rule_1688784fbd3c_54 (e : Evidence) : review check_1688784fbd3c_54 e = .met ↔ inOrder check_1688784fbd3c_54 e :=
  ordered_iff check_1688784fbd3c_54 e
example : tests check_1688784fbd3c_54 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第十五条（节选）　港口码头区域的界限划定由市交通运输主管部门会同有关部门根据港口规划编制方案，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_4f5ac9f18c67_15 : Rule := ⟨"港口码头区域的界限划定由市交通运输主管部门会同有关部门根据港口规划编制方案，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_4f5ac9f18c67_15 (e : Evidence) : review check_4f5ac9f18c67_15 e = .met ↔ inOrder check_4f5ac9f18c67_15 e :=
  ordered_iff check_4f5ac9f18c67_15 e
example : tests check_4f5ac9f18c67_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
