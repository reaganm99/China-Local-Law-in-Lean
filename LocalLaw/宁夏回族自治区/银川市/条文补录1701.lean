import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《银川市人民防空警报通信管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638fdeb5c851ae
原文节选
第八条（节选）　市、县（市）人民政府应当加强防空警报通信设施建设，
加强工作
-/
def check_fd5faff8e381_8 : Rule := ⟨"市、县（市）人民政府", .strengthen, "防空警报通信设施建设"⟩
theorem rule_fd5faff8e381_8 (e : Evidence) :
    review check_fd5faff8e381_8 e = .missing ↔ gap check_fd5faff8e381_8 e :=
  gap_iff check_fd5faff8e381_8 e
example : tests check_fd5faff8e381_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第三十条（节选）　市、县（市）区人民政府应当加强组织和协调，
加强工作
-/
def check_4e84499d2e10_30 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "组织和协调"⟩
theorem rule_4e84499d2e10_30 (e : Evidence) :
    review check_4e84499d2e10_30 e = .missing ↔ gap check_4e84499d2e10_30 e :=
  gap_iff check_4e84499d2e10_30 e
example : tests check_4e84499d2e10_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第四十一条（节选）　市、县（市）区体育主管部门应当组织建设全民健身公共服务信息平台，
组织活动
-/
def check_4e84499d2e10_41 : Rule := ⟨"市、县（市）区体育主管部门", .organize, "建设全民健身公共服务信息平台"⟩
theorem rule_4e84499d2e10_41 (e : Evidence) :
    review check_4e84499d2e10_41 e = .missing ↔ gap check_4e84499d2e10_41 e :=
  gap_iff check_4e84499d2e10_41 e
example : tests check_4e84499d2e10_41 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文节选
第八条（节选）　市、县（区、市）人民政府应当加强劳动保障监察工作。
加强工作
-/
def check_c4e0bfa237bb_8 : Rule := ⟨"市、县（区、市）人民政府", .strengthen, "劳动保障监察工作"⟩
theorem rule_c4e0bfa237bb_8 (e : Evidence) :
    review check_c4e0bfa237bb_8 e = .missing ↔ gap check_c4e0bfa237bb_8 e :=
  gap_iff check_c4e0bfa237bb_8 e
example : tests check_c4e0bfa237bb_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第三十二条（节选）　机动车所有人、使用人应当加强机动车的维修和保养，
加强工作
-/
def check_7ce56fcc2d7c_32 : Rule := ⟨"机动车所有人、使用人", .strengthen, "机动车的维修和保养"⟩
theorem rule_7ce56fcc2d7c_32 (e : Evidence) :
    review check_7ce56fcc2d7c_32 e = .missing ↔ gap check_7ce56fcc2d7c_32 e :=
  gap_iff check_7ce56fcc2d7c_32 e
example : tests check_7ce56fcc2d7c_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第三十二条（节选）　城市供水企业应当加强注册水表的周期校验工作，
加强工作
-/
def check_148f56f02fb0_32 : Rule := ⟨"城市供水企业", .strengthen, "注册水表的周期校验工作"⟩
theorem rule_148f56f02fb0_32 (e : Evidence) :
    review check_148f56f02fb0_32 e = .missing ↔ gap check_148f56f02fb0_32 e :=
  gap_iff check_148f56f02fb0_32 e
example : tests check_148f56f02fb0_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第四条（节选）　市、县（市）区人民政府应当加强对城市市容和环境卫生监督管理工作的领导，
加强工作
-/
def check_0375b653bad7_4 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对城市市容和环境卫生监督管理工作的领导"⟩
theorem rule_0375b653bad7_4 (e : Evidence) :
    review check_0375b653bad7_4 e = .missing ↔ gap check_0375b653bad7_4 e :=
  gap_iff check_0375b653bad7_4 e
example : tests check_0375b653bad7_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第四条（节选）　市、县（市）区人民政府应当加强对城市更新工作的领导，
加强工作
-/
def check_919a965d6b6f_4 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对城市更新工作的领导"⟩
theorem rule_919a965d6b6f_4 (e : Evidence) :
    review check_919a965d6b6f_4 e = .missing ↔ gap check_919a965d6b6f_4 e :=
  gap_iff check_919a965d6b6f_4 e
example : tests check_919a965d6b6f_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第六条（节选）　市、县（市）区人民政府应当加强城市更新宣传工作，
加强工作
-/
def check_919a965d6b6f_6 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "城市更新宣传工作"⟩
theorem rule_919a965d6b6f_6 (e : Evidence) :
    review check_919a965d6b6f_6 e = .missing ↔ gap check_919a965d6b6f_6 e :=
  gap_iff check_919a965d6b6f_6 e
