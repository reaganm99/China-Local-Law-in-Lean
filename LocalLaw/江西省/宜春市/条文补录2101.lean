import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文节选
第十一条（节选）　市人民政府可以按照国家城市容貌标准，结合本地城市发展需要和城市规划要求，依法制定本地的城市容貌标准。
许可条件与依据
-/
def check_55eb2ab81a46_11 : Rule := ⟨.may, none, some "市人民政府", .basis "按照国家城市容貌标准", "结合本地城市发展需要和城市规划要求，依法制定本地的城市容貌标准"⟩
theorem rule_55eb2ab81a46_11 (e : Evidence) :
    review check_55eb2ab81a46_11 e = .allowed ↔ established check_55eb2ab81a46_11 e :=
  established_iff check_55eb2ab81a46_11 e
example : tests check_55eb2ab81a46_11 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第四十六条（节选）　市人民政府、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、常务委员会工作机构以及县级人民代表大会常务委员会可以向市人民代表大会常务委员会提出法规解释的要求。
许可条件与完整事项
-/
def check_c51bdda93d44_46 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、常务委员会工作机构以及县级人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出法规解释的要求"⟩
theorem rule_c51bdda93d44_46 (e : Evidence) :
    review check_c51bdda93d44_46 e = .allowed ↔ established check_c51bdda93d44_46 e :=
  established_iff check_c51bdda93d44_46 e
example : tests check_c51bdda93d44_46 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第五十八条（节选）　法规根据内容需要，可以分编、章、节、条、款、项、目。
许可条件与完整事项
-/
def check_c51bdda93d44_58 : Rule := ⟨.may, some "法规根据内容需要", none, .none, "分编、章、节、条、款、项、目"⟩
theorem rule_c51bdda93d44_58 (e : Evidence) :
    review check_c51bdda93d44_58 e = .allowed ↔ established check_c51bdda93d44_58 e :=
  established_iff check_c51bdda93d44_58 e
example : tests check_c51bdda93d44_58 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
