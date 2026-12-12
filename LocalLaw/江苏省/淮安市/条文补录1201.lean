import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
原文节选
第五条（节选）　农业农村部门应当会同有关部门编制乡村人居环境改善工作方案，
会同办理
-/
def check_cea68238e033_5 : Rule := ⟨.joint, "农业农村部门", "会同有关部门", "编制乡村人居环境改善工作方案"⟩
theorem rule_cea68238e033_5 (e : Evidence) :
    review check_cea68238e033_5 e = .complete ↔ fulfilled check_cea68238e033_5 e :=
  complete_iff check_cea68238e033_5 e
example : tests check_cea68238e033_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
原文节选
第二十六条（节选）　农用薄膜生产者、销售者和使用者应当及时回收废旧农用薄膜，
及时办理
-/
def check_cea68238e033_26 : Rule := ⟨.time, "农用薄膜生产者、销售者和使用者", "及时", "回收废旧农用薄膜"⟩
theorem rule_cea68238e033_26 (e : Evidence) :
    review check_cea68238e033_26 e = .complete ↔ fulfilled check_cea68238e033_26 e :=
  complete_iff check_cea68238e033_26 e
example : tests check_cea68238e033_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
原文节选
第二十八条（节选）　农药生产者、销售者和使用者应当及时回收农药包装废弃物，
及时办理
-/
def check_cea68238e033_28 : Rule := ⟨.time, "农药生产者、销售者和使用者", "及时", "回收农药包装废弃物"⟩
theorem rule_cea68238e033_28 (e : Evidence) :
    review check_cea68238e033_28 e = .complete ↔ fulfilled check_cea68238e033_28 e :=
  complete_iff check_cea68238e033_28 e
example : tests check_cea68238e033_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第十四条（节选）　供水、排水、供电、供气、供热、通信网络等公用企业事业单位应当向社会公开服务范围、标准、收费、流程、完成时限等信息，
社会公开
-/
def check_86e46b5115c1_14 : Rule := ⟨.publicNotice, "供水、排水、供电、供气、供热、通信网络等公用企业事业单位", "向社会", "公开服务范围、标准、收费、流程、完成时限等信息"⟩
theorem rule_86e46b5115c1_14 (e : Evidence) :
    review check_86e46b5115c1_14 e = .complete ↔ fulfilled check_86e46b5115c1_14 e :=
  complete_iff check_86e46b5115c1_14 e
example : tests check_86e46b5115c1_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市住宅小区电动自行车充电安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b328f11319e4
原文节选
第三条（节选）　镇人民政府、街道办事处应当及时推动电动自行车集中充电设施建设，
及时办理
-/
def check_2ab5bfabcb36_3 : Rule := ⟨.time, "镇人民政府、街道办事处", "及时", "推动电动自行车集中充电设施建设"⟩
theorem rule_2ab5bfabcb36_3 (e : Evidence) :
    review check_2ab5bfabcb36_3 e = .complete ↔ fulfilled check_2ab5bfabcb36_3 e :=
  complete_iff check_2ab5bfabcb36_3 e
example : tests check_2ab5bfabcb36_3 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市住宅小区电动自行车充电安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b328f11319e4
原文节选
第六条（节选）　劝阻、制止无效的，应当及时向镇人民政府、街道办事处或者公安派出所、消防救援机构报告，
及时办理
-/
def check_2ab5bfabcb36_6 : Rule := ⟨.time, "劝阻、制止无效的，", "及时", "向镇人民政府、街道办事处或者公安派出所、消防救援机构报告"⟩
theorem rule_2ab5bfabcb36_6 (e : Evidence) :
    review check_2ab5bfabcb36_6 e = .complete ↔ fulfilled check_2ab5bfabcb36_6 e :=
  complete_iff check_2ab5bfabcb36_6 e
