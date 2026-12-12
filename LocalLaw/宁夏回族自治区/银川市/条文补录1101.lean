import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第七条（节选）　工商业联合会及私营企业协会、个体劳动者协会应当依法维护非公有制经济组织的合法权益，协助同级人民政府及有关行政管理部门做好为非公有制经济组织的服务工作。
并列两项任务
-/
def check_00995239f6f3_7 : Rule := ⟨"工商业联合会及私营企业协会、个体劳动者协会", "依法维护非公有制经济组织的合法权益", "协助同级人民政府及有关行政管理部门做好为非公有制经济组织的服务工作", []⟩
theorem rule_00995239f6f3_7 (x : Record) :
    review check_00995239f6f3_7 x = .missing ↔ gap check_00995239f6f3_7 x :=
  missing_iff check_00995239f6f3_7 x
example : tests check_00995239f6f3_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第三条（节选）　市、县（市）人民政府应当加强对停车场管理工作的统一领导，建立停车场规划、建设和管理统筹协调机制，研究解决停车场规划、建设和管理工作中的重大问题。
并列三项任务
-/
def check_ed070bb04c60_3 : Rule := ⟨"市、县（市）人民政府", "加强对停车场管理工作的统一领导", "建立停车场规划、建设和管理统筹协调机制", ["研究解决停车场规划、建设和管理工作中的重大问题"]⟩
theorem rule_ed070bb04c60_3 (x : Record) :
    review check_ed070bb04c60_3 x = .missing ↔ gap check_ed070bb04c60_3 x :=
  missing_iff check_ed070bb04c60_3 x
example : tests check_ed070bb04c60_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第六条（节选）　社会体育组织应当发挥自身作用，引导本组织成员科学、文明、健康健身，提高健身素养。
并列三项任务
-/
def check_4e84499d2e10_6 : Rule := ⟨"社会体育组织", "发挥自身作用", "引导本组织成员科学、文明、健康健身", ["提高健身素养"]⟩
theorem rule_4e84499d2e10_6 (x : Record) :
    review check_4e84499d2e10_6 x = .missing ↔ gap check_4e84499d2e10_6 x :=
  missing_iff check_4e84499d2e10_6 x
example : tests check_4e84499d2e10_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第四条（节选）　市、县（市）区人民政府应当建立由综合执法监督、市政、公安、农业农村、卫生健康、市场监管、住建等部门参加的养犬管理工作协调机制，组织协调本辖区内的养犬管理工作。
并列两项任务
-/
def check_16373920787c_4 : Rule := ⟨"市、县（市）区人民政府", "建立由综合执法监督、市政、公安、农业农村、卫生健康、市场监管、住建等部门参加的养犬管理工作协调机制", "组织协调本辖区内的养犬管理工作", []⟩
theorem rule_16373920787c_4 (x : Record) :
    review check_16373920787c_4 x = .missing ↔ gap check_16373920787c_4 x :=
  missing_iff check_16373920787c_4 x
example : tests check_16373920787c_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第五条（节选）　市、县（市）区人民政府应当鼓励城市市容和环境卫生的科学技术研究，推广先进技术，提高城市市容和环境卫生水平。
并列三项任务
-/
def check_0375b653bad7_5 : Rule := ⟨"市、县（市）区人民政府", "鼓励城市市容和环境卫生的科学技术研究", "推广先进技术", ["提高城市市容和环境卫生水平"]⟩
theorem rule_0375b653bad7_5 (x : Record) :
    review check_0375b653bad7_5 x = .missing ↔ gap check_0375b653bad7_5 x :=
  missing_iff check_0375b653bad7_5 x
example : tests check_0375b653bad7_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第十一条（节选）　城市市容和环境卫生责任人应当履行规定的责任，接受市容环境卫生行政主管部门的监督检查。
并列两项任务
-/
def check_0375b653bad7_11 : Rule := ⟨"城市市容和环境卫生责任人", "履行规定的责任", "接受市容环境卫生行政主管部门的监督检查", []⟩
theorem rule_0375b653bad7_11 (x : Record) :
    review check_0375b653bad7_11 x = .missing ↔ gap check_0375b653bad7_11 x :=
  missing_iff check_0375b653bad7_11 x
