import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第四条（节选）　制定地方性法规应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_0230585ca992_4 : Rule :=
  ⟨"制定地方性法规", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_0230585ca992_4 (e : Evidence) :
    review check_0230585ca992_4 e = .fulfilled ∨ review check_0230585ca992_4 e = .exercised ∨
      review check_0230585ca992_4 e = .prohibited ↔ occurred check_0230585ca992_4 e :=
  event_iff check_0230585ca992_4 e
example : tests check_0230585ca992_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第四十八条（节选）　法规草案与其他法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_0230585ca992_48 : Rule :=
  ⟨"法规草案与其他法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_0230585ca992_48 (e : Evidence) :
    review check_0230585ca992_48 e = .fulfilled ∨ review check_0230585ca992_48 e = .exercised ∨
      review check_0230585ca992_48 e = .prohibited ↔ occurred check_0230585ca992_48 e :=
  event_iff check_0230585ca992_48 e
example : tests check_0230585ca992_48 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文节选
第五条（节选）　城市公园应当体现公益性质，
正向行为及其限定核对
-/
def check_216f9cbd1eb5_5 : Rule :=
  ⟨"城市公园", .duty, none, "体现", "公益性质"⟩
theorem rule_216f9cbd1eb5_5 (e : Evidence) :
    review check_216f9cbd1eb5_5 e = .fulfilled ∨ review check_216f9cbd1eb5_5 e = .exercised ∨
      review check_216f9cbd1eb5_5 e = .prohibited ↔ occurred check_216f9cbd1eb5_5 e :=
  event_iff check_216f9cbd1eb5_5 e
example : tests check_216f9cbd1eb5_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《石嘴山市城市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de
原文节选
第十八条（节选）　原许可机关应当依法办理注销手续，
正向行为及其限定核对
-/
def check_abb49b143a3f_18 : Rule :=
  ⟨"原许可机关", .duty, (some "依法"), "办理", "注销手续"⟩
theorem rule_abb49b143a3f_18 (e : Evidence) :
    review check_abb49b143a3f_18 e = .fulfilled ∨ review check_abb49b143a3f_18 e = .exercised ∨
      review check_abb49b143a3f_18 e = .prohibited ↔ occurred check_abb49b143a3f_18 e :=
  event_iff check_abb49b143a3f_18 e
example : tests check_abb49b143a3f_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文节选
第十七条（节选）　工业企业生产经营过程中排放粉尘、硫化物和氮氧化物的，应当采用清洁生产工艺，
正向行为及其限定核对
-/
def check_cf4631e12b72_17 : Rule :=
  ⟨"工业企业生产经营过程中排放粉尘、硫化物和氮氧化物的，", .duty, none, "采用", "清洁生产工艺"⟩
theorem rule_cf4631e12b72_17 (e : Evidence) :
    review check_cf4631e12b72_17 e = .fulfilled ∨ review check_cf4631e12b72_17 e = .exercised ∨
      review check_cf4631e12b72_17 e = .prohibited ↔ occurred check_cf4631e12b72_17 e :=
  event_iff check_cf4631e12b72_17 e
example : tests check_cf4631e12b72_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第二十五条（节选）　在市区内运行的机动车辆应当保持车容完好整洁。
正向行为及其限定核对
-/
def check_049b5ff1637b_25 : Rule :=
  ⟨"在市区内运行的机动车辆", .duty, none, "保持", "车容完好整洁"⟩
theorem rule_049b5ff1637b_25 (e : Evidence) :
    review check_049b5ff1637b_25 e = .fulfilled ∨ review check_049b5ff1637b_25 e = .exercised ∨
      review check_049b5ff1637b_25 e = .prohibited ↔ occurred check_049b5ff1637b_25 e :=
  event_iff check_049b5ff1637b_25 e
example : tests check_049b5ff1637b_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第二十七条（节选）　设置机动车清洗场所，应当符合国家标准和技术规范，
正向行为及其限定核对
-/
def check_049b5ff1637b_27 : Rule :=
  ⟨"设置机动车清洗场所，", .duty, none, "符合", "国家标准和技术规范"⟩
theorem rule_049b5ff1637b_27 (e : Evidence) :
    review check_049b5ff1637b_27 e = .fulfilled ∨ review check_049b5ff1637b_27 e = .exercised ∨
      review check_049b5ff1637b_27 e = .prohibited ↔ occurred check_049b5ff1637b_27 e :=
  event_iff check_049b5ff1637b_27 e
example : tests check_049b5ff1637b_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
