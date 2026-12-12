import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第十六条（节选）　有关专门委员会或者常务委员会法制工作机构、有关工作机构进行立法调研时，可以邀请相关全国、省、市人民代表大会代表参加。
条件许可行为
-/
def check_344d81a25f43_16 : Rule := ⟨.may, some "有关专门委员会或者常务委员会法制工作机构、有关工作机构进行立法调研时", none, "邀请相关全国、省、市人民代表大会代表参加"⟩
theorem rule_344d81a25f43_16 (x : Request) :
    basis check_344d81a25f43_16 x = .allowed ↔ established check_344d81a25f43_16 x :=
  basis_iff check_344d81a25f43_16 x
example : tests check_344d81a25f43_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第二十八条（节选）　如果主任会议认为法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_344d81a25f43_28 : Rule := ⟨.may, some "如果主任会议认为法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_344d81a25f43_28 (x : Request) :
    basis check_344d81a25f43_28 x = .allowed ↔ established check_344d81a25f43_28 x :=
  basis_iff check_344d81a25f43_28 x
example : tests check_344d81a25f43_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第五十七条（节选）　常务委员会法规案审议期间，常务委员会组成人员、市人民代表大会代表可以要求组织视察、座谈或者听证。
条件许可行为
-/
def check_344d81a25f43_57 : Rule := ⟨.may, some "常务委员会法规案审议期间", some "常务委员会组成人员、市人民代表大会代表", "要求组织视察、座谈或者听证"⟩
theorem rule_344d81a25f43_57 (x : Request) :
    basis check_344d81a25f43_57 x = .allowed ↔ established check_344d81a25f43_57 x :=
  basis_iff check_344d81a25f43_57 x
example : tests check_344d81a25f43_57 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第六十四条（节选）　制定或者修改的地方性法规实施满两年的，市人民代表大会有关专门委员会、常务委员会有关工作机构可以向主任会议提出进行立法后评估的建议意见。
条件许可行为
-/
def check_344d81a25f43_64 : Rule := ⟨.may, some "制定或者修改的地方性法规实施满两年的", some "市人民代表大会有关专门委员会、常务委员会有关工作机构", "向主任会议提出进行立法后评估的建议意见"⟩
theorem rule_344d81a25f43_64 (x : Request) :
    basis check_344d81a25f43_64 x = .allowed ↔ established check_344d81a25f43_64 x :=
  basis_iff check_344d81a25f43_64 x
example : tests check_344d81a25f43_64 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第三十二条（节选）　未成年人保护中心垫付上述费用的，有权向监护人追偿。
条件权利行使
-/
def check_6181c52bb955_32 : Rule := ⟨.right, some "未成年人保护中心垫付上述费用的", none, "向监护人追偿"⟩
theorem rule_6181c52bb955_32 (x : Request) :
    basis check_6181c52bb955_32 x = .entitled ↔ established check_6181c52bb955_32 x :=
  basis_iff check_6181c52bb955_32 x
example : tests check_6181c52bb955_32 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第三十五条（节选）　乡镇人民政府可以依托村级综合服务设施提供政务服务。
主体许可行为
-/
def check_a64400ca802b_35 : Rule := ⟨.may, none, some "乡镇人民政府", "依托村级综合服务设施提供政务服务"⟩
theorem rule_a64400ca802b_35 (x : Request) :
    basis check_a64400ca802b_35 x = .allowed ↔ established check_a64400ca802b_35 x :=
  basis_iff check_a64400ca802b_35 x
example : tests check_a64400ca802b_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第三十三条（节选）　市、县（区）城乡环境卫生综合治理主管部门可以聘请城乡环境卫生综合治理监督员进行监督。
主体许可行为
-/
def check_f6fb202c9c35_33 : Rule := ⟨.may, none, some "市、县（区）城乡环境卫生综合治理主管部门", "聘请城乡环境卫生综合治理监督员进行监督"⟩
theorem rule_f6fb202c9c35_33 (x : Request) :
    basis check_f6fb202c9c35_33 x = .allowed ↔ established check_f6fb202c9c35_33 x :=
  basis_iff check_f6fb202c9c35_33 x
example : tests check_f6fb202c9c35_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