example : tests check_919a965d6b6f_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第八条（节选）　市、县（市）区人民政府应当加强城市更新工作信息化建设，
加强工作
-/
def check_919a965d6b6f_8 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "城市更新工作信息化建设"⟩
theorem rule_919a965d6b6f_8 (e : Evidence) :
    review check_919a965d6b6f_8 e = .missing ↔ gap check_919a965d6b6f_8 e :=
  gap_iff check_919a965d6b6f_8 e
example : tests check_919a965d6b6f_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第三十一条（节选）　市、县（市）区人民政府及其有关部门应当加强对城市更新的监督管理。
加强工作
-/
def check_919a965d6b6f_31 : Rule := ⟨"市、县（市）区人民政府及其有关部门", .strengthen, "对城市更新的监督管理"⟩
theorem rule_919a965d6b6f_31 (e : Evidence) :
    review check_919a965d6b6f_31 e = .missing ↔ gap check_919a965d6b6f_31 e :=
  gap_iff check_919a965d6b6f_31 e
example : tests check_919a965d6b6f_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第二十六条（节选）　市政设施主管部门应当加强对城市道路照明设施的监督管理，
加强工作
-/
def check_bf4c1a855f11_26 : Rule := ⟨"市政设施主管部门", .strengthen, "对城市道路照明设施的监督管理"⟩
theorem rule_bf4c1a855f11_26 (e : Evidence) :
    review check_bf4c1a855f11_26 e = .missing ↔ gap check_bf4c1a855f11_26 e :=
  gap_iff check_bf4c1a855f11_26 e
example : tests check_bf4c1a855f11_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第三十九条（节选）　市政设施主管部门应当加强对市政设施以及依附于市政设施建设的其他公共设施的养护、维修情况的检查；
加强工作
-/
def check_bf4c1a855f11_39 : Rule := ⟨"市政设施主管部门", .strengthen, "对市政设施以及依附于市政设施建设的其他公共设施的养护、维修情况的检查"⟩
theorem rule_bf4c1a855f11_39 (e : Evidence) :
    review check_bf4c1a855f11_39 e = .missing ↔ gap check_bf4c1a855f11_39 e :=
  gap_iff check_bf4c1a855f11_39 e
example : tests check_bf4c1a855f11_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc
原文节选
第十六条（节选）　市、县（市、区）人民政府及其有关部门应当组织开展多种形式的志愿服务宣传活动。
组织开展活动
-/
def check_ce6b0e3ee5d8_16 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .organizeConduct, "多种形式的志愿服务宣传活动"⟩
theorem rule_ce6b0e3ee5d8_16 (e : Evidence) :
    review check_ce6b0e3ee5d8_16 e = .missing ↔ gap check_ce6b0e3ee5d8_16 e :=
  gap_iff check_ce6b0e3ee5d8_16 e
example : tests check_ce6b0e3ee5d8_16 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文节选
第二十三条（节选）　市场监督管理部门应当加强电梯公共服务平台建设的监督指导工作，
加强工作
-/
def check_5d1210f9f77a_23 : Rule := ⟨"市场监督管理部门", .strengthen, "电梯公共服务平台建设的监督指导工作"⟩
theorem rule_5d1210f9f77a_23 (e : Evidence) :
    review check_5d1210f9f77a_23 e = .missing ↔ gap check_5d1210f9f77a_23 e :=
  gap_iff check_5d1210f9f77a_23 e
example : tests check_5d1210f9f77a_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对院前医疗急救服务工作的领导，
加强工作
-/
def check_ce036b029e1f_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对院前医疗急救服务工作的领导"⟩
theorem rule_ce036b029e1f_4 (e : Evidence) :
    review check_ce036b029e1f_4 e = .missing ↔ gap check_ce036b029e1f_4 e :=
  gap_iff check_ce036b029e1f_4 e
example : tests check_ce036b029e1f_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《银川市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820586761ed
原文节选
第十六条（节选）　人民检察院应当加强对家庭暴力案件的法律监督。
加强工作
-/
def check_ca49136fdf95_16 : Rule := ⟨"人民检察院", .strengthen, "对家庭暴力案件的法律监督"⟩
theorem rule_ca49136fdf95_16 (e : Evidence) :
    review check_ca49136fdf95_16 e = .missing ↔ gap check_ca49136fdf95_16 e :=
  gap_iff check_ca49136fdf95_16 e
example : tests check_ca49136fdf95_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
