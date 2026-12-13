import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第四十六条（节选）　诉求人有下列行为之一的，由市、县（区）热线工作机构、承办单位进行劝阻、教育和批评，并告知法律后果；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）歪曲捏造事实，诽谤、诬告、陷害他人或者损害他人合法权益的；（二）利用热线谋取非法或者不正当利益的；
按引导语核对前两项的归属
-/
def check_40881c0ebe39_46 : Rule :=
  ⟨"诉求人有下列行为之一的，由市、县（区）热线工作机构、承办单位进行劝阻、教育和批评，并告知法律后果；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "歪曲捏造事实，诽谤、诬告、陷害他人或者损害他人合法权益的", "利用热线谋取非法或者不正当利益的"⟩
theorem rule_40881c0ebe39_46 (e : Evidence) (i : Position) :
    review check_40881c0ebe39_46 e i = .listed ↔
    e.applies check_40881c0ebe39_46 i (words check_40881c0ebe39_46 i) = .yes ∧
    e.fact check_40881c0ebe39_46 i (words check_40881c0ebe39_46 i) = .yes :=
  positive_iff check_40881c0ebe39_46 e i
example : tests check_40881c0ebe39_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第二十一条（节选）　居家养老服务主要包括下列内容：（一）托养服务、生活照料、家政服务等日常生活服务；（二）家庭护理、保健指导、医疗康复、安宁疗护等医疗卫生健康服务；
按引导语核对前两项的归属
-/
def check_dfa819ccc36d_21 : Rule :=
  ⟨"居家养老服务主要包括下列内容", .member, "托养服务、生活照料、家政服务等日常生活服务", "家庭护理、保健指导、医疗康复、安宁疗护等医疗卫生健康服务"⟩
theorem rule_dfa819ccc36d_21 (e : Evidence) (i : Position) :
    review check_dfa819ccc36d_21 e i = .listed ↔
    e.applies check_dfa819ccc36d_21 i (words check_dfa819ccc36d_21 i) = .yes ∧
    e.fact check_dfa819ccc36d_21 i (words check_dfa819ccc36d_21 i) = .yes :=
  positive_iff check_dfa819ccc36d_21 e i
example : tests check_dfa819ccc36d_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第十条（节选）　提倡下列行为：（一）友善待人，为他人提供力所能及的帮助；（二）崇尚劳动，尊重劳动者，珍惜劳动成果；
按引导语核对前两项的归属
-/
def check_73eaa93fea6d_10 : Rule :=
  ⟨"提倡下列行为", .member, "友善待人，为他人提供力所能及的帮助", "崇尚劳动，尊重劳动者，珍惜劳动成果"⟩
theorem rule_73eaa93fea6d_10 (e : Evidence) (i : Position) :
    review check_73eaa93fea6d_10 e i = .listed ↔
    e.applies check_73eaa93fea6d_10 i (words check_73eaa93fea6d_10 i) = .yes ∧
    e.fact check_73eaa93fea6d_10 i (words check_73eaa93fea6d_10 i) = .yes :=
  positive_iff check_73eaa93fea6d_10 e i
example : tests check_73eaa93fea6d_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第十八条（节选）　在红色文化物质资源保护单位保护范围内，禁止下列行为:（一）擅自设置户外广告设施;（二）张贴商业广告；
按引导语核对前两项禁止事项
-/
def check_8f262eb76525_18 : Rule :=
  ⟨"在红色文化物质资源保护单位保护范围内，禁止下列行为", .ban, "擅自设置户外广告设施", "张贴商业广告"⟩
theorem rule_8f262eb76525_18 (e : Evidence) (i : Position) :
    review check_8f262eb76525_18 e i = .prohibited ↔
    e.applies check_8f262eb76525_18 i (words check_8f262eb76525_18 i) = .yes ∧
    e.fact check_8f262eb76525_18 i (words check_8f262eb76525_18 i) = .yes :=
  positive_iff check_8f262eb76525_18 e i
example : tests check_8f262eb76525_18 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文节选
第二十三条（节选）　市、有关县人民政府及其有关部门应当按照下列规定做好蒙山保护范围内的资源和环境保护工作：（一）建立山体保护联合执法检查机制，及时发现查处侵占、破坏山体的各类违法行为；（二）保护植被、加强绿化，按照规定退耕还林，鼓励植树造林、封山育林，对重要景区、景点实施定期封闭养护，提升森林质量；
按引导语核对前两项的归属
-/
def check_211ac0401dbe_23 : Rule :=
  ⟨"市、有关县人民政府及其有关部门应当按照下列规定做好蒙山保护范围内的资源和环境保护工作", .member, "建立山体保护联合执法检查机制，及时发现查处侵占、破坏山体的各类违法行为", "保护植被、加强绿化，按照规定退耕还林，鼓励植树造林、封山育林，对重要景区、景点实施定期封闭养护，提升森林质量"⟩
theorem rule_211ac0401dbe_23 (e : Evidence) (i : Position) :
    review check_211ac0401dbe_23 e i = .listed ↔
    e.applies check_211ac0401dbe_23 i (words check_211ac0401dbe_23 i) = .yes ∧
    e.fact check_211ac0401dbe_23 i (words check_211ac0401dbe_23 i) = .yes :=
  positive_iff check_211ac0401dbe_23 e i
example : tests check_211ac0401dbe_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
