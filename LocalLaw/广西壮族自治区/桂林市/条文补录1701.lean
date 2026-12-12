import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第四条（节选）　市、县级人民政府应当加强对市容和环境卫生工作的领导，
加强工作
-/
def check_ce749d8b58c7_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对市容和环境卫生工作的领导"⟩
theorem rule_ce749d8b58c7_4 (e : Evidence) :
    review check_ce749d8b58c7_4 e = .missing ↔ gap check_ce749d8b58c7_4 e :=
  gap_iff check_ce749d8b58c7_4 e
example : tests check_ce749d8b58c7_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文节选
第八条（节选）　市、县（市）人民政府应当组织城乡规划行政主管部门和城市绿化行政主管部门等共同编制城市规划区和县级人民政府所在地镇规划区的绿化规划，
组织活动
-/
def check_745aa61d92a0_8 : Rule := ⟨"市、县（市）人民政府", .organize, "城乡规划行政主管部门和城市绿化行政主管部门等共同编制城市规划区和县级人民政府所在地镇规划区的绿化规划"⟩
theorem rule_745aa61d92a0_8 (e : Evidence) :
    review check_745aa61d92a0_8 e = .missing ↔ gap check_745aa61d92a0_8 e :=
  gap_iff check_745aa61d92a0_8 e
example : tests check_745aa61d92a0_8 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对本行政区域内旅游市场秩序监督管理工作的领导，
加强工作
-/
def check_21f5f5333ce7_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对本行政区域内旅游市场秩序监督管理工作的领导"⟩
theorem rule_21f5f5333ce7_4 (e : Evidence) :
    review check_21f5f5333ce7_4 e = .missing ↔ gap check_21f5f5333ce7_4 e :=
  gap_iff check_21f5f5333ce7_4 e
example : tests check_21f5f5333ce7_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第五条（节选）　市、县（市、区）旅游、市场监督等主管部门应当加强旅游市场跨区域开放合作，
加强工作
-/
def check_21f5f5333ce7_5 : Rule := ⟨"市、县（市、区）旅游、市场监督等主管部门", .strengthen, "旅游市场跨区域开放合作"⟩
theorem rule_21f5f5333ce7_5 (e : Evidence) :
    review check_21f5f5333ce7_5 e = .missing ↔ gap check_21f5f5333ce7_5 e :=
  gap_iff check_21f5f5333ce7_5 e
example : tests check_21f5f5333ce7_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《桂林市桂林米粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146
原文节选
第二十七条（节选）　市、县级人民政府文化广电和旅游主管部门应当加强桂林米粉传统技艺非物质文化遗产代表性项目发掘、保护和传承、传播，
加强工作
-/
def check_5b2b4ccb410b_27 : Rule := ⟨"市、县级人民政府文化广电和旅游主管部门", .strengthen, "桂林米粉传统技艺非物质文化遗产代表性项目发掘、保护和传承、传播"⟩
theorem rule_5b2b4ccb410b_27 (e : Evidence) :
    review check_5b2b4ccb410b_27 e = .missing ↔ gap check_5b2b4ccb410b_27 e :=
  gap_iff check_5b2b4ccb410b_27 e
example : tests check_5b2b4ccb410b_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《桂林市禁止乱挖滥采砂石土矿产资源规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c474528a762a3
原文节选
第六条（节选）　市、县级人民政府应当组织自然资源、公安、生态环境、住房城乡建设、城管、交通运输、水行政、应急、市场监管、林业和园林、供电、供水等部门和单位以及漓江风景名胜区管理机构建立联动协同执法机制，
组织活动
-/
def check_0e38b0e07293_6 : Rule := ⟨"市、县级人民政府", .organize, "自然资源、公安、生态环境、住房城乡建设、城管、交通运输、水行政、应急、市场监管、林业和园林、供电、供水等部门和单位以及漓江风景名胜区管理机构建立联动协同执法机制"⟩
theorem rule_0e38b0e07293_6 (e : Evidence) :
    review check_0e38b0e07293_6 e = .missing ↔ gap check_0e38b0e07293_6 e :=
  gap_iff check_0e38b0e07293_6 e
example : tests check_0e38b0e07293_6 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
