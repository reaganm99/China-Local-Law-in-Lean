import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文节选
第二十条（节选）　公园管理服务机构（单位）应当加强对公园设施的维护和管理，
正向行为及其限定核对
-/
def check_e0227a6c11db_20 : Rule :=
  ⟨"公园管理服务机构（单位）", .duty, none, "加强", "对公园设施的维护和管理"⟩
theorem rule_e0227a6c11db_20 (e : Evidence) :
    review check_e0227a6c11db_20 e = .fulfilled ∨ review check_e0227a6c11db_20 e = .exercised ∨
      review check_e0227a6c11db_20 e = .prohibited ↔ occurred check_e0227a6c11db_20 e :=
  event_iff check_e0227a6c11db_20 e
example : tests check_e0227a6c11db_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第四条（节选）　制定地方性法规应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_f499fe853f4c_4 : Rule :=
  ⟨"制定地方性法规", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_f499fe853f4c_4 (e : Evidence) :
    review check_f499fe853f4c_4 e = .fulfilled ∨ review check_f499fe853f4c_4 e = .exercised ∨
      review check_f499fe853f4c_4 e = .prohibited ↔ occurred check_f499fe853f4c_4 e :=
  event_iff check_f499fe853f4c_4 e
example : tests check_f499fe853f4c_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第六十条（节选）　地方性法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_f499fe853f4c_60 : Rule :=
  ⟨"地方性法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_f499fe853f4c_60 (e : Evidence) :
    review check_f499fe853f4c_60 e = .fulfilled ∨ review check_f499fe853f4c_60 e = .exercised ∨
      review check_f499fe853f4c_60 e = .prohibited ↔ occurred check_f499fe853f4c_60 e :=
  event_iff check_f499fe853f4c_60 e
example : tests check_f499fe853f4c_60 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文节选
第九条（节选）　监理单位应当做好扬尘污染防治监理工作，
正向行为及其限定核对
-/
def check_b054d8ec9ad5_9 : Rule :=
  ⟨"监理单位", .duty, none, "做好", "扬尘污染防治监理工作"⟩
theorem rule_b054d8ec9ad5_9 (e : Evidence) :
    review check_b054d8ec9ad5_9 e = .fulfilled ∨ review check_b054d8ec9ad5_9 e = .exercised ∨
      review check_b054d8ec9ad5_9 e = .prohibited ↔ occurred check_b054d8ec9ad5_9 e :=
  event_iff check_b054d8ec9ad5_9 e
example : tests check_b054d8ec9ad5_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文节选
第十四条（节选）　在道路上进行市政管道清污作业的，应当使用容器装载污泥，
正向行为及其限定核对
-/
def check_b054d8ec9ad5_14 : Rule :=
  ⟨"在道路上进行市政管道清污作业的，", .duty, none, "使用", "容器装载污泥"⟩
theorem rule_b054d8ec9ad5_14 (e : Evidence) :
    review check_b054d8ec9ad5_14 e = .fulfilled ∨ review check_b054d8ec9ad5_14 e = .exercised ∨
      review check_b054d8ec9ad5_14 e = .prohibited ↔ occurred check_b054d8ec9ad5_14 e :=
  event_iff check_b054d8ec9ad5_14 e
example : tests check_b054d8ec9ad5_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
