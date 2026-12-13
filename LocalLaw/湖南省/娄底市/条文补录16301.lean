import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文节选
第八条（节选）　公民应当遵守下列公共环境卫生文明行为规范：（一）减少生活垃圾产生，分类投放生活垃圾；（二）不乱倒垃圾、废水，不随地便溺、吐痰、吐口香糖、吐槟榔渣、吐甘蔗渣，不乱扔果皮、纸屑、烟头、包装物等废弃物；
按引导语核对前两项义务
-/
def check_b0d5e4261d63_8 : Rule :=
  ⟨"公民应当遵守下列公共环境卫生文明行为规范", .must, "减少生活垃圾产生，分类投放生活垃圾", "不乱倒垃圾、废水，不随地便溺、吐痰、吐口香糖、吐槟榔渣、吐甘蔗渣，不乱扔果皮、纸屑、烟头、包装物等废弃物"⟩
theorem rule_b0d5e4261d63_8 (e : Evidence) (i : Position) :
    review check_b0d5e4261d63_8 e i = .fulfilled ↔
    e.applies check_b0d5e4261d63_8 i (words check_b0d5e4261d63_8 i) = .yes ∧
    e.fact check_b0d5e4261d63_8 i (words check_b0d5e4261d63_8 i) = .yes :=
  positive_iff check_b0d5e4261d63_8 e i
example : tests check_b0d5e4261d63_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文节选
第十六条（节选）　鼓励下列文明行为：（一）见义勇为；（二）参与慈善、志愿服务等社会公益活动；
按引导语核对前两项的归属
-/
def check_b0d5e4261d63_16 : Rule :=
  ⟨"鼓励下列文明行为", .member, "见义勇为", "参与慈善、志愿服务等社会公益活动"⟩
theorem rule_b0d5e4261d63_16 (e : Evidence) (i : Position) :
    review check_b0d5e4261d63_16 e i = .listed ↔
    e.applies check_b0d5e4261d63_16 i (words check_b0d5e4261d63_16 i) = .yes ∧
    e.fact check_b0d5e4261d63_16 i (words check_b0d5e4261d63_16 i) = .yes :=
  positive_iff check_b0d5e4261d63_16 e i
example : tests check_b0d5e4261d63_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文节选
第二十七条（节选）　在湄江风景名胜区内从事下列活动，应当经湄江风景名胜区管理机构审核后，依法报有关部门批准：（一）设置、张贴商业广告；（二）拍摄电影电视，举办大型游乐、节庆、演艺、攀岩等活动；
按引导语核对前两项的归属
-/
def check_b65071f4cc50_27 : Rule :=
  ⟨"在湄江风景名胜区内从事下列活动，应当经湄江风景名胜区管理机构审核后，依法报有关部门批准", .member, "设置、张贴商业广告", "拍摄电影电视，举办大型游乐、节庆、演艺、攀岩等活动"⟩
theorem rule_b65071f4cc50_27 (e : Evidence) (i : Position) :
    review check_b65071f4cc50_27 e i = .listed ↔
    e.applies check_b65071f4cc50_27 i (words check_b65071f4cc50_27 i) = .yes ∧
    e.fact check_b65071f4cc50_27 i (words check_b65071f4cc50_27 i) = .yes :=
  positive_iff check_b65071f4cc50_27 e i
example : tests check_b65071f4cc50_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
