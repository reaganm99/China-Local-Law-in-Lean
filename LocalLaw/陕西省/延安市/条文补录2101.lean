import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第六条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以建立区域协同立法工作机制，开展市际间协同立法，加强区域协调发展和区域合作治理。
许可条件与完整事项
-/
def check_eda75d09a9c1_6 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "建立区域协同立法工作机制，开展市际间协同立法，加强区域协调发展和区域合作治理"⟩
theorem rule_eda75d09a9c1_6 (e : Evidence) :
    review check_eda75d09a9c1_6 e = .allowed ↔ established check_eda75d09a9c1_6 e :=
  established_iff check_eda75d09a9c1_6 e
example : tests check_eda75d09a9c1_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第十九条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_eda75d09a9c1_19 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_eda75d09a9c1_19 (e : Evidence) :
    review check_eda75d09a9c1_19 e = .allowed ↔ established check_eda75d09a9c1_19 e :=
  established_iff check_eda75d09a9c1_19 e
example : tests check_eda75d09a9c1_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第五十八条（节选）　市地方性法规根据内容需要，可以分编、章、节、条、款、项、目。
许可条件与完整事项
-/
def check_eda75d09a9c1_58 : Rule := ⟨.may, some "市地方性法规根据内容需要", none, .none, "分编、章、节、条、款、项、目"⟩
theorem rule_eda75d09a9c1_58 (e : Evidence) :
    review check_eda75d09a9c1_58 e = .allowed ↔ established check_eda75d09a9c1_58 e :=
  established_iff check_eda75d09a9c1_58 e
example : tests check_eda75d09a9c1_58 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《延安市安塞腰鼓保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec03d0490ed6
原文节选
第十九条（节选）　对安塞腰鼓的核心技艺、文化内涵、传统风格和文化形象等造成损害的，检察机关、法律规定的其他机关和有关组织可以依法向人民法院提起公益诉讼。
许可条件与完整事项
-/
def check_dc808ef86621_19 : Rule := ⟨.may, some "对安塞腰鼓的核心技艺、文化内涵、传统风格和文化形象等造成损害的", some "检察机关、法律规定的其他机关和有关组织", .none, "依法向人民法院提起公益诉讼"⟩
theorem rule_dc808ef86621_19 (e : Evidence) :
    review check_dc808ef86621_19 e = .allowed ↔ established check_dc808ef86621_19 e :=
  established_iff check_dc808ef86621_19 e
example : tests check_dc808ef86621_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第四十一条（节选）　市、县（市、区）人民政府可以根据需要，建立红色文化教育培训基地和干部培训基地。
许可条件与完整事项
-/
def check_424ec1f04578_41 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .none, "根据需要，建立红色文化教育培训基地和干部培训基地"⟩
theorem rule_424ec1f04578_41 (e : Evidence) :
    review check_424ec1f04578_41 e = .allowed ↔ established check_424ec1f04578_41 e :=
  established_iff check_424ec1f04578_41 e
example : tests check_424ec1f04578_41 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第四十条（节选）　市、县（市、区）人民代表大会常务委员会可以采取听取和审议专项工作报告、检查法律法规实施情况、开展询问和质询等方式，依法对文明行为促进工作进行监督。
许可条件与方式
-/
def check_ba56def81081_40 : Rule := ⟨.may, none, some "市、县（市、区）人民代表大会常务委员会", .method "采取听取和审议专项工作报告、检查法律法规实施情况、开展询问和质询等方式", "依法对文明行为促进工作进行监督"⟩
theorem rule_ba56def81081_40 (e : Evidence) :
    review check_ba56def81081_40 e = .allowed ↔ established check_ba56def81081_40 e :=
  established_iff check_ba56def81081_40 e
example : tests check_ba56def81081_40 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第二十二条（节选）　非物质文化遗产代表性传承人去世的，文化主管部门可以采取适当的方式表示哀悼，组织开展传承人传承事迹宣传报道，并及时将相关情况报上一级文化主管部门。
许可条件与完整事项
-/
def check_1a8d9de1585a_22 : Rule := ⟨.may, some "非物质文化遗产代表性传承人去世的", some "文化主管部门", .none, "采取适当的方式表示哀悼，组织开展传承人传承事迹宣传报道，并及时将相关情况报上一级文化主管部门"⟩
theorem rule_1a8d9de1585a_22 (e : Evidence) :
    review check_1a8d9de1585a_22 e = .allowed ↔ established check_1a8d9de1585a_22 e :=
  established_iff check_1a8d9de1585a_22 e
example : tests check_1a8d9de1585a_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
