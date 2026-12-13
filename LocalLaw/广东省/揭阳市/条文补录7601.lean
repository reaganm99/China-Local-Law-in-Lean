import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第四十五条（节选）　市人民政府、榕城区人民政府应当科学规划揭阳古城内特色商品经营市场的布局，
正向行为及其限定核对
-/
def check_be9b879c95b4_45 : Rule :=
  ⟨"市人民政府、榕城区人民政府", .duty, (some "科学"), "规划", "揭阳古城内特色商品经营市场的布局"⟩
theorem rule_be9b879c95b4_45 (e : Evidence) :
    review check_be9b879c95b4_45 e = .fulfilled ∨ review check_be9b879c95b4_45 e = .exercised ∨
      review check_be9b879c95b4_45 e = .prohibited ↔ occurred check_be9b879c95b4_45 e :=
  event_iff check_be9b879c95b4_45 e
example : tests check_be9b879c95b4_45 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第五条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_7c8889f3aa24_5 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_7c8889f3aa24_5 (e : Evidence) :
    review check_7c8889f3aa24_5 e = .fulfilled ∨ review check_7c8889f3aa24_5 e = .exercised ∨
      review check_7c8889f3aa24_5 e = .prohibited ↔ occurred check_7c8889f3aa24_5 e :=
  event_iff check_7c8889f3aa24_5 e
example : tests check_7c8889f3aa24_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第八条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_7c8889f3aa24_8 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_7c8889f3aa24_8 (e : Evidence) :
    review check_7c8889f3aa24_8 e = .fulfilled ∨ review check_7c8889f3aa24_8 e = .exercised ∨
      review check_7c8889f3aa24_8 e = .prohibited ↔ occurred check_7c8889f3aa24_8 e :=
  event_iff check_7c8889f3aa24_8 e
example : tests check_7c8889f3aa24_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第四十二条（节选）　地方性法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_7c8889f3aa24_42 : Rule :=
  ⟨"地方性法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_7c8889f3aa24_42 (e : Evidence) :
    review check_7c8889f3aa24_42 e = .fulfilled ∨ review check_7c8889f3aa24_42 e = .exercised ∨
      review check_7c8889f3aa24_42 e = .prohibited ↔ occurred check_7c8889f3aa24_42 e :=
  event_iff check_7c8889f3aa24_42 e
example : tests check_7c8889f3aa24_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文节选
第十四条（节选）　建（构）筑物和其他设施应当保持外形完好、整洁、美观，
正向行为及其限定核对
-/
def check_08d869833df1_14 : Rule :=
  ⟨"建（构）筑物和其他设施", .duty, none, "保持", "外形完好、整洁、美观"⟩
theorem rule_08d869833df1_14 (e : Evidence) :
    review check_08d869833df1_14 e = .fulfilled ∨ review check_08d869833df1_14 e = .exercised ∨
      review check_08d869833df1_14 e = .prohibited ↔ occurred check_08d869833df1_14 e :=
  event_iff check_08d869833df1_14 e
example : tests check_08d869833df1_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文节选
第十七条（节选）　临街建（构）筑物及其设施上安装、改装功能照明或者景观亮化设施的，应当符合城市照明方面的相关专项规划和国家有关标准规范以及节能环保要求，
正向行为及其限定核对
-/
def check_08d869833df1_17 : Rule :=
  ⟨"临街建（构）筑物及其设施上安装、改装功能照明或者景观亮化设施的，", .duty, none, "符合", "城市照明方面的相关专项规划和国家有关标准规范以及节能环保要求"⟩
theorem rule_08d869833df1_17 (e : Evidence) :
    review check_08d869833df1_17 e = .fulfilled ∨ review check_08d869833df1_17 e = .exercised ∨
      review check_08d869833df1_17 e = .prohibited ↔ occurred check_08d869833df1_17 e :=
  event_iff check_08d869833df1_17 e
example : tests check_08d869833df1_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第三十七条（节选）　禁止新建简易垃圾填埋场（厂），
禁止行为与对象同案核对
-/
def check_f77949ce1559_37 : Rule :=
  ⟨"", .ban, none, "新建", "简易垃圾填埋场（厂）"⟩
theorem rule_f77949ce1559_37 (e : Evidence) :
    review check_f77949ce1559_37 e = .fulfilled ∨ review check_f77949ce1559_37 e = .exercised ∨
      review check_f77949ce1559_37 e = .prohibited ↔ occurred check_f77949ce1559_37 e :=
  event_iff check_f77949ce1559_37 e
example : tests check_f77949ce1559_37 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
