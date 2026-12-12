import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第二十八条（节选）　获得市级以上文明城市、文明村镇、文明单位、文明校园、文明社区、文明家庭等称号的，可以给予表彰或者奖励。
条件许可行为
-/
def check_7e072be06668_28 : Rule := ⟨.may, some "获得市级以上文明城市、文明村镇、文明单位、文明校园、文明社区、文明家庭等称号的", none, "给予表彰或者奖励"⟩
theorem rule_7e072be06668_28 (x : Request) :
    basis check_7e072be06668_28 x = .allowed ↔ established check_7e072be06668_28 x :=
  basis_iff check_7e072be06668_28 x
example : tests check_7e072be06668_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第二十七条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_c9885e79679d_27 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_c9885e79679d_27 (x : Request) :
    basis check_c9885e79679d_27 x = .allowed ↔ established check_c9885e79679d_27 x :=
  basis_iff check_c9885e79679d_27 x
example : tests check_c9885e79679d_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第三十一条（节选）　各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件许可行为
-/
def check_c9885e79679d_31 : Rule := ⟨.may, some "各方面意见比较一致的", none, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_c9885e79679d_31 (x : Request) :
    basis check_c9885e79679d_31 x = .allowed ↔ established check_c9885e79679d_31 x :=
  basis_iff check_c9885e79679d_31 x
example : tests check_c9885e79679d_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第五十八条（节选）　社会团体、企事业组织、其他组织和公民可以向市人民代表大会常务委员会提出对地方性法规进行解释的建议。
主体许可行为
-/
def check_c9885e79679d_58 : Rule := ⟨.may, none, some "社会团体、企事业组织、其他组织和公民", "向市人民代表大会常务委员会提出对地方性法规进行解释的建议"⟩
theorem rule_c9885e79679d_58 (x : Request) :
    basis check_c9885e79679d_58 x = .allowed ↔ established check_c9885e79679d_58 x :=
  basis_iff check_c9885e79679d_58 x
example : tests check_c9885e79679d_58 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第七十三条（节选）　县级以上人民政府、监察委员会、人民法院、人民检察院可以就本级人民代表大会常务委员会负责备案审查的规范性文件向其书面提出审查要求。
主体许可行为
-/
def check_c9885e79679d_73 : Rule := ⟨.may, none, some "县级以上人民政府、监察委员会、人民法院、人民检察院", "就本级人民代表大会常务委员会负责备案审查的规范性文件向其书面提出审查要求"⟩
theorem rule_c9885e79679d_73 (x : Request) :
    basis check_c9885e79679d_73 x = .allowed ↔ established check_c9885e79679d_73 x :=
  basis_iff check_c9885e79679d_73 x
example : tests check_c9885e79679d_73 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第七十四条（节选）　备案审查工作机构、有关专门委员会和常务委员会工作机构可以对报送备案的规范性文件进行主动审查。
主体许可行为
-/
def check_c9885e79679d_74 : Rule := ⟨.may, none, some "备案审查工作机构、有关专门委员会和常务委员会工作机构", "对报送备案的规范性文件进行主动审查"⟩
theorem rule_c9885e79679d_74 (x : Request) :
    basis check_c9885e79679d_74 x = .allowed ↔ established check_c9885e79679d_74 x :=
  basis_iff check_c9885e79679d_74 x
example : tests check_c9885e79679d_74 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
