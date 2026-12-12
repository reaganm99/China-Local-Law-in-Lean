import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第十三条（节选）　业主可以设立业主大会，选举业主委员会。
许可条件与完整事项
-/
def check_fce4f4cb8ec2_13 : Rule := ⟨.may, none, some "业主", .none, "设立业主大会，选举业主委员会"⟩
theorem rule_fce4f4cb8ec2_13 (e : Evidence) :
    review check_fce4f4cb8ec2_13 e = .allowed ↔ established check_fce4f4cb8ec2_13 e :=
  established_iff check_fce4f4cb8ec2_13 e
example : tests check_fce4f4cb8ec2_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第八条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以建立区域协同立法工作机制，开展市际间协同立法，加强区域协调发展和区域合作治理。
许可条件与完整事项
-/
def check_00137d7bc0d4_8 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "建立区域协同立法工作机制，开展市际间协同立法，加强区域协调发展和区域合作治理"⟩
theorem rule_00137d7bc0d4_8 (e : Evidence) :
    review check_00137d7bc0d4_8 e = .allowed ↔ established check_00137d7bc0d4_8 e :=
  established_iff check_00137d7bc0d4_8 e
example : tests check_00137d7bc0d4_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第十四条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_00137d7bc0d4_14 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_00137d7bc0d4_14 (e : Evidence) :
    review check_00137d7bc0d4_14 e = .allowed ↔ established check_00137d7bc0d4_14 e :=
  established_iff check_00137d7bc0d4_14 e
example : tests check_00137d7bc0d4_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第六十六条（节选）　地方性法规根据内容需要，可以分编、章、节、条、款、项、目；
许可条件与完整事项
-/
def check_00137d7bc0d4_66 : Rule := ⟨.may, some "地方性法规根据内容需要", none, .none, "分编、章、节、条、款、项、目"⟩
theorem rule_00137d7bc0d4_66 (e : Evidence) :
    review check_00137d7bc0d4_66 e = .allowed ↔ established check_00137d7bc0d4_66 e :=
  established_iff check_00137d7bc0d4_66 e
example : tests check_00137d7bc0d4_66 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第七十四条（节选）　市人民政府可以根据法律、行政法规和本市的地方性法规，制定政府规章。
许可条件与完整事项
-/
def check_00137d7bc0d4_74 : Rule := ⟨.may, none, some "市人民政府", .none, "根据法律、行政法规和本市的地方性法规，制定政府规章"⟩
theorem rule_00137d7bc0d4_74 (e : Evidence) :
    review check_00137d7bc0d4_74 e = .allowed ↔ established check_00137d7bc0d4_74 e :=
  established_iff check_00137d7bc0d4_74 e
example : tests check_00137d7bc0d4_74 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《商洛市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0
原文节选
第十四条（节选）　市、县（区）人民政府可以根据实际需要，制定招考、招聘、引进陕南民歌优秀人才、特殊人才的政策。
许可条件与依据
-/
def check_b5ce8fb7e257_14 : Rule := ⟨.may, none, some "市、县（区）人民政府", .basis "根据实际需要", "制定招考、招聘、引进陕南民歌优秀人才、特殊人才的政策"⟩
theorem rule_b5ce8fb7e257_14 (e : Evidence) :
    review check_b5ce8fb7e257_14 e = .allowed ↔ established check_b5ce8fb7e257_14 e :=
  established_iff check_b5ce8fb7e257_14 e
example : tests check_b5ce8fb7e257_14 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文节选
第二十三条（节选）　市、县（区）文化主管部门及其他有关部门可以结合文化和自然遗产日、传统节庆或本地文旅活动，宣传展示非物质文化遗产代表性项目保护成果。
许可条件与完整事项
-/
def check_3a9cfdb4771e_23 : Rule := ⟨.may, none, some "市、县（区）文化主管部门及其他有关部门", .none, "结合文化和自然遗产日、传统节庆或本地文旅活动，宣传展示非物质文化遗产代表性项目保护成果"⟩
theorem rule_3a9cfdb4771e_23 (e : Evidence) :
    review check_3a9cfdb4771e_23 e = .allowed ↔ established check_3a9cfdb4771e_23 e :=
  established_iff check_3a9cfdb4771e_23 e
example : tests check_3a9cfdb4771e_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
