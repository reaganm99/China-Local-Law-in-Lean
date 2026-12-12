import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第六条（节选）　市、县（区）人民政府应当将城乡容貌和环境卫生事业统一纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_7431e7d7edf4_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "城乡容貌和环境卫生事业统一"⟩
theorem rule_7431e7d7edf4_6 (e : Evidence) :
    review check_7431e7d7edf4_6 e = .missing ↔ gap check_7431e7d7edf4_6 e :=
  gap_iff check_7431e7d7edf4_6 e
example : tests check_7431e7d7edf4_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盘锦市城镇绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5d7ae9e09d5
原文节选
第五条（节选）　市、县（区）人民政府应当将城镇绿化建设纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_31bcd5be220a_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（区）人民政府", "城镇绿化建设"⟩
theorem rule_31bcd5be220a_5 (e : Evidence) :
    review check_31bcd5be220a_5 e = .missing ↔ gap check_31bcd5be220a_5 e :=
  gap_iff check_31bcd5be220a_5 e
example : tests check_31bcd5be220a_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盘锦市城镇绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5d7ae9e09d5
原文节选
第十六条（节选）　市、县（区）住房和城乡建设行政主管部门应当建立绿化保护管理信息平台，
建立或设立事项
-/
def check_31bcd5be220a_16 : Rule := ⟨.establish, "市、县（区）住房和城乡建设行政主管部门", "绿化保护管理信息平台"⟩
theorem rule_31bcd5be220a_16 (e : Evidence) :
    review check_31bcd5be220a_16 e = .missing ↔ gap check_31bcd5be220a_16 e :=
  gap_iff check_31bcd5be220a_16 e
example : tests check_31bcd5be220a_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第三十二条（节选）　施工单位应当制定具体的施工扬尘污染防治实施方案。
制定文件
-/
def check_cd7a6bbd4b11_32 : Rule := ⟨.formulate, "施工单位", "具体的施工扬尘污染防治实施方案"⟩
theorem rule_cd7a6bbd4b11_32 (e : Evidence) :
    review check_cd7a6bbd4b11_32 e = .missing ↔ gap check_cd7a6bbd4b11_32 e :=
  gap_iff check_cd7a6bbd4b11_32 e
example : tests check_cd7a6bbd4b11_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第四十二条（节选）　市、县（区）人民政府应当将重污染天气应对纳入突发事件应急管理体系，
纳入或列入事项
-/
def check_cd7a6bbd4b11_42 : Rule := ⟨.includeIn "突发事件应急管理体系", "市、县（区）人民政府", "重污染天气应对"⟩
theorem rule_cd7a6bbd4b11_42 (e : Evidence) :
    review check_cd7a6bbd4b11_42 e = .missing ↔ gap check_cd7a6bbd4b11_42 e :=
  gap_iff check_cd7a6bbd4b11_42 e
example : tests check_cd7a6bbd4b11_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文节选
第六条（节选）　市、县（区）人民政府应当将文明行为促进工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_94ed7415319b_6 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（区）人民政府", "文明行为促进工作"⟩
theorem rule_94ed7415319b_6 (e : Evidence) :
    review check_94ed7415319b_6 e = .missing ↔ gap check_94ed7415319b_6 e :=
  gap_iff check_94ed7415319b_6 e
example : tests check_94ed7415319b_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文节选
第十七条（节选）　公安机关、城市管理执法部门和交通、生态环境、卫生、住房和城乡建设等主管部门应当建立针对违法不文明行为的证据采集、信息共享、执法合作机制。
建立或设立事项
-/
def check_94ed7415319b_17 : Rule := ⟨.establish, "公安机关、城市管理执法部门和交通、生态环境、卫生、住房和城乡建设等主管部门", "针对违法不文明行为的证据采集、信息共享、执法合作机制"⟩
theorem rule_94ed7415319b_17 (e : Evidence) :
    review check_94ed7415319b_17 e = .missing ↔ gap check_94ed7415319b_17 e :=
  gap_iff check_94ed7415319b_17 e
example : tests check_94ed7415319b_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文节选
第十八条（节选）　市、县（区）人民政府及有关部门、医疗机构、金融机构和公共服务企业等，应当完善办事流程，
健全或完善事项
-/
def check_94ed7415319b_18 : Rule := ⟨.improve, "市、县（区）人民政府及有关部门、医疗机构、金融机构和公共服务企业等，", "办事流程"⟩
theorem rule_94ed7415319b_18 (e : Evidence) :
    review check_94ed7415319b_18 e = .missing ↔ gap check_94ed7415319b_18 e :=
  gap_iff check_94ed7415319b_18 e
