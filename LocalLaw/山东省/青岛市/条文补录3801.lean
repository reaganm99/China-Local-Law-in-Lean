import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第四十五条（节选）　计量器具的安装等应当符合有关规定和要求。
符合要求核对
-/
def check_9ebeece0cf03_45 : Rule := ⟨"计量器具的安装等", none, .matchRule, "有关规定和要求",
    "有关规定和要求", [], none⟩
theorem rule_9ebeece0cf03_45 (e : Evidence) :
    review check_9ebeece0cf03_45 e = .unmet ↔ gap check_9ebeece0cf03_45 e :=
  gap_iff check_9ebeece0cf03_45 e
example : tests check_9ebeece0cf03_45 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第二十六条（节选）　在公路上行驶的车辆的轴载质量应当符合公路工程技术标准要求。
符合要求核对
-/
def check_f40cfcc2e551_26 : Rule := ⟨"在公路上行驶的车辆的轴载质量", none, .matchRule, "公路工程技术标准要求",
    "公路工程技术标准要求", [], none⟩
theorem rule_f40cfcc2e551_26 (e : Evidence) :
    review check_f40cfcc2e551_26 e = .unmet ↔ gap check_f40cfcc2e551_26 e :=
  gap_iff check_f40cfcc2e551_26 e
example : tests check_f40cfcc2e551_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第三条（节选）　历史建筑和传统风貌建筑的保护利用，应当遵循保护优先、分类管理、合理利用、以利用促进保护的原则。
原则适用核对
-/
def check_be1e75f810e4_3 : Rule := ⟨"历史建筑和传统风貌建筑的保护利用，", none, .principle, "保护优先、分类管理、合理利用、以利用促进保护的原则",
    "保护优先", ["分类管理", "合理利用", "以利用促进保护"], none⟩
theorem rule_be1e75f810e4_3 (e : Evidence) :
    review check_be1e75f810e4_3 e = .unmet ↔ gap check_be1e75f810e4_3 e :=
  gap_iff check_be1e75f810e4_3 e
example : tests check_be1e75f810e4_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第四条（节选）　地下空间开发利用应当遵循统一规划、综合开发、合理利用、保护资源、保障安全、公共利益优先、地下与地上相协调的原则。
原则适用核对
-/
def check_6ec6308781b3_4 : Rule := ⟨"地下空间开发利用", none, .principle, "统一规划、综合开发、合理利用、保护资源、保障安全、公共利益优先、地下与地上相协调的原则",
    "统一规划、综合开发、合理利用、保护资源、保障安全、公共利益优先、地下与地上相协调的原则", [], none⟩
theorem rule_6ec6308781b3_4 (e : Evidence) :
    review check_6ec6308781b3_4 e = .unmet ↔ gap check_6ec6308781b3_4 e :=
  gap_iff check_6ec6308781b3_4 e
example : tests check_6ec6308781b3_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第二条（节选）　在本市行政区域内制定和实施城乡规划，在规划区内进行建设活动，应当遵守本条例。
遵守执行核对
-/
def check_01de1bcc0d36_2 : Rule := ⟨"在本市行政区域内制定和实施城乡规划，在规划区内进行建设活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_01de1bcc0d36_2 (e : Evidence) :
    review check_01de1bcc0d36_2 e = .unmet ↔ gap check_01de1bcc0d36_2 e :=
  gap_iff check_01de1bcc0d36_2 e
example : tests check_01de1bcc0d36_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第五条（节选）　城市公共交通是社会公益性事业,应当遵循优先发展的原则。
原则适用核对
-/
def check_aad1d9883f2f_5 : Rule := ⟨"城市公共交通是社会公益性事业,", none, .principle, "优先发展的原则",
    "优先发展的原则", [], none⟩
theorem rule_aad1d9883f2f_5 (e : Evidence) :
    review check_aad1d9883f2f_5 e = .unmet ↔ gap check_aad1d9883f2f_5 e :=
  gap_iff check_aad1d9883f2f_5 e
example : tests check_aad1d9883f2f_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文节选
第二条（节选）　在本市城市、镇规划区内的国有土地上进行房地产开发经营，实施房地产开发经营管理，应当遵守本条例。
遵守执行核对
-/
def check_3758a3a7b6e2_2 : Rule := ⟨"在本市城市、镇规划区内的国有土地上进行房地产开发经营，实施房地产开发经营管理，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_3758a3a7b6e2_2 (e : Evidence) :
    review check_3758a3a7b6e2_2 e = .unmet ↔ gap check_3758a3a7b6e2_2 e :=
  gap_iff check_3758a3a7b6e2_2 e
example : tests check_3758a3a7b6e2_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
原文节选
第十四条（节选）　民办学校招收义务教育阶段的学生应当遵守义务教育招生的有关规定。
遵守执行核对
-/
def check_05729b110018_14 : Rule := ⟨"民办学校招收义务教育阶段的学生", none, .observe, "义务教育招生的有关规定",
    "义务教育招生的有关规定", [], none⟩
theorem rule_05729b110018_14 (e : Evidence) :
    review check_05729b110018_14 e = .unmet ↔ gap check_05729b110018_14 e :=
  gap_iff check_05729b110018_14 e
example : tests check_05729b110018_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第十条（节选）　有关单位和个人应当按照本条例的规定，做好责任区的市容和环境卫生工作。
依规办理核对
-/
def check_eabe4aa2086b_10 : Rule := ⟨"有关单位和个人", none, .applyRule, "本条例的规定",
    "本条例的规定", [], some "做好责任区的市容和环境卫生工作"⟩
