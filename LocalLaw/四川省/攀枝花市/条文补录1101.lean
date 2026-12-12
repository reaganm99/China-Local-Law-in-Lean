import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第八条（节选）　机关、团体、企业事业单位、居（村）民委员会应当加强城市市容和环境卫生相关法律法规和科学知识的宣传教育，倡导文明行为规范，提高公民自觉维护城市市容和环境卫生意识。
并列三项任务
-/
def check_f6dbdcda5567_8 : Rule := ⟨"机关、团体、企业事业单位、居（村）民委员会", "加强城市市容和环境卫生相关法律法规和科学知识的宣传教育", "倡导文明行为规范", ["提高公民自觉维护城市市容和环境卫生意识"]⟩
theorem rule_f6dbdcda5567_8 (x : Record) :
    review check_f6dbdcda5567_8 x = .missing ↔ gap check_f6dbdcda5567_8 x :=
  missing_iff check_f6dbdcda5567_8 x
example : tests check_f6dbdcda5567_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第二十七条（节选）　市、县（区）人民政府应当建立生活垃圾分类工作协调机制，加强和统筹生活垃圾分类管理能力建设。
并列两项任务
-/
def check_f6dbdcda5567_27 : Rule := ⟨"市、县（区）人民政府", "建立生活垃圾分类工作协调机制", "加强和统筹生活垃圾分类管理能力建设", []⟩
theorem rule_f6dbdcda5567_27 (x : Record) :
    review check_f6dbdcda5567_27 x = .missing ↔ gap check_f6dbdcda5567_27 x :=
  missing_iff check_f6dbdcda5567_27 x
example : tests check_f6dbdcda5567_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第四十一条（节选）　城市市容和环境卫生主管部门应当实行数字化、网格化管理机制，促进城市市容和环境卫生监督管理的智能化、高效化、精细化；
并列两项任务
-/
def check_f6dbdcda5567_41 : Rule := ⟨"城市市容和环境卫生主管部门", "实行数字化、网格化管理机制", "促进城市市容和环境卫生监督管理的智能化、高效化、精细化", []⟩
theorem rule_f6dbdcda5567_41 (x : Record) :
    review check_f6dbdcda5567_41 x = .missing ↔ gap check_f6dbdcda5567_41 x :=
  missing_iff check_f6dbdcda5567_41 x
example : tests check_f6dbdcda5567_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《攀枝花市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
原文节选
第二十九条（节选）　市、县（区）精神文明建设工作机构应当建立文明行为促进工作联席会议制度，研究、制定文明行为促进工作相关政策措施，协调、解决有关重大问题。
并列三项任务
-/
def check_541bb13ef9fa_29 : Rule := ⟨"市、县（区）精神文明建设工作机构", "建立文明行为促进工作联席会议制度", "研究、制定文明行为促进工作相关政策措施", ["协调、解决有关重大问题"]⟩
theorem rule_541bb13ef9fa_29 (x : Record) :
    review check_541bb13ef9fa_29 x = .missing ↔ gap check_541bb13ef9fa_29 x :=
  missing_iff check_541bb13ef9fa_29 x
example : tests check_541bb13ef9fa_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《攀枝花市观音岩引水工程管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895
原文节选
第八条（节选）　市、观音岩引水工程沿线县（区）水行政主管部门和观音岩引水工程运营管理单位应当建立投诉举报制度，公开投诉举报方式并将处理结果告知举报人。
并列两项任务
-/
def check_db7acd05272a_8 : Rule := ⟨"市、观音岩引水工程沿线县（区）水行政主管部门和观音岩引水工程运营管理单位", "建立投诉举报制度", "公开投诉举报方式并将处理结果告知举报人", []⟩
theorem rule_db7acd05272a_8 (x : Record) :
    review check_db7acd05272a_8 x = .missing ↔ gap check_db7acd05272a_8 x :=
  missing_iff check_db7acd05272a_8 x
example : tests check_db7acd05272a_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
