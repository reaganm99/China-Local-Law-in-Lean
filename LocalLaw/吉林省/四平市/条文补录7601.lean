import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《四平市乡村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e052671d50cf1
原文节选
第十四条（节选）　非规模化畜禽养殖户应当实行棚圈内饲养，
正向行为及其限定核对
-/
def check_89e75b2d1ba3_14 : Rule :=
  ⟨"非规模化畜禽养殖户", .duty, none, "实行", "棚圈内饲养"⟩
theorem rule_89e75b2d1ba3_14 (e : Evidence) :
    review check_89e75b2d1ba3_14 e = .fulfilled ∨ review check_89e75b2d1ba3_14 e = .exercised ∨
      review check_89e75b2d1ba3_14 e = .prohibited ↔ occurred check_89e75b2d1ba3_14 e :=
  event_iff check_89e75b2d1ba3_14 e
example : tests check_89e75b2d1ba3_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第三十二条（节选）　法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_3315e9bdf69c_32 : Rule :=
  ⟨"法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_3315e9bdf69c_32 (e : Evidence) :
    review check_3315e9bdf69c_32 e = .fulfilled ∨ review check_3315e9bdf69c_32 e = .exercised ∨
      review check_3315e9bdf69c_32 e = .prohibited ↔ occurred check_3315e9bdf69c_32 e :=
  event_iff check_3315e9bdf69c_32 e
example : tests check_3315e9bdf69c_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文节选
第十二条（节选）　种植行道树应当选择适宜的树种，
正向行为及其限定核对
-/
def check_3161adc50523_12 : Rule :=
  ⟨"种植行道树", .duty, none, "选择", "适宜的树种"⟩
theorem rule_3161adc50523_12 (e : Evidence) :
    review check_3161adc50523_12 e = .fulfilled ∨ review check_3161adc50523_12 e = .exercised ∨
      review check_3161adc50523_12 e = .prohibited ↔ occurred check_3161adc50523_12 e :=
  event_iff check_3161adc50523_12 e
example : tests check_3161adc50523_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四平市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175e7d2b25595
原文节选
第十一条（节选）　河道的开发与利用应当服从河道的保护与治理规划，
正向行为及其限定核对
-/
def check_88d1553d1381_11 : Rule :=
  ⟨"河道的开发与利用", .duty, none, "服从", "河道的保护与治理规划"⟩
theorem rule_88d1553d1381_11 (e : Evidence) :
    review check_88d1553d1381_11 e = .fulfilled ∨ review check_88d1553d1381_11 e = .exercised ∨
      review check_88d1553d1381_11 e = .prohibited ↔ occurred check_88d1553d1381_11 e :=
  event_iff check_88d1553d1381_11 e
example : tests check_88d1553d1381_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四平市矛盾纠纷化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666f9c58e513d
原文节选
第十三条（节选）　人民调解员、专家、律师和法律服务工作者等人员，可以依托人民调解组织依法设立个人调解工作室化解矛盾纠纷。
可选行为及其限定核对
-/
def check_61c55e089472_13 : Rule :=
  ⟨"人民调解员、专家、律师和法律服务工作者等人员，", .option, none, "依托", "人民调解组织依法设立个人调解工作室化解矛盾纠纷"⟩
theorem rule_61c55e089472_13 (e : Evidence) :
    review check_61c55e089472_13 e = .fulfilled ∨ review check_61c55e089472_13 e = .exercised ∨
      review check_61c55e089472_13 e = .prohibited ↔ occurred check_61c55e089472_13 e :=
  event_iff check_61c55e089472_13 e
example : tests check_61c55e089472_13 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

end LocalLaw.Supplement
