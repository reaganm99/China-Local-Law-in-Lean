import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《忻州市亚高山草甸保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4
原文节选
第二十三条（节选）　没有违法所得的，可以并处草甸被破坏前三年平均产值十二倍的罚款；
条件许可行为
-/
def check_a749ce24d6e2_23 : Rule := ⟨.may, some "没有违法所得的", none, "并处草甸被破坏前三年平均产值十二倍的罚款"⟩
theorem rule_a749ce24d6e2_23 (x : Request) :
    basis check_a749ce24d6e2_23 x = .allowed ↔ established check_a749ce24d6e2_23 x :=
  basis_iff check_a749ce24d6e2_23 x
example : tests check_a749ce24d6e2_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第七条（节选）　有特殊需要时，可以临时召集会议。
条件许可行为
-/
def check_8c9aadab148a_7 : Rule := ⟨.may, some "有特殊需要时", none, "临时召集会议"⟩
theorem rule_8c9aadab148a_7 (x : Request) :
    basis check_8c9aadab148a_7 x = .allowed ↔ established check_8c9aadab148a_7 x :=
  basis_iff check_8c9aadab148a_7 x
example : tests check_8c9aadab148a_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第三十七条（节选）　常务委员会会议听取和审议各项报告后，可以形成审议意见或者作出决议、决定。
条件许可行为
-/
def check_8c9aadab148a_37 : Rule := ⟨.may, some "常务委员会会议听取和审议各项报告后", none, "形成审议意见或者作出决议、决定"⟩
theorem rule_8c9aadab148a_37 (x : Request) :
    basis check_8c9aadab148a_37 x = .allowed ↔ established check_8c9aadab148a_37 x :=
  basis_iff check_8c9aadab148a_37 x
example : tests check_8c9aadab148a_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第二十七条（节选）　有关专门委员会审议或者议案审查委员会审查列入会议议程的议案时，可以邀请提案人、有关方面的代表列席会议并发表意见。
条件许可行为
-/
def check_7984eee300de_27 : Rule := ⟨.may, some "有关专门委员会审议或者议案审查委员会审查列入会议议程的议案时", none, "邀请提案人、有关方面的代表列席会议并发表意见"⟩
theorem rule_7984eee300de_27 (x : Request) :
    basis check_7984eee300de_27 x = .allowed ↔ established check_7984eee300de_27 x :=
  basis_iff check_7984eee300de_27 x
example : tests check_7984eee300de_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第五十三条（节选）　各代表团审议议案和有关报告时，代表可以向有关国家机关提出询问；
条件许可行为
-/
def check_7984eee300de_53 : Rule := ⟨.may, some "各代表团审议议案和有关报告时", some "代表", "向有关国家机关提出询问"⟩
theorem rule_7984eee300de_53 (x : Request) :
    basis check_7984eee300de_53 x = .allowed ↔ established check_7984eee300de_53 x :=
  basis_iff check_7984eee300de_53 x
example : tests check_7984eee300de_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第六十条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_7984eee300de_60 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_7984eee300de_60 (x : Request) :
    basis check_7984eee300de_60 x = .allowed ↔ established check_7984eee300de_60 x :=
  basis_iff check_7984eee300de_60 x
example : tests check_7984eee300de_60 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《忻州市佛光寺文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196af1c1171156d
原文节选
第二十九条（节选）　公民、法人或者其他组织发现破坏或者影响佛光寺文化景观保护行为的，有权向相关主管部门举报。
条件权利行使
-/
def check_77e73790b1e4_29 : Rule := ⟨.right, some "公民、法人或者其他组织发现破坏或者影响佛光寺文化景观保护行为的", none, "向相关主管部门举报"⟩
theorem rule_77e73790b1e4_29 (x : Request) :
    basis check_77e73790b1e4_29 x = .entitled ↔ established check_77e73790b1e4_29 x :=
  basis_iff check_77e73790b1e4_29 x
example : tests check_77e73790b1e4_29 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第二十三条（节选）　代表可以对法规草案的有关问题进行调查研究。
主体许可行为
-/
def check_d7404f1a78c8_23 : Rule := ⟨.may, none, some "代表", "对法规草案的有关问题进行调查研究"⟩
theorem rule_d7404f1a78c8_23 (x : Request) :
    basis check_d7404f1a78c8_23 x = .allowed ↔ established check_d7404f1a78c8_23 x :=
  basis_iff check_d7404f1a78c8_23 x
example : tests check_d7404f1a78c8_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第三十三条（节选）　主任会议认为法规案有重大问题需要进一步研究的，可以建议提案人修改后再向常务委员会提出。
条件许可行为
-/
def check_d7404f1a78c8_33 : Rule := ⟨.may, some "主任会议认为法规案有重大问题需要进一步研究的", none, "建议提案人修改后再向常务委员会提出"⟩
theorem rule_d7404f1a78c8_33 (x : Request) :
    basis check_d7404f1a78c8_33 x = .allowed ↔ established check_d7404f1a78c8_33 x :=
  basis_iff check_d7404f1a78c8_33 x
example : tests check_d7404f1a78c8_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第五十六条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以适时组织对有关法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_d7404f1a78c8_56 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "适时组织对有关法规或者法规中有关规定进行立法后评估"⟩
theorem rule_d7404f1a78c8_56 (x : Request) :
    basis check_d7404f1a78c8_56 x = .allowed ↔ established check_d7404f1a78c8_56 x :=
  basis_iff check_d7404f1a78c8_56 x
example : tests check_d7404f1a78c8_56 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文节选
第六条（节选）　家政服务机构可以采用员工制、中介制或者其他合法用工模式。
主体许可行为
-/
def check_bbe16b5affee_6 : Rule := ⟨.may, none, some "家政服务机构", "采用员工制、中介制或者其他合法用工模式"⟩
theorem rule_bbe16b5affee_6 (x : Request) :
    basis check_bbe16b5affee_6 x = .allowed ↔ established check_bbe16b5affee_6 x :=
  basis_iff check_bbe16b5affee_6 x
example : tests check_bbe16b5affee_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文节选
第二十八条（节选）　大型建筑物的不同朝向上有其他出入口的，可以在每个出入口设置一处招牌。
条件许可行为
-/
def check_67704c2485db_28 : Rule := ⟨.may, some "大型建筑物的不同朝向上有其他出入口的", none, "在每个出入口设置一处招牌"⟩
theorem rule_67704c2485db_28 (x : Request) :
    basis check_67704c2485db_28 x = .allowed ↔ established check_67704c2485db_28 x :=
  basis_iff check_67704c2485db_28 x
example : tests check_67704c2485db_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《忻州市食品小作坊小经营店和小摊点服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8244a6691f72
原文节选
第十六条（节选）　相关主管部门可以提供标准化指导、品牌创建培训及质量提升服务。
主体许可行为
-/
def check_c120e6d173dc_16 : Rule := ⟨.may, none, some "相关主管部门", "提供标准化指导、品牌创建培训及质量提升服务"⟩
theorem rule_c120e6d173dc_16 (x : Request) :
    basis check_c120e6d173dc_16 x = .allowed ↔ established check_c120e6d173dc_16 x :=
  basis_iff check_c120e6d173dc_16 x
example : tests check_c120e6d173dc_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
