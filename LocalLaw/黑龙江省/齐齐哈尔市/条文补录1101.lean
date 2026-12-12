import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文节选
第十条（节选）　市、县（市）、区人民政府应当采取政府主导、多方参与的方式筹集资金，建设和改造城市供水设施。
并列两项任务
-/
def check_1245f874bc44_10 : Rule := ⟨"市、县（市）、区人民政府", "采取政府主导、多方参与的方式筹集资金", "建设和改造城市供水设施", []⟩
theorem rule_1245f874bc44_10 (x : Record) :
    review check_1245f874bc44_10 x = .missing ↔ gap check_1245f874bc44_10 x :=
  missing_iff check_1245f874bc44_10 x
example : tests check_1245f874bc44_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《齐齐哈尔市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33524932027a
原文节选
第二十条（节选）　市、县（市）、区人民政府有关部门应当建立健全燃气安全监督管理制度，宣传普及燃气法律、法规和安全知识，提高全民的燃气安全意识。
并列三项任务
-/
def check_4cbf957d3e1e_20 : Rule := ⟨"市、县（市）、区人民政府有关部门", "建立健全燃气安全监督管理制度", "宣传普及燃气法律、法规和安全知识", ["提高全民的燃气安全意识"]⟩
theorem rule_4cbf957d3e1e_20 (x : Record) :
    review check_4cbf957d3e1e_20 x = .missing ↔ gap check_4cbf957d3e1e_20 x :=
  missing_iff check_4cbf957d3e1e_20 x
example : tests check_4cbf957d3e1e_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《齐齐哈尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f60699dc8227a
原文节选
第十六条（节选）　市、县（市）区精神文明建设主管部门应当推进文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动，培育精神文明建设特色品牌。
并列两项任务
-/
def check_5234542de907_16 : Rule := ⟨"市、县（市）区精神文明建设主管部门", "推进文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动", "培育精神文明建设特色品牌", []⟩
theorem rule_5234542de907_16 (x : Record) :
    review check_5234542de907_16 x = .missing ↔ gap check_5234542de907_16 x :=
  missing_iff check_5234542de907_16 x
example : tests check_5234542de907_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《齐齐哈尔市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85c3f9b81e40
原文节选
第三条（节选）　机关、团体、企业事业单位和其他组织应当履行档案工作主体责任，保障档案工作依法开展。
并列两项任务
-/
def check_a537dee8cf8f_3 : Rule := ⟨"机关、团体、企业事业单位和其他组织", "履行档案工作主体责任", "保障档案工作依法开展", []⟩
theorem rule_a537dee8cf8f_3 (x : Record) :
    review check_a537dee8cf8f_3 x = .missing ↔ gap check_a537dee8cf8f_3 x :=
  missing_iff check_a537dee8cf8f_3 x
example : tests check_a537dee8cf8f_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《齐齐哈尔市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85c3f9b81e40
原文节选
第五条（节选）　市、县（市、区）档案主管部门应当加强对民营企业档案工作的支持和服务，引导企业建立科学的档案管理机制，提高现代化管理水平。
并列三项任务
-/
def check_a537dee8cf8f_5 : Rule := ⟨"市、县（市、区）档案主管部门", "加强对民营企业档案工作的支持和服务", "引导企业建立科学的档案管理机制", ["提高现代化管理水平"]⟩
theorem rule_a537dee8cf8f_5 (x : Record) :
    review check_a537dee8cf8f_5 x = .missing ↔ gap check_a537dee8cf8f_5 x :=
  missing_iff check_a537dee8cf8f_5 x
example : tests check_a537dee8cf8f_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《齐齐哈尔市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85c3f9b81e40
原文节选
第十七条（节选）　市、县（市、区）档案主管部门应当加强档案行政执法队伍建设和对档案行政执法人员的教育培训，加强档案监督检查，依法查处档案违法行为。
并列三项任务
-/
def check_a537dee8cf8f_17 : Rule := ⟨"市、县（市、区）档案主管部门", "加强档案行政执法队伍建设和对档案行政执法人员的教育培训", "加强档案监督检查", ["依法查处档案违法行为"]⟩
theorem rule_a537dee8cf8f_17 (x : Record) :
    review check_a537dee8cf8f_17 x = .missing ↔ gap check_a537dee8cf8f_17 x :=
  missing_iff check_a537dee8cf8f_17 x
example : tests check_a537dee8cf8f_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《齐齐哈尔市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac54f7626fc
原文节选
第九条（节选）　市、县（市）区人民政府应当建立协调联动机制，协调部门间法律文书和证据互认，组织开展联合执法行动。
并列三项任务
-/
def check_8245e507c89a_9 : Rule := ⟨"市、县（市）区人民政府", "建立协调联动机制", "协调部门间法律文书和证据互认", ["组织开展联合执法行动"]⟩
theorem rule_8245e507c89a_9 (x : Record) :
    review check_8245e507c89a_9 x = .missing ↔ gap check_8245e507c89a_9 x :=
  missing_iff check_8245e507c89a_9 x
example : tests check_8245e507c89a_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
