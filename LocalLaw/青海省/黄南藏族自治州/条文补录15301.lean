import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第十六条（节选）　历史建筑有损毁危险的，所有权人应当采取抢救措施，及时维护、修缮；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2c899b65792_16 : Rule :=
  ⟨"历史建筑有损毁危险的", "所有权人", "", "采取抢救措施，及时维护、修缮", .duty⟩
theorem rule_a2c899b65792_16 (e : Evidence) :
    review check_a2c899b65792_16 e = outcome check_a2c899b65792_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2c899b65792_16.context = .yes ∧ e.party check_a2c899b65792_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2c899b65792_16.action = .yes ∧ qualification check_a2c899b65792_16 e = .yes :=
  review_iff check_a2c899b65792_16 e
example : tests check_a2c899b65792_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第十六条（节选）　人民法院、人民检察院、公安机关应当发挥专门机关作用，坚持常态化扫黑除恶，健全和完善源头预防和惩治机制，依法查处各类违法犯罪行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f6c8d4063a37_16 : Rule :=
  ⟨"人民法院、人民检察院、公安机关", "人民法院、人民检察院、公安机关", "", "发挥专门机关作用，坚持常态化扫黑除恶，健全和完善源头预防和惩治机制，依法查处各类违法犯罪行为", .duty⟩
theorem rule_f6c8d4063a37_16 (e : Evidence) :
    review check_f6c8d4063a37_16 e = outcome check_f6c8d4063a37_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6c8d4063a37_16.context = .yes ∧ e.party check_f6c8d4063a37_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6c8d4063a37_16.action = .yes ∧ qualification check_f6c8d4063a37_16 e = .yes :=
  review_iff check_f6c8d4063a37_16 e
example : tests check_f6c8d4063a37_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第二十二条（节选）　乡镇人民政府、街道办事处应当做好本辖区内容易引发自然灾害、事故灾难危险源、危险区域的排查工作，健全叫醒叫应机制，采取必要处置措施并依法上报。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f6c8d4063a37_22 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "", "做好本辖区内容易引发自然灾害、事故灾难危险源、危险区域的排查工作，健全叫醒叫应机制，采取必要处置措施并依法上报", .duty⟩
theorem rule_f6c8d4063a37_22 (e : Evidence) :
    review check_f6c8d4063a37_22 e = outcome check_f6c8d4063a37_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6c8d4063a37_22.context = .yes ∧ e.party check_f6c8d4063a37_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6c8d4063a37_22.action = .yes ∧ qualification check_f6c8d4063a37_22 e = .yes :=
  review_iff check_f6c8d4063a37_22 e
example : tests check_f6c8d4063a37_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第二十七条（节选）　危险物品生产、运输、储存、销售、使用、处置等相关单位，应当依法建立流向跟踪、销售购买人员登记、失窃被抢和可疑情况报告等安全管理制度，做好内部安全管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f6c8d4063a37_27 : Rule :=
  ⟨"危险物品生产、运输、储存、销售、使用、处置等相关单位，", "本分句依上下文确定的适用主体", "依法", "建立流向跟踪、销售购买人员登记、失窃被抢和可疑情况报告等安全管理制度，做好内部安全管理工作", .duty⟩
theorem rule_f6c8d4063a37_27 (e : Evidence) :
    review check_f6c8d4063a37_27 e = outcome check_f6c8d4063a37_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6c8d4063a37_27.context = .yes ∧ e.party check_f6c8d4063a37_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6c8d4063a37_27.action = .yes ∧ qualification check_f6c8d4063a37_27 e = .yes :=
  review_iff check_f6c8d4063a37_27 e
example : tests check_f6c8d4063a37_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第三十四条（节选）　公安机关应当依法做好电信网络诈骗预警宣传，推送安全提示信息，及时查处电信网络诈骗等违法犯罪行为；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f6c8d4063a37_34 : Rule :=
  ⟨"公安机关", "公安机关", "依法", "做好电信网络诈骗预警宣传，推送安全提示信息，及时查处电信网络诈骗等违法犯罪行为", .duty⟩
