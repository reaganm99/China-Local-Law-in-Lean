import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第四十四条（节选）　游客在旅游活动中应当遵守法律法规、社会公德和生态旅游景区（点）管理规定以及生态旅游者行为准则，
正向行为及其限定核对
-/
def check_767f05af29a5_44 : Rule :=
  ⟨"游客在旅游活动中", .duty, none, "遵守", "法律法规、社会公德和生态旅游景区（点）管理规定以及生态旅游者行为准则"⟩
theorem rule_767f05af29a5_44 (e : Evidence) :
    review check_767f05af29a5_44 e = .fulfilled ∨ review check_767f05af29a5_44 e = .exercised ∨
      review check_767f05af29a5_44 e = .prohibited ↔ occurred check_767f05af29a5_44 e :=
  event_iff check_767f05af29a5_44 e
example : tests check_767f05af29a5_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第五十条（节选）　自治州、县（市）人民政府及其城镇管理主管部门应当加强市政公用设施管护工作，
正向行为及其限定核对
-/
def check_925c3ed63582_50 : Rule :=
  ⟨"自治州、县（市）人民政府及其城镇管理主管部门", .duty, none, "加强", "市政公用设施管护工作"⟩
theorem rule_925c3ed63582_50 (e : Evidence) :
    review check_925c3ed63582_50 e = .fulfilled ∨ review check_925c3ed63582_50 e = .exercised ∨
      review check_925c3ed63582_50 e = .prohibited ↔ occurred check_925c3ed63582_50 e :=
  event_iff check_925c3ed63582_50 e
example : tests check_925c3ed63582_50 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第二十六条（节选）　垃圾处置设施建设应当严格执行国家生态环境保护、环境卫生相关强制性标准；
正向行为及其限定核对
-/
def check_6fea64d53765_26 : Rule :=
  ⟨"垃圾处置设施建设", .duty, (some "严格"), "执行", "国家生态环境保护、环境卫生相关强制性标准"⟩
theorem rule_6fea64d53765_26 (e : Evidence) :
    review check_6fea64d53765_26 e = .fulfilled ∨ review check_6fea64d53765_26 e = .exercised ∨
      review check_6fea64d53765_26 e = .prohibited ↔ occurred check_6fea64d53765_26 e :=
  event_iff check_6fea64d53765_26 e
example : tests check_6fea64d53765_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
