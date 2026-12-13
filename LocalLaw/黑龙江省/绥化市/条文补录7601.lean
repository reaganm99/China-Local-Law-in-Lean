import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文节选
第六条（节选）　街道办事处、乡镇人民政府应当设立未成年人保护工作站或者指定专门人员，
正向行为及其限定核对
-/
def check_3b7ebb80b7b3_6 : Rule :=
  ⟨"街道办事处、乡镇人民政府", .duty, none, "设立", "未成年人保护工作站或者指定专门人员"⟩
theorem rule_3b7ebb80b7b3_6 (e : Evidence) :
    review check_3b7ebb80b7b3_6 e = .fulfilled ∨ review check_3b7ebb80b7b3_6 e = .exercised ∨
      review check_3b7ebb80b7b3_6 e = .prohibited ↔ occurred check_3b7ebb80b7b3_6 e :=
  event_iff check_3b7ebb80b7b3_6 e
example : tests check_3b7ebb80b7b3_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第五条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_6afa2c987780_5 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_6afa2c987780_5 (e : Evidence) :
    review check_6afa2c987780_5 e = .fulfilled ∨ review check_6afa2c987780_5 e = .exercised ∨
      review check_6afa2c987780_5 e = .prohibited ↔ occurred check_6afa2c987780_5 e :=
  event_iff check_6afa2c987780_5 e
example : tests check_6afa2c987780_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第六条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_6afa2c987780_6 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_6afa2c987780_6 (e : Evidence) :
    review check_6afa2c987780_6 e = .fulfilled ∨ review check_6afa2c987780_6 e = .exercised ∨
      review check_6afa2c987780_6 e = .prohibited ↔ occurred check_6afa2c987780_6 e :=
  event_iff check_6afa2c987780_6 e
example : tests check_6afa2c987780_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第九条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_6afa2c987780_9 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_6afa2c987780_9 (e : Evidence) :
    review check_6afa2c987780_9 e = .fulfilled ∨ review check_6afa2c987780_9 e = .exercised ∨
      review check_6afa2c987780_9 e = .prohibited ↔ occurred check_6afa2c987780_9 e :=
  event_iff check_6afa2c987780_9 e
example : tests check_6afa2c987780_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第八十二条（节选）　地方性法规草案有关内容与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_6afa2c987780_82 : Rule :=
  ⟨"地方性法规草案有关内容与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_6afa2c987780_82 (e : Evidence) :
    review check_6afa2c987780_82 e = .fulfilled ∨ review check_6afa2c987780_82 e = .exercised ∨
      review check_6afa2c987780_82 e = .prohibited ↔ occurred check_6afa2c987780_82 e :=
  event_iff check_6afa2c987780_82 e
example : tests check_6afa2c987780_82 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第九十二条（节选）　立法经费应当列入财政预算。
正向行为及其限定核对
-/
def check_6afa2c987780_92 : Rule :=
  ⟨"立法经费", .duty, none, "列入", "财政预算"⟩
theorem rule_6afa2c987780_92 (e : Evidence) :
    review check_6afa2c987780_92 e = .fulfilled ∨ review check_6afa2c987780_92 e = .exercised ∨
      review check_6afa2c987780_92 e = .prohibited ↔ occurred check_6afa2c987780_92 e :=
  event_iff check_6afa2c987780_92 e
example : tests check_6afa2c987780_92 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第三十条（节选）　再生资源回收经营单位或者个人应当加强场地管理，
正向行为及其限定核对
-/
def check_210b5451dcb0_30 : Rule :=
  ⟨"再生资源回收经营单位或者个人", .duty, none, "加强", "场地管理"⟩
theorem rule_210b5451dcb0_30 (e : Evidence) :
    review check_210b5451dcb0_30 e = .fulfilled ∨ review check_210b5451dcb0_30 e = .exercised ∨
      review check_210b5451dcb0_30 e = .prohibited ↔ occurred check_210b5451dcb0_30 e :=
  event_iff check_210b5451dcb0_30 e
example : tests check_210b5451dcb0_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第十八条（节选）　在道路路内设置停车位应当符合相关法律法规和国家标准规范的要求，
正向行为及其限定核对
-/
def check_ccd3b0747a7a_18 : Rule :=
  ⟨"在道路路内设置停车位", .duty, none, "符合", "相关法律法规和国家标准规范的要求"⟩
theorem rule_ccd3b0747a7a_18 (e : Evidence) :
    review check_ccd3b0747a7a_18 e = .fulfilled ∨ review check_ccd3b0747a7a_18 e = .exercised ∨
      review check_ccd3b0747a7a_18 e = .prohibited ↔ occurred check_ccd3b0747a7a_18 e :=
  event_iff check_ccd3b0747a7a_18 e
example : tests check_ccd3b0747a7a_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
