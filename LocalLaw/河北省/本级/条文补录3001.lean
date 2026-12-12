import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第十三条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_adb475454362_13 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_adb475454362_13 (e : Evidence) :
    review check_adb475454362_13 e = .unmet ↔ deficient check_adb475454362_13 e :=
  gap_iff check_adb475454362_13 e
example : tests check_adb475454362_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第十七条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_adb475454362_17 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_adb475454362_17 (e : Evidence) :
    review check_adb475454362_17 e = .unmet ↔ deficient check_adb475454362_17 e :=
  gap_iff check_adb475454362_17 e
example : tests check_adb475454362_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河北省人民代表大会常务委员会关于提高地方立法质量的若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4
原文节选
第三条（节选）　拟列入年度立法计划的立法项目，应当附有草案文本和简要说明。
附件内容核对
-/
def check_1d20e7b2c661_3 : Rule := ⟨"拟列入年度立法计划的立法项目，", .attach, none, "附有", "草案文本和简要说明", []⟩
theorem rule_1d20e7b2c661_3 (e : Evidence) :
    review check_1d20e7b2c661_3 e = .unmet ↔ deficient check_1d20e7b2c661_3 e :=
  gap_iff check_1d20e7b2c661_3 e
example : tests check_1d20e7b2c661_3 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河北省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ada6fb3b5f44
原文节选
第九条（节选）　重大事项议案的内容，一般应当包括重大事项的基本情况、决策方案以及必要性、可行性说明，
明确事项核对
-/
def check_f9c78d68042c_9 : Rule := ⟨"重大事项议案的内容，一般", .specify, none, "包括", "重大事项的基本情况、决策方案以及必要性、可行性说明", []⟩
theorem rule_f9c78d68042c_9 (e : Evidence) :
    review check_f9c78d68042c_9 e = .unmet ↔ deficient check_f9c78d68042c_9 e :=
  gap_iff check_f9c78d68042c_9 e
example : tests check_f9c78d68042c_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第二十二条（节选）　向常务委员会提出的议案，必须以书面形式写明案由、案据和方案，
明示记载内容核对
-/
def check_f3694bfb8133_22 : Rule := ⟨"向常务委员会提出的议案，", .record, some "以书面形式", "写明", "案由、案据和方案", []⟩
theorem rule_f3694bfb8133_22 (e : Evidence) :
    review check_f3694bfb8133_22 e = .unmet ↔ deficient check_f3694bfb8133_22 e :=
  gap_iff check_f3694bfb8133_22 e
example : tests check_f3694bfb8133_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第三十七条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_f3694bfb8133_37 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_f3694bfb8133_37 (e : Evidence) :
    review check_f3694bfb8133_37 e = .unmet ↔ deficient check_f3694bfb8133_37 e :=
  gap_iff check_f3694bfb8133_37 e
example : tests check_f3694bfb8133_37 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第五十五条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_e331197abdc3_55 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_e331197abdc3_55 (e : Evidence) :
    review check_e331197abdc3_55 e = .unmet ↔ deficient check_e331197abdc3_55 e :=
  gap_iff check_e331197abdc3_55 e
example : tests check_e331197abdc3_55 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第十七条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_ba99343dfed8_17 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_ba99343dfed8_17 (e : Evidence) :
    review check_ba99343dfed8_17 e = .unmet ↔ deficient check_ba99343dfed8_17 e :=
  gap_iff check_ba99343dfed8_17 e
example : tests check_ba99343dfed8_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第二十五条（节选）　经人民代表大会批准的国民经济和社会发展计划在执行过程中需要作部分调整的，人民政府应当提出调整方案的议案，
文书及材料核对
-/
def check_8d5e0ad5b425_25 : Rule := ⟨"经人民代表大会批准的国民经济和社会发展计划在执行过程中需要作部分调整的，人民政府", .submit, none, "提出", "调整方案的议案", []⟩
theorem rule_8d5e0ad5b425_25 (e : Evidence) :
    review check_8d5e0ad5b425_25 e = .unmet ↔ deficient check_8d5e0ad5b425_25 e :=
  gap_iff check_8d5e0ad5b425_25 e
