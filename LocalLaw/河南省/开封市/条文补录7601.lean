import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第六条（节选）　市、县（区）市容环境卫生行政主管部门和文化广电和旅游、教育体育、卫生健康等有关部门，以及车站、旅游景点等公共场所的经营或者管理单位，应当加强城市市容和环境卫生宣传，
正向行为及其限定核对
-/
def check_9c5f62fb3172_6 : Rule :=
  ⟨"市、县（区）市容环境卫生行政主管部门和文化广电和旅游、教育体育、卫生健康等有关部门，以及车站、旅游景点等公共场所的经营或者管理单位，", .duty, none, "加强", "城市市容和环境卫生宣传"⟩
theorem rule_9c5f62fb3172_6 (e : Evidence) :
    review check_9c5f62fb3172_6 e = .fulfilled ∨ review check_9c5f62fb3172_6 e = .exercised ∨
      review check_9c5f62fb3172_6 e = .prohibited ↔ occurred check_9c5f62fb3172_6 e :=
  event_iff check_9c5f62fb3172_6 e
example : tests check_9c5f62fb3172_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第十七条（节选）　在城市道路和公共场所举办展览、宣传、文化、体育、节庆及商业等活动，主办单位应当保持周围环境卫生整洁，
正向行为及其限定核对
-/
def check_9c5f62fb3172_17 : Rule :=
  ⟨"在城市道路和公共场所举办展览、宣传、文化、体育、节庆及商业等活动，主办单位", .duty, none, "保持", "周围环境卫生整洁"⟩
theorem rule_9c5f62fb3172_17 (e : Evidence) :
    review check_9c5f62fb3172_17 e = .fulfilled ∨ review check_9c5f62fb3172_17 e = .exercised ∨
      review check_9c5f62fb3172_17 e = .prohibited ↔ occurred check_9c5f62fb3172_17 e :=
  event_iff check_9c5f62fb3172_17 e
example : tests check_9c5f62fb3172_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文节选
第十五条（节选）　城市饮用水水源保护区水质应当达到国家规定的标准。
正向行为及其限定核对
-/
def check_bf13622f74fc_15 : Rule :=
  ⟨"城市饮用水水源保护区水质", .duty, none, "达到", "国家规定的标准"⟩
theorem rule_bf13622f74fc_15 (e : Evidence) :
    review check_bf13622f74fc_15 e = .fulfilled ∨ review check_bf13622f74fc_15 e = .exercised ∨
      review check_bf13622f74fc_15 e = .prohibited ↔ occurred check_bf13622f74fc_15 e :=
  event_iff check_bf13622f74fc_15 e
example : tests check_bf13622f74fc_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第十条（节选）　编制河湖保护与管理规划，应当贯彻落实新发展理念，
正向行为及其限定核对
-/
def check_f8defeea56dd_10 : Rule :=
  ⟨"编制河湖保护与管理规划，", .duty, none, "贯彻", "落实新发展理念"⟩
theorem rule_f8defeea56dd_10 (e : Evidence) :
    review check_f8defeea56dd_10 e = .fulfilled ∨ review check_f8defeea56dd_10 e = .exercised ∨
      review check_f8defeea56dd_10 e = .prohibited ↔ occurred check_f8defeea56dd_10 e :=
  event_iff check_f8defeea56dd_10 e
example : tests check_f8defeea56dd_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第十一条（节选）　编制河湖保护与管理规划应当服从流域综合规划（区）域综合规划、防洪规划，
正向行为及其限定核对
-/
def check_f8defeea56dd_11 : Rule :=
  ⟨"编制河湖保护与管理规划", .duty, none, "服从", "流域综合规划（区）域综合规划、防洪规划"⟩
theorem rule_f8defeea56dd_11 (e : Evidence) :
    review check_f8defeea56dd_11 e = .fulfilled ∨ review check_f8defeea56dd_11 e = .exercised ∨
      review check_f8defeea56dd_11 e = .prohibited ↔ occurred check_f8defeea56dd_11 e :=
  event_iff check_f8defeea56dd_11 e
example : tests check_f8defeea56dd_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