example : tests check_0375b653bad7_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第二十八条（节选）　市、县（市）区人民政府应当采取措施，保障城市市容和环境卫生作业单位的经济利益和其他合法权益。
并列两项任务
-/
def check_0375b653bad7_28 : Rule := ⟨"市、县（市）区人民政府", "采取措施", "保障城市市容和环境卫生作业单位的经济利益和其他合法权益", []⟩
theorem rule_0375b653bad7_28 (x : Record) :
    review check_0375b653bad7_28 x = .missing ↔ gap check_0375b653bad7_28 x :=
  missing_iff check_0375b653bad7_28 x
example : tests check_0375b653bad7_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第十条（节选）　市、县（市）人民政府应当建立健全城市体检评估制度，定期组织开展城市体检工作。
并列两项任务
-/
def check_919a965d6b6f_10 : Rule := ⟨"市、县（市）人民政府", "建立健全城市体检评估制度", "定期组织开展城市体检工作", []⟩
theorem rule_919a965d6b6f_10 (x : Record) :
    review check_919a965d6b6f_10 x = .missing ↔ gap check_919a965d6b6f_10 x :=
  missing_iff check_919a965d6b6f_10 x
example : tests check_919a965d6b6f_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749
原文节选
第十七条（节选）　市、县（市、区）城市绿化行政主管部门应当明确公共绿地的开放共享时间、范围以及可开展的活动类型，并完善配套设施，建立共享管理与养护机制。
并列三项任务
-/
def check_9a474c6cf8a8_17 : Rule := ⟨"市、县（市、区）城市绿化行政主管部门", "明确公共绿地的开放共享时间、范围以及可开展的活动类型", "并完善配套设施", ["建立共享管理与养护机制"]⟩
theorem rule_9a474c6cf8a8_17 (x : Record) :
    review check_9a474c6cf8a8_17 x = .missing ↔ gap check_9a474c6cf8a8_17 x :=
  missing_iff check_9a474c6cf8a8_17 x
example : tests check_9a474c6cf8a8_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc
原文节选
第五条（节选）　工会、共产主义青年团、妇女联合会等群团组织应当发挥各自优势，做好相应的志愿服务工作。
并列两项任务
-/
def check_ce6b0e3ee5d8_5 : Rule := ⟨"工会、共产主义青年团、妇女联合会等群团组织", "发挥各自优势", "做好相应的志愿服务工作", []⟩
theorem rule_ce6b0e3ee5d8_5 (x : Record) :
    review check_ce6b0e3ee5d8_5 x = .missing ↔ gap check_ce6b0e3ee5d8_5 x :=
  missing_iff check_ce6b0e3ee5d8_5 x
example : tests check_ce6b0e3ee5d8_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc
原文节选
第六条（节选）　市、县（市、区）人民政府有关部门应当指导本行业、本系统志愿服务组织开展专业志愿服务，提升志愿服务能力。
并列两项任务
-/
def check_ce6b0e3ee5d8_6 : Rule := ⟨"市、县（市、区）人民政府有关部门", "指导本行业、本系统志愿服务组织开展专业志愿服务", "提升志愿服务能力", []⟩
theorem rule_ce6b0e3ee5d8_6 (x : Record) :
    review check_ce6b0e3ee5d8_6 x = .missing ↔ gap check_ce6b0e3ee5d8_6 x :=
  missing_iff check_ce6b0e3ee5d8_6 x
example : tests check_ce6b0e3ee5d8_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc
原文节选
第十五条（节选）　市、县（市、区）人民政府及其有关部门应当培育志愿服务先进典型，推动具有特色的志愿服务品牌建设。
并列两项任务
-/
def check_ce6b0e3ee5d8_15 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "培育志愿服务先进典型", "推动具有特色的志愿服务品牌建设", []⟩
theorem rule_ce6b0e3ee5d8_15 (x : Record) :
    review check_ce6b0e3ee5d8_15 x = .missing ↔ gap check_ce6b0e3ee5d8_15 x :=
  missing_iff check_ce6b0e3ee5d8_15 x
