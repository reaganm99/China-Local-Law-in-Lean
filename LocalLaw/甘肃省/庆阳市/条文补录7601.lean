import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第八条（节选）　地方立法所需经费，应当列入本级财政预算。
正向行为及其限定核对
-/
def check_ccda66aa0b63_8 : Rule :=
  ⟨"地方立法所需经费，", .duty, none, "列入", "本级财政预算"⟩
theorem rule_ccda66aa0b63_8 (e : Evidence) :
    review check_ccda66aa0b63_8 e = .fulfilled ∨ review check_ccda66aa0b63_8 e = .exercised ∨
      review check_ccda66aa0b63_8 e = .prohibited ↔ occurred check_ccda66aa0b63_8 e :=
  event_iff check_ccda66aa0b63_8 e
example : tests check_ccda66aa0b63_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第六十五条（节选）　法规草案与其他法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_ccda66aa0b63_65 : Rule :=
  ⟨"法规草案与其他法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_ccda66aa0b63_65 (e : Evidence) :
    review check_ccda66aa0b63_65 e = .fulfilled ∨ review check_ccda66aa0b63_65 e = .exercised ∨
      review check_ccda66aa0b63_65 e = .prohibited ↔ occurred check_ccda66aa0b63_65 e :=
  event_iff check_ccda66aa0b63_65 e
example : tests check_ccda66aa0b63_65 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第十七条（节选）　管理规约应当尊重社会公德，
正向行为及其限定核对
-/
def check_e39cb1f0f207_17 : Rule :=
  ⟨"管理规约", .duty, none, "尊重", "社会公德"⟩
theorem rule_e39cb1f0f207_17 (e : Evidence) :
    review check_e39cb1f0f207_17 e = .fulfilled ∨ review check_e39cb1f0f207_17 e = .exercised ∨
      review check_e39cb1f0f207_17 e = .prohibited ↔ occurred check_e39cb1f0f207_17 e :=
  event_iff check_e39cb1f0f207_17 e
example : tests check_e39cb1f0f207_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第四十四条（节选）　从事物业管理服务的企业应当具有独立的法人资格。
正向行为及其限定核对
-/
def check_e39cb1f0f207_44 : Rule :=
  ⟨"从事物业管理服务的企业", .duty, none, "具有", "独立的法人资格"⟩
theorem rule_e39cb1f0f207_44 (e : Evidence) :
    review check_e39cb1f0f207_44 e = .fulfilled ∨ review check_e39cb1f0f207_44 e = .exercised ∨
      review check_e39cb1f0f207_44 e = .prohibited ↔ occurred check_e39cb1f0f207_44 e :=
  event_iff check_e39cb1f0f207_44 e
example : tests check_e39cb1f0f207_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第十五条（节选）　农村集体经济组织或者土地经营者应当加强日常管理和维护，
正向行为及其限定核对
-/
def check_56798317ad8d_15 : Rule :=
  ⟨"农村集体经济组织或者土地经营者", .duty, none, "加强", "日常管理和维护"⟩
theorem rule_56798317ad8d_15 (e : Evidence) :
    review check_56798317ad8d_15 e = .fulfilled ∨ review check_56798317ad8d_15 e = .exercised ∨
      review check_56798317ad8d_15 e = .prohibited ↔ occurred check_56798317ad8d_15 e :=
  event_iff check_56798317ad8d_15 e
example : tests check_56798317ad8d_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
