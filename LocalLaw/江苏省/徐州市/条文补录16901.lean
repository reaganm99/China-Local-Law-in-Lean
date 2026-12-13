import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第五十一条（节选）　本条例下列用语的含义：（一）中小学是指小学、初中、普通高中，含特殊教育学校；学生是指上述中小学的学生和幼儿园的儿童，含在普通中小学（幼儿园）随班就读的残疾儿童、少年。（二）名师是指特级教师、正高级教师，以及教育主管部门认定的其他名特优教师；名校长是指教育主管部门认定的中小学名校长和幼儿园名园长。
按共同前提逐项核对前两项归属
-/
def check_66676db82969_51 : Rule :=
  ⟨"本条例下列用语的含义", .member, "中小学是指小学、初中、普通高中，含特殊教育学校；学生是指上述中小学的学生和幼儿园的儿童，含在普通中小学（幼儿园）随班就读的残疾儿童、少年", "名师是指特级教师、正高级教师，以及教育主管部门认定的其他名特优教师；名校长是指教育主管部门认定的中小学名校长和幼儿园名园长"⟩
theorem rule_66676db82969_51 (e : Evidence) (i : Position) :
    review check_66676db82969_51 e i = .listed ↔
    e.applies check_66676db82969_51 i (words check_66676db82969_51 i) = .yes ∧
    e.fact check_66676db82969_51 i (words check_66676db82969_51 i) = .yes :=
  positive_iff check_66676db82969_51 e i
example : tests check_66676db82969_51 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第十九条（节选）　城市道路、桥梁、管线、水利（务）等工程施工，除遵守本条例第十六条的规定外，还应当采取下列扬尘污染防治措施：（一）实施路面切割等作业时，应当使用配备防尘罩的设备；（二）采取分段作业的，及时进行土方回填，回填后的沟槽采取覆盖、洒水抑尘等防尘措施；对暂不能回填的，进行铺装或者覆盖；
按共同前提逐项核对前两项归属
-/
def check_daf7360b461e_19 : Rule :=
  ⟨"城市道路、桥梁、管线、水利（务）等工程施工，除遵守本条例第十六条的规定外，还应当采取下列扬尘污染防治措施", .member, "实施路面切割等作业时，应当使用配备防尘罩的设备", "采取分段作业的，及时进行土方回填，回填后的沟槽采取覆盖、洒水抑尘等防尘措施；对暂不能回填的，进行铺装或者覆盖"⟩
theorem rule_daf7360b461e_19 (e : Evidence) (i : Position) :
    review check_daf7360b461e_19 e i = .listed ↔
    e.applies check_daf7360b461e_19 i (words check_daf7360b461e_19 i) = .yes ∧
    e.fact check_daf7360b461e_19 i (words check_daf7360b461e_19 i) = .yes :=
  positive_iff check_daf7360b461e_19 e i
example : tests check_daf7360b461e_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《徐州市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b731fce8104ad
原文节选
第十五条（节选）　保存档案的处所温湿度控制、虫害与霉变防治、防火与防盗等不符合国家规范要求，可能导致档案不安全或者严重损毁的，按照下列规定处理：（一）列入各级综合档案馆收集范围的档案，档案保管者应当主动与有关综合档案馆协商，有关综合档案馆可以提前接收。（二）未列入各级综合档案馆收集范围，但对国家和社会具有保存价值或者应当保密的档案，由档案主管部门督促档案保管者改善保管条件或者在征得其同意后由综合档案馆代为保管；必要时，可以依法收购或者征购。
按共同前提逐项核对前两项归属
-/
def check_e55ba3290d47_15 : Rule :=
  ⟨"保存档案的处所温湿度控制、虫害与霉变防治、防火与防盗等不符合国家规范要求，可能导致档案不安全或者严重损毁的，按照下列规定处理", .member, "列入各级综合档案馆收集范围的档案，档案保管者应当主动与有关综合档案馆协商，有关综合档案馆可以提前接收", "未列入各级综合档案馆收集范围，但对国家和社会具有保存价值或者应当保密的档案，由档案主管部门督促档案保管者改善保管条件或者在征得其同意后由综合档案馆代为保管；必要时，可以依法收购或者征购"⟩
theorem rule_e55ba3290d47_15 (e : Evidence) (i : Position) :
    review check_e55ba3290d47_15 e i = .listed ↔
    e.applies check_e55ba3290d47_15 i (words check_e55ba3290d47_15 i) = .yes ∧
    e.fact check_e55ba3290d47_15 i (words check_e55ba3290d47_15 i) = .yes :=
  positive_iff check_e55ba3290d47_15 e i
example : tests check_e55ba3290d47_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
