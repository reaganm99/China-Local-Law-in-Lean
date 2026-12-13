import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第九条（节选）　爱护公共环境卫生，遵守下列文明行为规范：（一）不随地吐痰、便溺，不乱扔垃圾、杂物，不随意丢弃烟头；（二）不在室内公共场所、室内工作场所、公共交通工具和其他禁止吸烟的场所或者区域内吸烟；
按引导语核对前两项的归属
-/
def check_a28afd057b94_9 : Rule :=
  ⟨"爱护公共环境卫生，遵守下列文明行为规范", .member, "不随地吐痰、便溺，不乱扔垃圾、杂物，不随意丢弃烟头", "不在室内公共场所、室内工作场所、公共交通工具和其他禁止吸烟的场所或者区域内吸烟"⟩
theorem rule_a28afd057b94_9 (e : Evidence) (i : Position) :
    review check_a28afd057b94_9 e i = .listed ↔
    e.applies check_a28afd057b94_9 i (words check_a28afd057b94_9 i) = .yes ∧
    e.fact check_a28afd057b94_9 i (words check_a28afd057b94_9 i) = .yes :=
  positive_iff check_a28afd057b94_9 e i
example : tests check_a28afd057b94_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第九条（节选）　市、县（区）文化主管部门应当采取下列措施，对汉中藤编进行保护：（一）建立汉中藤编资源数据库和信息共享交流平台，采用文字、图片、音频、视频、数字化多媒体等形式，对汉中藤编制作工艺和工具材料制作技艺，进行真实、系统、全面的记录、展示和传播；（二）公开汉中藤编档案及相关数据信息，便于公众查阅，依法应当保密的除外；
按引导语核对前两项义务
-/
def check_b990a0f55b61_9 : Rule :=
  ⟨"市、县（区）文化主管部门应当采取下列措施，对汉中藤编进行保护", .must, "建立汉中藤编资源数据库和信息共享交流平台，采用文字、图片、音频、视频、数字化多媒体等形式，对汉中藤编制作工艺和工具材料制作技艺，进行真实、系统、全面的记录、展示和传播", "公开汉中藤编档案及相关数据信息，便于公众查阅，依法应当保密的除外"⟩
theorem rule_b990a0f55b61_9 (e : Evidence) (i : Position) :
    review check_b990a0f55b61_9 e i = .fulfilled ↔
    e.applies check_b990a0f55b61_9 i (words check_b990a0f55b61_9 i) = .yes ∧
    e.fact check_b990a0f55b61_9 i (words check_b990a0f55b61_9 i) = .yes :=
  positive_iff check_b990a0f55b61_9 e i
example : tests check_b990a0f55b61_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
