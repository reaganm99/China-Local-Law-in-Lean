import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《克拉玛依市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
原文节选
第二十六条（节选）　犬只禁入场所经营者或管理者，对携带犬只进入禁入场所的人员应当进行制止、劝阻；
正向行为及其限定核对
-/
def check_04aa9fbc68e8_26 : Rule :=
  ⟨"犬只禁入场所经营者或管理者，对携带犬只进入禁入场所的人员", .duty, none, "进行", "制止、劝阻"⟩
theorem rule_04aa9fbc68e8_26 (e : Evidence) :
    review check_04aa9fbc68e8_26 e = .fulfilled ∨ review check_04aa9fbc68e8_26 e = .exercised ∨
      review check_04aa9fbc68e8_26 e = .prohibited ↔ occurred check_04aa9fbc68e8_26 e :=
  event_iff check_04aa9fbc68e8_26 e
example : tests check_04aa9fbc68e8_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第五条（节选）　制定地方性法规应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_cfaec50ad22c_5 : Rule :=
  ⟨"制定地方性法规", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_cfaec50ad22c_5 (e : Evidence) :
    review check_cfaec50ad22c_5 e = .fulfilled ∨ review check_cfaec50ad22c_5 e = .exercised ∨
      review check_cfaec50ad22c_5 e = .prohibited ↔ occurred check_cfaec50ad22c_5 e :=
  event_iff check_cfaec50ad22c_5 e
example : tests check_cfaec50ad22c_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第三十八条（节选）　地方性法规草案有关内容与市人民代表大会及其常务委员会制定的其他法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_cfaec50ad22c_38 : Rule :=
  ⟨"地方性法规草案有关内容与市人民代表大会及其常务委员会制定的其他法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_cfaec50ad22c_38 (e : Evidence) :
    review check_cfaec50ad22c_38 e = .fulfilled ∨ review check_cfaec50ad22c_38 e = .exercised ∨
      review check_cfaec50ad22c_38 e = .prohibited ↔ occurred check_cfaec50ad22c_38 e :=
  event_iff check_cfaec50ad22c_38 e
example : tests check_cfaec50ad22c_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8dbff2c5fe6
原文节选
第二十一条（节选）　人大街道工委工作经费，应当纳入街道办事处专项工作经费，
正向行为及其限定核对
-/
def check_896356ca6346_21 : Rule :=
  ⟨"人大街道工委工作经费，", .duty, none, "纳入", "街道办事处专项工作经费"⟩
theorem rule_896356ca6346_21 (e : Evidence) :
    review check_896356ca6346_21 e = .fulfilled ∨ review check_896356ca6346_21 e = .exercised ∨
      review check_896356ca6346_21 e = .prohibited ↔ occurred check_896356ca6346_21 e :=
  event_iff check_896356ca6346_21 e
example : tests check_896356ca6346_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第十二条（节选）　历史文化街区应当保持传统格局、历史风貌。
正向行为及其限定核对
-/
def check_19c1c03c1a7a_12 : Rule :=
  ⟨"历史文化街区", .duty, none, "保持", "传统格局、历史风貌"⟩
theorem rule_19c1c03c1a7a_12 (e : Evidence) :
    review check_19c1c03c1a7a_12 e = .fulfilled ∨ review check_19c1c03c1a7a_12 e = .exercised ∨
      review check_19c1c03c1a7a_12 e = .prohibited ↔ occurred check_19c1c03c1a7a_12 e :=
  event_iff check_19c1c03c1a7a_12 e
example : tests check_19c1c03c1a7a_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《克拉玛依市城区路面防滑规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e646cd337c
原文节选
第三条（节选）　新建、改建、扩建城区路面，应当体现油城人文特色，
正向行为及其限定核对
-/
def check_e9449ab6540f_3 : Rule :=
  ⟨"新建、改建、扩建城区路面，", .duty, none, "体现", "油城人文特色"⟩
theorem rule_e9449ab6540f_3 (e : Evidence) :
    review check_e9449ab6540f_3 e = .fulfilled ∨ review check_e9449ab6540f_3 e = .exercised ∨
      review check_e9449ab6540f_3 e = .prohibited ↔ occurred check_e9449ab6540f_3 e :=
  event_iff check_e9449ab6540f_3 e
example : tests check_e9449ab6540f_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《克拉玛依市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
原文节选
第二十四条（节选）　广播、电视、报刊、网络等公共媒体应当宣传文明行为及其促进工作，
正向行为及其限定核对
-/
def check_f4bd6b296c9f_24 : Rule :=
  ⟨"广播、电视、报刊、网络等公共媒体", .duty, none, "宣传", "文明行为及其促进工作"⟩
theorem rule_f4bd6b296c9f_24 (e : Evidence) :
    review check_f4bd6b296c9f_24 e = .fulfilled ∨ review check_f4bd6b296c9f_24 e = .exercised ∨
      review check_f4bd6b296c9f_24 e = .prohibited ↔ occurred check_f4bd6b296c9f_24 e :=
  event_iff check_f4bd6b296c9f_24 e
example : tests check_f4bd6b296c9f_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
