import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第三十五条（节选）　财政经济委员会进行初步审查时，可以邀请市人民代表大会有关代表参加。
条件许可行为
-/
def check_7867c84ff0fc_35 : Rule := ⟨.may, some "财政经济委员会进行初步审查时", none, "邀请市人民代表大会有关代表参加"⟩
theorem rule_7867c84ff0fc_35 (x : Request) :
    basis check_7867c84ff0fc_35 x = .allowed ↔ established check_7867c84ff0fc_35 x :=
  basis_iff check_7867c84ff0fc_35 x
example : tests check_7867c84ff0fc_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第四十条（节选）　不同代表团的代表可以联合提名。
主体许可行为
-/
def check_7867c84ff0fc_40 : Rule := ⟨.may, none, some "不同代表团的代表", "联合提名"⟩
theorem rule_7867c84ff0fc_40 (x : Request) :
    basis check_7867c84ff0fc_40 x = .allowed ↔ established check_7867c84ff0fc_40 x :=
  basis_iff check_7867c84ff0fc_40 x
example : tests check_7867c84ff0fc_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《克拉玛依市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
原文节选
第九条（节选）　任何单位和个人有权对不文明养犬行为进行劝阻；
主体权利行使
-/
def check_04aa9fbc68e8_9 : Rule := ⟨.right, none, some "任何单位和个人", "对不文明养犬行为进行劝阻"⟩
theorem rule_04aa9fbc68e8_9 (x : Request) :
    basis check_04aa9fbc68e8_9 x = .entitled ↔ established check_04aa9fbc68e8_9 x :=
  basis_iff check_04aa9fbc68e8_9 x
example : tests check_04aa9fbc68e8_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《克拉玛依市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
原文节选
第二十五条（节选）　区人民政府可以设置专门的犬只交易市场。
主体许可行为
-/
def check_04aa9fbc68e8_25 : Rule := ⟨.may, none, some "区人民政府", "设置专门的犬只交易市场"⟩
theorem rule_04aa9fbc68e8_25 (x : Request) :
    basis check_04aa9fbc68e8_25 x = .allowed ↔ established check_04aa9fbc68e8_25 x :=
  basis_iff check_04aa9fbc68e8_25 x
example : tests check_04aa9fbc68e8_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8dbff2c5fe6
原文节选
第八条（节选）　主任因故不能召集会议的，可以委托副主任或者委员召集。
条件许可行为
-/
def check_896356ca6346_8 : Rule := ⟨.may, some "主任因故不能召集会议的", none, "委托副主任或者委员召集"⟩
theorem rule_896356ca6346_8 (x : Request) :
    basis check_896356ca6346_8 x = .allowed ↔ established check_896356ca6346_8 x :=
  basis_iff check_896356ca6346_8 x
example : tests check_896356ca6346_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《克拉玛依市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192aebe00557a3e
原文节选
第十六条（节选）　认养树木、绿地或者捐赠设施设备的，可以在认养的树木上悬挂认养人的铭牌、在捐赠的设施设备上喷涂捐赠者名称；
条件许可行为
-/
def check_1ef173631a3d_16 : Rule := ⟨.may, some "认养树木、绿地或者捐赠设施设备的", none, "在认养的树木上悬挂认养人的铭牌、在捐赠的设施设备上喷涂捐赠者名称"⟩
theorem rule_1ef173631a3d_16 (x : Request) :
    basis check_1ef173631a3d_16 x = .allowed ↔ established check_1ef173631a3d_16 x :=
  basis_iff check_1ef173631a3d_16 x
example : tests check_1ef173631a3d_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文节选
第五条（节选）　捐资、认建、认养的单位或者个人可以享有绿地、树木一定期限的冠名权。
主体许可行为
-/
def check_bf6d1108ee5d_5 : Rule := ⟨.may, none, some "捐资、认建、认养的单位或者个人", "享有绿地、树木一定期限的冠名权"⟩
theorem rule_bf6d1108ee5d_5 (x : Request) :
    basis check_bf6d1108ee5d_5 x = .allowed ↔ established check_bf6d1108ee5d_5 x :=
  basis_iff check_bf6d1108ee5d_5 x
example : tests check_bf6d1108ee5d_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文节选
第六条（节选）　区人民政府可以结合实际对乡（镇）人民政府、街道办事处和区人民政府有关部门大气污染防治工作进行考核。
主体许可行为
-/
def check_d3d6930a6fa9_6 : Rule := ⟨.may, none, some "区人民政府", "结合实际对乡（镇）人民政府、街道办事处和区人民政府有关部门大气污染防治工作进行考核"⟩
theorem rule_d3d6930a6fa9_6 (x : Request) :
    basis check_d3d6930a6fa9_6 x = .allowed ↔ established check_d3d6930a6fa9_6 x :=
  basis_iff check_d3d6930a6fa9_6 x
example : tests check_d3d6930a6fa9_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文节选
第八条（节选）　市、区人民政府可以对石油工业遗产保护责任人修缮、抢救石油工业遗产给予必要的经济帮助。
主体许可行为
-/
def check_14f25fe57614_8 : Rule := ⟨.may, none, some "市、区人民政府", "对石油工业遗产保护责任人修缮、抢救石油工业遗产给予必要的经济帮助"⟩
theorem rule_14f25fe57614_8 (x : Request) :
    basis check_14f25fe57614_8 x = .allowed ↔ established check_14f25fe57614_8 x :=
  basis_iff check_14f25fe57614_8 x
example : tests check_14f25fe57614_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
