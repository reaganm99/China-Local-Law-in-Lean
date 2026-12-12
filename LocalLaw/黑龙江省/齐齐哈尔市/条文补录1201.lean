import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第十二条（节选）　分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人应当及时向秘书长报告。
及时办理
-/
def check_1d64eb3027bf_12 : Rule := ⟨.time, "分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人", "及时", "向秘书长报告"⟩
theorem rule_1d64eb3027bf_12 (e : Evidence) :
    review check_1d64eb3027bf_12 e = .complete ↔ fulfilled check_1d64eb3027bf_12 e :=
  complete_iff check_1d64eb3027bf_12 e
example : tests check_1d64eb3027bf_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第二十八条（节选）　专题询问中提出的意见交有关机关研究处理，有关机关应当及时向常务委员会提交研究处理情况报告。
及时办理
-/
def check_1d64eb3027bf_28 : Rule := ⟨.time, "专题询问中提出的意见交有关机关研究处理，有关机关", "及时", "向常务委员会提交研究处理情况报告"⟩
theorem rule_1d64eb3027bf_28 (e : Evidence) :
    review check_1d64eb3027bf_28 e = .complete ↔ fulfilled check_1d64eb3027bf_28 e :=
  complete_iff check_1d64eb3027bf_28 e
example : tests check_1d64eb3027bf_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第三十四条（节选）　常务委员会公布地方性法规、决议、决定、任免名单，应当及时在常务委员会公报、齐齐哈尔日报和市人民代表大会网站上刊载。
及时办理
-/
def check_1d64eb3027bf_34 : Rule := ⟨.time, "常务委员会公布地方性法规、决议、决定、任免名单，", "及时", "在常务委员会公报、齐齐哈尔日报和市人民代表大会网站上刊载"⟩
theorem rule_1d64eb3027bf_34 (e : Evidence) :
    review check_1d64eb3027bf_34 e = .complete ↔ fulfilled check_1d64eb3027bf_34 e :=
  complete_iff check_1d64eb3027bf_34 e
example : tests check_1d64eb3027bf_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文节选
第二十一条（节选）　物业服务人应当按照相关规定对物业服务事项和质量要求，
依指定依据办理
-/
def check_03e880ae9453_21 : Rule := ⟨.basis, "物业服务人", "按照相关规定", "对物业服务事项和质量要求"⟩
theorem rule_03e880ae9453_21 (e : Evidence) :
    review check_03e880ae9453_21 e = .complete ↔ fulfilled check_03e880ae9453_21 e :=
  complete_iff check_03e880ae9453_21 e
example : tests check_03e880ae9453_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文节选
第二十二条（节选）　物业保修期满后，业主专有部分出现危害安全、影响观瞻、妨碍公共利益以及其他影响物业正常使用情形时，业主或者物业使用人应当及时维修、养护，
及时办理
-/
def check_03e880ae9453_22 : Rule := ⟨.time, "物业保修期满后，业主专有部分出现危害安全、影响观瞻、妨碍公共利益以及其他影响物业正常使用情形时，业主或者物业使用人", "及时", "维修、养护"⟩
theorem rule_03e880ae9453_22 (e : Evidence) :
    review check_03e880ae9453_22 e = .complete ↔ fulfilled check_03e880ae9453_22 e :=
  complete_iff check_03e880ae9453_22 e
example : tests check_03e880ae9453_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第九条（节选）　市、县（市）、区人民政府应当定期对历史街区、历史建筑的保护工作进行检查、评估并将检查、评估情况向同级人民代表大会常务委员会报告。
周期办理
-/
def check_7677cf8e5ebb_9 : Rule := ⟨.period, "市、县（市）、区人民政府", "定期", "对历史街区、历史建筑的保护工作进行检查、评估并将检查、评估情况向同级人民代表大会常务委员会报告"⟩
theorem rule_7677cf8e5ebb_9 (e : Evidence) :
    review check_7677cf8e5ebb_9 e = .complete ↔ fulfilled check_7677cf8e5ebb_9 e :=
  complete_iff check_7677cf8e5ebb_9 e
