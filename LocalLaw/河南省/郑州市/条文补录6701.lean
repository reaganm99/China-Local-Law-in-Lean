import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《郑州市公共场所禁止吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019309500ce003fa
原文节选
第六条（节选）　教育、卫生健康、文化广电和旅游、新闻出版等部门和单位应当开展吸烟有害健康和公共场所禁止吸烟的宣传教育。
同一记录办理事项核对
-/
def check_c7120acc21f7_6 : Rule :=
  ⟨"教育、卫生健康、文化广电和旅游、新闻出版等部门和单位应当", false, .actCarryOut, "吸烟有害健康和公共场所禁止吸烟的宣传教育"⟩
theorem rule_c7120acc21f7_6 (e : Evidence) :
    review check_c7120acc21f7_6 e = .matched ↔ backed check_c7120acc21f7_6 e :=
  matched_iff check_c7120acc21f7_6 e
example : tests check_c7120acc21f7_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第十五条（节选）　农村财务管理必须建立健全财务开支审批制度。
同一记录办理事项核对
-/
def check_ca8aee5d1914_15 : Rule :=
  ⟨"农村财务管理必须", false, .actBuildAndImprove, "财务开支审批制度"⟩
theorem rule_ca8aee5d1914_15 (e : Evidence) :
    review check_ca8aee5d1914_15 e = .matched ↔ backed check_ca8aee5d1914_15 e :=
  matched_iff check_ca8aee5d1914_15 e
example : tests check_ca8aee5d1914_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第十八条（节选）　村民委员会、村民小组应当建立固定资产明细账，
同一记录办理事项核对
-/
def check_ca8aee5d1914_18 : Rule :=
  ⟨"村民委员会、村民小组应当", false, .actBuild, "固定资产明细账"⟩
theorem rule_ca8aee5d1914_18 (e : Evidence) :
    review check_ca8aee5d1914_18 e = .matched ↔ backed check_ca8aee5d1914_18 e :=
  matched_iff check_ca8aee5d1914_18 e
example : tests check_ca8aee5d1914_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第五十一条（节选）　分期领取建设工程规划许可证的，城乡规划主管部门应当明确各类配套设施的建设时序，
同一记录办理事项核对
-/
def check_61601bbe5521_51 : Rule :=
  ⟨"分期领取建设工程规划许可证的，城乡规划主管部门应当", false, .actSpecify, "各类配套设施的建设时序"⟩
theorem rule_61601bbe5521_51 (e : Evidence) :
    review check_61601bbe5521_51 e = .matched ↔ backed check_61601bbe5521_51 e :=
  matched_iff check_61601bbe5521_51 e
example : tests check_61601bbe5521_51 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第四十五条（节选）　使用城市公共供水的二次供水设施应当设置足够调蓄容量的储水设施，
同一记录办理事项核对
-/
def check_9ce0e58db64b_45 : Rule :=
  ⟨"使用城市公共供水的二次供水设施应当", false, .actSetUp, "足够调蓄容量的储水设施"⟩
theorem rule_9ce0e58db64b_45 (e : Evidence) :
    review check_9ce0e58db64b_45 e = .matched ↔ backed check_9ce0e58db64b_45 e :=
  matched_iff check_9ce0e58db64b_45 e
example : tests check_9ce0e58db64b_45 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第四十八条（节选）　使用城市公共供水的二次供水设施，按照平等、自愿、协商的原则，可以移交城市公共供水企业统一管理、维护。
同一记录可选事项核对
-/
def check_9ce0e58db64b_48 : Rule :=
  ⟨"使用城市公共供水的二次供水设施，按照平等、自愿、协商的原则，可以", true, .actTransfer, "城市公共供水企业统一管理、维护"⟩
theorem rule_9ce0e58db64b_48 (e : Evidence) :
    review check_9ce0e58db64b_48 e = .matched ↔ backed check_9ce0e58db64b_48 e :=
  matched_iff check_9ce0e58db64b_48 e
example : tests check_9ce0e58db64b_48 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第十九条（节选）　并可以采取企业筹资、社会融资等多种方式筹集资金。
同一记录可选事项核对
-/
def check_30f08d120002_19 : Rule :=
  ⟨"并可以", true, .actTake, "企业筹资、社会融资等多种方式筹集资金"⟩
