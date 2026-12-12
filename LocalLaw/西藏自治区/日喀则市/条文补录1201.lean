import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第二十三条（节选）　被任命人员就职时应当依照法律规定公开进行宪法宣誓。
依指定依据办理
-/
def check_f515d6b96ae2_23 : Rule := ⟨.basis, "被任命人员就职时", "依照法律规定", "公开进行宪法宣誓"⟩
theorem rule_f515d6b96ae2_23 (e : Evidence) :
    review check_f515d6b96ae2_23 e = .complete ↔ fulfilled check_f515d6b96ae2_23 e :=
  complete_iff check_f515d6b96ae2_23 e
example : tests check_f515d6b96ae2_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第二十六条（节选）　常务委员会执法检查结束后，执法检查组应当及时提出执法检查报告，
及时办理
-/
def check_f515d6b96ae2_26 : Rule := ⟨.time, "常务委员会执法检查结束后，执法检查组", "及时", "提出执法检查报告"⟩
theorem rule_f515d6b96ae2_26 (e : Evidence) :
    review check_f515d6b96ae2_26 e = .complete ↔ fulfilled check_f515d6b96ae2_26 e :=
  complete_iff check_f515d6b96ae2_26 e
example : tests check_f515d6b96ae2_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第二十八条（节选）　有关的专门委员会的审议意见应当及时印发会议。
及时办理
-/
def check_64f67de40245_28 : Rule := ⟨.time, "有关的专门委员会的审议意见", "及时", "印发会议"⟩
theorem rule_64f67de40245_28 (e : Evidence) :
    review check_64f67de40245_28 e = .complete ↔ fulfilled check_64f67de40245_28 e :=
  complete_iff check_64f67de40245_28 e
example : tests check_64f67de40245_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第四十一条（节选）　提名人应当如实介绍所提名的候选人的情况。
如实提供
-/
def check_64f67de40245_41 : Rule := ⟨.truthful, "提名人", "如实", "介绍所提名的候选人的情况"⟩
theorem rule_64f67de40245_41 (e : Evidence) :
    review check_64f67de40245_41 e = .complete ↔ fulfilled check_64f67de40245_41 e :=
  complete_iff check_64f67de40245_41 e
example : tests check_64f67de40245_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第六十一条（节选）　市人民代表大会通过的地方性法规、决议、决定和主席团发布的公告，应当及时以国家通用语言文字在《日喀则日报》等媒体上公布，
及时办理
-/
def check_64f67de40245_61 : Rule := ⟨.time, "市人民代表大会通过的地方性法规、决议、决定和主席团发布的公告，", "及时", "以国家通用语言文字在《日喀则日报》等媒体上公布"⟩
theorem rule_64f67de40245_61 (e : Evidence) :
    review check_64f67de40245_61 e = .complete ↔ fulfilled check_64f67de40245_61 e :=
  complete_iff check_64f67de40245_61 e
example : tests check_64f67de40245_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第八条（节选）　市政公用设施验收合格后，应当及时移交城市管理主管部门或者相关职能部门管理维护，
及时办理
-/
def check_1dd3474418d0_8 : Rule := ⟨.time, "市政公用设施验收合格后，", "及时", "移交城市管理主管部门或者相关职能部门管理维护"⟩
theorem rule_1dd3474418d0_8 (e : Evidence) :
    review check_1dd3474418d0_8 e = .complete ↔ fulfilled check_1dd3474418d0_8 e :=
  complete_iff check_1dd3474418d0_8 e
example : tests check_1dd3474418d0_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第二十五条（节选）　卫生健康主管部门和生态环境主管部门、供水主管部门应当按照国家有关规定对供水水质进行检测。
依指定依据办理
-/
def check_ce05725505c1_25 : Rule := ⟨.basis, "卫生健康主管部门和生态环境主管部门、供水主管部门", "按照国家有关规定", "对供水水质进行检测"⟩
theorem rule_ce05725505c1_25 (e : Evidence) :
    review check_ce05725505c1_25 e = .complete ↔ fulfilled check_ce05725505c1_25 e :=
  complete_iff check_ce05725505c1_25 e
example : tests check_ce05725505c1_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第二十八条（节选）　公共排水与污水处理设施因发生管道破裂、堵塞、塌陷等故障需要挖掘道路、移植树木进行抢修的，维护运营单位应当及时告知城市管理、林业、公安机关交通管理等部门，
及时办理
-/
def check_923ae85274b8_28 : Rule := ⟨.time, "公共排水与污水处理设施因发生管道破裂、堵塞、塌陷等故障需要挖掘道路、移植树木进行抢修的，维护运营单位", "及时", "告知城市管理、林业、公安机关交通管理等部门"⟩
theorem rule_923ae85274b8_28 (e : Evidence) :
    review check_923ae85274b8_28 e = .complete ↔ fulfilled check_923ae85274b8_28 e :=
  complete_iff check_923ae85274b8_28 e
example : tests check_923ae85274b8_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文节选
第二十五条（节选）　河道采砂许可证有效期届满或者累计采砂量达到许可证规定的采砂控制量的（含工程性采砂采砂量达到批准量的），采砂人应当立即终止采砂，
立即办理
-/
def check_014df20eb905_25 : Rule := ⟨.time, "河道采砂许可证有效期届满或者累计采砂量达到许可证规定的采砂控制量的（含工程性采砂采砂量达到批准量的），采砂人", "立即", "终止采砂"⟩
theorem rule_014df20eb905_25 (e : Evidence) :
    review check_014df20eb905_25 e = .complete ↔ fulfilled check_014df20eb905_25 e :=
  complete_iff check_014df20eb905_25 e
example : tests check_014df20eb905_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文节选
第三十一条（节选）　采砂活动结束后，市、县（区）人民政府水行政主管部门应当会同相关部门对河道恢复情况进行验收，
会同办理
-/
def check_014df20eb905_31 : Rule := ⟨.joint, "采砂活动结束后，市、县（区）人民政府水行政主管部门", "会同相关部门", "对河道恢复情况进行验收"⟩
theorem rule_014df20eb905_31 (e : Evidence) :
    review check_014df20eb905_31 e = .complete ↔ fulfilled check_014df20eb905_31 e :=
  complete_iff check_014df20eb905_31 e
example : tests check_014df20eb905_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第三十八条（节选）　建筑物专有部分存在安全隐患，危及公共利益或者他人合法权益的，相关责任人应当及时修缮或者采取其他安全治理措施消除危险。
及时办理
-/
def check_b6f896f333dd_38 : Rule := ⟨.time, "建筑物专有部分存在安全隐患，危及公共利益或者他人合法权益的，相关责任人", "及时", "修缮或者采取其他安全治理措施消除危险"⟩
theorem rule_b6f896f333dd_38 (e : Evidence) :
    review check_b6f896f333dd_38 e = .complete ↔ fulfilled check_b6f896f333dd_38 e :=
  complete_iff check_b6f896f333dd_38 e
example : tests check_b6f896f333dd_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第三十一条（节选）　涉及国家秘密和商业秘密的非物质文化遗产代表性项目，应当按照有关法律、法规的规定进行传承和利用。
依指定依据办理
-/
def check_42c965811658_31 : Rule := ⟨.basis, "涉及国家秘密和商业秘密的非物质文化遗产代表性项目，", "按照有关法律、法规的规定", "进行传承和利用"⟩
theorem rule_42c965811658_31 (e : Evidence) :
    review check_42c965811658_31 e = .complete ↔ fulfilled check_42c965811658_31 e :=
  complete_iff check_42c965811658_31 e
example : tests check_42c965811658_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