example : tests check_ce6b0e3ee5d8_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820f21b629c
原文节选
第六条（节选）　房产行政主管部门应当建立房地产经纪机构信用档案，记录房地产经纪机构的基本情况、业绩、信用状况等。
并列两项任务
-/
def check_8ceb8cde86d1_6 : Rule := ⟨"房产行政主管部门", "建立房地产经纪机构信用档案", "记录房地产经纪机构的基本情况、业绩、信用状况等", []⟩
theorem rule_8ceb8cde86d1_6 (x : Record) :
    review check_8ceb8cde86d1_6 x = .missing ↔ gap check_8ceb8cde86d1_6 x :=
  missing_iff check_8ceb8cde86d1_6 x
example : tests check_8ceb8cde86d1_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第十一条（节选）　市、县（市）区人民政府以及有关部门应当采取各种措施，鼓励和支持文明行为，建立文明行为先进人物表彰奖励制度。
并列三项任务
-/
def check_c8cd96b0ebe2_11 : Rule := ⟨"市、县（市）区人民政府以及有关部门", "采取各种措施", "鼓励和支持文明行为", ["建立文明行为先进人物表彰奖励制度"]⟩
theorem rule_c8cd96b0ebe2_11 (x : Record) :
    review check_c8cd96b0ebe2_11 x = .missing ↔ gap check_c8cd96b0ebe2_11 x :=
  missing_iff check_c8cd96b0ebe2_11 x
example : tests check_c8cd96b0ebe2_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第十九条（节选）　市、县（市）区人民政府及有关部门应当支持依法成立志愿服务组织，支持单位和个人依法从事志愿服务。
并列两项任务
-/
def check_c8cd96b0ebe2_19 : Rule := ⟨"市、县（市）区人民政府及有关部门", "支持依法成立志愿服务组织", "支持单位和个人依法从事志愿服务", []⟩
theorem rule_c8cd96b0ebe2_19 (x : Record) :
    review check_c8cd96b0ebe2_19 x = .missing ↔ gap check_c8cd96b0ebe2_19 x :=
  missing_iff check_c8cd96b0ebe2_19 x
example : tests check_c8cd96b0ebe2_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5
原文节选
第九条（节选）　市、县（市）区人民政府应当制定投资导向目录，鼓励社会资本投向旅游业及其基础设施。
并列两项任务
-/
def check_1f28022bcdd8_9 : Rule := ⟨"市、县（市）区人民政府", "制定投资导向目录", "鼓励社会资本投向旅游业及其基础设施", []⟩
theorem rule_1f28022bcdd8_9 (x : Record) :
    review check_1f28022bcdd8_9 x = .missing ↔ gap check_1f28022bcdd8_9 x :=
  missing_iff check_1f28022bcdd8_9 x
example : tests check_1f28022bcdd8_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5
原文节选
第十七条（节选）　市、县（市）区旅游主管部门应当推进旅游服务标准化建设，加强对家庭旅馆、乡村客栈、旅游宿营地、自驾车营地等旅游经营活动的引导和规范化管理，促进品牌化发展。
并列三项任务
-/
def check_1f28022bcdd8_17 : Rule := ⟨"市、县（市）区旅游主管部门", "推进旅游服务标准化建设", "加强对家庭旅馆、乡村客栈、旅游宿营地、自驾车营地等旅游经营活动的引导和规范化管理", ["促进品牌化发展"]⟩
theorem rule_1f28022bcdd8_17 (x : Record) :
    review check_1f28022bcdd8_17 x = .missing ↔ gap check_1f28022bcdd8_17 x :=
  missing_iff check_1f28022bcdd8_17 x
example : tests check_1f28022bcdd8_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5
原文节选
第十九条（节选）　市、县（市）区人民政府应当建立健全旅游救援体系，制定旅游安全事故防范和处置应急预案，并组织演练、修订。
并列三项任务
-/
def check_1f28022bcdd8_19 : Rule := ⟨"市、县（市）区人民政府", "建立健全旅游救援体系", "制定旅游安全事故防范和处置应急预案", ["并组织演练、修订"]⟩
theorem rule_1f28022bcdd8_19 (x : Record) :
    review check_1f28022bcdd8_19 x = .missing ↔ gap check_1f28022bcdd8_19 x :=
  missing_iff check_1f28022bcdd8_19 x
