import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
原文节选
第三十一条（节选）　市人大常委会可以对上一年度促进全市经济社会发展的建议、批评和意见以及办理工作成效显著的承办单位给予通报表扬。
主体许可行为
-/
def check_880eefcdc7c9_31 : Rule := ⟨.may, none, some "市人大常委会", "对上一年度促进全市经济社会发展的建议、批评和意见以及办理工作成效显著的承办单位给予通报表扬"⟩
theorem rule_880eefcdc7c9_31 (x : Request) :
    basis check_880eefcdc7c9_31 x = .allowed ↔ established check_880eefcdc7c9_31 x :=
  basis_iff check_880eefcdc7c9_31 x
example : tests check_880eefcdc7c9_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第四十三条（节选）　表决时，可以采用无记名投票方式或者电子表决器方式。
条件许可行为
-/
def check_75b84e53d7f9_43 : Rule := ⟨.may, some "表决时", none, "采用无记名投票方式或者电子表决器方式"⟩
theorem rule_75b84e53d7f9_43 (x : Request) :
    basis check_75b84e53d7f9_43 x = .allowed ↔ established check_75b84e53d7f9_43 x :=
  basis_iff check_75b84e53d7f9_43 x
example : tests check_75b84e53d7f9_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第四十五条（节选）　不同代表团的代表可以联合提名。
主体许可行为
-/
def check_6dfd6f3d15ff_45 : Rule := ⟨.may, none, some "不同代表团的代表", "联合提名"⟩
theorem rule_6dfd6f3d15ff_45 (x : Request) :
    basis check_6dfd6f3d15ff_45 x = .allowed ↔ established check_6dfd6f3d15ff_45 x :=
  basis_iff check_6dfd6f3d15ff_45 x
example : tests check_6dfd6f3d15ff_45 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第六十八条（节选）　调查委员会可以聘请专家、学者参加调查或咨询工作。
主体许可行为
-/
def check_6dfd6f3d15ff_68 : Rule := ⟨.may, none, some "调查委员会", "聘请专家、学者参加调查或咨询工作"⟩
theorem rule_6dfd6f3d15ff_68 (x : Request) :
    basis check_6dfd6f3d15ff_68 x = .allowed ↔ established check_6dfd6f3d15ff_68 x :=
  basis_iff check_6dfd6f3d15ff_68 x
example : tests check_6dfd6f3d15ff_68 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第二十四条（节选）　业主可以书面委托代理人参加业主大会会议。
主体许可行为
-/
def check_038f39fadb8d_24 : Rule := ⟨.may, none, some "业主", "书面委托代理人参加业主大会会议"⟩
theorem rule_038f39fadb8d_24 (x : Request) :
    basis check_038f39fadb8d_24 x = .allowed ↔ established check_038f39fadb8d_24 x :=
  basis_iff check_038f39fadb8d_24 x
example : tests check_038f39fadb8d_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第四十九条（节选）　因物业服务发生争议的，业主或者物业服务人可以请求物业所在地的街道办事处、乡镇人民政府以及居（村）民委员会调解处理。
条件许可行为
-/
def check_038f39fadb8d_49 : Rule := ⟨.may, some "因物业服务发生争议的", some "业主或者物业服务人", "请求物业所在地的街道办事处、乡镇人民政府以及居（村）民委员会调解处理"⟩
theorem rule_038f39fadb8d_49 (x : Request) :
    basis check_038f39fadb8d_49 x = .allowed ↔ established check_038f39fadb8d_49 x :=
  basis_iff check_038f39fadb8d_49 x
example : tests check_038f39fadb8d_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第五十四条（节选）　停车位（库）有空余的，可以临时出租给物业管理区域外的单位或者个人。
条件许可行为
-/
def check_038f39fadb8d_54 : Rule := ⟨.may, some "停车位（库）有空余的", none, "临时出租给物业管理区域外的单位或者个人"⟩
theorem rule_038f39fadb8d_54 (x : Request) :
    basis check_038f39fadb8d_54 x = .allowed ↔ established check_038f39fadb8d_54 x :=
  basis_iff check_038f39fadb8d_54 x
example : tests check_038f39fadb8d_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第五十七条（节选）　业主有权查询、了解维修资金的管理、使用情况。
主体权利行使
-/
def check_038f39fadb8d_57 : Rule := ⟨.right, none, some "业主", "查询、了解维修资金的管理、使用情况"⟩
theorem rule_038f39fadb8d_57 (x : Request) :
    basis check_038f39fadb8d_57 x = .entitled ↔ established check_038f39fadb8d_57 x :=
  basis_iff check_038f39fadb8d_57 x
example : tests check_038f39fadb8d_57 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第二十九条（节选）　代表可以对法规草案的有关问题进行调查研究。
主体许可行为
-/
def check_c616770fb9e7_29 : Rule := ⟨.may, none, some "代表", "对法规草案的有关问题进行调查研究"⟩
theorem rule_c616770fb9e7_29 (x : Request) :
    basis check_c616770fb9e7_29 x = .allowed ↔ established check_c616770fb9e7_29 x :=
  basis_iff check_c616770fb9e7_29 x
example : tests check_c616770fb9e7_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文节选
第二十三条（节选）　任何单位和个人有权通过电话、信函、电子邮件等方式对文明行为促进工作向政府工作部门提出意见和建议；
主体权利行使
-/
def check_6584c37034c1_23 : Rule := ⟨.right, none, some "任何单位和个人", "通过电话、信函、电子邮件等方式对文明行为促进工作向政府工作部门提出意见和建议"⟩
theorem rule_6584c37034c1_23 (x : Request) :
    basis check_6584c37034c1_23 x = .entitled ↔ established check_6584c37034c1_23 x :=
  basis_iff check_6584c37034c1_23 x
example : tests check_6584c37034c1_23 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文节选
第二十一条（节选）　市公安机关交通管理部门可以在派出所、销售企业、居民委员会等设立电动自行车临时登记点。
主体许可行为
-/
def check_1ccf96265737_21 : Rule := ⟨.may, none, some "市公安机关交通管理部门", "在派出所、销售企业、居民委员会等设立电动自行车临时登记点"⟩
theorem rule_1ccf96265737_21 (x : Request) :
    basis check_1ccf96265737_21 x = .allowed ↔ established check_1ccf96265737_21 x :=
  basis_iff check_1ccf96265737_21 x
example : tests check_1ccf96265737_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