example : tests check_94ed7415319b_18 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文节选
第二十一条（节选）　单位应当将控制吸烟工作纳入其日常管理，
纳入或列入事项
-/
def check_94ed7415319b_21 : Rule := ⟨.includeIn "其日常管理", "单位", "控制吸烟工作"⟩
theorem rule_94ed7415319b_21 (e : Evidence) :
    review check_94ed7415319b_21 e = .missing ↔ gap check_94ed7415319b_21 e :=
  gap_iff check_94ed7415319b_21 e
example : tests check_94ed7415319b_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文节选
第二十七条（节选）　市、县（区）人民政府及有关部门和单位应当建立健全文明行为表彰奖励制度和先进人物礼遇、困难帮扶制度。
建立与健全事项
-/
def check_94ed7415319b_27 : Rule := ⟨.both, "市、县（区）人民政府及有关部门和单位", "文明行为表彰奖励制度和先进人物礼遇、困难帮扶制度"⟩
theorem rule_94ed7415319b_27 (e : Evidence) :
    review check_94ed7415319b_27 e = .missing ↔ gap check_94ed7415319b_27 e :=
  gap_iff check_94ed7415319b_27 e
example : tests check_94ed7415319b_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盘锦市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85
原文节选
第九条（节选）　举办大型群众性活动时，公安机关交通管理部门应当制定大型活动举办场所及其周边区域的机动车疏导方案，
制定文件
-/
def check_0fe9c2265cb7_9 : Rule := ⟨.formulate, "举办大型群众性活动时，公安机关交通管理部门", "大型活动举办场所及其周边区域的机动车疏导方案"⟩
theorem rule_0fe9c2265cb7_9 (e : Evidence) :
    review check_0fe9c2265cb7_9 e = .missing ↔ gap check_0fe9c2265cb7_9 e :=
  gap_iff check_0fe9c2265cb7_9 e
example : tests check_0fe9c2265cb7_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文节选
第十七条（节选）　市、县（区）人民政府应当制定当地突发公共事件遗体处理应急预案，
制定文件
-/
def check_dad7e0fe9aa0_17 : Rule := ⟨.formulate, "市、县（区）人民政府", "当地突发公共事件遗体处理应急预案"⟩
theorem rule_dad7e0fe9aa0_17 (e : Evidence) :
    review check_dad7e0fe9aa0_17 e = .missing ↔ gap check_dad7e0fe9aa0_17 e :=
  gap_iff check_dad7e0fe9aa0_17 e
example : tests check_dad7e0fe9aa0_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文节选
第八条（节选）　市、县（区）人民政府应当将湿地保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_5cacc39e9402_8 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "湿地保护"⟩
theorem rule_5cacc39e9402_8 (e : Evidence) :
    review check_5cacc39e9402_8 e = .missing ↔ gap check_5cacc39e9402_8 e :=
  gap_iff check_5cacc39e9402_8 e
example : tests check_5cacc39e9402_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文节选
第二十一条（节选）　市、县（区）人民政府应当建立湿地生态用水保障机制，
建立或设立事项
-/
def check_5cacc39e9402_21 : Rule := ⟨.establish, "市、县（区）人民政府", "湿地生态用水保障机制"⟩
theorem rule_5cacc39e9402_21 (e : Evidence) :
    review check_5cacc39e9402_21 e = .missing ↔ gap check_5cacc39e9402_21 e :=
  gap_iff check_5cacc39e9402_21 e
example : tests check_5cacc39e9402_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文节选
第九条（节选）　业主大会应当建立规范的财务管理制度。
建立或设立事项
-/
def check_7ec2117abf3f_9 : Rule := ⟨.establish, "业主大会", "规范的财务管理制度"⟩
theorem rule_7ec2117abf3f_9 (e : Evidence) :
    review check_7ec2117abf3f_9 e = .missing ↔ gap check_7ec2117abf3f_9 e :=
  gap_iff check_7ec2117abf3f_9 e
example : tests check_7ec2117abf3f_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文节选
第二十五条（节选）　新建、改建、扩建项目，应当制定节水方案，
制定文件
-/
def check_53638b5fc022_25 : Rule := ⟨.formulate, "新建、改建、扩建项目，", "节水方案"⟩
theorem rule_53638b5fc022_25 (e : Evidence) :
    review check_53638b5fc022_25 e = .missing ↔ gap check_53638b5fc022_25 e :=
  gap_iff check_53638b5fc022_25 e
example : tests check_53638b5fc022_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
