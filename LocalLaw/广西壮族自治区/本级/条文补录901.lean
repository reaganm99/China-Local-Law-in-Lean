import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文节选
第三十八条（节选）　乡镇人民政府与辖区村民委员会可以通过签订乡村清洁责任书明确责任的具体范围和要求。
主体许可行为
-/
def check_72bb4eca39cd_38 : Rule := ⟨.may, none, some "乡镇人民政府与辖区村民委员会", "通过签订乡村清洁责任书明确责任的具体范围和要求"⟩
theorem rule_72bb4eca39cd_38 (x : Request) :
    basis check_72bb4eca39cd_38 x = .allowed ↔ established check_72bb4eca39cd_38 x :=
  basis_iff check_72bb4eca39cd_38 x
example : tests check_72bb4eca39cd_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第三十一条（节选）　专门委员会可以决定举行秘密会议。
主体许可行为
-/
def check_b0c84ee8f95e_31 : Rule := ⟨.may, none, some "专门委员会", "决定举行秘密会议"⟩
theorem rule_b0c84ee8f95e_31 (x : Request) :
    basis check_b0c84ee8f95e_31 x = .allowed ↔ established check_b0c84ee8f95e_31 x :=
  basis_iff check_b0c84ee8f95e_31 x
example : tests check_b0c84ee8f95e_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第五十九条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_b0c84ee8f95e_59 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_b0c84ee8f95e_59 (x : Request) :
    basis check_b0c84ee8f95e_59 x = .allowed ↔ established check_b0c84ee8f95e_59 x :=
  basis_iff check_b0c84ee8f95e_59 x
example : tests check_b0c84ee8f95e_59 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第六十三条（节选）　主席团召开自治区人民代表大会全体会议进行大会发言的，可以安排代表就议案和有关报告发言。
条件许可行为
-/
def check_b0c84ee8f95e_63 : Rule := ⟨.may, some "主席团召开自治区人民代表大会全体会议进行大会发言的", none, "安排代表就议案和有关报告发言"⟩
theorem rule_b0c84ee8f95e_63 (x : Request) :
    basis check_b0c84ee8f95e_63 x = .allowed ↔ established check_b0c84ee8f95e_63 x :=
  basis_iff check_b0c84ee8f95e_63 x
example : tests check_b0c84ee8f95e_63 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第四十四条（节选）　县级以上人民政府可以对污泥处置设施的建设以及污泥处置费用予以补贴。
主体许可行为
-/
def check_3d2ad24e5d8b_44 : Rule := ⟨.may, none, some "县级以上人民政府", "对污泥处置设施的建设以及污泥处置费用予以补贴"⟩
theorem rule_3d2ad24e5d8b_44 (x : Request) :
    basis check_3d2ad24e5d8b_44 x = .allowed ↔ established check_3d2ad24e5d8b_44 x :=
  basis_iff check_3d2ad24e5d8b_44 x
example : tests check_3d2ad24e5d8b_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第五十三条（节选）　如对合法性问题有重大原则分歧意见的，可以经两次常务委员会会议审查后再交付表决。
条件许可行为
-/
def check_0c4bde179be1_53 : Rule := ⟨.may, some "如对合法性问题有重大原则分歧意见的", none, "经两次常务委员会会议审查后再交付表决"⟩
theorem rule_0c4bde179be1_53 (x : Request) :
    basis check_0c4bde179be1_53 x = .allowed ↔ established check_0c4bde179be1_53 x :=
  basis_iff check_0c4bde179be1_53 x
example : tests check_0c4bde179be1_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第六十一条（节选）　如有重大原则分歧意见的，可以经两次常务委员会会议审议后交付表决。
条件许可行为
-/
def check_0c4bde179be1_61 : Rule := ⟨.may, some "如有重大原则分歧意见的", none, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_0c4bde179be1_61 (x : Request) :
    basis check_0c4bde179be1_61 x = .allowed ↔ established check_0c4bde179be1_61 x :=
  basis_iff check_0c4bde179be1_61 x
example : tests check_0c4bde179be1_61 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第八十六条（节选）　自治区、设区的市人民代表大会有关的专门委员会、常务委员会法制工作机构可以组织对有关地方性法规或者地方性法规中的有关规定进行立法后评估。
主体许可行为
-/
def check_0c4bde179be1_86 : Rule := ⟨.may, none, some "自治区、设区的市人民代表大会有关的专门委员会、常务委员会法制工作机构", "组织对有关地方性法规或者地方性法规中的有关规定进行立法后评估"⟩
theorem rule_0c4bde179be1_86 (x : Request) :
    basis check_0c4bde179be1_86 x = .allowed ↔ established check_0c4bde179be1_86 x :=
  basis_iff check_0c4bde179be1_86 x
example : tests check_0c4bde179be1_86 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
