import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第十五条（节选）　在空中架设电力、电信、有线电视、通讯等线缆，或者依附于城市道路建设各种管线、杆线等设施，应当符合城市容貌标准。
符合要求核对
-/
def check_ce749d8b58c7_15 : Rule := ⟨"在空中架设电力、电信、有线电视、通讯等线缆，或者依附于城市道路建设各种管线、杆线等设施，", none, .matchRule, "城市容貌标准",
    "城市容貌标准", [], none⟩
theorem rule_ce749d8b58c7_15 (e : Evidence) :
    review check_ce749d8b58c7_15 e = .unmet ↔ gap check_ce749d8b58c7_15 e :=
  gap_iff check_ce749d8b58c7_15 e
example : tests check_ce749d8b58c7_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《桂林市漓江风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b
原文节选
第二条（节选）　在漓江风景名胜区内从事相关活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_fdd725fcc9f1_2 : Rule := ⟨"在漓江风景名胜区内从事相关活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_fdd725fcc9f1_2 (e : Evidence) :
    review check_fdd725fcc9f1_2 e = .unmet ↔ gap check_fdd725fcc9f1_2 e :=
  gap_iff check_fdd725fcc9f1_2 e
example : tests check_fdd725fcc9f1_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文节选
第二条（节选）　凡在依法划定并公布的灵渠保护范围和建设控制地带以及灵渠保护规划确定的环境协调区内从事相关活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_7d08e748f54f_2 : Rule := ⟨"凡在依法划定并公布的灵渠保护范围和建设控制地带以及灵渠保护规划确定的环境协调区内从事相关活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_7d08e748f54f_2 (e : Evidence) :
    review check_7d08e748f54f_2 e = .unmet ↔ gap check_7d08e748f54f_2 e :=
  gap_iff check_7d08e748f54f_2 e
example : tests check_7d08e748f54f_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
