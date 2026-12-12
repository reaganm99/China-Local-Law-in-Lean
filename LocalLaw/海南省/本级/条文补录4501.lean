import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《海南省东坡文化保护发展规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb519470a6cc8
原文节选
第九条（节选）　专家咨询制度的组织形式和工作规程由省人民政府旅游和文化主管部门会同有关部门制定，报省人民政府批准后公布实施。
报批后两项程序核对
-/
def check_bdd693a2f082_9 : Rule := ⟨"专家咨询制度的组织形式和工作规程由省人民政府旅游和文化主管部门会同有关部门制定，", "报", "省人民政府", .approval, .publish, some .implement⟩
theorem rule_bdd693a2f082_9 (e : Evidence) : review check_bdd693a2f082_9 e = .met ↔ inOrder check_bdd693a2f082_9 e :=
  ordered_iff check_bdd693a2f082_9 e
example : tests check_bdd693a2f082_9 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第八条（节选）　县道规划由市、县、自治县人民政府交通运输主管部门会同同级有关部门编制，经本级人民政府审定后，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_d41770e9370c_8 : Rule := ⟨"县道规划由市、县、自治县人民政府交通运输主管部门会同同级有关部门编制，经本级人民政府审定后，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_d41770e9370c_8 (e : Evidence) : review check_d41770e9370c_8 e = .met ↔ inOrder check_d41770e9370c_8 e :=
  ordered_iff check_d41770e9370c_8 e
example : tests check_d41770e9370c_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文节选
第三条（节选）　名木的目录范围由省人民政府林业、园林绿化主管部门共同提出方案，报省人民政府审定后向社会公布。
报批后单项程序核对
-/
def check_615757c8efba_3 : Rule := ⟨"名木的目录范围由省人民政府林业、园林绿化主管部门共同提出方案，", "报", "省人民政府", .decision, .publicNotice, none⟩
theorem rule_615757c8efba_3 (e : Evidence) : review check_615757c8efba_3 e = .met ↔ inOrder check_615757c8efba_3 e :=
  ordered_iff check_615757c8efba_3 e
example : tests check_615757c8efba_3 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文节选
第八条（节选）　县级以上水行政主管部门会同有关部门在水土流失调查结果以及水土流失重点预防区和重点治理区划定的基础上，组织编制水土保持规划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_1a0fea2e80a9_8 : Rule := ⟨"县级以上水行政主管部门会同有关部门在水土流失调查结果以及水土流失重点预防区和重点治理区划定的基础上，组织编制水土保持规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_1a0fea2e80a9_8 (e : Evidence) : review check_1a0fea2e80a9_8 e = .met ↔ inOrder check_1a0fea2e80a9_8 e :=
  ordered_iff check_1a0fea2e80a9_8 e
example : tests check_1a0fea2e80a9_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第十一条（节选）　乡（镇）行政区域界线的标准画法图，由省人民政府民政部门和省测绘地理信息主管部门共同拟定，报省人民政府批准后公布。
报批后单项程序核对
-/
def check_259d9aa9d1dc_11 : Rule := ⟨"乡（镇）行政区域界线的标准画法图，由省人民政府民政部门和省测绘地理信息主管部门共同拟定，", "报", "省人民政府", .approval, .publish, none⟩
theorem rule_259d9aa9d1dc_11 (e : Evidence) : review check_259d9aa9d1dc_11 e = .met ↔ inOrder check_259d9aa9d1dc_11 e :=
  ordered_iff check_259d9aa9d1dc_11 e
example : tests check_259d9aa9d1dc_11 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
