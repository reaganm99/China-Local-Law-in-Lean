import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第十七条（节选）　有关专门委员会、常务委员会有关工作机构应当提前参与有关方面的法规草案起草工作。
行动时效性核对
-/
def check_9a18f0e06cd7_17 : Rule := ⟨"有关专门委员会、常务委员会有关工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_9a18f0e06cd7_17 (e : Evidence) :
    review check_9a18f0e06cd7_17 e = .met ↔ fulfilled check_9a18f0e06cd7_17 e :=
  met_iff check_9a18f0e06cd7_17 e
example : tests check_9a18f0e06cd7_17 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第二十五条（节选）　市人民代表大会举行会议，应当合理安排会议日程，
办理程度核对
-/
def check_89354d4785b3_25 : Rule := ⟨"市人民代表大会举行会议，", .quality, "合理", "安排会议日程"⟩
theorem rule_89354d4785b3_25 (e : Evidence) :
    review check_89354d4785b3_25 e = .met ↔ fulfilled check_89354d4785b3_25 e :=
  met_iff check_89354d4785b3_25 e
example : tests check_89354d4785b3_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第二十一条（节选）　市、区人民政府应当严格保护历史城区中轴线的空间次序，
办理程度核对
-/
def check_25f57fdafde8_21 : Rule := ⟨"市、区人民政府", .quality, "严格", "保护历史城区中轴线的空间次序"⟩
theorem rule_25f57fdafde8_21 (e : Evidence) :
    review check_25f57fdafde8_21 e = .met ↔ fulfilled check_25f57fdafde8_21 e :=
  met_iff check_25f57fdafde8_21 e
example : tests check_25f57fdafde8_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第二条（节选）　城镇新区、开发区、园区等应当统一纳入城乡规划管理。
办理程度核对
-/
def check_563a7d952d40_2 : Rule := ⟨"城镇新区、开发区、园区等", .quality, "统一", "纳入城乡规划管理"⟩
theorem rule_563a7d952d40_2 (e : Evidence) :
    review check_563a7d952d40_2 e = .met ↔ fulfilled check_563a7d952d40_2 e :=
  met_iff check_563a7d952d40_2 e
example : tests check_563a7d952d40_2 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第九条（节选）　编制城乡规划应当依法确定规划的强制性内容。
行动合法性核对
-/
def check_563a7d952d40_9 : Rule := ⟨"编制城乡规划", .lawful, "依法", "确定规划的强制性内容"⟩
theorem rule_563a7d952d40_9 (e : Evidence) :
    review check_563a7d952d40_9 e = .met ↔ fulfilled check_563a7d952d40_9 e :=
  met_iff check_563a7d952d40_9 e
example : tests check_563a7d952d40_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第九条（节选）　新闻媒体应当积极宣传文明行为规范、文明礼仪，
办理程度核对
-/
def check_f90cb62a7e56_9 : Rule := ⟨"新闻媒体", .quality, "积极", "宣传文明行为规范、文明礼仪"⟩
theorem rule_f90cb62a7e56_9 (e : Evidence) :
    review check_f90cb62a7e56_9 e = .met ↔ fulfilled check_f90cb62a7e56_9 e :=
  met_iff check_f90cb62a7e56_9 e
example : tests check_f90cb62a7e56_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市河道防洪岸线管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265
原文节选
第十五条（节选）　在防洪工程保护区域内生产、经营的单位和个人，应当按国家规定交纳防洪工程维护费。
行动与明示依据核对
-/
def check_934be0f954a0_15 : Rule := ⟨"在防洪工程保护区域内生产、经营的单位和个人，", .reference, "按国家规定", "交纳防洪工程维护费"⟩
theorem rule_934be0f954a0_15 (e : Evidence) :
    review check_934be0f954a0_15 e = .met ↔ fulfilled check_934be0f954a0_15 e :=
  met_iff check_934be0f954a0_15 e
example : tests check_934be0f954a0_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第十五条（节选）　船舶试航应当按照船舶最低安全配员要求配备适任船员，
行动与明示依据核对
-/
def check_229fb5a4feb6_15 : Rule := ⟨"船舶试航", .reference, "按照船舶最低安全配员要求", "配备适任船员"⟩
theorem rule_229fb5a4feb6_15 (e : Evidence) :
    review check_229fb5a4feb6_15 e = .met ↔ fulfilled check_229fb5a4feb6_15 e :=
  met_iff check_229fb5a4feb6_15 e
example : tests check_229fb5a4feb6_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第十一条（节选）　市、县（市、区）人民政府应当逐步组织对未实施物业服务的旧住宅区域实施综合改造。
办理程度核对
-/
def check_e2cc5eec283e_11 : Rule := ⟨"市、县（市、区）人民政府", .quality, "逐步", "组织对未实施物业服务的旧住宅区域实施综合改造"⟩
theorem rule_e2cc5eec283e_11 (e : Evidence) :
    review check_e2cc5eec283e_11 e = .met ↔ fulfilled check_e2cc5eec283e_11 e :=
  met_iff check_e2cc5eec283e_11 e
example : tests check_e2cc5eec283e_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第十八条（节选）　在物业服务区域内，业主大会、业主委员会应当积极配合相关村（居）民委员会依法履行自治管理职责。
办理程度核对
-/
def check_e2cc5eec283e_18 : Rule := ⟨"在物业服务区域内，业主大会、业主委员会", .quality, "积极", "配合相关村（居）民委员会依法履行自治管理职责"⟩
theorem rule_e2cc5eec283e_18 (e : Evidence) :
    review check_e2cc5eec283e_18 e = .met ↔ fulfilled check_e2cc5eec283e_18 e :=
  met_iff check_e2cc5eec283e_18 e