example : tests check_7677cf8e5ebb_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第三十二条（节选）　历史建筑征收结束后，负责征收的部门应当及时告知住建部门，
及时办理
-/
def check_7677cf8e5ebb_32 : Rule := ⟨.time, "历史建筑征收结束后，负责征收的部门", "及时", "告知住建部门"⟩
theorem rule_7677cf8e5ebb_32 (e : Evidence) :
    review check_7677cf8e5ebb_32 e = .complete ↔ fulfilled check_7677cf8e5ebb_32 e :=
  complete_iff check_7677cf8e5ebb_32 e
example : tests check_7677cf8e5ebb_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第二十条（节选）　城市、镇总体规划的组织编制机关应当定期组织有关部门和专家对总体规划的实施情况进行评估，
周期办理
-/
def check_50564963874a_20 : Rule := ⟨.period, "城市、镇总体规划的组织编制机关", "定期", "组织有关部门和专家对总体规划的实施情况进行评估"⟩
theorem rule_50564963874a_20 (e : Evidence) :
    review check_50564963874a_20 e = .complete ↔ fulfilled check_50564963874a_20 e :=
  complete_iff check_50564963874a_20 e
example : tests check_50564963874a_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第五十条（节选）　城乡规划行政主管部门或者其他有关部门对举报或者控告，应当及时受理并组织核查、处理。
及时办理
-/
def check_50564963874a_50 : Rule := ⟨.time, "城乡规划行政主管部门或者其他有关部门对举报或者控告，", "及时", "受理并组织核查、处理"⟩
theorem rule_50564963874a_50 (e : Evidence) :
    review check_50564963874a_50 e = .complete ↔ fulfilled check_50564963874a_50 e :=
  complete_iff check_50564963874a_50 e
example : tests check_50564963874a_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文节选
第十八条（节选）　单位或者个人造成城市供水设施损坏，应当及时通知城市供水单位、二次供水运行维护单位，
及时办理
-/
def check_1245f874bc44_18 : Rule := ⟨.time, "单位或者个人造成城市供水设施损坏，", "及时", "通知城市供水单位、二次供水运行维护单位"⟩
theorem rule_1245f874bc44_18 (e : Evidence) :
    review check_1245f874bc44_18 e = .complete ↔ fulfilled check_1245f874bc44_18 e :=
  complete_iff check_1245f874bc44_18 e
example : tests check_1245f874bc44_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文节选
第三十条（节选）　用户应当按时缴纳水费，
按时办理
-/
def check_1245f874bc44_30 : Rule := ⟨.time, "用户", "按时", "缴纳水费"⟩
theorem rule_1245f874bc44_30 (e : Evidence) :
    review check_1245f874bc44_30 e = .complete ↔ fulfilled check_1245f874bc44_30 e :=
  complete_iff check_1245f874bc44_30 e
example : tests check_1245f874bc44_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第十六条（节选）　城市道路破损影响行人和车辆安全的，道路养护、维修责任单位应当及时组织抢修，
及时办理
-/
def check_a8236ae3b22d_16 : Rule := ⟨.time, "城市道路破损影响行人和车辆安全的，道路养护、维修责任单位", "及时", "组织抢修"⟩
theorem rule_a8236ae3b22d_16 (e : Evidence) :
    review check_a8236ae3b22d_16 e = .complete ↔ fulfilled check_a8236ae3b22d_16 e :=
  complete_iff check_a8236ae3b22d_16 e
example : tests check_a8236ae3b22d_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33524932027a
原文节选
第十八条（节选）　任何单位和个人发现燃气安全事故或者燃气安全事故隐患以及危及燃气安全的行为，应当立即告知燃气经营企业，
立即办理
-/
def check_4cbf957d3e1e_18 : Rule := ⟨.time, "任何单位和个人发现燃气安全事故或者燃气安全事故隐患以及危及燃气安全的行为，", "立即", "告知燃气经营企业"⟩
theorem rule_4cbf957d3e1e_18 (e : Evidence) :
    review check_4cbf957d3e1e_18 e = .complete ↔ fulfilled check_4cbf957d3e1e_18 e :=
  complete_iff check_4cbf957d3e1e_18 e
