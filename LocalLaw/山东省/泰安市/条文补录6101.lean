import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文节选
第三条（节选）　大汶口文化遗址的保护对象包括：（一）大汶口文化遗址的历史风貌和自然环境；（二）居住区、活动场所、房址、墓葬、窑址、灰坑、红烧土等遗迹；
列举前两项归类核对
-/
def check_99aad82d84eb_3 : Rule :=
  ⟨"大汶口文化遗址的保护对象包括", .member, "大汶口文化遗址的历史风貌和自然环境", "居住区、活动场所、房址、墓葬、窑址、灰坑、红烧土等遗迹"⟩
theorem rule_99aad82d84eb_3 (e : Evidence) (i : Position) :
    review check_99aad82d84eb_3 e i = .listed ↔
    e.applies check_99aad82d84eb_3 i (words check_99aad82d84eb_3 i) = .yes ∧
    e.fact check_99aad82d84eb_3 i (words check_99aad82d84eb_3 i) = .yes :=
  positive_iff check_99aad82d84eb_3 e i
example : tests check_99aad82d84eb_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第二十六条（节选）　泰山景区人文资源主要包括下列内容：（一）具有历史、艺术和科学价值的古遗址、古墓葬、古建筑、石刻、壁画、近现代重要史迹及代表性建筑物等不可移动文物；（二）重要实物、艺术品、文献、手稿、古籍善本、古脊椎动物化石和古人类化石等可移动文物；
列举前两项归类核对
-/
def check_5d28ef99fd9b_26 : Rule :=
  ⟨"泰山景区人文资源主要包括下列内容", .member, "具有历史、艺术和科学价值的古遗址、古墓葬、古建筑、石刻、壁画、近现代重要史迹及代表性建筑物等不可移动文物", "重要实物、艺术品、文献、手稿、古籍善本、古脊椎动物化石和古人类化石等可移动文物"⟩
theorem rule_5d28ef99fd9b_26 (e : Evidence) (i : Position) :
    review check_5d28ef99fd9b_26 e i = .listed ↔
    e.applies check_5d28ef99fd9b_26 i (words check_5d28ef99fd9b_26 i) = .yes ∧
    e.fact check_5d28ef99fd9b_26 i (words check_5d28ef99fd9b_26 i) = .yes :=
  positive_iff check_5d28ef99fd9b_26 e i
example : tests check_5d28ef99fd9b_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