theorem rule_30f08d120002_19 (e : Evidence) :
    review check_30f08d120002_19 e = .matched ↔ backed check_30f08d120002_19 e :=
  matched_iff check_30f08d120002_19 e
example : tests check_30f08d120002_19 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第二十条（节选）　机动车、非机动车停车场地应当设置明显标志，
同一记录办理事项核对
-/
def check_6c397e3ba8c3_20 : Rule :=
  ⟨"机动车、非机动车停车场地应当", false, .actSetUp, "明显标志"⟩
theorem rule_6c397e3ba8c3_20 (e : Evidence) :
    review check_6c397e3ba8c3_20 e = .matched ↔ backed check_6c397e3ba8c3_20 e :=
  matched_iff check_6c397e3ba8c3_20 e
example : tests check_6c397e3ba8c3_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第七条（节选）　县（市）、区人民政府应当明确具体部门主管本辖区城市更新工作。
同一记录办理事项核对
-/
def check_acfc08276f16_7 : Rule :=
  ⟨"县（市）、区人民政府应当", false, .actSpecify, "具体部门主管本辖区城市更新工作"⟩
theorem rule_acfc08276f16_7 (e : Evidence) :
    review check_acfc08276f16_7 e = .matched ↔ backed check_acfc08276f16_7 e :=
  matched_iff check_acfc08276f16_7 e
example : tests check_acfc08276f16_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第三十二条（节选）　审批手续不全或者现状与原审批不符的建筑，县（市）、区人民政府应当组织有关部门进行调查、认定，
同一记录办理事项核对
-/
def check_acfc08276f16_32 : Rule :=
  ⟨"审批手续不全或者现状与原审批不符的建筑，县（市）、区人民政府应当", false, .actOrganize, "有关部门进行调查、认定"⟩
theorem rule_acfc08276f16_32 (e : Evidence) :
    review check_acfc08276f16_32 e = .matched ↔ backed check_acfc08276f16_32 e :=
  matched_iff check_acfc08276f16_32 e
example : tests check_acfc08276f16_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第十三条（节选）　公民、法人和其他组织应当遵守大气污染防治法律、法规，
同一记录办理事项核对
-/
def check_9879d3c21ec6_13 : Rule :=
  ⟨"公民、法人和其他组织应当", false, .actObserve, "大气污染防治法律、法规"⟩
theorem rule_9879d3c21ec6_13 (e : Evidence) :
    review check_9879d3c21ec6_13 e = .matched ↔ backed check_9879d3c21ec6_13 e :=
  matched_iff check_9879d3c21ec6_13 e
example : tests check_9879d3c21ec6_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第四十一条（节选）　建筑垃圾资源化处置场、渣土消纳场、垃圾填埋场应当实施分区作业，
同一记录办理事项核对
-/
def check_9879d3c21ec6_41 : Rule :=
  ⟨"建筑垃圾资源化处置场、渣土消纳场、垃圾填埋场应当", false, .actApply, "分区作业"⟩
theorem rule_9879d3c21ec6_41 (e : Evidence) :
    review check_9879d3c21ec6_41 e = .matched ↔ backed check_9879d3c21ec6_41 e :=
  matched_iff check_9879d3c21ec6_41 e
example : tests check_9879d3c21ec6_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第三十条（节选）　客运出租汽车驾驶员在营运中应当提供优质服务，
同一记录办理事项核对
-/
def check_ab3eb89e0c19_30 : Rule :=
  ⟨"客运出租汽车驾驶员在营运中应当", false, .actSupply, "优质服务"⟩
theorem rule_ab3eb89e0c19_30 (e : Evidence) :
    review check_ab3eb89e0c19_30 e = .matched ↔ backed check_ab3eb89e0c19_30 e :=
  matched_iff check_ab3eb89e0c19_30 e
example : tests check_ab3eb89e0c19_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第三十九条（节选）　客运出租汽车经营者及驾驶员应当接受客运出租汽车管理机构依法实施的稽查，
同一记录办理事项核对
-/
def check_ab3eb89e0c19_39 : Rule :=
  ⟨"客运出租汽车经营者及驾驶员应当", false, .actUndergo, "客运出租汽车管理机构依法实施的稽查"⟩