example : tests check_e2cc5eec283e_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第二十五条（节选）　查验结束后，双方应当按照规定签订承接查验书。
行动与明示依据核对
-/
def check_e2cc5eec283e_25 : Rule := ⟨"查验结束后，双方", .reference, "按照规定", "签订承接查验书"⟩
theorem rule_e2cc5eec283e_25 (e : Evidence) :
    review check_e2cc5eec283e_25 e = .met ↔ fulfilled check_e2cc5eec283e_25 e :=
  met_iff check_e2cc5eec283e_25 e
example : tests check_e2cc5eec283e_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第三十五条（节选）　果蔬生产基地和新建集贸市场应当按照标准配置废弃果蔬就地处置设施，
行动与明示依据核对
-/
def check_f7489d76a3d3_35 : Rule := ⟨"果蔬生产基地和新建集贸市场", .reference, "按照标准", "配置废弃果蔬就地处置设施"⟩
theorem rule_f7489d76a3d3_35 (e : Evidence) :
    review check_f7489d76a3d3_35 e = .met ↔ fulfilled check_f7489d76a3d3_35 e :=
  met_iff check_f7489d76a3d3_35 e
example : tests check_f7489d76a3d3_35 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第七条（节选）　因建设需要，经批准拆除私营企业合法生产经营场所的，建设单位应当依法给予安置、补偿。
行动合法性核对
-/
def check_25865606be1a_7 : Rule := ⟨"因建设需要，经批准拆除私营企业合法生产经营场所的，建设单位", .lawful, "依法", "给予安置、补偿"⟩
theorem rule_25865606be1a_7 (e : Evidence) :
    review check_25865606be1a_7 e = .met ↔ fulfilled check_25865606be1a_7 e :=
  met_iff check_25865606be1a_7 e
example : tests check_25865606be1a_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8
原文节选
第十三条（节选）　税务部门对符合条件的技术开发、技术转让、技术咨询和技术服务，应当按国家有关规定给予减免税收的优惠待遇。
行动与明示依据核对
-/
def check_22c06a0b0122_13 : Rule := ⟨"税务部门对符合条件的技术开发、技术转让、技术咨询和技术服务，", .reference, "按国家有关规定", "给予减免税收的优惠待遇"⟩
theorem rule_22c06a0b0122_13 (e : Evidence) :
    review check_22c06a0b0122_13 e = .met ↔ fulfilled check_22c06a0b0122_13 e :=
  met_iff check_22c06a0b0122_13 e
example : tests check_22c06a0b0122_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市绿化保护带若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3435fa8d6264
原文节选
第七条（节选）　植树造林的财政资金，应当优先安排用于绿化保护带建设和管护。
行动优先性核对
-/
def check_f7de1b83eb1d_7 : Rule := ⟨"植树造林的财政资金，", .priority, "优先", "安排用于绿化保护带建设和管护"⟩
theorem rule_f7de1b83eb1d_7 (e : Evidence) :
    review check_f7de1b83eb1d_7 e = .met ↔ fulfilled check_f7de1b83eb1d_7 e :=
  met_iff check_f7de1b83eb1d_7 e
example : tests check_f7de1b83eb1d_7 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市绿化保护带若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3435fa8d6264
原文节选
第八条（节选）　市和有关县（市）、区人民政府组织开展全民义务植树活动，单位和公民应当积极参加绿化保护带建设和管护。
办理程度核对
-/
def check_f7de1b83eb1d_8 : Rule := ⟨"市和有关县（市）、区人民政府组织开展全民义务植树活动，单位和公民", .quality, "积极", "参加绿化保护带建设和管护"⟩
theorem rule_f7de1b83eb1d_8 (e : Evidence) :
    review check_f7de1b83eb1d_8 e = .met ↔ fulfilled check_f7de1b83eb1d_8 e :=
  met_iff check_f7de1b83eb1d_8 e
example : tests check_f7de1b83eb1d_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市绿化保护带若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3435fa8d6264
原文节选
第十条（节选）　建设单位必须按照经批准的设计方案进行施工。
行动与明示依据核对
-/
def check_f7de1b83eb1d_10 : Rule := ⟨"建设单位", .reference, "按照经批准的设计方案", "进行施工"⟩
theorem rule_f7de1b83eb1d_10 (e : Evidence) :
    review check_f7de1b83eb1d_10 e = .met ↔ fulfilled check_f7de1b83eb1d_10 e :=
  met_iff check_f7de1b83eb1d_10 e
example : tests check_f7de1b83eb1d_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83
原文节选
第四条（节选）　供电企业和用户应当根据平等自愿、协商一致的原则签订供用电合同，
行动与明示依据核对
-/
def check_3bb53ac0bd19_4 : Rule := ⟨"供电企业和用户", .reference, "根据平等自愿、协商一致的原则", "签订供用电合同"⟩
theorem rule_3bb53ac0bd19_4 (e : Evidence) :
    review check_3bb53ac0bd19_4 e = .met ↔ fulfilled check_3bb53ac0bd19_4 e :=
  met_iff check_3bb53ac0bd19_4 e
example : tests check_3bb53ac0bd19_4 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第十一条（节选）　福清市人民政府有关部门应当积极支持和配合开发区管委会的工作，
办理程度核对
-/
def check_30687452a989_11 : Rule := ⟨"福清市人民政府有关部门", .quality, "积极", "支持和配合开发区管委会的工作"⟩
theorem rule_30687452a989_11 (e : Evidence) :
    review check_30687452a989_11 e = .met ↔ fulfilled check_30687452a989_11 e :=
  met_iff check_30687452a989_11 e
example : tests check_30687452a989_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
