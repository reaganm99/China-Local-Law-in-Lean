import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第二十五条（节选）　市人民代表大会常务委员会主任会议认为市人民政府、市人民代表大会各专门委员会提出的地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_d830d133f043_25 : Rule := ⟨.may, some "市人民代表大会常务委员会主任会议认为市人民政府、市人民代表大会各专门委员会提出的地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_d830d133f043_25 (x : Request) :
    basis check_d830d133f043_25 x = .allowed ↔ established check_d830d133f043_25 x :=
  basis_iff check_d830d133f043_25 x
example : tests check_d830d133f043_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第五十三条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_d830d133f043_53 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_d830d133f043_53 (x : Request) :
    basis check_d830d133f043_53 x = .allowed ↔ established check_d830d133f043_53 x :=
  basis_iff check_d830d133f043_53 x
example : tests check_d830d133f043_53 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第三十九条（节选）　市、县（市、区）人民政府可以通过向社会力量购买服务、引入社会资本等方式做好历史文化街区的保护利用。
主体许可行为
-/
def check_4b0f51f78fb4_39 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "通过向社会力量购买服务、引入社会资本等方式做好历史文化街区的保护利用"⟩
theorem rule_4b0f51f78fb4_39 (x : Request) :
    basis check_4b0f51f78fb4_39 x = .allowed ↔ established check_4b0f51f78fb4_39 x :=
  basis_iff check_4b0f51f78fb4_39 x
example : tests check_4b0f51f78fb4_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第十五条（节选）　县（市、区）人民政府可以结合本地实际情况给予激励。
主体许可行为
-/
def check_6479b605db2b_15 : Rule := ⟨.may, none, some "县（市、区）人民政府", "结合本地实际情况给予激励"⟩
theorem rule_6479b605db2b_15 (x : Request) :
    basis check_6479b605db2b_15 x = .allowed ↔ established check_6479b605db2b_15 x :=
  basis_iff check_6479b605db2b_15 x
example : tests check_6479b605db2b_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第三十四条（节选）　认建认养、捐资捐物的单位或者个人可以按照规定享有绿地、树木一定期限的冠名权。
主体许可行为
-/
def check_6479b605db2b_34 : Rule := ⟨.may, none, some "认建认养、捐资捐物的单位或者个人", "按照规定享有绿地、树木一定期限的冠名权"⟩
theorem rule_6479b605db2b_34 (x : Request) :
    basis check_6479b605db2b_34 x = .allowed ↔ established check_6479b605db2b_34 x :=
  basis_iff check_6479b605db2b_34 x
example : tests check_6479b605db2b_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第十九条（节选）　市、县（市、区）人民政府可以安排资金用于老旧小区住宅加装电梯项目建设、管线迁移等事项的补助。
主体许可行为
-/
def check_e7d352b9b692_19 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "安排资金用于老旧小区住宅加装电梯项目建设、管线迁移等事项的补助"⟩
theorem rule_e7d352b9b692_19 (x : Request) :
    basis check_e7d352b9b692_19 x = .allowed ↔ established check_e7d352b9b692_19 x :=
  basis_iff check_e7d352b9b692_19 x
example : tests check_e7d352b9b692_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文节选
第三十三条（节选）　拒不改正的，可以处五十元以上二百元以下罚款。
条件许可行为
-/
def check_1fa2ea23285b_33 : Rule := ⟨.may, some "拒不改正的", none, "处五十元以上二百元以下罚款"⟩
theorem rule_1fa2ea23285b_33 (x : Request) :
    basis check_1fa2ea23285b_33 x = .allowed ↔ established check_1fa2ea23285b_33 x :=
  basis_iff check_1fa2ea23285b_33 x
example : tests check_1fa2ea23285b_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第四十一条（节选）　经业主依法共同决定不选聘物业服务人的，业主可以在街道办事处、乡（镇）人民政府、居（村）民委员会的指导下实行自行管理。
条件许可行为
-/
def check_40bd46e35bce_41 : Rule := ⟨.may, some "经业主依法共同决定不选聘物业服务人的", some "业主", "在街道办事处、乡（镇）人民政府、居（村）民委员会的指导下实行自行管理"⟩
theorem rule_40bd46e35bce_41 (x : Request) :
    basis check_40bd46e35bce_41 x = .allowed ↔ established check_40bd46e35bce_41 x :=
  basis_iff check_40bd46e35bce_41 x
example : tests check_40bd46e35bce_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第四十五条（节选）　物业服务人可以获取相应的服务费用。
主体许可行为
-/
def check_40bd46e35bce_45 : Rule := ⟨.may, none, some "物业服务人", "获取相应的服务费用"⟩
theorem rule_40bd46e35bce_45 (x : Request) :
    basis check_40bd46e35bce_45 x = .allowed ↔ established check_40bd46e35bce_45 x :=
  basis_iff check_40bd46e35bce_45 x
example : tests check_40bd46e35bce_45 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第二十四条（节选）　行政机关可以依法通过行政调解的方式协调、协商处理与行政职权密切相关的行政争议和民事纠纷。
主体许可行为
-/
def check_f84fb5fab109_24 : Rule := ⟨.may, none, some "行政机关", "依法通过行政调解的方式协调、协商处理与行政职权密切相关的行政争议和民事纠纷"⟩
theorem rule_f84fb5fab109_24 (x : Request) :
    basis check_f84fb5fab109_24 x = .allowed ↔ established check_f84fb5fab109_24 x :=
  basis_iff check_f84fb5fab109_24 x
example : tests check_f84fb5fab109_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文节选
第二十一条（节选）　超过三年且无正当理由未实施的，可以按照有关规定许可有条件的企业有偿或者无偿实施。
条件许可行为
-/
def check_0cd8da420cc0_21 : Rule := ⟨.may, some "超过三年且无正当理由未实施的", none, "按照有关规定许可有条件的企业有偿或者无偿实施"⟩
theorem rule_0cd8da420cc0_21 (x : Request) :
    basis check_0cd8da420cc0_21 x = .allowed ↔ established check_0cd8da420cc0_21 x :=
  basis_iff check_0cd8da420cc0_21 x
example : tests check_0cd8da420cc0_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《衢州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d1f16c2049
原文节选
第九条（节选）　企业可以采取独资、合资、合作等方式依法举办或者参与举办职业学校。
主体许可行为
-/
def check_0bf9c85e0836_9 : Rule := ⟨.may, none, some "企业", "采取独资、合资、合作等方式依法举办或者参与举办职业学校"⟩
theorem rule_0bf9c85e0836_9 (x : Request) :
    basis check_0bf9c85e0836_9 x = .allowed ↔ established check_0bf9c85e0836_9 x :=
  basis_iff check_0bf9c85e0836_9 x
example : tests check_0bf9c85e0836_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《衢州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d1f16c2049
原文节选
第十七条（节选）　取得教师资格的，可以按照有关规定进行聘任。
条件许可行为
-/
def check_0bf9c85e0836_17 : Rule := ⟨.may, some "取得教师资格的", none, "按照有关规定进行聘任"⟩
theorem rule_0bf9c85e0836_17 (x : Request) :
    basis check_0bf9c85e0836_17 x = .allowed ↔ established check_0bf9c85e0836_17 x :=
  basis_iff check_0bf9c85e0836_17 x
example : tests check_0bf9c85e0836_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
