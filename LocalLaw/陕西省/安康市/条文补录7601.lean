import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第四条（节选）　中小学劳动教育应当贯彻国家的教育方针，
正向行为及其限定核对
-/
def check_5861900f2674_4 : Rule :=
  ⟨"中小学劳动教育", .duty, none, "贯彻", "国家的教育方针"⟩
theorem rule_5861900f2674_4 (e : Evidence) :
    review check_5861900f2674_4 e = .fulfilled ∨ review check_5861900f2674_4 e = .exercised ∨
      review check_5861900f2674_4 e = .prohibited ↔ occurred check_5861900f2674_4 e :=
  event_iff check_5861900f2674_4 e
example : tests check_5861900f2674_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第五十八条（节选）　市地方性法规草案与本市其他的地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_3ecba978946f_58 : Rule :=
  ⟨"市地方性法规草案与本市其他的地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_3ecba978946f_58 (e : Evidence) :
    review check_3ecba978946f_58 e = .fulfilled ∨ review check_3ecba978946f_58 e = .exercised ∨
      review check_3ecba978946f_58 e = .prohibited ↔ occurred check_3ecba978946f_58 e :=
  event_iff check_3ecba978946f_58 e
example : tests check_3ecba978946f_58 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第十二条（节选）　公民应当维护城乡社区文明，
正向行为及其限定核对
-/
def check_a08ed858e78d_12 : Rule :=
  ⟨"公民", .duty, none, "维护", "城乡社区文明"⟩
theorem rule_a08ed858e78d_12 (e : Evidence) :
    review check_a08ed858e78d_12 e = .fulfilled ∨ review check_a08ed858e78d_12 e = .exercised ∨
      review check_a08ed858e78d_12 e = .prohibited ↔ occurred check_a08ed858e78d_12 e :=
  event_iff check_a08ed858e78d_12 e
example : tests check_a08ed858e78d_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第二十三条（节选）　已经投入使用或者已经建成的公共停车场，不得擅自停止使用或者改作他用。
禁止行为明示修饰语核对
-/
def check_70263bde4585_23 : Rule :=
  ⟨"已经投入使用或者已经建成的公共停车场，", .ban, (some "擅自"), "停止", "使用或者改作他用"⟩
theorem rule_70263bde4585_23 (e : Evidence) :
    review check_70263bde4585_23 e = .fulfilled ∨ review check_70263bde4585_23 e = .exercised ∨
      review check_70263bde4585_23 e = .prohibited ↔ occurred check_70263bde4585_23 e :=
  event_iff check_70263bde4585_23 e
example : tests check_70263bde4585_23 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第二十一条（节选）　在汉江流域建设河岸生态景观，应当保证水质不受污染，
正向行为及其限定核对
-/
def check_cd8b0bce80e4_21 : Rule :=
  ⟨"在汉江流域建设河岸生态景观，", .duty, none, "保证", "水质不受污染"⟩
theorem rule_cd8b0bce80e4_21 (e : Evidence) :
    review check_cd8b0bce80e4_21 e = .fulfilled ∨ review check_cd8b0bce80e4_21 e = .exercised ∨
      review check_cd8b0bce80e4_21 e = .prohibited ↔ occurred check_cd8b0bce80e4_21 e :=
  event_iff check_cd8b0bce80e4_21 e
example : tests check_cd8b0bce80e4_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第三条（节选）　物业服务与管理应当纳入社会治理体系，
正向行为及其限定核对
-/
def check_653562bb8a03_3 : Rule :=
  ⟨"物业服务与管理", .duty, none, "纳入", "社会治理体系"⟩
theorem rule_653562bb8a03_3 (e : Evidence) :
    review check_653562bb8a03_3 e = .fulfilled ∨ review check_653562bb8a03_3 e = .exercised ∨
      review check_653562bb8a03_3 e = .prohibited ↔ occurred check_653562bb8a03_3 e :=
  event_iff check_653562bb8a03_3 e
example : tests check_653562bb8a03_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