example : tests check_8d5e0ad5b425_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第五十二条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_8d5e0ad5b425_52 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_8d5e0ad5b425_52 (e : Evidence) :
    review check_8d5e0ad5b425_52 e = .unmet ↔ deficient check_8d5e0ad5b425_52 e :=
  gap_iff check_8d5e0ad5b425_52 e
example : tests check_8d5e0ad5b425_52 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第五十六条（节选）　受质询机关答复前，提出质询案的常务委员会组成人员书面要求撤回质询案的，应当说明理由，
说明与告知内容核对
-/
def check_8d5e0ad5b425_56 : Rule := ⟨"受质询机关答复前，提出质询案的常务委员会组成人员书面要求撤回质询案的，", .explain, none, "说明", "理由", []⟩
theorem rule_8d5e0ad5b425_56 (e : Evidence) :
    review check_8d5e0ad5b425_56 e = .unmet ↔ deficient check_8d5e0ad5b425_56 e :=
  gap_iff check_8d5e0ad5b425_56 e
example : tests check_8d5e0ad5b425_56 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河北省推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ada367b5042b
原文节选
第八条（节选）　应用项目清单应当包括应用事项、业务场景说明、应用场所、用卡形式等内容。
明确事项核对
-/
def check_e02e09e1c7c2_8 : Rule := ⟨"应用项目清单", .specify, none, "包括", "应用事项、业务场景说明、应用场所、用卡形式等内容", []⟩
theorem rule_e02e09e1c7c2_8 (e : Evidence) :
    review check_e02e09e1c7c2_8 e = .unmet ↔ deficient check_e02e09e1c7c2_8 e :=
  gap_iff check_e02e09e1c7c2_8 e
example : tests check_e02e09e1c7c2_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第二十条（节选）　建设单位与供热单位应当签订合同。
签署事项核对
-/
def check_b8f215997880_20 : Rule := ⟨"建设单位与供热单位", .sign, none, "签订", "合同", []⟩
theorem rule_b8f215997880_20 (e : Evidence) :
    review check_b8f215997880_20 e = .unmet ↔ deficient check_b8f215997880_20 e :=
  gap_iff check_b8f215997880_20 e
example : tests check_b8f215997880_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第二十二条（节选）　民用建筑施工图设计文件应当包括热工计算书，
明确事项核对
-/
def check_b8f215997880_22 : Rule := ⟨"民用建筑施工图设计文件", .specify, none, "包括", "热工计算书", []⟩
theorem rule_b8f215997880_22 (e : Evidence) :
    review check_b8f215997880_22 e = .unmet ↔ deficient check_b8f215997880_22 e :=
  gap_iff check_b8f215997880_22 e
example : tests check_b8f215997880_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文节选
第十七条（节选）　出租人委托他人管理租赁房屋的，应当出具授权委托书，
文书及材料核对
-/
def check_4158a3f5597b_17 : Rule := ⟨"出租人委托他人管理租赁房屋的，", .submit, none, "出具", "授权委托书", []⟩
theorem rule_4158a3f5597b_17 (e : Evidence) :
    review check_4158a3f5597b_17 e = .unmet ↔ deficient check_4158a3f5597b_17 e :=
  gap_iff check_4158a3f5597b_17 e
example : tests check_4158a3f5597b_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第三十九条（节选）　通过网络、电话等方式实名购票的，购票人应当提供真实准确的旅客有效身份信息。
文书及材料核对
-/
def check_58bf283e4050_39 : Rule := ⟨"通过网络、电话等方式实名购票的，购票人", .submit, none, "提供", "真实准确的旅客有效身份信息", []⟩
theorem rule_58bf283e4050_39 (e : Evidence) :
    review check_58bf283e4050_39 e = .unmet ↔ deficient check_58bf283e4050_39 e :=
  gap_iff check_58bf283e4050_39 e
example : tests check_58bf283e4050_39 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第三十一条（节选）　实行加盟经营的快递企业，双方应当订立书面加盟合同。
签署事项核对
-/
def check_65ee4754b1f2_31 : Rule := ⟨"实行加盟经营的快递企业，双方", .sign, none, "订立", "书面加盟合同", []⟩
theorem rule_65ee4754b1f2_31 (e : Evidence) :
    review check_65ee4754b1f2_31 e = .unmet ↔ deficient check_65ee4754b1f2_31 e :=
  gap_iff check_65ee4754b1f2_31 e
example : tests check_65ee4754b1f2_31 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
