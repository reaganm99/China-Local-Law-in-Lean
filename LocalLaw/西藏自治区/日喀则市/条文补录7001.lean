import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《日喀则市“门前三包”责任制管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e3dff392da5
原文节选
第十六条（节选）　违反本条例规定，造成市政和环境卫生设施损坏的，责任人应当承担修复或者赔偿责任；
条件与规范方向核对
-/
def check_fc4cb7b49f83_16 : Rule :=
  ⟨"违反本条例规定，造成市政和环境卫生设施损坏", .condition, "责任人", .duty, "承担修复或者赔偿责任"⟩
theorem rule_fc4cb7b49f83_16 (e : Evidence) :
    (review check_fc4cb7b49f83_16 e = .missing ∨ review check_fc4cb7b49f83_16 e = .prohibited) ↔
    conflict check_fc4cb7b49f83_16 e := conflict_iff check_fc4cb7b49f83_16 e
example : tests check_fc4cb7b49f83_16 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第十九条（节选）　执法检查结束后，检查组应当同法律、法规实施机关交换意见，指出法律、法规实施中存在的问题，提出初步整改意见。
事项发生阶段核对
-/
def check_a497df2b440f_19 : Rule :=
  ⟨"执法检查结束", .after, "检查组", .duty, "同法律、法规实施机关交换意见，指出法律、法规实施中存在的问题，提出初步整改意见"⟩
theorem rule_a497df2b440f_19 (e : Evidence) :
    (review check_a497df2b440f_19 e = .missing ∨ review check_a497df2b440f_19 e = .prohibited) ↔
    conflict check_a497df2b440f_19 e := conflict_iff check_a497df2b440f_19 e
example : tests check_a497df2b440f_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第二十二条（节选）　市人大常委会会议审议执法检查报告时，法律、法规实施机关负责人应当到会听取意见，回答询问。
事项发生阶段核对
-/
def check_a497df2b440f_22 : Rule :=
  ⟨"市人大常委会会议审议执法检查报告", .during, "法律、法规实施机关负责人", .duty, "到会听取意见，回答询问"⟩
theorem rule_a497df2b440f_22 (e : Evidence) :
    (review check_a497df2b440f_22 e = .missing ∨ review check_a497df2b440f_22 e = .prohibited) ↔
    conflict check_a497df2b440f_22 e := conflict_iff check_a497df2b440f_22 e
example : tests check_a497df2b440f_22 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第二十八条（节选）　开展执法检查时，执法检查组应当将法律、法规宣传融入执法检查全过程，增强执法检查对象的法治观念。
事项发生阶段核对
-/
def check_a497df2b440f_28 : Rule :=
  ⟨"开展执法检查", .during, "执法检查组", .duty, "将法律、法规宣传融入执法检查全过程，增强执法检查对象的法治观念"⟩
theorem rule_a497df2b440f_28 (e : Evidence) :
    (review check_a497df2b440f_28 e = .missing ∨ review check_a497df2b440f_28 e = .prohibited) ↔
    conflict check_a497df2b440f_28 e := conflict_iff check_a497df2b440f_28 e
example : tests check_a497df2b440f_28 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第二十八条（节选）　常务委员会会议审议议案和有关报告时，有关机关负责人应当到会听取意见，回答询问。
事项发生阶段核对
-/
def check_f515d6b96ae2_28 : Rule :=
  ⟨"常务委员会会议审议议案和有关报告", .during, "有关机关负责人", .duty, "到会听取意见，回答询问"⟩
theorem rule_f515d6b96ae2_28 (e : Evidence) :
    (review check_f515d6b96ae2_28 e = .missing ∨ review check_f515d6b96ae2_28 e = .prohibited) ↔
    conflict check_f515d6b96ae2_28 e := conflict_iff check_f515d6b96ae2_28 e
example : tests check_f515d6b96ae2_28 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第五十八条（节选）　主席团成员和代表团团长或者代表团推选的代表在主席团每次会议上发言的，每人可以就同一议题发言两次。
条件与规范方向核对
-/
def check_64f67de40245_58 : Rule :=
  ⟨"主席团成员和代表团团长或者代表团推选的代表在主席团每次会议上发言", .condition, "每人", .option, "就同一议题发言两次"⟩
theorem rule_64f67de40245_58 (e : Evidence) :
    (review check_64f67de40245_58 e = .missing ∨ review check_64f67de40245_58 e = .prohibited) ↔
    conflict check_64f67de40245_58 e := conflict_iff check_64f67de40245_58 e
example : tests check_64f67de40245_58 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第十四条（节选）　新建、改建和扩建污水处理厂时，污泥处理处置设施应当与污水处理设施同时规划、同时建设、同时投入运行。
事项发生阶段核对
-/
def check_923ae85274b8_14 : Rule :=
  ⟨"新建、改建和扩建污水处理厂", .during, "污泥处理处置设施", .duty, "与污水处理设施同时规划、同时建设、同时投入运行"⟩
theorem rule_923ae85274b8_14 (e : Evidence) :
    (review check_923ae85274b8_14 e = .missing ∨ review check_923ae85274b8_14 e = .prohibited) ↔
    conflict check_923ae85274b8_14 e := conflict_iff check_923ae85274b8_14 e
example : tests check_923ae85274b8_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