example : tests check_1f28022bcdd8_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第八条（节选）　市、县（市）区人民政府应当加强智慧城市发展应用宣传工作，提高全社会智慧城市发展应用能力。
并列两项任务
-/
def check_92b08fe211a7_8 : Rule := ⟨"市、县（市）区人民政府", "加强智慧城市发展应用宣传工作", "提高全社会智慧城市发展应用能力", []⟩
theorem rule_92b08fe211a7_8 (x : Record) :
    review check_92b08fe211a7_8 x = .missing ↔ gap check_92b08fe211a7_8 x :=
  missing_iff check_92b08fe211a7_8 x
example : tests check_92b08fe211a7_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第十六条（节选）　市、县（市）区人民政府应当整合资源，建设与智慧城市大数据平台配套的设施，推进通信网络互联互通和通信骨干网络扩容升级。
并列三项任务
-/
def check_92b08fe211a7_16 : Rule := ⟨"市、县（市）区人民政府", "整合资源", "建设与智慧城市大数据平台配套的设施", ["推进通信网络互联互通和通信骨干网络扩容升级"]⟩
theorem rule_92b08fe211a7_16 (x : Record) :
    review check_92b08fe211a7_16 x = .missing ↔ gap check_92b08fe211a7_16 x :=
  missing_iff check_92b08fe211a7_16 x
example : tests check_92b08fe211a7_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第二十六条（节选）　市、县（市）区人民政府应当建设医疗、健康、教育等民生领域的智慧应用平台，推进城市公共服务智慧化。
并列两项任务
-/
def check_92b08fe211a7_26 : Rule := ⟨"市、县（市）区人民政府", "建设医疗、健康、教育等民生领域的智慧应用平台", "推进城市公共服务智慧化", []⟩
theorem rule_92b08fe211a7_26 (x : Record) :
    review check_92b08fe211a7_26 x = .missing ↔ gap check_92b08fe211a7_26 x :=
  missing_iff check_92b08fe211a7_26 x
example : tests check_92b08fe211a7_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第二十七条（节选）　市、县（市）区人民政府应当推进商务、旅游、物流、文化等现代服务业领域的智慧应用，促进现代服务业智慧化。
并列两项任务
-/
def check_92b08fe211a7_27 : Rule := ⟨"市、县（市）区人民政府", "推进商务、旅游、物流、文化等现代服务业领域的智慧应用", "促进现代服务业智慧化", []⟩
theorem rule_92b08fe211a7_27 (x : Record) :
    review check_92b08fe211a7_27 x = .missing ↔ gap check_92b08fe211a7_27 x :=
  missing_iff check_92b08fe211a7_27 x
example : tests check_92b08fe211a7_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第二十八条（节选）　市、县、（市）区人民政府应当推进信息技术在农业生产、农业产品流通和农村生活中的智慧应用，提高农业生产农民生活信息化水平。
并列两项任务
-/
def check_92b08fe211a7_28 : Rule := ⟨"市、县、（市）区人民政府", "推进信息技术在农业生产、农业产品流通和农村生活中的智慧应用", "提高农业生产农民生活信息化水平", []⟩
theorem rule_92b08fe211a7_28 (x : Record) :
    review check_92b08fe211a7_28 x = .missing ↔ gap check_92b08fe211a7_28 x :=
  missing_iff check_92b08fe211a7_28 x
example : tests check_92b08fe211a7_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第三十一条（节选）　市、县（市）区人民政府应当鼓励企业使用智慧城市企业云平台，推进企业服务智慧化。
并列两项任务
-/
def check_92b08fe211a7_31 : Rule := ⟨"市、县（市）区人民政府", "鼓励企业使用智慧城市企业云平台", "推进企业服务智慧化", []⟩
theorem rule_92b08fe211a7_31 (x : Record) :
    review check_92b08fe211a7_31 x = .missing ↔ gap check_92b08fe211a7_31 x :=
  missing_iff check_92b08fe211a7_31 x