theorem rule_ab3eb89e0c19_39 (e : Evidence) :
    review check_ab3eb89e0c19_39 e = .matched ↔ backed check_ab3eb89e0c19_39 e :=
  matched_iff check_ab3eb89e0c19_39 e
example : tests check_ab3eb89e0c19_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第三十条（节选）　高处作业吊篮经检测合格后方可使用，其安装、拆卸作业应当编制专项施工方案，
同一记录办理事项核对
-/
def check_679eae8673c3_30 : Rule :=
  ⟨"高处作业吊篮经检测合格后方可使用，其安装、拆卸作业应当", false, .actPrepare, "专项施工方案"⟩
theorem rule_679eae8673c3_30 (e : Evidence) :
    review check_679eae8673c3_30 e = .matched ↔ backed check_679eae8673c3_30 e :=
  matched_iff check_679eae8673c3_30 e
example : tests check_679eae8673c3_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文节选
第六条（节选）　机关、团体、企业、事业等单位应当履行单位消防安全职责，
同一记录办理事项核对
-/
def check_7c90de807578_6 : Rule :=
  ⟨"机关、团体、企业、事业等单位应当", false, .actFulfill, "单位消防安全职责"⟩
theorem rule_7c90de807578_6 (e : Evidence) :
    review check_7c90de807578_6 e = .matched ↔ backed check_7c90de807578_6 e :=
  matched_iff check_7c90de807578_6 e
example : tests check_7c90de807578_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第二十六条（节选）　市林业行政部门应当建立湿地保护专家库，
同一记录办理事项核对
-/
def check_2f7b9219ebfa_26 : Rule :=
  ⟨"市林业行政部门应当", false, .actBuild, "湿地保护专家库"⟩
theorem rule_2f7b9219ebfa_26 (e : Evidence) :
    review check_2f7b9219ebfa_26 e = .matched ↔ backed check_2f7b9219ebfa_26 e :=
  matched_iff check_2f7b9219ebfa_26 e
example : tests check_2f7b9219ebfa_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第二十八条（节选）　用户和燃气企业对燃气计量装置的准确度有异议的，可以提出校验，
同一记录可选事项核对
-/
def check_c436ee3d9097_28 : Rule :=
  ⟨"用户和燃气企业对燃气计量装置的准确度有异议的，可以", true, .actPropose, "校验"⟩
theorem rule_c436ee3d9097_28 (e : Evidence) :
    review check_c436ee3d9097_28 e = .matched ↔ backed check_c436ee3d9097_28 e :=
  matched_iff check_c436ee3d9097_28 e
example : tests check_c436ee3d9097_28 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第三十六条（节选）　物业服务人应当健全物业服务质量保障措施，
同一记录办理事项核对
-/
def check_b41c2e8766ba_36 : Rule :=
  ⟨"物业服务人应当", false, .actStrengthen, "物业服务质量保障措施"⟩
theorem rule_b41c2e8766ba_36 (e : Evidence) :
    review check_b41c2e8766ba_36 e = .matched ↔ backed check_b41c2e8766ba_36 e :=
  matched_iff check_b41c2e8766ba_36 e
example : tests check_b41c2e8766ba_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第二十五条（节选）　开采矿产资源应当采取合理的开采顺序、开采方法和选矿工艺，
同一记录办理事项核对
-/
def check_6360480652f7_25 : Rule :=
  ⟨"开采矿产资源应当", false, .actTake, "合理的开采顺序、开采方法和选矿工艺"⟩
theorem rule_6360480652f7_25 (e : Evidence) :
    review check_6360480652f7_25 e = .matched ↔ backed check_6360480652f7_25 e :=
  matched_iff check_6360480652f7_25 e
example : tests check_6360480652f7_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第四条（节选）　公民在行使集会、游行、示威的权利的时候，必须遵守宪法和法律，
同一记录办理事项核对
-/
def check_7acf1d803c0b_4 : Rule :=
  ⟨"公民在行使集会、游行、示威的权利的时候，必须", false, .actObserve, "宪法和法律"⟩
theorem rule_7acf1d803c0b_4 (e : Evidence) :
    review check_7acf1d803c0b_4 e = .matched ↔ backed check_7acf1d803c0b_4 e :=
  matched_iff check_7acf1d803c0b_4 e
example : tests check_7acf1d803c0b_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
