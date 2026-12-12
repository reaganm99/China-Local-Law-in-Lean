import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文节选
第十二条（节选）　市、县（市、区）绿化委员会应当定期组织古树名木行政主管部门对本行政区域内古树名木资源进行普查，开展调查、鉴定、定级、登记、编号、拍照等工作,并建立档案，设立标志。
并列三项任务
-/
def check_a498fa4a2b5b_12 : Rule := ⟨"市、县（市、区）绿化委员会", "定期组织古树名木行政主管部门对本行政区域内古树名木资源进行普查", "开展调查、鉴定、定级、登记、编号、拍照等工作,并建立档案", ["设立标志"]⟩
theorem rule_a498fa4a2b5b_12 (x : Record) :
    review check_a498fa4a2b5b_12 x = .missing ↔ gap check_a498fa4a2b5b_12 x :=
  missing_iff check_a498fa4a2b5b_12 x
example : tests check_a498fa4a2b5b_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第六条（节选）　市、县（市、区）人民政府应当支持和推广智能化停车服务，建立智慧停车信息系统。
并列两项任务
-/
def check_32af51031136_6 : Rule := ⟨"市、县（市、区）人民政府", "支持和推广智能化停车服务", "建立智慧停车信息系统", []⟩
theorem rule_32af51031136_6 (x : Record) :
    review check_32af51031136_6 x = .missing ↔ gap check_32af51031136_6 x :=
  missing_iff check_32af51031136_6 x
example : tests check_32af51031136_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当加强海绵城市宣传，开展海绵城市知识科普，引导、鼓励社会各界积极参与海绵城市建设。
并列三项任务
-/
def check_472b7fc01d59_7 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强海绵城市宣传", "开展海绵城市知识科普", ["引导、鼓励社会各界积极参与海绵城市建设"]⟩
theorem rule_472b7fc01d59_7 (x : Record) :
    review check_472b7fc01d59_7 x = .missing ↔ gap check_472b7fc01d59_7 x :=
  missing_iff check_472b7fc01d59_7 x
example : tests check_472b7fc01d59_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当保障海绵城市建设资金投入，统筹安排海绵城市建设资金，设立引导、奖励和补助资金，鼓励和支持海绵城市建设。
并列四项任务
-/
def check_472b7fc01d59_27 : Rule := ⟨"市、县（市、区）人民政府", "保障海绵城市建设资金投入", "统筹安排海绵城市建设资金", ["设立引导、奖励和补助资金", "鼓励和支持海绵城市建设"]⟩
theorem rule_472b7fc01d59_27 (x : Record) :
    review check_472b7fc01d59_27 x = .missing ↔ gap check_472b7fc01d59_27 x :=
  missing_iff check_472b7fc01d59_27 x
example : tests check_472b7fc01d59_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门和乡（镇）人民政府应当加强饮用水水源地保护宣传教育，普及相关法律、法规和科学知识。
并列两项任务
-/
def check_a55d12502045_7 : Rule := ⟨"市、县（市、区）人民政府及其有关部门和乡（镇）人民政府", "加强饮用水水源地保护宣传教育", "普及相关法律、法规和科学知识", []⟩
theorem rule_a55d12502045_7 (x : Record) :
    review check_a55d12502045_7 x = .missing ↔ gap check_a55d12502045_7 x :=
  missing_iff check_a55d12502045_7 x
example : tests check_a55d12502045_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
