import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第四十二条（节选）　建设工程开工前，建设单位应当向热源单位或者供热单位查询既有供热设施分布情况；
事项发生阶段核对
-/
def check_99fc5d1f9424_42 : Rule :=
  ⟨"建设工程开工", .before, "建设单位", .duty, "向热源单位或者供热单位查询既有供热设施分布情况"⟩
theorem rule_99fc5d1f9424_42 (e : Evidence) :
    (review check_99fc5d1f9424_42 e = .missing ∨ review check_99fc5d1f9424_42 e = .prohibited) ↔
    conflict check_99fc5d1f9424_42 e := conflict_iff check_99fc5d1f9424_42 e
example : tests check_99fc5d1f9424_42 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第十条（节选）　公路路政管理人员执行职务时，应当按照国家规定着装，佩戴标示，持证上岗；
事项发生阶段核对
-/
def check_1db3dfbe6d54_10 : Rule :=
  ⟨"公路路政管理人员执行职务", .during, "", .duty, "按照国家规定着装，佩戴标示，持证上岗"⟩
theorem rule_1db3dfbe6d54_10 (e : Evidence) :
    (review check_1db3dfbe6d54_10 e = .missing ∨ review check_1db3dfbe6d54_10 e = .prohibited) ↔
    conflict check_1db3dfbe6d54_10 e := conflict_iff check_1db3dfbe6d54_10 e
example : tests check_1db3dfbe6d54_10 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第三十条（节选）　有关部门审批临近公路的建筑控制区以外的建设用地时，应当按照本条例的规定，注明建筑物与公路的控制距离，并通知交通运输主管部门；
事项发生阶段核对
-/
def check_1db3dfbe6d54_30 : Rule :=
  ⟨"有关部门审批临近公路的建筑控制区以外的建设用地", .during, "", .duty, "按照本条例的规定，注明建筑物与公路的控制距离，并通知交通运输主管部门"⟩
theorem rule_1db3dfbe6d54_30 (e : Evidence) :
    (review check_1db3dfbe6d54_30 e = .missing ∨ review check_1db3dfbe6d54_30 e = .prohibited) ↔
    conflict check_1db3dfbe6d54_30 e := conflict_iff check_1db3dfbe6d54_30 e
example : tests check_1db3dfbe6d54_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第三十二条（节选）　造成损失的，应当负赔偿责任；
条件与规范方向核对
-/
def check_b31bf001f97b_32 : Rule :=
  ⟨"造成损失", .condition, "", .duty, "负赔偿责任"⟩
theorem rule_b31bf001f97b_32 (e : Evidence) :
    (review check_b31bf001f97b_32 e = .missing ∨ review check_b31bf001f97b_32 e = .prohibited) ↔
    conflict check_b31bf001f97b_32 e := conflict_iff check_b31bf001f97b_32 e
example : tests check_b31bf001f97b_32 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第二十二条（节选）　经查证确有违法行为的，有关人员应当依法承担责任。
条件与规范方向核对
-/
def check_9726ff218fbc_22 : Rule :=
  ⟨"经查证确有违法行为", .condition, "有关人员", .duty, "依法承担责任"⟩
theorem rule_9726ff218fbc_22 (e : Evidence) :
    (review check_9726ff218fbc_22 e = .missing ∨ review check_9726ff218fbc_22 e = .prohibited) ↔
    conflict check_9726ff218fbc_22 e := conflict_iff check_9726ff218fbc_22 e
example : tests check_9726ff218fbc_22 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第三十八条（节选）　没有设计方案的，不得施工。
条件与规范方向核对
-/
def check_270a545e5fe5_38 : Rule :=
  ⟨"没有设计方案", .condition, "", .ban, "施工"⟩
theorem rule_270a545e5fe5_38 (e : Evidence) :
    (review check_270a545e5fe5_38 e = .missing ∨ review check_270a545e5fe5_38 e = .prohibited) ↔
    conflict check_270a545e5fe5_38 e := conflict_iff check_270a545e5fe5_38 e
example : tests check_270a545e5fe5_38 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《宁夏回族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906
原文节选
第二十三条（节选）　毁损社会科学普及场馆、设施的，有关部门应当依法责令其停止侵害、恢复原状或者赔偿损失。
条件与规范方向核对
-/
def check_5f8f937f020a_23 : Rule :=
  ⟨"毁损社会科学普及场馆、设施", .condition, "有关部门", .duty, "依法责令其停止侵害、恢复原状或者赔偿损失"⟩
theorem rule_5f8f937f020a_23 (e : Evidence) :
    (review check_5f8f937f020a_23 e = .missing ∨ review check_5f8f937f020a_23 e = .prohibited) ↔
    conflict check_5f8f937f020a_23 e := conflict_iff check_5f8f937f020a_23 e
example : tests check_5f8f937f020a_23 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第四十六条（节选）　拒不改正的，当地人民政府应当通报批评，并督促其改正。
条件与规范方向核对
-/
def check_3a8c87355fcf_46 : Rule :=
  ⟨"拒不改正", .condition, "当地人民政府", .duty, "通报批评，并督促其改正"⟩
theorem rule_3a8c87355fcf_46 (e : Evidence) :
    (review check_3a8c87355fcf_46 e = .missing ∨ review check_3a8c87355fcf_46 e = .prohibited) ↔
    conflict check_3a8c87355fcf_46 e := conflict_iff check_3a8c87355fcf_46 e
example : tests check_3a8c87355fcf_46 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第九十九条（节选）　机动车驾驶人未取得校车驾驶资格驾驶校车的处三千元罚款，情节严重的，可以并处吊销机动车驾驶证。
条件与规范方向核对
-/
def check_50e39f718b2e_99 : Rule :=
  ⟨"机动车驾驶人未取得校车驾驶资格驾驶校车的处三千元罚款，情节严重", .condition, "", .option, "并处吊销机动车驾驶证"⟩
theorem rule_50e39f718b2e_99 (e : Evidence) :
    (review check_50e39f718b2e_99 e = .missing ∨ review check_50e39f718b2e_99 e = .prohibited) ↔
    conflict check_50e39f718b2e_99 e := conflict_iff check_50e39f718b2e_99 e
example : tests check_50e39f718b2e_99 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
