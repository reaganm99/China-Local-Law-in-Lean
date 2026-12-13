import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第四十八条（节选）　因票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
事项发生阶段核对
-/
def check_04048ecbfdd0_48 : Rule :=
  ⟨"因票数相等不能确定当选人", .during, "", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_04048ecbfdd0_48 (e : Evidence) :
    (review check_04048ecbfdd0_48 e = .missing ∨ review check_04048ecbfdd0_48 e = .prohibited) ↔
    conflict check_04048ecbfdd0_48 e := conflict_iff check_04048ecbfdd0_48 e
example : tests check_04048ecbfdd0_48 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第五十三条（节选）　查办企业法定代表人、企业主要管理人员涉嫌犯罪案件或者企业拒不履行生效的法律判决、裁定时，对企业财物确有必要采取查封、扣押、冻结等强制性措施的，应当依法严格控制范围和时限；
条件与规范方向核对
-/
def check_f9422a839238_53 : Rule :=
  ⟨"查办企业法定代表人、企业主要管理人员涉嫌犯罪案件或者企业拒不履行生效的法律判决、裁定时，对企业财物确有必要采取查封、扣押、冻结等强制性措施", .condition, "", .duty, "依法严格控制范围和时限"⟩
theorem rule_f9422a839238_53 (e : Evidence) :
    (review check_f9422a839238_53 e = .missing ∨ review check_f9422a839238_53 e = .prohibited) ↔
    conflict check_f9422a839238_53 e := conflict_iff check_f9422a839238_53 e
example : tests check_f9422a839238_53 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第三十五条（节选）　违反本条例第十二条规定在市城市规划区内和航空港从事出租汽车经营活动的，客运管理机构应当责令其停止经营活动，到指定地点接受处理；
条件与规范方向核对
-/
def check_0f9b0e745a36_35 : Rule :=
  ⟨"违反本条例第十二条规定在市城市规划区内和航空港从事出租汽车经营活动", .condition, "客运管理机构", .duty, "责令其停止经营活动，到指定地点接受处理"⟩
theorem rule_0f9b0e745a36_35 (e : Evidence) :
    (review check_0f9b0e745a36_35 e = .missing ∨ review check_0f9b0e745a36_35 e = .prohibited) ↔
    conflict check_0f9b0e745a36_35 e := conflict_iff check_0f9b0e745a36_35 e
example : tests check_0f9b0e745a36_35 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第二十四条（节选）　水土保持监督人员依法执行公务时，应当持有县级以上人民政府颁发的行政执法证件；
事项发生阶段核对
-/
def check_57e9a59c4355_24 : Rule :=
  ⟨"水土保持监督人员依法执行公务", .during, "", .duty, "持有县级以上人民政府颁发的行政执法证件"⟩
theorem rule_57e9a59c4355_24 (e : Evidence) :
    (review check_57e9a59c4355_24 e = .missing ∨ review check_57e9a59c4355_24 e = .prohibited) ↔
    conflict check_57e9a59c4355_24 e := conflict_iff check_57e9a59c4355_24 e
example : tests check_57e9a59c4355_24 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
