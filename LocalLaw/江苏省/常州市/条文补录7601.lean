import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第六十三条（节选）　地方性法规案提案人对于地方性法规草案与其他地方性法规相关规定不一致的情况，应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_35f278c2ae71_63 : Rule :=
  ⟨"地方性法规案提案人对于地方性法规草案与其他地方性法规相关规定不一致的情况，", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_35f278c2ae71_63 (e : Evidence) :
    review check_35f278c2ae71_63 e = .fulfilled ∨ review check_35f278c2ae71_63 e = .exercised ∨
      review check_35f278c2ae71_63 e = .prohibited ↔ occurred check_35f278c2ae71_63 e :=
  event_iff check_35f278c2ae71_63 e
example : tests check_35f278c2ae71_63 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第三条（节选）　劳动教育应当贯彻党和国家的教育方针，
正向行为及其限定核对
-/
def check_7164a3c0e01f_3 : Rule :=
  ⟨"劳动教育", .duty, none, "贯彻", "党和国家的教育方针"⟩
theorem rule_7164a3c0e01f_3 (e : Evidence) :
    review check_7164a3c0e01f_3 e = .fulfilled ∨ review check_7164a3c0e01f_3 e = .exercised ∨
      review check_7164a3c0e01f_3 e = .prohibited ↔ occurred check_7164a3c0e01f_3 e :=
  event_iff check_7164a3c0e01f_3 e
example : tests check_7164a3c0e01f_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第三十条（节选）　报纸、广播、电视、网络等媒体应当宣传文明行为规范、文明礼仪，
正向行为及其限定核对
-/
def check_7972025b1b45_30 : Rule :=
  ⟨"报纸、广播、电视、网络等媒体", .duty, none, "宣传", "文明行为规范、文明礼仪"⟩
theorem rule_7972025b1b45_30 (e : Evidence) :
    review check_7972025b1b45_30 e = .fulfilled ∨ review check_7972025b1b45_30 e = .exercised ∨
      review check_7972025b1b45_30 e = .prohibited ↔ occurred check_7972025b1b45_30 e :=
  event_iff check_7972025b1b45_30 e
example : tests check_7972025b1b45_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第二十七条（节选）　旅游公益广告应当纳入公益广告专项规划，
正向行为及其限定核对
-/
def check_e3a47bcb1548_27 : Rule :=
  ⟨"旅游公益广告", .duty, none, "纳入", "公益广告专项规划"⟩
theorem rule_e3a47bcb1548_27 (e : Evidence) :
    review check_e3a47bcb1548_27 e = .fulfilled ∨ review check_e3a47bcb1548_27 e = .exercised ∨
      review check_e3a47bcb1548_27 e = .prohibited ↔ occurred check_e3a47bcb1548_27 e :=
  event_iff check_e3a47bcb1548_27 e
example : tests check_e3a47bcb1548_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第十四条（节选）　电梯拆除应当委托具备电梯制造、安装、改造、修理资质或者其他具有相应技术能力、安全条件的单位进行。
正向行为及其限定核对
-/
def check_31a59af7b458_14 : Rule :=
  ⟨"电梯拆除", .duty, none, "委托", "具备电梯制造、安装、改造、修理资质或者其他具有相应技术能力、安全条件的单位进行"⟩
theorem rule_31a59af7b458_14 (e : Evidence) :
    review check_31a59af7b458_14 e = .fulfilled ∨ review check_31a59af7b458_14 e = .exercised ∨
      review check_31a59af7b458_14 e = .prohibited ↔ occurred check_31a59af7b458_14 e :=
  event_iff check_31a59af7b458_14 e
example : tests check_31a59af7b458_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第六条（节选）　供电、供水、排水、供热、供气、通信等相关单位，应当保障轨道交通建设和运营的需要。
正向行为及其限定核对
-/
def check_29712bb6cde3_6 : Rule :=
  ⟨"供电、供水、排水、供热、供气、通信等相关单位，", .duty, none, "保障", "轨道交通建设和运营的需要"⟩
theorem rule_29712bb6cde3_6 (e : Evidence) :
    review check_29712bb6cde3_6 e = .fulfilled ∨ review check_29712bb6cde3_6 e = .exercised ∨
      review check_29712bb6cde3_6 e = .prohibited ↔ occurred check_29712bb6cde3_6 e :=
  event_iff check_29712bb6cde3_6 e
example : tests check_29712bb6cde3_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第三十六条（节选）　在轨道交通设施内进行电影、电视、广告摄制或者进行商业宣传、销售活动，应当征得轨道交通经营单位同意，
正向行为及其限定核对
-/
def check_29712bb6cde3_36 : Rule :=
  ⟨"在轨道交通设施内进行电影、电视、广告摄制或者进行商业宣传、销售活动，", .duty, none, "征得", "轨道交通经营单位同意"⟩
theorem rule_29712bb6cde3_36 (e : Evidence) :
    review check_29712bb6cde3_36 e = .fulfilled ∨ review check_29712bb6cde3_36 e = .exercised ∨
      review check_29712bb6cde3_36 e = .prohibited ↔ occurred check_29712bb6cde3_36 e :=
  event_iff check_29712bb6cde3_36 e
example : tests check_29712bb6cde3_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
