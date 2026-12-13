import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第十七条（节选）　传统村落保护发展规划应当符合传统村落实际，
正向行为及其限定核对
-/
def check_2523b0ec3d4b_17 : Rule :=
  ⟨"传统村落保护发展规划", .duty, none, "符合", "传统村落实际"⟩
theorem rule_2523b0ec3d4b_17 (e : Evidence) :
    review check_2523b0ec3d4b_17 e = .fulfilled ∨ review check_2523b0ec3d4b_17 e = .exercised ∨
      review check_2523b0ec3d4b_17 e = .prohibited ↔ occurred check_2523b0ec3d4b_17 e :=
  event_iff check_2523b0ec3d4b_17 e
example : tests check_2523b0ec3d4b_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第三十五条（节选）　州、县（市）人民政府应当加大国际生态旅游目的地建设的财政投入，
正向行为及其限定核对
-/
def check_767f05af29a5_35 : Rule :=
  ⟨"州、县（市）人民政府", .duty, none, "加大", "国际生态旅游目的地建设的财政投入"⟩
theorem rule_767f05af29a5_35 (e : Evidence) :
    review check_767f05af29a5_35 e = .fulfilled ∨ review check_767f05af29a5_35 e = .exercised ∨
      review check_767f05af29a5_35 e = .prohibited ↔ occurred check_767f05af29a5_35 e :=
  event_iff check_767f05af29a5_35 e
example : tests check_767f05af29a5_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第三十六条（节选）　州、县（市）人民政府应当采取政府、行业、企业、学校协同育人模式，
正向行为及其限定核对
-/
def check_767f05af29a5_36 : Rule :=
  ⟨"州、县（市）人民政府", .duty, none, "采取", "政府、行业、企业、学校协同育人模式"⟩
theorem rule_767f05af29a5_36 (e : Evidence) :
    review check_767f05af29a5_36 e = .fulfilled ∨ review check_767f05af29a5_36 e = .exercised ∨
      review check_767f05af29a5_36 e = .prohibited ↔ occurred check_767f05af29a5_36 e :=
  event_iff check_767f05af29a5_36 e
example : tests check_767f05af29a5_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第四十条（节选）　州、县（市）人民政府应当加强生态旅游市场综合监管，
正向行为及其限定核对
-/
def check_767f05af29a5_40 : Rule :=
  ⟨"州、县（市）人民政府", .duty, none, "加强", "生态旅游市场综合监管"⟩
theorem rule_767f05af29a5_40 (e : Evidence) :
    review check_767f05af29a5_40 e = .fulfilled ∨ review check_767f05af29a5_40 e = .exercised ∨
      review check_767f05af29a5_40 e = .prohibited ↔ occurred check_767f05af29a5_40 e :=
  event_iff check_767f05af29a5_40 e
example : tests check_767f05af29a5_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第九条（节选）　州、县（市）人民政府及其有关部门应当推进无废城市数字化管理，
正向行为及其限定核对
-/
def check_6fea64d53765_9 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门", .duty, none, "推进", "无废城市数字化管理"⟩
theorem rule_6fea64d53765_9 (e : Evidence) :
    review check_6fea64d53765_9 e = .fulfilled ∨ review check_6fea64d53765_9 e = .exercised ∨
      review check_6fea64d53765_9 e = .prohibited ↔ occurred check_6fea64d53765_9 e :=
  event_iff check_6fea64d53765_9 e
example : tests check_6fea64d53765_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第三十八条（节选）　州、县（市）人民政府生态环境主管部门以及其他有关部门，应当依法开展无废城市建设工作的监督检查，
正向行为及其限定核对
-/
def check_6fea64d53765_38 : Rule :=
  ⟨"州、县（市）人民政府生态环境主管部门以及其他有关部门，", .duty, (some "依法"), "开展", "无废城市建设工作的监督检查"⟩
theorem rule_6fea64d53765_38 (e : Evidence) :
    review check_6fea64d53765_38 e = .fulfilled ∨ review check_6fea64d53765_38 e = .exercised ∨
      review check_6fea64d53765_38 e = .prohibited ↔ occurred check_6fea64d53765_38 e :=
  event_iff check_6fea64d53765_38 e
example : tests check_6fea64d53765_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第八条（节选）　州、县（市）人民政府水行政主管部门和其他有关部门应当建立举报制度，
正向行为及其限定核对
-/
def check_5548bee23828_8 : Rule :=
  ⟨"州、县（市）人民政府水行政主管部门和其他有关部门", .duty, none, "建立", "举报制度"⟩
theorem rule_5548bee23828_8 (e : Evidence) :
    review check_5548bee23828_8 e = .fulfilled ∨ review check_5548bee23828_8 e = .exercised ∨
      review check_5548bee23828_8 e = .prohibited ↔ occurred check_5548bee23828_8 e :=
  event_iff check_5548bee23828_8 e
example : tests check_5548bee23828_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第十五条（节选）　州、县（市）人民政府应当建立雪山冰川冻土保护制度，
正向行为及其限定核对
-/
def check_5548bee23828_15 : Rule :=
  ⟨"州、县（市）人民政府", .duty, none, "建立", "雪山冰川冻土保护制度"⟩
theorem rule_5548bee23828_15 (e : Evidence) :
    review check_5548bee23828_15 e = .fulfilled ∨ review check_5548bee23828_15 e = .exercised ∨
      review check_5548bee23828_15 e = .prohibited ↔ occurred check_5548bee23828_15 e :=
  event_iff check_5548bee23828_15 e
example : tests check_5548bee23828_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《玉树藏族自治州石刻文化保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b
原文节选
第十七条（节选）　州、县（市）人民政府应当加强石刻传统工艺、技艺的保护、传承和发展，
正向行为及其限定核对
-/
def check_1d3a9db63382_17 : Rule :=
  ⟨"州、县（市）人民政府", .duty, none, "加强", "石刻传统工艺、技艺的保护、传承和发展"⟩
theorem rule_1d3a9db63382_17 (e : Evidence) :
    review check_1d3a9db63382_17 e = .fulfilled ∨ review check_1d3a9db63382_17 e = .exercised ∨
      review check_1d3a9db63382_17 e = .prohibited ↔ occurred check_1d3a9db63382_17 e :=
  event_iff check_1d3a9db63382_17 e
example : tests check_1d3a9db63382_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