example : tests check_4cbf957d3e1e_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第十六条（节选）　停工场地应当及时整理并做必要覆盖；
及时办理
-/
def check_6677b34f8a8a_16 : Rule := ⟨.time, "停工场地", "及时", "整理并做必要覆盖"⟩
theorem rule_6677b34f8a8a_16 (e : Evidence) :
    review check_6677b34f8a8a_16 e = .complete ↔ fulfilled check_6677b34f8a8a_16 e :=
  complete_iff check_6677b34f8a8a_16 e
example : tests check_6677b34f8a8a_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85c3f9b81e40
原文节选
第十条（节选）　重大活动以及突发事件的办理（应对）部门，或者专门设立的临时机构，应当按照有关规定做好档案的收集、整理、保管、移交工作。
依指定依据办理
-/
def check_a537dee8cf8f_10 : Rule := ⟨.basis, "重大活动以及突发事件的办理（应对）部门，或者专门设立的临时机构，", "按照有关规定", "做好档案的收集、整理、保管、移交工作"⟩
theorem rule_a537dee8cf8f_10 (e : Evidence) :
    review check_a537dee8cf8f_10 e = .complete ↔ fulfilled check_a537dee8cf8f_10 e :=
  complete_iff check_a537dee8cf8f_10 e
example : tests check_a537dee8cf8f_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第十八条（节选）　市、县（市）区人民政府及其有关部门对自主择业、自主创业的残疾人，应当按照有关规定给予扶持。
依指定依据办理
-/
def check_c2108b97db0c_18 : Rule := ⟨.basis, "市、县（市）区人民政府及其有关部门对自主择业、自主创业的残疾人，", "按照有关规定", "给予扶持"⟩
theorem rule_c2108b97db0c_18 (e : Evidence) :
    review check_c2108b97db0c_18 e = .complete ↔ fulfilled check_c2108b97db0c_18 e :=
  complete_iff check_c2108b97db0c_18 e
example : tests check_c2108b97db0c_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第二十条（节选）　市、县（市）残疾人联合会、财政部门应当每年向社会公布残疾人就业保障金支出情况，
逐年办理
-/
def check_c2108b97db0c_20 : Rule := ⟨.period, "市、县（市）残疾人联合会、财政部门", "每年", "向社会公布残疾人就业保障金支出情况"⟩
theorem rule_c2108b97db0c_20 (e : Evidence) :
    review check_c2108b97db0c_20 e = .complete ↔ fulfilled check_c2108b97db0c_20 e :=
  complete_iff check_c2108b97db0c_20 e
example : tests check_c2108b97db0c_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第二十八条（节选）　各级人民政府和残疾人联合会应当定期举办残疾人文化艺术活动和残疾人群众体育活动，
周期办理
-/
def check_c2108b97db0c_28 : Rule := ⟨.period, "各级人民政府和残疾人联合会", "定期", "举办残疾人文化艺术活动和残疾人群众体育活动"⟩
theorem rule_c2108b97db0c_28 (e : Evidence) :
    review check_c2108b97db0c_28 e = .complete ↔ fulfilled check_c2108b97db0c_28 e :=
  complete_iff check_c2108b97db0c_28 e
example : tests check_c2108b97db0c_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08
原文节选
第十三条（节选）　养犬人在犬伤害他人时，应当立即将被伤者送至医疗卫生部门诊治，
立即办理
-/
def check_4db21f02bdcc_13 : Rule := ⟨.time, "养犬人在犬伤害他人时，", "立即", "将被伤者送至医疗卫生部门诊治"⟩
theorem rule_4db21f02bdcc_13 (e : Evidence) :
    review check_4db21f02bdcc_13 e = .complete ↔ fulfilled check_4db21f02bdcc_13 e :=
  complete_iff check_4db21f02bdcc_13 e
example : tests check_4db21f02bdcc_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