example : tests check_92b08fe211a7_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第二十四条（节选）　市、县（市）区人民政府应当加大海绵城市建设资金投入，建立多元化海绵城市建设投融资机制，引导和鼓励社会资本投资参与海绵城市建设和运营管理。
并列三项任务
-/
def check_3d73bede9706_24 : Rule := ⟨"市、县（市）区人民政府", "加大海绵城市建设资金投入", "建立多元化海绵城市建设投融资机制", ["引导和鼓励社会资本投资参与海绵城市建设和运营管理"]⟩
theorem rule_3d73bede9706_24 (x : Record) :
    review check_3d73bede9706_24 x = .missing ↔ gap check_3d73bede9706_24 x :=
  missing_iff check_3d73bede9706_24 x
example : tests check_3d73bede9706_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第二十六条（节选）　市、县（市）区人民政府应当鼓励、支持海绵城市建设的科学研究和先进适用技术、设备及材料的推广应用，加强海绵城市建设领域的人才队伍建设。
并列两项任务
-/
def check_3d73bede9706_26 : Rule := ⟨"市、县（市）区人民政府", "鼓励、支持海绵城市建设的科学研究和先进适用技术、设备及材料的推广应用", "加强海绵城市建设领域的人才队伍建设", []⟩
theorem rule_3d73bede9706_26 (x : Record) :
    review check_3d73bede9706_26 x = .missing ↔ gap check_3d73bede9706_26 x :=
  missing_iff check_3d73bede9706_26 x
example : tests check_3d73bede9706_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第六条（节选）　市、县（市）区人民政府应当鼓励、引导和支持物业管理向社会化、市场化、专业化方向发展，提高物业管理水平。
并列两项任务
-/
def check_c722dd296872_6 : Rule := ⟨"市、县（市）区人民政府", "鼓励、引导和支持物业管理向社会化、市场化、专业化方向发展", "提高物业管理水平", []⟩
theorem rule_c722dd296872_6 (x : Record) :
    review check_c722dd296872_6 x = .missing ↔ gap check_c722dd296872_6 x :=
  missing_iff check_c722dd296872_6 x
example : tests check_c722dd296872_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第三十九条（节选）　街道办事处、乡（镇）人民政府应当建立由县（市）区物业主管部门、民政部门、公安派出所、社区居（村）民委员会、业主委员会、物业服务企业等参加的联席会议制度，协调处理物业管理重大事宜。
并列两项任务
-/
def check_c722dd296872_39 : Rule := ⟨"街道办事处、乡（镇）人民政府", "建立由县（市）区物业主管部门、民政部门、公安派出所、社区居（村）民委员会、业主委员会、物业服务企业等参加的联席会议制度", "协调处理物业管理重大事宜", []⟩
theorem rule_c722dd296872_39 (x : Record) :
    review check_c722dd296872_39 x = .missing ↔ gap check_c722dd296872_39 x :=
  missing_iff check_c722dd296872_39 x
example : tests check_c722dd296872_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第八条（节选）　县（市、区）人民政府应当加强农村生活垃圾分类管理工作，保护和改善农村人居环境。
并列两项任务
-/
def check_2ca310dfe2c6_8 : Rule := ⟨"县（市、区）人民政府", "加强农村生活垃圾分类管理工作", "保护和改善农村人居环境", []⟩
theorem rule_2ca310dfe2c6_8 (x : Record) :
    review check_2ca310dfe2c6_8 x = .missing ↔ gap check_2ca310dfe2c6_8 x :=
  missing_iff check_2ca310dfe2c6_8 x
example : tests check_2ca310dfe2c6_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第十条（节选）　市、县（市、区）人民政府及其相关部门应当采取措施，加强生活垃圾源头减量、全程分类管理、资源化利用、无害化处置的宣传教育，强化单位和个人的生活垃圾分类意识，推动全社会共同参与生活垃圾分类。
并列四项任务
-/
def check_2ca310dfe2c6_10 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", "采取措施", "加强生活垃圾源头减量、全程分类管理、资源化利用、无害化处置的宣传教育", ["强化单位和个人的生活垃圾分类意识", "推动全社会共同参与生活垃圾分类"]⟩
theorem rule_2ca310dfe2c6_10 (x : Record) :
    review check_2ca310dfe2c6_10 x = .missing ↔ gap check_2ca310dfe2c6_10 x :=
  missing_iff check_2ca310dfe2c6_10 x
