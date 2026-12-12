import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第三十七条（节选）　各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件许可行为
-/
def check_b6c931c2d55c_37 : Rule := ⟨.may, some "各方面意见比较一致的", none, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_b6c931c2d55c_37 (x : Request) :
    basis check_b6c931c2d55c_37 x = .allowed ↔ established check_b6c931c2d55c_37 x :=
  basis_iff check_b6c931c2d55c_37 x
example : tests check_b6c931c2d55c_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文节选
第九条（节选）　任何组织和个人有权制止和举报破坏剑门蜀道的行为。
主体权利行使
-/
def check_d683bfa29475_9 : Rule := ⟨.right, none, some "任何组织和个人", "制止和举报破坏剑门蜀道的行为"⟩
theorem rule_d683bfa29475_9 (x : Request) :
    basis check_d683bfa29475_9 x = .entitled ↔ established check_d683bfa29475_9 x :=
  basis_iff check_d683bfa29475_9 x
example : tests check_d683bfa29475_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第九条（节选）　市、县（区）人民政府市容环境卫生主管部门可以与公安、自然资源、住房城乡建设、生态环境、市场监管等部门建立联合执法机制。
主体许可行为
-/
def check_76ff025e8a28_9 : Rule := ⟨.may, none, some "市、县（区）人民政府市容环境卫生主管部门", "与公安、自然资源、住房城乡建设、生态环境、市场监管等部门建立联合执法机制"⟩
theorem rule_76ff025e8a28_9 (x : Request) :
    basis check_76ff025e8a28_9 x = .allowed ↔ established check_76ff025e8a28_9 x :=
  basis_iff check_76ff025e8a28_9 x
example : tests check_76ff025e8a28_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第三十六条（节选）　市、县（区）人民政府生态环境主管部门可以在相应区域设置实时显示噪声数据的噪声监测设备。
主体许可行为
-/
def check_76ff025e8a28_36 : Rule := ⟨.may, none, some "市、县（区）人民政府生态环境主管部门", "在相应区域设置实时显示噪声数据的噪声监测设备"⟩
theorem rule_76ff025e8a28_36 (x : Request) :
    basis check_76ff025e8a28_36 x = .allowed ↔ established check_76ff025e8a28_36 x :=
  basis_iff check_76ff025e8a28_36 x
example : tests check_76ff025e8a28_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广元市白龙湖亭子湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
原文节选
第八条（节选）　市人民政府和有关县区人民政府可以对在湖区生态环境和资源保护工作中作出显著成绩的单位和个人给予表彰奖励。
主体许可行为
-/
def check_4ee2f5f66ba0_8 : Rule := ⟨.may, none, some "市人民政府和有关县区人民政府", "对在湖区生态环境和资源保护工作中作出显著成绩的单位和个人给予表彰奖励"⟩
theorem rule_4ee2f5f66ba0_8 (x : Request) :
    basis check_4ee2f5f66ba0_8 x = .allowed ↔ established check_4ee2f5f66ba0_8 x :=
  basis_iff check_4ee2f5f66ba0_8 x
example : tests check_4ee2f5f66ba0_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
