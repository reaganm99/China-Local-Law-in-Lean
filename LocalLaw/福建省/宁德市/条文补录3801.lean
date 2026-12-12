import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第二条（节选）　在三都澳海域内从事养殖、航行、勘探、开发、旅游、科学研究、船舶修造与拆解以及其他活动，或者在毗邻三都澳海域的陆域内从事影响海域环境活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_a22f20a4fa58_2 : Rule := ⟨"在三都澳海域内从事养殖、航行、勘探、开发、旅游、科学研究、船舶修造与拆解以及其他活动，或者在毗邻三都澳海域的陆域内从事影响海域环境活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_a22f20a4fa58_2 (e : Evidence) :
    review check_a22f20a4fa58_2 e = .unmet ↔ gap check_a22f20a4fa58_2 e :=
  gap_iff check_a22f20a4fa58_2 e
example : tests check_a22f20a4fa58_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第三条（节选）　三都澳海域环境保护应当遵循预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
原则适用核对
-/
def check_a22f20a4fa58_3 : Rule := ⟨"三都澳海域环境保护", none, .principle, "预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则",
    "预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则", [], none⟩
theorem rule_a22f20a4fa58_3 (e : Evidence) :
    review check_a22f20a4fa58_3 e = .unmet ↔ gap check_a22f20a4fa58_3 e :=
  gap_iff check_a22f20a4fa58_3 e
example : tests check_a22f20a4fa58_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第二十七条（节选）　旅游景点、商场、机场、车站、港口以及文化、体育、娱乐、休闲等公共场所的经营管理者，应当按照规划要求配套设置公共厕所、封闭式垃圾容器等环境卫生设施。
依规办理核对
-/
def check_1afae8ff2aa6_27 : Rule := ⟨"旅游景点、商场、机场、车站、港口以及文化、体育、娱乐、休闲等公共场所的经营管理者，", none, .applyRule, "规划要求",
    "规划要求", [], some "配套设置公共厕所、封闭式垃圾容器等环境卫生设施"⟩
theorem rule_1afae8ff2aa6_27 (e : Evidence) :
    review check_1afae8ff2aa6_27 e = .unmet ↔ gap check_1afae8ff2aa6_27 e :=
  gap_iff check_1afae8ff2aa6_27 e
example : tests check_1afae8ff2aa6_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第三条（节选）　流域保护应当遵循系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
原则适用核对
-/
def check_7d4f54d272e5_3 : Rule := ⟨"流域保护", none, .principle, "系统治理、生态优先、绿色发展、公众参与、损害担责的原则",
    "系统治理、生态优先、绿色发展、公众参与、损害担责的原则", [], none⟩
theorem rule_7d4f54d272e5_3 (e : Evidence) :
    review check_7d4f54d272e5_3 e = .unmet ↔ gap check_7d4f54d272e5_3 e :=
  gap_iff check_7d4f54d272e5_3 e
example : tests check_7d4f54d272e5_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第十一条（节选）　流域地表水水质应当符合水功能区划和水环境功能区划的要求。
符合要求核对
-/
def check_7d4f54d272e5_11 : Rule := ⟨"流域地表水水质", none, .matchRule, "水功能区划和水环境功能区划的要求",
    "水功能区划和水环境功能区划的要求", [], none⟩
theorem rule_7d4f54d272e5_11 (e : Evidence) :
    review check_7d4f54d272e5_11 e = .unmet ↔ gap check_7d4f54d272e5_11 e :=
  gap_iff check_7d4f54d272e5_11 e
example : tests check_7d4f54d272e5_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
