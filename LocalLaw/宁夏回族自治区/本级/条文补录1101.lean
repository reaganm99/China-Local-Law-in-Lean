import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第七条（节选）　各级人民政府及其有关部门、基层群众性自治组织应当加强先行区建设的宣传教育，引导公众参与先行区建设。
并列两项任务
-/
def check_14ccc0c73646_7 : Rule := ⟨"各级人民政府及其有关部门、基层群众性自治组织", "加强先行区建设的宣传教育", "引导公众参与先行区建设", []⟩
theorem rule_14ccc0c73646_7 (x : Record) :
    review check_14ccc0c73646_7 x = .missing ↔ gap check_14ccc0c73646_7 x :=
  missing_iff check_14ccc0c73646_7 x
example : tests check_14ccc0c73646_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第二十四条（节选）　分散供养特困人员的照料服务人应当履行委托照料服务协议，规范提供看护、照料等服务。
并列两项任务
-/
def check_719fa6e5c2d3_24 : Rule := ⟨"分散供养特困人员的照料服务人", "履行委托照料服务协议", "规范提供看护、照料等服务", []⟩
theorem rule_719fa6e5c2d3_24 (x : Record) :
    review check_719fa6e5c2d3_24 x = .missing ↔ gap check_719fa6e5c2d3_24 x :=
  missing_iff check_719fa6e5c2d3_24 x
example : tests check_719fa6e5c2d3_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
