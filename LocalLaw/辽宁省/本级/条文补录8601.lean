import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第五十一条（节选）　除国家和省有关规定外，各级政府及其有关部门不得对自贸试验区内的企业开展评比、达标等活动。
禁止事项明示除外核对
-/
def check_717d784f77f3_51 : Rule :=
  ⟨"各级政府及其有关部门", .ban, "对自贸试验区内的企业开展评比、达标等活动", "国家和省有关规定"⟩
theorem rule_717d784f77f3_51 (e : Evidence) :
    (review check_717d784f77f3_51 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_717d784f77f3_51.exception = .yes) ∧
    (review check_717d784f77f3_51 e = ordinary check_717d784f77f3_51.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_717d784f77f3_51.exception = .no ∧ e.happened check_717d784f77f3_51.action = .yes) :=
  ⟨exception_iff check_717d784f77f3_51 e, main_iff check_717d784f77f3_51 e⟩
example : tests check_717d784f77f3_51 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802316243c6
原文节选
第八条（节选）　会议主持人宣布议案交付表决后，常委会组成人员不得再对该议案发表意见，但与表决有关的程序问题除外。
禁止事项明示除外核对
-/
def check_bcef060551eb_8 : Rule :=
  ⟨"会议主持人宣布议案交付表决后，常委会组成人员", .ban, "再对该议案发表意见", "与表决有关的程序问题"⟩
theorem rule_bcef060551eb_8 (e : Evidence) :
    (review check_bcef060551eb_8 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_bcef060551eb_8.exception = .yes) ∧
    (review check_bcef060551eb_8 e = ordinary check_bcef060551eb_8.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_bcef060551eb_8.exception = .no ∧ e.happened check_bcef060551eb_8.action = .yes) :=
  ⟨exception_iff check_bcef060551eb_8 e, main_iff check_bcef060551eb_8 e⟩
example : tests check_bcef060551eb_8 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第三十二条（节选）　除公路防护、养护需要的以外，禁止在公路两侧的建筑控制区内修建建筑物和地面构筑物；
禁止事项明示除外核对
-/
def check_fd7c93069473_32 : Rule :=
  ⟨"", .ban, "在公路两侧的建筑控制区内修建建筑物和地面构筑物", "公路防护、养护需要的"⟩
theorem rule_fd7c93069473_32 (e : Evidence) :
    (review check_fd7c93069473_32 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_fd7c93069473_32.exception = .yes) ∧
    (review check_fd7c93069473_32 e = ordinary check_fd7c93069473_32.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_fd7c93069473_32.exception = .no ∧ e.happened check_fd7c93069473_32.action = .yes) :=
  ⟨exception_iff check_fd7c93069473_32 e, main_iff check_fd7c93069473_32 e⟩
example : tests check_fd7c93069473_32 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第七十六条（节选）　住宅物业、住宅小区内的非住宅物业或者与单幢住宅楼结构相连的非住宅物业的业主，应当按照规定支付住宅专项维修资金。但一个业主所有且与其他物业不具有共用部位、共用设施设备的除外。
义务事项明示除外核对
-/
def check_c717c743a0b1_76 : Rule :=
  ⟨"住宅物业、住宅小区内的非住宅物业或者与单幢住宅楼结构相连的非住宅物业的业主，", .duty, "按照规定支付住宅专项维修资金", "一个业主所有且与其他物业不具有共用部位、共用设施设备的"⟩
theorem rule_c717c743a0b1_76 (e : Evidence) :
    (review check_c717c743a0b1_76 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_c717c743a0b1_76.exception = .yes) ∧
    (review check_c717c743a0b1_76 e = ordinary check_c717c743a0b1_76.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_c717c743a0b1_76.exception = .no ∧ e.happened check_c717c743a0b1_76.action = .yes) :=
  ⟨exception_iff check_c717c743a0b1_76 e, main_iff check_c717c743a0b1_76 e⟩
example : tests check_c717c743a0b1_76 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第十七条（节选）　行人、非机动车、拖拉机、轮式专用机械车、铰接式客车、全挂拖斗车以及其他设计最高时速低于70公里的机动车，不得进入高速公路，但执行高速公路管理任务和养护作业的人员和机械、车辆除外。
禁止事项明示除外核对
-/
def check_8f1a263e830b_17 : Rule :=
  ⟨"行人、非机动车、拖拉机、轮式专用机械车、铰接式客车、全挂拖斗车以及其他设计最高时速低于70公里的机动车，", .ban, "进入高速公路", "执行高速公路管理任务和养护作业的人员和机械、车辆"⟩
theorem rule_8f1a263e830b_17 (e : Evidence) :
    (review check_8f1a263e830b_17 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_8f1a263e830b_17.exception = .yes) ∧
    (review check_8f1a263e830b_17 e = ordinary check_8f1a263e830b_17.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_8f1a263e830b_17.exception = .no ∧ e.happened check_8f1a263e830b_17.action = .yes) :=
  ⟨exception_iff check_8f1a263e830b_17 e, main_iff check_8f1a263e830b_17 e⟩
example : tests check_8f1a263e830b_17 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