theorem rule_eabe4aa2086b_10 (e : Evidence) :
    review check_eabe4aa2086b_10 e = .unmet ↔ gap check_eabe4aa2086b_10 e :=
  gap_iff check_eabe4aa2086b_10 e
example : tests check_eabe4aa2086b_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文节选
第三条（节选）　在本市行政区域内从事动物饲养、屠宰、经营、隔离、运输和动物产品生产、经营、加工、贮藏以及与无疫区建设、管理有关的活动，应当遵守本条例。
遵守执行核对
-/
def check_628777519e11_3 : Rule := ⟨"在本市行政区域内从事动物饲养、屠宰、经营、隔离、运输和动物产品生产、经营、加工、贮藏以及与无疫区建设、管理有关的活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_628777519e11_3 (e : Evidence) :
    review check_628777519e11_3 e = .unmet ↔ gap check_628777519e11_3 e :=
  gap_iff check_628777519e11_3 e
example : tests check_628777519e11_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第四十四条（节选）　市、沿海区（市）人民政府应当根据海岛保护规划和资源环境承载能力，采取措施控制海岛的人口规模或者游客数量。
办理依据核对
-/
def check_c4af96de9cfd_44 : Rule := ⟨"市、沿海区（市）人民政府", none, .basedOn, "海岛保护规划和资源环境承载能力",
    "海岛保护规划和资源环境承载能力", [], some "采取措施控制海岛的人口规模或者游客数量"⟩
theorem rule_c4af96de9cfd_44 (e : Evidence) :
    review check_c4af96de9cfd_44 e = .unmet ↔ gap check_c4af96de9cfd_44 e :=
  gap_iff check_c4af96de9cfd_44 e
example : tests check_c4af96de9cfd_44 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第二条（节选）　凡在本市管辖范围内从事养殖、增殖和捕捞等海洋渔业生产及其相关活动的单位和个人,均应当遵守本条例。
遵守执行核对
-/
def check_0072a0012f50_2 : Rule := ⟨"凡在本市管辖范围内从事养殖、增殖和捕捞等海洋渔业生产及其相关活动的单位和个人,均", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_0072a0012f50_2 (e : Evidence) :
    review check_0072a0012f50_2 e = .unmet ↔ gap check_0072a0012f50_2 e :=
  gap_iff check_0072a0012f50_2 e
example : tests check_0072a0012f50_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第二条（节选）　在本市管辖海域内从事航行、勘探、开发、生产、旅游、科学研究以及其他活动，或者在沿海陆域内从事影响海洋环境活动的单位和个人，应当遵守本规定。
遵守执行核对
-/
def check_aaa49c3aa5b6_2 : Rule := ⟨"在本市管辖海域内从事航行、勘探、开发、生产、旅游、科学研究以及其他活动，或者在沿海陆域内从事影响海洋环境活动的单位和个人，", none, .observe, "本规定",
    "本规定", [], none⟩
theorem rule_aaa49c3aa5b6_2 (e : Evidence) :
    review check_aaa49c3aa5b6_2 e = .unmet ↔ gap check_aaa49c3aa5b6_2 e :=
  gap_iff check_aaa49c3aa5b6_2 e
example : tests check_aaa49c3aa5b6_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第三条（节选）　海洋环境保护应当遵循保护优先、预防为主、陆海统筹、系统治理、损害担责的原则。
原则适用核对
-/
def check_aaa49c3aa5b6_3 : Rule := ⟨"海洋环境保护", none, .principle, "保护优先、预防为主、陆海统筹、系统治理、损害担责的原则",
    "保护优先、预防为主、陆海统筹、系统治理、损害担责的原则", [], none⟩
theorem rule_aaa49c3aa5b6_3 (e : Evidence) :
    review check_aaa49c3aa5b6_3 e = .unmet ↔ gap check_aaa49c3aa5b6_3 e :=
  gap_iff check_aaa49c3aa5b6_3 e
example : tests check_aaa49c3aa5b6_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《青岛市畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e
原文节选
第二条（节选）　在本市行政区域内从事畜禽屠宰以及畜禽产品采购、加工、储存、运输、销售等经营活动的单位和个人应当遵守本条例。
遵守执行核对
-/
def check_9e90c60df0fb_2 : Rule := ⟨"在本市行政区域内从事畜禽屠宰以及畜禽产品采购、加工、储存、运输、销售等经营活动的单位和个人", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_9e90c60df0fb_2 (e : Evidence) :
    review check_9e90c60df0fb_2 e = .unmet ↔ gap check_9e90c60df0fb_2 e :=
  gap_iff check_9e90c60df0fb_2 e
example : tests check_9e90c60df0fb_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第十三条（节选）　纳入饮用水水源地名录的集中式饮用水水源，应当依照国家有关技术规范划定饮用水水源保护区。
依规办理核对
-/
def check_018cd44129b4_13 : Rule := ⟨"纳入饮用水水源地名录的集中式饮用水水源，", none, .applyRule, "国家有关技术规范",
    "国家有关技术规范", [], some "划定饮用水水源保护区"⟩
theorem rule_018cd44129b4_13 (e : Evidence) :
    review check_018cd44129b4_13 e = .unmet ↔ gap check_018cd44129b4_13 e :=
  gap_iff check_018cd44129b4_13 e
example : tests check_018cd44129b4_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
