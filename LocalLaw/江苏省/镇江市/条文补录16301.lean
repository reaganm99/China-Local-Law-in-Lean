import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第四十五条（节选）　物业服务企业应当按照物业服务合同的约定提供物业服务，并且遵守下列规定：（一）提供的物业服务符合国家、省、市规定的标准、规范；（二）定期听取业主的意见和建议，接受业主监督，及时答复业主询问，改进和完善服务；
按引导语核对前两项的归属
-/
def check_d7f796a17a9e_45 : Rule :=
  ⟨"物业服务企业应当按照物业服务合同的约定提供物业服务，并且遵守下列规定", .member, "提供的物业服务符合国家、省、市规定的标准、规范", "定期听取业主的意见和建议，接受业主监督，及时答复业主询问，改进和完善服务"⟩
theorem rule_d7f796a17a9e_45 (e : Evidence) (i : Position) :
    review check_d7f796a17a9e_45 e i = .listed ↔
    e.applies check_d7f796a17a9e_45 i (words check_d7f796a17a9e_45 i) = .yes ∧
    e.fact check_d7f796a17a9e_45 i (words check_d7f796a17a9e_45 i) = .yes :=
  positive_iff check_d7f796a17a9e_45 e i
example : tests check_d7f796a17a9e_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《镇江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f1d7c92963
原文节选
第九条（节选）　下列工程施工除符合第八条规定外，还应当分别采取下列扬尘污染防治措施：（一）房屋建设、建（构）筑物装饰装修工程施工外脚手架的外侧设置密闭式防尘网或者防尘布，拆除脚手架前采取先清理残留灰渣等有效防尘措施。（二）市政道路或者绿地内管线敷设工程完工后，三日内恢复原貌；暂不能恢复原貌的，采取有效覆盖措施。
按引导语核对前两项的归属
-/
def check_1e7b3b9168d1_9 : Rule :=
  ⟨"下列工程施工除符合第八条规定外，还应当分别采取下列扬尘污染防治措施", .member, "房屋建设、建（构）筑物装饰装修工程施工外脚手架的外侧设置密闭式防尘网或者防尘布，拆除脚手架前采取先清理残留灰渣等有效防尘措施", "市政道路或者绿地内管线敷设工程完工后，三日内恢复原貌；暂不能恢复原貌的，采取有效覆盖措施"⟩
theorem rule_1e7b3b9168d1_9 (e : Evidence) (i : Position) :
    review check_1e7b3b9168d1_9 e i = .listed ↔
    e.applies check_1e7b3b9168d1_9 i (words check_1e7b3b9168d1_9 i) = .yes ∧
    e.fact check_1e7b3b9168d1_9 i (words check_1e7b3b9168d1_9 i) = .yes :=
  positive_iff check_1e7b3b9168d1_9 e i
example : tests check_1e7b3b9168d1_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文节选
第十一条（节选）　倡导下列基本文明行为规范：（一）在公共场所举止得体，语言文明，衣着整洁，不喧哗，排队依次有序，礼让老、弱、病、残、孕等人员；（二）在公共场所注意卫生，不随地吐痰、便溺；
按引导语核对前两项的归属
-/
def check_a13ccf2e9f5c_11 : Rule :=
  ⟨"倡导下列基本文明行为规范", .member, "在公共场所举止得体，语言文明，衣着整洁，不喧哗，排队依次有序，礼让老、弱、病、残、孕等人员", "在公共场所注意卫生，不随地吐痰、便溺"⟩
theorem rule_a13ccf2e9f5c_11 (e : Evidence) (i : Position) :
    review check_a13ccf2e9f5c_11 e i = .listed ↔
    e.applies check_a13ccf2e9f5c_11 i (words check_a13ccf2e9f5c_11 i) = .yes ∧
    e.fact check_a13ccf2e9f5c_11 i (words check_a13ccf2e9f5c_11 i) = .yes :=
  positive_iff check_a13ccf2e9f5c_11 e i
example : tests check_a13ccf2e9f5c_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