example : tests check_2ca310dfe2c6_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当制定本辖区生活垃圾收集、运输、处置应急预案，建立应急管理机制。
并列两项任务
-/
def check_2ca310dfe2c6_44 : Rule := ⟨"市、县（市、区）人民政府", "制定本辖区生活垃圾收集、运输、处置应急预案", "建立应急管理机制", []⟩
theorem rule_2ca310dfe2c6_44 (x : Record) :
    review check_2ca310dfe2c6_44 x = .missing ↔ gap check_2ca310dfe2c6_44 x :=
  missing_iff check_2ca310dfe2c6_44 x
example : tests check_2ca310dfe2c6_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文节选
第三条（节选）　市、县（市）区人民政府应当加强对本行政区域内电梯使用安全工作的领导，建立协调机制，协调电梯使用安全监督管理工作。
并列三项任务
-/
def check_5d1210f9f77a_3 : Rule := ⟨"市、县（市）区人民政府", "加强对本行政区域内电梯使用安全工作的领导", "建立协调机制", ["协调电梯使用安全监督管理工作"]⟩
theorem rule_5d1210f9f77a_3 (x : Record) :
    review check_5d1210f9f77a_3 x = .missing ↔ gap check_5d1210f9f77a_3 x :=
  missing_iff check_5d1210f9f77a_3 x
example : tests check_5d1210f9f77a_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文节选
第五条（节选）　电梯使用单位、新闻媒体、行业协会应当开展电梯使用安全知识和常识的普及、宣传，倡导文明乘用电梯。
并列两项任务
-/
def check_5d1210f9f77a_5 : Rule := ⟨"电梯使用单位、新闻媒体、行业协会", "开展电梯使用安全知识和常识的普及、宣传", "倡导文明乘用电梯", []⟩
theorem rule_5d1210f9f77a_5 (x : Record) :
    review check_5d1210f9f77a_5 x = .missing ↔ gap check_5d1210f9f77a_5 x :=
  missing_iff check_5d1210f9f77a_5 x
example : tests check_5d1210f9f77a_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文节选
第二十八条（节选）　市、县（市）区人民政府应当建立电梯事故以及预警信息应急处置协调机制，协调解决应急处置中的重大问题，组织开展应急救援工作。
并列三项任务
-/
def check_5d1210f9f77a_28 : Rule := ⟨"市、县（市）区人民政府", "建立电梯事故以及预警信息应急处置协调机制", "协调解决应急处置中的重大问题", ["组织开展应急救援工作"]⟩
theorem rule_5d1210f9f77a_28 (x : Record) :
    review check_5d1210f9f77a_28 x = .missing ↔ gap check_5d1210f9f77a_28 x :=
  missing_iff check_5d1210f9f77a_28 x
example : tests check_5d1210f9f77a_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文节选
第二十九条（节选）　市、县（市、区）人民政府及有关部门应当加强对西夏陵相关知识产权的保护和利用，推动知识产权培育与创新。
并列两项任务
-/
def check_0214f6837fd9_29 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "加强对西夏陵相关知识产权的保护和利用", "推动知识产权培育与创新", []⟩
theorem rule_0214f6837fd9_29 (x : Record) :
    review check_0214f6837fd9_29 x = .missing ↔ gap check_0214f6837fd9_29 x :=
  missing_iff check_0214f6837fd9_29 x
example : tests check_0214f6837fd9_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文节选
第八条（节选）　市、县（市、区）餐厨垃圾主管部门应当建立举报制度，接受公众对餐厨垃圾收集、运输、处置违法活动的举报。
并列两项任务
-/
def check_9ae426393193_8 : Rule := ⟨"市、县（市、区）餐厨垃圾主管部门", "建立举报制度", "接受公众对餐厨垃圾收集、运输、处置违法活动的举报", []⟩
theorem rule_9ae426393193_8 (x : Record) :
    review check_9ae426393193_8 x = .missing ↔ gap check_9ae426393193_8 x :=
  missing_iff check_9ae426393193_8 x
example : tests check_9ae426393193_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
