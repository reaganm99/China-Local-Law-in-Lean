import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第五条（节选）　立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_0c4bde179be1_5 : Rule :=
  ⟨"立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_0c4bde179be1_5 (e : Evidence) :
    review check_0c4bde179be1_5 e = .fulfilled ∨ review check_0c4bde179be1_5 e = .exercised ∨
      review check_0c4bde179be1_5 e = .prohibited ↔ occurred check_0c4bde179be1_5 e :=
  event_iff check_0c4bde179be1_5 e
example : tests check_0c4bde179be1_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第六条（节选）　立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_0c4bde179be1_6 : Rule :=
  ⟨"立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_0c4bde179be1_6 (e : Evidence) :
    review check_0c4bde179be1_6 e = .fulfilled ∨ review check_0c4bde179be1_6 e = .exercised ∨
      review check_0c4bde179be1_6 e = .prohibited ↔ occurred check_0c4bde179be1_6 e :=
  event_iff check_0c4bde179be1_6 e
example : tests check_0c4bde179be1_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第九条（节选）　立法应当适应改革需要，
正向行为及其限定核对
-/
def check_0c4bde179be1_9 : Rule :=
  ⟨"立法", .duty, none, "适应", "改革需要"⟩
theorem rule_0c4bde179be1_9 (e : Evidence) :
    review check_0c4bde179be1_9 e = .fulfilled ∨ review check_0c4bde179be1_9 e = .exercised ∨
      review check_0c4bde179be1_9 e = .prohibited ↔ occurred check_0c4bde179be1_9 e :=
  event_iff check_0c4bde179be1_9 e
example : tests check_0c4bde179be1_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第十一条（节选）　立法所需经费，应当列入本级预算。
正向行为及其限定核对
-/
def check_0c4bde179be1_11 : Rule :=
  ⟨"立法所需经费，", .duty, none, "列入", "本级预算"⟩
theorem rule_0c4bde179be1_11 (e : Evidence) :
    review check_0c4bde179be1_11 e = .fulfilled ∨ review check_0c4bde179be1_11 e = .exercised ∨
      review check_0c4bde179be1_11 e = .prohibited ↔ occurred check_0c4bde179be1_11 e :=
  event_iff check_0c4bde179be1_11 e
example : tests check_0c4bde179be1_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第八十三条（节选）　法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_0c4bde179be1_83 : Rule :=
  ⟨"法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_0c4bde179be1_83 (e : Evidence) :
    review check_0c4bde179be1_83 e = .fulfilled ∨ review check_0c4bde179be1_83 e = .exercised ∨
      review check_0c4bde179be1_83 e = .prohibited ↔ occurred check_0c4bde179be1_83 e :=
  event_iff check_0c4bde179be1_83 e
example : tests check_0c4bde179be1_83 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第十七条（节选）　设区的市、县（市、区）和有条件的乡镇应当建设备用饮用水水源地，
正向行为及其限定核对
-/
def check_7196138b4e4e_17 : Rule :=
  ⟨"设区的市、县（市、区）和有条件的乡镇", .duty, none, "建设", "备用饮用水水源地"⟩
theorem rule_7196138b4e4e_17 (e : Evidence) :
    review check_7196138b4e4e_17 e = .fulfilled ∨ review check_7196138b4e4e_17 e = .exercised ∨
      review check_7196138b4e4e_17 e = .prohibited ↔ occurred check_7196138b4e4e_17 e :=
  event_iff check_7196138b4e4e_17 e
example : tests check_7196138b4e4e_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
