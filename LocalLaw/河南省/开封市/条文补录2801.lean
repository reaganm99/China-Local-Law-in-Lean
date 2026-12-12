import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第三十八条（节选）　市人民政府应当统筹规划开封古城的合理利用，
统筹职责核对
-/
def check_fdace2a45291_38 : Rule := ⟨"市人民政府", .coordination, "统筹", "规划开封古城的合理利用"⟩
theorem rule_fdace2a45291_38 (e : Evidence) :
    review check_fdace2a45291_38 e = .met ↔ fulfilled check_fdace2a45291_38 e :=
  met_iff check_fdace2a45291_38 e
example : tests check_fdace2a45291_38 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第十二条（节选）　市、县资源规划主管部门在编制控制性详细规划时，应当征求教育主管部门意见，
征求职责核对
-/
def check_07ae270b0e0c_12 : Rule := ⟨"市、县资源规划主管部门在编制控制性详细规划时，", .procedure, "征求", "教育主管部门意见"⟩
theorem rule_07ae270b0e0c_12 (e : Evidence) :
    review check_07ae270b0e0c_12 e = .met ↔ fulfilled check_07ae270b0e0c_12 e :=
  met_iff check_07ae270b0e0c_12 e
example : tests check_07ae270b0e0c_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第四条（节选）　市、县、区人民政府应当统筹推进人文、交通、生态、城市环境建设，
统筹推进职责核对
-/
def check_d65569935e14_4 : Rule := ⟨"市、县、区人民政府", .combined, "统筹推进", "人文、交通、生态、城市环境建设"⟩
theorem rule_d65569935e14_4 (e : Evidence) :
    review check_d65569935e14_4 e = .met ↔ fulfilled check_d65569935e14_4 e :=
  met_iff check_d65569935e14_4 e
example : tests check_d65569935e14_4 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第九条（节选）　市、县、区人民政府及其有关部门应当协同做好投资促进工作，
协同职责核对
-/
def check_d65569935e14_9 : Rule := ⟨"市、县、区人民政府及其有关部门", .coordination, "协同", "做好投资促进工作"⟩
theorem rule_d65569935e14_9 (e : Evidence) :
    review check_d65569935e14_9 e = .met ↔ fulfilled check_d65569935e14_9 e :=
  met_iff check_d65569935e14_9 e
example : tests check_d65569935e14_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第二十四条（节选）　新建、改建、扩建城市道路，应当统筹考虑非机动车的停放需要。
统筹职责核对
-/
def check_222aa06450e5_24 : Rule := ⟨"新建、改建、扩建城市道路，", .coordination, "统筹", "考虑非机动车的停放需要"⟩
theorem rule_222aa06450e5_24 (e : Evidence) :
    review check_222aa06450e5_24 e = .met ↔ fulfilled check_222aa06450e5_24 e :=
  met_iff check_222aa06450e5_24 e
example : tests check_222aa06450e5_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文节选
第二十一条（节选）　市、县、祥符区人民政府应当加强城市供水水质的监测能力建设，
加强工作力度核对
-/
def check_d585e90fe0a9_21 : Rule := ⟨"市、县、祥符区人民政府", .strengthen, "加强", "城市供水水质的监测能力建设"⟩
theorem rule_d585e90fe0a9_21 (e : Evidence) :
    review check_d585e90fe0a9_21 e = .met ↔ fulfilled check_d585e90fe0a9_21 e :=
  met_iff check_d585e90fe0a9_21 e
example : tests check_d585e90fe0a9_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第七条（节选）　机关、企事业单位、社会团体、学校、社区及其他组织，应当引导本单位人员、在校学生、城市居民等履行绿化义务，
引导职责核对
-/
def check_025ff1eca78b_7 : Rule := ⟨"机关、企事业单位、社会团体、学校、社区及其他组织，", .promotion, "引导", "本单位人员、在校学生、城市居民等履行绿化义务"⟩
theorem rule_025ff1eca78b_7 (e : Evidence) :
    review check_025ff1eca78b_7 e = .met ↔ fulfilled check_025ff1eca78b_7 e :=
  met_iff check_025ff1eca78b_7 e
example : tests check_025ff1eca78b_7 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第二十二条（节选）　市、县、区人民政府应当统筹利用办公用房、公园、广场、文体场馆等资源，
统筹职责核对
-/
def check_31f37b2dcf2a_22 : Rule := ⟨"市、县、区人民政府", .coordination, "统筹", "利用办公用房、公园、广场、文体场馆等资源"⟩
theorem rule_31f37b2dcf2a_22 (e : Evidence) :
    review check_31f37b2dcf2a_22 e = .met ↔ fulfilled check_31f37b2dcf2a_22 e :=
  met_iff check_31f37b2dcf2a_22 e
example : tests check_31f37b2dcf2a_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第十四条（节选）　编制全市河湖保护名录应当征求县（区）人民政府意见。
征求职责核对
-/
def check_f8defeea56dd_14 : Rule := ⟨"编制全市河湖保护名录", .procedure, "征求", "县（区）人民政府意见"⟩
theorem rule_f8defeea56dd_14 (e : Evidence) :
    review check_f8defeea56dd_14 e = .met ↔ fulfilled check_f8defeea56dd_14 e :=
  met_iff check_f8defeea56dd_14 e
example : tests check_f8defeea56dd_14 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
