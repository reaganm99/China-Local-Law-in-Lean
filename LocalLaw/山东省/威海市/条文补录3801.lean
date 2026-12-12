import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第二十五条（节选）　在本市行政区域范围内从事开发建设、生产经营等活动，应当符合城市风貌保护的相关要求。
符合要求核对
-/
def check_aa6d0d64f364_25 : Rule := ⟨"在本市行政区域范围内从事开发建设、生产经营等活动，", none, .matchRule, "城市风貌保护的相关要求",
    "城市风貌保护的相关要求", [], none⟩
theorem rule_aa6d0d64f364_25 (e : Evidence) :
    review check_aa6d0d64f364_25 e = .unmet ↔ gap check_aa6d0d64f364_25 e :=
  gap_iff check_aa6d0d64f364_25 e
example : tests check_aa6d0d64f364_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第三十六条（节选）　养老机构的老年人居住用房、公共服务用房、室外活动场所以及呼叫装置、照明、标识等设施设备，应当符合相关标准和规范。
符合要求核对
-/
def check_f9d788f9021c_36 : Rule := ⟨"养老机构的老年人居住用房、公共服务用房、室外活动场所以及呼叫装置、照明、标识等设施设备，", none, .matchRule, "相关标准和规范",
    "相关标准和规范", [], none⟩
theorem rule_f9d788f9021c_36 (e : Evidence) :
    review check_f9d788f9021c_36 e = .unmet ↔ gap check_f9d788f9021c_36 e :=
  gap_iff check_f9d788f9021c_36 e
example : tests check_f9d788f9021c_36 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
原文节选
第二十三条（节选）　在海洋牧场平台使用明火应当符合用火规范要求。
符合要求核对
-/
def check_d5cae19aab85_23 : Rule := ⟨"在海洋牧场平台使用明火", none, .matchRule, "用火规范要求",
    "用火规范要求", [], none⟩
theorem rule_d5cae19aab85_23 (e : Evidence) :
    review check_d5cae19aab85_23 e = .unmet ↔ gap check_d5cae19aab85_23 e :=
  gap_iff check_d5cae19aab85_23 e
example : tests check_d5cae19aab85_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
