import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第三十六条（节选）　单位和个人应当自觉维护乡村清洁，
正向行为及其限定核对
-/
def check_d069bc92b48a_36 : Rule :=
  ⟨"单位和个人", .duty, (some "自觉"), "维护", "乡村清洁"⟩
theorem rule_d069bc92b48a_36 (e : Evidence) :
    review check_d069bc92b48a_36 e = .fulfilled ∨ review check_d069bc92b48a_36 e = .exercised ∨
      review check_d069bc92b48a_36 e = .prohibited ↔ occurred check_d069bc92b48a_36 e :=
  event_iff check_d069bc92b48a_36 e
example : tests check_d069bc92b48a_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《伊犁哈萨克自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb94c151743b
原文节选
第十六条（节选）　各级人民政府应当建立健全饮用水水源巡查制度，
正向行为及其限定核对
-/
def check_89277aa35227_16 : Rule :=
  ⟨"各级人民政府", .duty, none, "建立健全", "饮用水水源巡查制度"⟩
theorem rule_89277aa35227_16 (e : Evidence) :
    review check_89277aa35227_16 e = .fulfilled ∨ review check_89277aa35227_16 e = .exercised ∨
      review check_89277aa35227_16 e = .prohibited ↔ occurred check_89277aa35227_16 e :=
  event_iff check_89277aa35227_16 e
example : tests check_89277aa35227_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第十二条（节选）　自治州、河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）应当落实生态保护红线管控制度，
正向行为及其限定核对
-/
def check_b9019dab9155_12 : Rule :=
  ⟨"自治州、河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）", .duty, none, "落实", "生态保护红线管控制度"⟩
theorem rule_b9019dab9155_12 (e : Evidence) :
    review check_b9019dab9155_12 e = .fulfilled ∨ review check_b9019dab9155_12 e = .exercised ∨
      review check_b9019dab9155_12 e = .prohibited ↔ occurred check_b9019dab9155_12 e :=
  event_iff check_b9019dab9155_12 e
example : tests check_b9019dab9155_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
