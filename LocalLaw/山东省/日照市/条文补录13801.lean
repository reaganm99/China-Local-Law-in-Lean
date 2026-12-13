import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第十七条（节选）　举办对抗激烈、风险程度高的全民健身赛事活动，赛事规程应当附风险提示书。
适用语境与履行义务
-/
def check_786d8fad970a_17 : Rule :=
  ⟨"举办对抗激烈、风险程度高的全民健身赛事活动", "赛事规程", "", "附风险提示书", .duty⟩
theorem rule_786d8fad970a_17 (e : Evidence) :
    review check_786d8fad970a_17 e = outcome check_786d8fad970a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_786d8fad970a_17.context = .yes ∧ e.party check_786d8fad970a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_786d8fad970a_17.action = .yes ∧ qualification check_786d8fad970a_17 e = .yes :=
  review_iff check_786d8fad970a_17 e
example : tests check_786d8fad970a_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第八条（节选）　市、县（区）人民政府应当将文物保护纳入国民经济和社会发展规划、国土空间规划，所需经费列入本级财政预算。
适用语境与履行义务
-/
def check_02008b6a3c1d_8 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "将文物保护纳入国民经济和社会发展规划、国土空间规划，所需经费列入本级财政预算", .duty⟩
theorem rule_02008b6a3c1d_8 (e : Evidence) :
    review check_02008b6a3c1d_8 e = outcome check_02008b6a3c1d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_02008b6a3c1d_8.context = .yes ∧ e.party check_02008b6a3c1d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_02008b6a3c1d_8.action = .yes ∧ qualification check_02008b6a3c1d_8 e = .yes :=
  review_iff check_02008b6a3c1d_8 e
example : tests check_02008b6a3c1d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第三十三条（节选）　博物馆、纪念馆、文物保护单位等应当发挥社会教育功能，传播有益于社会进步的思想道德、科学技术和文化知识，弘扬社会主义核心价值观。
适用语境与履行义务
-/
def check_02008b6a3c1d_33 : Rule :=
  ⟨"博物馆、纪念馆、文物保护单位等", "博物馆、纪念馆、文物保护单位等", "", "发挥社会教育功能，传播有益于社会进步的思想道德、科学技术和文化知识，弘扬社会主义核心价值观", .duty⟩
theorem rule_02008b6a3c1d_33 (e : Evidence) :
    review check_02008b6a3c1d_33 e = outcome check_02008b6a3c1d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_02008b6a3c1d_33.context = .yes ∧ e.party check_02008b6a3c1d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_02008b6a3c1d_33.action = .yes ∧ qualification check_02008b6a3c1d_33 e = .yes :=
  review_iff check_02008b6a3c1d_33 e
example : tests check_02008b6a3c1d_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第二十二条（节选）　“日照绿茶”地理标志证明商标注册人应当规范“日照绿茶”地理标志证明商标授权使用行为，指导授权使用人规范使用“日照绿茶”地理标志证明商标，严格履行管理职责。
适用语境与履行义务
-/
def check_c8919a5c769c_22 : Rule :=
  ⟨"“日照绿茶”地理标志证明商标注册人", "“日照绿茶”地理标志证明商标注册人", "", "规范“日照绿茶”地理标志证明商标授权使用行为，指导授权使用人规范使用“日照绿茶”地理标志证明商标，严格履行管理职责", .duty⟩
theorem rule_c8919a5c769c_22 (e : Evidence) :
    review check_c8919a5c769c_22 e = outcome check_c8919a5c769c_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8919a5c769c_22.context = .yes ∧ e.party check_c8919a5c769c_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8919a5c769c_22.action = .yes ∧ qualification check_c8919a5c769c_22 e = .yes :=
  review_iff check_c8919a5c769c_22 e
example : tests check_c8919a5c769c_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第三十五条（节选）　因养殖污染海域或者严重破坏海洋景观的，养殖者应当予以恢复和整治。
适用语境与履行义务
-/
def check_12cac828da32_35 : Rule :=
  ⟨"因养殖污染海域或者严重破坏海洋景观的", "养殖者", "", "予以恢复和整治", .duty⟩
theorem rule_12cac828da32_35 (e : Evidence) :
    review check_12cac828da32_35 e = outcome check_12cac828da32_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_12cac828da32_35.context = .yes ∧ e.party check_12cac828da32_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12cac828da32_35.action = .yes ∧ qualification check_12cac828da32_35 e = .yes :=
  review_iff check_12cac828da32_35 e
example : tests check_12cac828da32_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第二十五条（节选）　海洋牧场应当配备水下在线监测系统，定期开展人工鱼礁区生态环境监测和渔业资源调查，及时掌握礁区环境和资源变化情况。
适用语境与履行义务
-/
def check_8be92b1744b7_25 : Rule :=
  ⟨"海洋牧场", "海洋牧场", "", "配备水下在线监测系统，定期开展人工鱼礁区生态环境监测和渔业资源调查，及时掌握礁区环境和资源变化情况", .duty⟩
theorem rule_8be92b1744b7_25 (e : Evidence) :
    review check_8be92b1744b7_25 e = outcome check_8be92b1744b7_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_8be92b1744b7_25.context = .yes ∧ e.party check_8be92b1744b7_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8be92b1744b7_25.action = .yes ∧ qualification check_8be92b1744b7_25 e = .yes :=
  review_iff check_8be92b1744b7_25 e
example : tests check_8be92b1744b7_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第二十八条（节选）　公共绿地、公益林的土壤改良应当推广使用厨余垃圾、园林绿化垃圾资源化利用产品。
适用语境与履行义务
-/
def check_39147acbc030_28 : Rule :=
  ⟨"公共绿地、公益林的土壤改良", "公共绿地、公益林的土壤改良", "", "推广使用厨余垃圾、园林绿化垃圾资源化利用产品", .duty⟩
theorem rule_39147acbc030_28 (e : Evidence) :
    review check_39147acbc030_28 e = outcome check_39147acbc030_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_39147acbc030_28.context = .yes ∧ e.party check_39147acbc030_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39147acbc030_28.action = .yes ∧ qualification check_39147acbc030_28 e = .yes :=
  review_iff check_39147acbc030_28 e
example : tests check_39147acbc030_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
