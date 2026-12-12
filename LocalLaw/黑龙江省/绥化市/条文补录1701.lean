import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文节选
第二十七条（节选）　文化和旅游、公安、市场监管等部门应当加强中小学校校园周边非法经营行为的治理工作；
加强工作
-/
def check_3b7ebb80b7b3_27 : Rule := ⟨"文化和旅游、公安、市场监管等部门", .strengthen, "中小学校校园周边非法经营行为的治理工作"⟩
theorem rule_3b7ebb80b7b3_27 (e : Evidence) :
    review check_3b7ebb80b7b3_27 e = .missing ↔ gap check_3b7ebb80b7b3_27 e :=
  gap_iff check_3b7ebb80b7b3_27 e
example : tests check_3b7ebb80b7b3_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文节选
第二十八条（节选）　住建部门应当加强对中小学校校园边界任意一点向外沿直线延伸二百米范围内的建筑工程施工工地的监督检查，
加强工作
-/
def check_3b7ebb80b7b3_28 : Rule := ⟨"住建部门", .strengthen, "对中小学校校园边界任意一点向外沿直线延伸二百米范围内的建筑工程施工工地的监督检查"⟩
theorem rule_3b7ebb80b7b3_28 (e : Evidence) :
    review check_3b7ebb80b7b3_28 e = .missing ↔ gap check_3b7ebb80b7b3_28 e :=
  gap_iff check_3b7ebb80b7b3_28 e
example : tests check_3b7ebb80b7b3_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绥化市保护松花江新发饮用水水源规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a72e57a56e2
原文节选
第十四条（节选）　肇东市人民政府应当组织开展松花江新发饮用水水源保护区范围内的卫生治理，
组织开展活动
-/
def check_bd0653492104_14 : Rule := ⟨"肇东市人民政府", .organizeConduct, "松花江新发饮用水水源保护区范围内的卫生治理"⟩
theorem rule_bd0653492104_14 (e : Evidence) :
    review check_bd0653492104_14 e = .missing ↔ gap check_bd0653492104_14 e :=
  gap_iff check_bd0653492104_14 e
example : tests check_bd0653492104_14 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第七条（节选）　市、县（市、区）人民政府应当组织自然资源、生态环境、住建、水务和卫生健康等部门共同编制城市供水水源开发利用规划，
组织活动
-/
def check_d8e0969f6ada_7 : Rule := ⟨"市、县（市、区）人民政府", .organize, "自然资源、生态环境、住建、水务和卫生健康等部门共同编制城市供水水源开发利用规划"⟩
theorem rule_d8e0969f6ada_7 (e : Evidence) :
    review check_d8e0969f6ada_7 e = .missing ↔ gap check_d8e0969f6ada_7 e :=
  gap_iff check_d8e0969f6ada_7 e
example : tests check_d8e0969f6ada_7 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第八条（节选）　市、县（市、区）人民政府应当加强城市公共供水水源和应急备用水源建设。
加强工作
-/
def check_d8e0969f6ada_8 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "城市公共供水水源和应急备用水源建设"⟩
theorem rule_d8e0969f6ada_8 (e : Evidence) :
    review check_d8e0969f6ada_8 e = .missing ↔ gap check_d8e0969f6ada_8 e :=
  gap_iff check_d8e0969f6ada_8 e
example : tests check_d8e0969f6ada_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第九条（节选）　市、县（市、区）人民政府应当组织相关行政主管部门依法提出本行政区内饮用水水源保护区的划定方案，
组织活动
-/
def check_d8e0969f6ada_9 : Rule := ⟨"市、县（市、区）人民政府", .organize, "相关行政主管部门依法提出本行政区内饮用水水源保护区的划定方案"⟩
theorem rule_d8e0969f6ada_9 (e : Evidence) :
    review check_d8e0969f6ada_9 e = .missing ↔ gap check_d8e0969f6ada_9 e :=
  gap_iff check_d8e0969f6ada_9 e
example : tests check_d8e0969f6ada_9 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《绥化市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e
原文节选
第二十条（节选）　市、县（市）人民政府应当组织住房和城乡建设、发展和改革、生态环境、水行政等有关部门依法编制本行政区域城镇排水与污水处理设施建设相关规划，
组织活动
-/
def check_3807ba8aef1f_20 : Rule := ⟨"市、县（市）人民政府", .organize, "住房和城乡建设、发展和改革、生态环境、水行政等有关部门依法编制本行政区域城镇排水与污水处理设施建设相关规划"⟩
theorem rule_3807ba8aef1f_20 (e : Evidence) :
    review check_3807ba8aef1f_20 e = .missing ↔ gap check_3807ba8aef1f_20 e :=
  gap_iff check_3807ba8aef1f_20 e
example : tests check_3807ba8aef1f_20 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《绥化市小型农田水利设施建设与管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9d148ef4e6f
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对小型农田水利设施建设与管护工作的领导，
加强工作
-/
def check_eb61a839c594_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对小型农田水利设施建设与管护工作的领导"⟩
theorem rule_eb61a839c594_4 (e : Evidence) :
    review check_eb61a839c594_4 e = .missing ↔ gap check_eb61a839c594_4 e :=
  gap_iff check_eb61a839c594_4 e
example : tests check_eb61a839c594_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
