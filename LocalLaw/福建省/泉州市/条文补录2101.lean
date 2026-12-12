import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第十六条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_b81f696610d8_16 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_b81f696610d8_16 (e : Evidence) :
    review check_b81f696610d8_16 e = .allowed ↔ established check_b81f696610d8_16 e :=
  established_iff check_b81f696610d8_16 e
example : tests check_b81f696610d8_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第三十三条（节选）　根据需要，可以要求有关机关、组织派有关负责人说明情况。
许可条件与完整事项
-/
def check_b81f696610d8_33 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派有关负责人说明情况"⟩
theorem rule_b81f696610d8_33 (e : Evidence) :
    review check_b81f696610d8_33 e = .allowed ↔ established check_b81f696610d8_33 e :=
  established_iff check_b81f696610d8_33 e
example : tests check_b81f696610d8_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第四十八条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会专门委员会以及县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出法规解释要求。
许可条件与完整事项
-/
def check_b81f696610d8_48 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会专门委员会以及县（市、区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会书面提出法规解释要求"⟩
theorem rule_b81f696610d8_48 (e : Evidence) :
    review check_b81f696610d8_48 e = .allowed ↔ established check_b81f696610d8_48 e :=
  established_iff check_b81f696610d8_48 e
example : tests check_b81f696610d8_48 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第五十八条（节选）　法制委员会与有关的专门委员会、常务委员会有关工作机构可以召开联合审查会议，听取市人民政府有关情况说明；
许可条件与完整事项
-/
def check_b81f696610d8_58 : Rule := ⟨.may, none, some "法制委员会与有关的专门委员会、常务委员会有关工作机构", .none, "召开联合审查会议，听取市人民政府有关情况说明"⟩
theorem rule_b81f696610d8_58 (e : Evidence) :
    review check_b81f696610d8_58 e = .allowed ↔ established check_b81f696610d8_58 e :=
  established_iff check_b81f696610d8_58 e
example : tests check_b81f696610d8_58 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第六十五条（节选）　法规根据内容需要，可以分编、章、节、条、款、项、目。
许可条件与完整事项
-/
def check_b81f696610d8_65 : Rule := ⟨.may, some "法规根据内容需要", none, .none, "分编、章、节、条、款、项、目"⟩
theorem rule_b81f696610d8_65 (e : Evidence) :
    review check_b81f696610d8_65 e = .allowed ↔ established check_b81f696610d8_65 e :=
  established_iff check_b81f696610d8_65 e
example : tests check_b81f696610d8_65 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文节选
第十五条（节选）　市、县（市、区）文物、规划等行政主管部门可以在本行政区域范围内划定地下、水下海丝史迹埋藏区，报同级人民政府核定公布。
许可条件与完整事项
-/
def check_65606d3832da_15 : Rule := ⟨.may, none, some "市、县（市、区）文物、规划等行政主管部门", .none, "在本行政区域范围内划定地下、水下海丝史迹埋藏区，报同级人民政府核定公布"⟩
theorem rule_65606d3832da_15 (e : Evidence) :
    review check_65606d3832da_15 e = .allowed ↔ established check_65606d3832da_15 e :=
  established_iff check_65606d3832da_15 e
example : tests check_65606d3832da_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
