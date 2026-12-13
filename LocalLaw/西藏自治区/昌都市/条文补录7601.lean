import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第四条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_b1817d99a17d_4 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_b1817d99a17d_4 (e : Evidence) :
    review check_b1817d99a17d_4 e = .fulfilled ∨ review check_b1817d99a17d_4 e = .exercised ∨
      review check_b1817d99a17d_4 e = .prohibited ↔ occurred check_b1817d99a17d_4 e :=
  event_iff check_b1817d99a17d_4 e
example : tests check_b1817d99a17d_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第五条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_b1817d99a17d_5 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_b1817d99a17d_5 (e : Evidence) :
    review check_b1817d99a17d_5 e = .fulfilled ∨ review check_b1817d99a17d_5 e = .exercised ∨
      review check_b1817d99a17d_5 e = .prohibited ↔ occurred check_b1817d99a17d_5 e :=
  event_iff check_b1817d99a17d_5 e
example : tests check_b1817d99a17d_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第八条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_b1817d99a17d_8 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_b1817d99a17d_8 (e : Evidence) :
    review check_b1817d99a17d_8 e = .fulfilled ∨ review check_b1817d99a17d_8 e = .exercised ∨
      review check_b1817d99a17d_8 e = .prohibited ↔ occurred check_b1817d99a17d_8 e :=
  event_iff check_b1817d99a17d_8 e
example : tests check_b1817d99a17d_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第十六条（节选）　城市道路及其附属设施应当保持整洁、完好，
正向行为及其限定核对
-/
def check_aca150766727_16 : Rule :=
  ⟨"城市道路及其附属设施", .duty, none, "保持", "整洁、完好"⟩
theorem rule_aca150766727_16 (e : Evidence) :
    review check_aca150766727_16 e = .fulfilled ∨ review check_aca150766727_16 e = .exercised ∨
      review check_aca150766727_16 e = .prohibited ↔ occurred check_aca150766727_16 e :=
  event_iff check_aca150766727_16 e
example : tests check_aca150766727_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第十四条（节选）　市、县（区）人民政府及其有关部门组织编制国土空间总体规划、详细规划以及文物保护、文化旅游等相关专项规划，应当体现红色资源保护传承的要求。
正向行为及其限定核对
-/
def check_4524668c2df9_14 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门组织编制国土空间总体规划、详细规划以及文物保护、文化旅游等相关专项规划，", .duty, none, "体现", "红色资源保护传承的要求"⟩
theorem rule_4524668c2df9_14 (e : Evidence) :
    review check_4524668c2df9_14 e = .fulfilled ∨ review check_4524668c2df9_14 e = .exercised ∨
      review check_4524668c2df9_14 e = .prohibited ↔ occurred check_4524668c2df9_14 e :=
  event_iff check_4524668c2df9_14 e
example : tests check_4524668c2df9_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
