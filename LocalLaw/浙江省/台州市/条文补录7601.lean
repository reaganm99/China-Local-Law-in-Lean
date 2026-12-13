import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第五十二条（节选）　地方性法规草案有关内容与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_53d701852949_52 : Rule :=
  ⟨"地方性法规草案有关内容与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_53d701852949_52 (e : Evidence) :
    review check_53d701852949_52 e = .fulfilled ∨ review check_53d701852949_52 e = .exercised ∨
      review check_53d701852949_52 e = .prohibited ↔ occurred check_53d701852949_52 e :=
  event_iff check_53d701852949_52 e
example : tests check_53d701852949_52 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文节选
第十七条（节选）　建筑物的门牌标志应当保持整洁、完好，
正向行为及其限定核对
-/
def check_4a0e015fb313_17 : Rule :=
  ⟨"建筑物的门牌标志", .duty, none, "保持", "整洁、完好"⟩
theorem rule_4a0e015fb313_17 (e : Evidence) :
    review check_4a0e015fb313_17 e = .fulfilled ∨ review check_4a0e015fb313_17 e = .exercised ∨
      review check_4a0e015fb313_17 e = .prohibited ↔ occurred check_4a0e015fb313_17 e :=
  event_iff check_4a0e015fb313_17 e
example : tests check_4a0e015fb313_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第六条（节选）　供电、供水、排水、供气、通信等单位，应当保障城市轨道交通建设、运营以及相关综合开发的需要。
正向行为及其限定核对
-/
def check_b709531ec42e_6 : Rule :=
  ⟨"供电、供水、排水、供气、通信等单位，", .duty, none, "保障", "城市轨道交通建设、运营以及相关综合开发的需要"⟩
theorem rule_b709531ec42e_6 (e : Evidence) :
    review check_b709531ec42e_6 e = .fulfilled ∨ review check_b709531ec42e_6 e = .exercised ∨
      review check_b709531ec42e_6 e = .prohibited ↔ occurred check_b709531ec42e_6 e :=
  event_iff check_b709531ec42e_6 e
example : tests check_b709531ec42e_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第三十条（节选）　物业管理委员会应当维护业主合法权益，
正向行为及其限定核对
-/
def check_2a6797460486_30 : Rule :=
  ⟨"物业管理委员会", .duty, none, "维护", "业主合法权益"⟩
theorem rule_2a6797460486_30 (e : Evidence) :
    review check_2a6797460486_30 e = .fulfilled ∨ review check_2a6797460486_30 e = .exercised ∨
      review check_2a6797460486_30 e = .prohibited ↔ occurred check_2a6797460486_30 e :=
  event_iff check_2a6797460486_30 e
example : tests check_2a6797460486_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
