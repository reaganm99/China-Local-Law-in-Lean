import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第十九条（节选）　拟订年度立法计划的同时，可以确定一定数量的立法论证项目，
可选行为及其限定核对
-/
def check_5d22049e413e_19 : Rule :=
  ⟨"拟订年度立法计划的同时，", .option, none, "确定", "一定数量的立法论证项目"⟩
theorem rule_5d22049e413e_19 (e : Evidence) :
    review check_5d22049e413e_19 e = .fulfilled ∨ review check_5d22049e413e_19 e = .exercised ∨
      review check_5d22049e413e_19 e = .prohibited ↔ occurred check_5d22049e413e_19 e :=
  event_iff check_5d22049e413e_19 e
example : tests check_5d22049e413e_19 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第二十五条（节选）　地方性法规草案与市人民代表大会及其常务委员会的其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_5d22049e413e_25 : Rule :=
  ⟨"地方性法规草案与市人民代表大会及其常务委员会的其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_5d22049e413e_25 (e : Evidence) :
    review check_5d22049e413e_25 e = .fulfilled ∨ review check_5d22049e413e_25 e = .exercised ∨
      review check_5d22049e413e_25 e = .prohibited ↔ occurred check_5d22049e413e_25 e :=
  event_iff check_5d22049e413e_25 e
example : tests check_5d22049e413e_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第三十六条（节选）　新闻媒体应当宣传文明行为促进工作，
正向行为及其限定核对
-/
def check_23b6aaa64ac6_36 : Rule :=
  ⟨"新闻媒体", .duty, none, "宣传", "文明行为促进工作"⟩
theorem rule_23b6aaa64ac6_36 (e : Evidence) :
    review check_23b6aaa64ac6_36 e = .fulfilled ∨ review check_23b6aaa64ac6_36 e = .exercised ∨
      review check_23b6aaa64ac6_36 e = .prohibited ↔ occurred check_23b6aaa64ac6_36 e :=
  event_iff check_23b6aaa64ac6_36 e
example : tests check_23b6aaa64ac6_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《葫芦岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c
原文节选
第四条（节选）　海绵城市建设应当尊重自然地形地貌，
正向行为及其限定核对
-/
def check_a7647e004743_4 : Rule :=
  ⟨"海绵城市建设", .duty, none, "尊重", "自然地形地貌"⟩
theorem rule_a7647e004743_4 (e : Evidence) :
    review check_a7647e004743_4 e = .fulfilled ∨ review check_a7647e004743_4 e = .exercised ∨
      review check_a7647e004743_4 e = .prohibited ↔ occurred check_a7647e004743_4 e :=
  event_iff check_a7647e004743_4 e
example : tests check_a7647e004743_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《葫芦岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c
原文节选
第八条（节选）　编制或者修编国土空间总体规划，应当贯彻海绵城市理念，
正向行为及其限定核对
-/
def check_a7647e004743_8 : Rule :=
  ⟨"编制或者修编国土空间总体规划，", .duty, none, "贯彻", "海绵城市理念"⟩
theorem rule_a7647e004743_8 (e : Evidence) :
    review check_a7647e004743_8 e = .fulfilled ∨ review check_a7647e004743_8 e = .exercised ∨
      review check_a7647e004743_8 e = .prohibited ↔ occurred check_a7647e004743_8 e :=
  event_iff check_a7647e004743_8 e
example : tests check_a7647e004743_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第二十七条（节选）　在未划定停车标志、标线的地方，停放电动自行车不得影响道路通行和市容环境。
禁止行为与对象同案核对
-/
def check_0e10219e9434_27 : Rule :=
  ⟨"在未划定停车标志、标线的地方，停放电动自行车", .ban, none, "影响", "道路通行和市容环境"⟩
theorem rule_0e10219e9434_27 (e : Evidence) :
    review check_0e10219e9434_27 e = .fulfilled ∨ review check_0e10219e9434_27 e = .exercised ∨
      review check_0e10219e9434_27 e = .prohibited ↔ occurred check_0e10219e9434_27 e :=
  event_iff check_0e10219e9434_27 e
example : tests check_0e10219e9434_27 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
