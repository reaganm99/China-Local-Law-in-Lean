import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第二十八条（节选）　企事业单位和其他组织可以依法将闲置房产改建为中小学校、普惠性幼儿园。
主体许可行为
-/
def check_7629b2acbbe3_28 : Rule := ⟨.may, none, some "企事业单位和其他组织", "依法将闲置房产改建为中小学校、普惠性幼儿园"⟩
theorem rule_7629b2acbbe3_28 (x : Request) :
    basis check_7629b2acbbe3_28 x = .allowed ↔ established check_7629b2acbbe3_28 x :=
  basis_iff check_7629b2acbbe3_28 x
example : tests check_7629b2acbbe3_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第九条（节选）　国家机关、社会团体、企业事业组织及公民可以向常务委员会提出立法建议。
主体许可行为
-/
def check_b974e8d83f89_9 : Rule := ⟨.may, none, some "国家机关、社会团体、企业事业组织及公民", "向常务委员会提出立法建议"⟩
theorem rule_b974e8d83f89_9 (x : Request) :
    basis check_b974e8d83f89_9 x = .allowed ↔ established check_b974e8d83f89_9 x :=
  basis_iff check_b974e8d83f89_9 x
example : tests check_b974e8d83f89_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第十二条（节选）　其他有关机关、组织、公民可以向提案人或者负责法规草案起草的有关部门和单位提出法规草案的建议稿。
主体许可行为
-/
def check_b974e8d83f89_12 : Rule := ⟨.may, none, some "其他有关机关、组织、公民", "向提案人或者负责法规草案起草的有关部门和单位提出法规草案的建议稿"⟩
theorem rule_b974e8d83f89_12 (x : Request) :
    basis check_b974e8d83f89_12 x = .allowed ↔ established check_b974e8d83f89_12 x :=
  basis_iff check_b974e8d83f89_12 x
example : tests check_b974e8d83f89_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第十三条（节选）　有关专门委员会、常务委员会有关工作机构可以提前参与、指导和督促有关方面的法规草案起草工作。
主体许可行为
-/
def check_b974e8d83f89_13 : Rule := ⟨.may, none, some "有关专门委员会、常务委员会有关工作机构", "提前参与、指导和督促有关方面的法规草案起草工作"⟩
theorem rule_b974e8d83f89_13 (x : Request) :
    basis check_b974e8d83f89_13 x = .allowed ↔ established check_b974e8d83f89_13 x :=
  basis_iff check_b974e8d83f89_13 x
example : tests check_b974e8d83f89_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第三十条（节选）　市人民政府可以设置客家文化集中展示中心（以下简称集中展示中心）。
主体许可行为
-/
def check_c731c0733e39_30 : Rule := ⟨.may, none, some "市人民政府", "设置客家文化集中展示中心（以下简称集中展示中心）"⟩
theorem rule_c731c0733e39_30 (x : Request) :
    basis check_c731c0733e39_30 x = .allowed ↔ established check_c731c0733e39_30 x :=
  basis_iff check_c731c0733e39_30 x
example : tests check_c731c0733e39_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第三十六条（节选）　属于公益演出、展示活动的，相关主管部门可以按照规定给予相应扶持。
条件许可行为
-/
def check_c731c0733e39_36 : Rule := ⟨.may, some "属于公益演出、展示活动的", some "相关主管部门", "按照规定给予相应扶持"⟩
theorem rule_c731c0733e39_36 (x : Request) :
    basis check_c731c0733e39_36 x = .allowed ↔ established check_c731c0733e39_36 x :=
  basis_iff check_c731c0733e39_36 x
example : tests check_c731c0733e39_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第三十九条（节选）　在查处属于重点治理清单的不文明行为时，行政执法人员有权要求行为人提供姓名、住址、所在单位、联系方式等基本信息。
条件权利行使
-/
def check_6e514d429798_39 : Rule := ⟨.right, some "在查处属于重点治理清单的不文明行为时", some "行政执法人员", "要求行为人提供姓名、住址、所在单位、联系方式等基本信息"⟩
theorem rule_6e514d429798_39 (x : Request) :
    basis check_6e514d429798_39 x = .entitled ↔ established check_6e514d429798_39 x :=
  basis_iff check_6e514d429798_39 x
example : tests check_6e514d429798_39 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第三十条（节选）　乡镇人民政府、街道办事处和有条件的村民委员会、居民委员会可以组建与属地救援需求相适应的基层应急救援队伍。
主体许可行为
-/
def check_26d719a891ec_30 : Rule := ⟨.may, none, some "乡镇人民政府、街道办事处和有条件的村民委员会、居民委员会", "组建与属地救援需求相适应的基层应急救援队伍"⟩
theorem rule_26d719a891ec_30 (x : Request) :
    basis check_26d719a891ec_30 x = .allowed ↔ established check_26d719a891ec_30 x :=
  basis_iff check_26d719a891ec_30 x
example : tests check_26d719a891ec_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