theorem rule_f6c8d4063a37_34 (e : Evidence) :
    review check_f6c8d4063a37_34 e = outcome check_f6c8d4063a37_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6c8d4063a37_34.context = .yes ∧ e.party check_f6c8d4063a37_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6c8d4063a37_34.action = .yes ∧ qualification check_f6c8d4063a37_34 e = .yes :=
  review_iff check_f6c8d4063a37_34 e
example : tests check_f6c8d4063a37_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第七条（节选）　草原承包经营者应当履行草原生态保护责任和义务，依照自治州、县规定的草畜平衡标准安排畜牧生产和草原建设，在承包经营期内按照有关规定享有对其草原上的国家二级保护和省级重点保护野生药用植物的采集及其收益权。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4116681597b_7 : Rule :=
  ⟨"草原承包经营者", "草原承包经营者", "", "履行草原生态保护责任和义务，依照自治州、县规定的草畜平衡标准安排畜牧生产和草原建设，在承包经营期内按照有关规定享有对其草原上的国家二级保护和省级重点保护野生药用植物的采集及其收益权", .duty⟩
theorem rule_d4116681597b_7 (e : Evidence) :
    review check_d4116681597b_7 e = outcome check_d4116681597b_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4116681597b_7.context = .yes ∧ e.party check_d4116681597b_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4116681597b_7.action = .yes ∧ qualification check_d4116681597b_7 e = .yes :=
  review_iff check_d4116681597b_7 e
example : tests check_d4116681597b_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第十三条（节选）　自治州、县（市）人民政府水利、生态环境、林业和草原、农牧、自然资源等部门应当采取入河排污口治理、污水处理、造林种草、封山育林、轮牧禁牧、生物多样性保护等措施，促进生态自然恢复，提升黄河支流水质和生态安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9b4c7cf3796f_13 : Rule :=
  ⟨"自治州、县（市）人民政府水利、生态环境、林业和草原、农牧、自然资源等部门", "自治州、县（市）人民政府水利、生态环境、林业和草原、农牧、自然资源等部门", "", "采取入河排污口治理、污水处理、造林种草、封山育林、轮牧禁牧、生物多样性保护等措施，促进生态自然恢复，提升黄河支流水质和生态安全", .duty⟩
theorem rule_9b4c7cf3796f_13 (e : Evidence) :
    review check_9b4c7cf3796f_13 e = outcome check_9b4c7cf3796f_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b4c7cf3796f_13.context = .yes ∧ e.party check_9b4c7cf3796f_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b4c7cf3796f_13.action = .yes ∧ qualification check_9b4c7cf3796f_13 e = .yes :=
  review_iff check_9b4c7cf3796f_13 e
example : tests check_9b4c7cf3796f_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第二十四条（节选）　自治州、县（市）人民政府农牧、生态环境、水行政等有关部门应当建立健全畜禽粪污、农作物秸秆等农牧业废弃物综合利用和病死动物尸体无害化处理体系，加强农牧业面源污染治理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9b4c7cf3796f_24 : Rule :=
  ⟨"自治州、县（市）人民政府农牧、生态环境、水行政等有关部门", "自治州、县（市）人民政府农牧、生态环境、水行政等有关部门", "", "建立健全畜禽粪污、农作物秸秆等农牧业废弃物综合利用和病死动物尸体无害化处理体系，加强农牧业面源污染治理", .duty⟩
theorem rule_9b4c7cf3796f_24 (e : Evidence) :
    review check_9b4c7cf3796f_24 e = outcome check_9b4c7cf3796f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b4c7cf3796f_24.context = .yes ∧ e.party check_9b4c7cf3796f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b4c7cf3796f_24.action = .yes ∧ qualification check_9b4c7cf3796f_24 e = .yes :=
  review_iff check_9b4c7cf3796f_24 e
example : tests check_9b4c7cf3796f_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
