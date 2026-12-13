import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文节选
第六条（节选）　市、县（区）人民政府其他有关部门按照各自职责，做好物业管理相关工作：（一）城市管理综合执法部门负责查处物业管理区域内违规饲养家畜家禽，占用和损坏绿地，私自张贴广告等违法违规行为；（二）住房城乡建设部门负责物业管理区域内房屋工程质量验收，督促建设单位履行保修义务，及时处理业主有关保修期内房屋工程质量方面的投诉；
按共同前提逐项核对前两项归属
-/
def check_a18a1f7e6601_6 : Rule :=
  ⟨"市、县（区）人民政府其他有关部门按照各自职责，做好物业管理相关工作", .member, "城市管理综合执法部门负责查处物业管理区域内违规饲养家畜家禽，占用和损坏绿地，私自张贴广告等违法违规行为", "住房城乡建设部门负责物业管理区域内房屋工程质量验收，督促建设单位履行保修义务，及时处理业主有关保修期内房屋工程质量方面的投诉"⟩
theorem rule_a18a1f7e6601_6 (e : Evidence) (i : Position) :
    review check_a18a1f7e6601_6 e i = .listed ↔
    e.applies check_a18a1f7e6601_6 i (words check_a18a1f7e6601_6 i) = .yes ∧
    e.fact check_a18a1f7e6601_6 i (words check_a18a1f7e6601_6 i) = .yes :=
  positive_iff check_a18a1f7e6601_6 e i
example : tests check_a18a1f7e6601_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第十六条（节选）　在文明使用网络方面，遵守下列规定：（一）保守国家秘密、保护商业秘密，尊重他人隐私，不得非法公开他人个人信息；（二）使用文明语言，不得侮辱、诽谤他人；
按共同前提逐项核对前两项归属
-/
def check_bfd708fa97c9_16 : Rule :=
  ⟨"在文明使用网络方面，遵守下列规定", .member, "保守国家秘密、保护商业秘密，尊重他人隐私，不得非法公开他人个人信息", "使用文明语言，不得侮辱、诽谤他人"⟩
theorem rule_bfd708fa97c9_16 (e : Evidence) (i : Position) :
    review check_bfd708fa97c9_16 e i = .listed ↔
    e.applies check_bfd708fa97c9_16 i (words check_bfd708fa97c9_16 i) = .yes ∧
    e.fact check_bfd708fa97c9_16 i (words check_bfd708fa97c9_16 i) = .yes :=
  positive_iff check_bfd708fa97c9_16 e i
example : tests check_bfd708fa97c9_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
