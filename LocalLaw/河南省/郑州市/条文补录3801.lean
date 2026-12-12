import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文节选
第四条（节选）　农业投资应当坚持政府主导、多方筹集、统筹安排、保证重点、严格管理、注重效益的原则。
原则适用核对
-/
def check_d4abce5eb44e_4 : Rule := ⟨"农业投资", none, .principle, "政府主导、多方筹集、统筹安排、保证重点、严格管理、注重效益的原则",
    "政府主导", ["多方筹集", "统筹安排", "保证重点", "严格管理", "注重效益"], none⟩
theorem rule_d4abce5eb44e_4 (e : Evidence) :
    review check_d4abce5eb44e_4 e = .unmet ↔ gap check_d4abce5eb44e_4 e :=
  gap_iff check_d4abce5eb44e_4 e
example : tests check_d4abce5eb44e_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第二条（节选）　在本市行政区域内制定和实施城乡规划，在规划区内进行各项建设活动，必须遵守本条例。
遵守执行核对
-/
def check_61601bbe5521_2 : Rule := ⟨"在本市行政区域内制定和实施城乡规划，在规划区内进行各项建设活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_61601bbe5521_2 (e : Evidence) :
    review check_61601bbe5521_2 e = .unmet ↔ gap check_61601bbe5521_2 e :=
  gap_iff check_61601bbe5521_2 e
example : tests check_61601bbe5521_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第四条（节选）　城市公共汽车客运应当遵循统筹规划、政府主导、积极扶持、安全便捷、节能环保的原则。
原则适用核对
-/
def check_30f08d120002_4 : Rule := ⟨"城市公共汽车客运", none, .principle, "统筹规划、政府主导、积极扶持、安全便捷、节能环保的原则",
    "统筹规划", ["政府主导", "积极扶持", "安全便捷", "节能环保"], none⟩
theorem rule_30f08d120002_4 (e : Evidence) :
    review check_30f08d120002_4 e = .unmet ↔ gap check_30f08d120002_4 e :=
  gap_iff check_30f08d120002_4 e
example : tests check_30f08d120002_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文节选
第二条（节选）　凡在本市城市建成区范围内养犬的单位和个人，均应当遵守本条例。
遵守执行核对
-/
def check_09c82f26625d_2 : Rule := ⟨"凡在本市城市建成区范围内养犬的单位和个人，均", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_09c82f26625d_2 (e : Evidence) :
    review check_09c82f26625d_2 e = .unmet ↔ gap check_09c82f26625d_2 e :=
  gap_iff check_09c82f26625d_2 e
example : tests check_09c82f26625d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第十五条（节选）　转让房地产开发项目，应当符合《中华人民共和国城市房地产管理法》等法律、法规规定的条件和程序。
符合要求核对
-/
def check_5ff23682b654_15 : Rule := ⟨"转让房地产开发项目，", none, .matchRule, "《中华人民共和国城市房地产管理法》等法律、法规规定的条件和程序",
    "《中华人民共和国城市房地产管理法》等法律、法规规定的条件和程序", [], none⟩
theorem rule_5ff23682b654_15 (e : Evidence) :
    review check_5ff23682b654_15 e = .unmet ↔ gap check_5ff23682b654_15 e :=
  gap_iff check_5ff23682b654_15 e
example : tests check_5ff23682b654_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第二十三条（节选）　实施主体应当按照经审定的实施方案开展城市更新活动。
依规办理核对
-/
def check_acfc08276f16_23 : Rule := ⟨"实施主体", none, .applyRule, "经审定的实施方案",
    "经审定的实施方案", [], some "开展城市更新活动"⟩
theorem rule_acfc08276f16_23 (e : Evidence) :
    review check_acfc08276f16_23 e = .unmet ↔ gap check_acfc08276f16_23 e :=
  gap_iff check_acfc08276f16_23 e
example : tests check_acfc08276f16_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文节选
第二十六条（节选）　户外广告设置人应当按照有关规定发布公益广告。
依规办理核对
-/
def check_f317c6cba3f7_26 : Rule := ⟨"户外广告设置人", none, .applyRule, "有关规定",
    "有关规定", [], some "发布公益广告"⟩
theorem rule_f317c6cba3f7_26 (e : Evidence) :
    review check_f317c6cba3f7_26 e = .unmet ↔ gap check_f317c6cba3f7_26 e :=
  gap_iff check_f317c6cba3f7_26 e
example : tests check_f317c6cba3f7_26 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第四条（节选）　房屋使用安全管理应当遵循预防为主、防治结合、属地管理、安全使用的原则。
原则适用核对
-/
def check_46296775661d_4 : Rule := ⟨"房屋使用安全管理", none, .principle, "预防为主、防治结合、属地管理、安全使用的原则",
    "预防为主、防治结合、属地管理、安全使用的原则", [], none⟩
theorem rule_46296775661d_4 (e : Evidence) :
    review check_46296775661d_4 e = .unmet ↔ gap check_46296775661d_4 e :=
  gap_iff check_46296775661d_4 e
example : tests check_46296775661d_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第二条（节选）　殡葬活动及其管理应当遵循实行火葬、节约殡葬用地、革除丧葬陋俗、文明节俭办丧事的原则。
原则适用核对
-/
def check_4793a41b5594_2 : Rule := ⟨"殡葬活动及其管理", none, .principle, "实行火葬、节约殡葬用地、革除丧葬陋俗、文明节俭办丧事的原则",
    "实行火葬", ["节约殡葬用地", "革除丧葬陋俗", "文明节俭办丧事"], none⟩
theorem rule_4793a41b5594_2 (e : Evidence) :
    review check_4793a41b5594_2 e = .unmet ↔ gap check_4793a41b5594_2 e :=
  gap_iff check_4793a41b5594_2 e
example : tests check_4793a41b5594_2 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第五条（节选）　凡在本市行政区域内的单位和个人必须遵守本条例。
遵守执行核对
-/
def check_4793a41b5594_5 : Rule := ⟨"凡在本市行政区域内的单位和个人", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_4793a41b5594_5 (e : Evidence) :
    review check_4793a41b5594_5 e = .unmet ↔ gap check_4793a41b5594_5 e :=
  gap_iff check_4793a41b5594_5 e
example : tests check_4793a41b5594_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第二条（节选）　凡在本市行政区域内勘查、开发矿产资源和经营、加工矿产品的单位和个人，均应当遵守本条例。
遵守执行核对
-/
def check_6360480652f7_2 : Rule := ⟨"凡在本市行政区域内勘查、开发矿产资源和经营、加工矿产品的单位和个人，均", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_6360480652f7_2 (e : Evidence) :
    review check_6360480652f7_2 e = .unmet ↔ gap check_6360480652f7_2 e :=
  gap_iff check_6360480652f7_2 e
example : tests check_6360480652f7_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
原文节选
第三十二条（节选）　在郑韩故城遗址保护范围及建设控制地带内从事旅游或者其他经营活动，应当符合郑韩故城遗址保护总体规划。
符合要求核对
-/
def check_bfe2488d6c84_32 : Rule := ⟨"在郑韩故城遗址保护范围及建设控制地带内从事旅游或者其他经营活动，", none, .matchRule, "郑韩故城遗址保护总体规划",
    "郑韩故城遗址保护总体规划", [], none⟩
theorem rule_bfe2488d6c84_32 (e : Evidence) :
    review check_bfe2488d6c84_32 e = .unmet ↔ gap check_bfe2488d6c84_32 e :=
  gap_iff check_bfe2488d6c84_32 e
example : tests check_bfe2488d6c84_32 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