example : tests check_2ab5bfabcb36_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第四十九条（节选）　市物业管理主管部门应当会同市市场监督管理部门制定物业服务合同示范文本。
会同办理
-/
def check_103ab5ba880e_49 : Rule := ⟨.joint, "市物业管理主管部门", "会同市市场监督管理部门", "制定物业服务合同示范文本"⟩
theorem rule_103ab5ba880e_49 (e : Evidence) :
    review check_103ab5ba880e_49 e = .complete ↔ fulfilled check_103ab5ba880e_49 e :=
  complete_iff check_103ab5ba880e_49 e
example : tests check_103ab5ba880e_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文节选
第三十条（节选）　发现住宅电梯存在严重事故隐患，应当及时告知电梯使用单位停止使用电梯，
及时办理
-/
def check_ff2e9311b668_30 : Rule := ⟨.time, "发现住宅电梯存在严重事故隐患，", "及时", "告知电梯使用单位停止使用电梯"⟩
theorem rule_ff2e9311b668_30 (e : Evidence) :
    review check_ff2e9311b668_30 e = .complete ↔ fulfilled check_ff2e9311b668_30 e :=
  complete_iff check_ff2e9311b668_30 e
example : tests check_ff2e9311b668_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第五十八条（节选）　常务委员会应当定期对地方性法规进行清理，
周期办理
-/
def check_979ba8366144_58 : Rule := ⟨.period, "常务委员会", "定期", "对地方性法规进行清理"⟩
theorem rule_979ba8366144_58 (e : Evidence) :
    review check_979ba8366144_58 e = .complete ↔ fulfilled check_979ba8366144_58 e :=
  complete_iff check_979ba8366144_58 e
example : tests check_979ba8366144_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第二十七条（节选）　应当定期检查古淮河河道淤积和水土保持情况，
周期办理
-/
def check_886a0c835495_27 : Rule := ⟨.period, "", "定期", "检查古淮河河道淤积和水土保持情况"⟩
theorem rule_886a0c835495_27 (e : Evidence) :
    review check_886a0c835495_27 e = .complete ↔ fulfilled check_886a0c835495_27 e :=
  complete_iff check_886a0c835495_27 e
example : tests check_886a0c835495_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市周恩来纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
原文节选
第三十二条（节选）　纪念地管理局应当定期组织周恩来崇高精神宣讲活动，
周期办理
-/
def check_82a6b1e7246f_32 : Rule := ⟨.period, "纪念地管理局", "定期", "组织周恩来崇高精神宣讲活动"⟩
theorem rule_82a6b1e7246f_32 (e : Evidence) :
    review check_82a6b1e7246f_32 e = .complete ↔ fulfilled check_82a6b1e7246f_32 e :=
  complete_iff check_82a6b1e7246f_32 e
example : tests check_82a6b1e7246f_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第二十三条（节选）　地下管线工程施工中，地下管线施工单位发现可能影响其他地下管线安全或者因施工损坏地下管线的，应当立即停止施工，
立即办理
-/
def check_519bd1f33e7f_23 : Rule := ⟨.time, "地下管线工程施工中，地下管线施工单位发现可能影响其他地下管线安全或者因施工损坏地下管线的，", "立即", "停止施工"⟩
theorem rule_519bd1f33e7f_23 (e : Evidence) :
    review check_519bd1f33e7f_23 e = .complete ↔ fulfilled check_519bd1f33e7f_23 e :=
  complete_iff check_519bd1f33e7f_23 e
example : tests check_519bd1f33e7f_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第九条（节选）　新发现的大运河文化遗产，应当及时纳入保护名录。
及时办理
-/
def check_6d9eb4f7537e_9 : Rule := ⟨.time, "新发现的大运河文化遗产，", "及时", "纳入保护名录"⟩
theorem rule_6d9eb4f7537e_9 (e : Evidence) :
    review check_6d9eb4f7537e_9 e = .complete ↔ fulfilled check_6d9eb4f7537e_9 e :=
  complete_iff check_6d9eb4f7537e_9 e
example : tests check_6d9eb4f7537e_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第十九条（节选）　市、县（区）文化主管部门应当会同有关部门制定大运河文化遗产保护应急预案，
会同办理
-/
def check_6d9eb4f7537e_19 : Rule := ⟨.joint, "市、县（区）文化主管部门", "会同有关部门", "制定大运河文化遗产保护应急预案"⟩
theorem rule_6d9eb4f7537e_19 (e : Evidence) :
    review check_6d9eb4f7537e_19 e = .complete ↔ fulfilled check_6d9eb4f7537e_19 e :=
  complete_iff check_6d9eb4f7537e_19 e
example : tests check_6d9eb4f7537e_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文节选
第三十七条（节选）　施工单位应当及时清运工程施工过程中产生的建筑垃圾。
及时办理
-/
def check_3abed9de5f4e_37 : Rule := ⟨.time, "施工单位", "及时", "清运工程施工过程中产生的建筑垃圾"⟩
theorem rule_3abed9de5f4e_37 (e : Evidence) :
    review check_3abed9de5f4e_37 e = .complete ↔ fulfilled check_3abed9de5f4e_37 e :=
  complete_iff check_3abed9de5f4e_37 e
example : tests check_3abed9de5f4e_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
原文节选
第六条（节选）　市、县城市管理部门应当会同自然资源和规划等部门编制本行政区域环境卫生专项规划，
会同办理
-/
def check_34dc7f8cd778_6 : Rule := ⟨.joint, "市、县城市管理部门", "会同自然资源和规划等部门", "编制本行政区域环境卫生专项规划"⟩
theorem rule_34dc7f8cd778_6 (e : Evidence) :
    review check_34dc7f8cd778_6 e = .complete ↔ fulfilled check_34dc7f8cd778_6 e :=
  complete_iff check_34dc7f8cd778_6 e
example : tests check_34dc7f8cd778_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第十一条（节选）　文物行政部门应当定期组织文物普查。
周期办理
-/
def check_0cf3cf18efbb_11 : Rule := ⟨.period, "文物行政部门", "定期", "组织文物普查"⟩
theorem rule_0cf3cf18efbb_11 (e : Evidence) :
    review check_0cf3cf18efbb_11 e = .complete ↔ fulfilled check_0cf3cf18efbb_11 e :=
  complete_iff check_0cf3cf18efbb_11 e
example : tests check_0cf3cf18efbb_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第四十条（节选）　文物行政部门应当及时公布社会力量参与文物保护利用的项目清单，
及时办理
-/
def check_0cf3cf18efbb_40 : Rule := ⟨.time, "文物行政部门", "及时", "公布社会力量参与文物保护利用的项目清单"⟩
theorem rule_0cf3cf18efbb_40 (e : Evidence) :
    review check_0cf3cf18efbb_40 e = .complete ↔ fulfilled check_0cf3cf18efbb_40 e :=
  complete_iff check_0cf3cf18efbb_40 e
example : tests check_0cf3cf18efbb_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第四十三条（节选）　市、县（区）人民政府应当定期向本级人民代表大会常务委员会报告文物保护工作，
周期办理
-/
def check_0cf3cf18efbb_43 : Rule := ⟨.period, "市、县（区）人民政府", "定期", "向本级人民代表大会常务委员会报告文物保护工作"⟩
theorem rule_0cf3cf18efbb_43 (e : Evidence) :
    review check_0cf3cf18efbb_43 e = .complete ↔ fulfilled check_0cf3cf18efbb_43 e :=
  complete_iff check_0cf3cf18efbb_43 e
example : tests check_0cf3cf18efbb_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第十条（节选）　市、县（区）自然资源主管部门应当会同有关部门编制本行政区域湿地保护规划，
会同办理
-/
def check_bfc91567ae57_10 : Rule := ⟨.joint, "市、县（区）自然资源主管部门", "会同有关部门", "编制本行政区域湿地保护规划"⟩
theorem rule_bfc91567ae57_10 (e : Evidence) :
    review check_bfc91567ae57_10 e = .complete ↔ fulfilled check_bfc91567ae57_10 e :=
  complete_iff check_bfc91567ae57_10 e
example : tests check_bfc91567ae57_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
