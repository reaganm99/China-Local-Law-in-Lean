import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第五条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_6a70113aa015_5 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_6a70113aa015_5 (e : Evidence) :
    review check_6a70113aa015_5 e = .fulfilled ∨ review check_6a70113aa015_5 e = .exercised ∨
      review check_6a70113aa015_5 e = .prohibited ↔ occurred check_6a70113aa015_5 e :=
  event_iff check_6a70113aa015_5 e
example : tests check_6a70113aa015_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吐鲁番市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062
原文节选
第十七条（节选）　城区公共厕所应当设置明显、规范、统一的标识，
正向行为及其限定核对
-/
def check_e4f296a0cd49_17 : Rule :=
  ⟨"城区公共厕所", .duty, none, "设置", "明显、规范、统一的标识"⟩
theorem rule_e4f296a0cd49_17 (e : Evidence) :
    review check_e4f296a0cd49_17 e = .fulfilled ∨ review check_e4f296a0cd49_17 e = .exercised ∨
      review check_e4f296a0cd49_17 e = .prohibited ↔ occurred check_e4f296a0cd49_17 e :=
  event_iff check_e4f296a0cd49_17 e
example : tests check_e4f296a0cd49_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吐鲁番市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062
原文节选
第二十五条（节选）　人口比较集中、经济条件较好的乡村，应当建设集中污水处理设施；
正向行为及其限定核对
-/
def check_e4f296a0cd49_25 : Rule :=
  ⟨"人口比较集中、经济条件较好的乡村，", .duty, none, "建设", "集中污水处理设施"⟩
theorem rule_e4f296a0cd49_25 (e : Evidence) :
    review check_e4f296a0cd49_25 e = .fulfilled ∨ review check_e4f296a0cd49_25 e = .exercised ∨
      review check_e4f296a0cd49_25 e = .prohibited ↔ occurred check_e4f296a0cd49_25 e :=
  event_iff check_e4f296a0cd49_25 e
example : tests check_e4f296a0cd49_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第十一条（节选）　公民应当维护公共秩序、爱护环境，
正向行为及其限定核对
-/
def check_830dcdfbbb1d_11 : Rule :=
  ⟨"公民", .duty, none, "维护", "公共秩序、爱护环境"⟩
theorem rule_830dcdfbbb1d_11 (e : Evidence) :
    review check_830dcdfbbb1d_11 e = .fulfilled ∨ review check_830dcdfbbb1d_11 e = .exercised ∨
      review check_830dcdfbbb1d_11 e = .prohibited ↔ occurred check_830dcdfbbb1d_11 e :=
  event_iff check_830dcdfbbb1d_11 e
example : tests check_830dcdfbbb1d_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吐鲁番市林木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de1547a64fa
原文节选
第十八条（节选）　利用林地资源开展旅游活动或者建立林地公园，应当符合国家规定的条件，
正向行为及其限定核对
-/
def check_25ff0a544b86_18 : Rule :=
  ⟨"利用林地资源开展旅游活动或者建立林地公园，", .duty, none, "符合", "国家规定的条件"⟩
theorem rule_25ff0a544b86_18 (e : Evidence) :
    review check_25ff0a544b86_18 e = .fulfilled ∨ review check_25ff0a544b86_18 e = .exercised ∨
      review check_25ff0a544b86_18 e = .prohibited ↔ occurred check_25ff0a544b86_18 e :=
  event_iff check_25ff0a544b86_18 e
example : tests check_25ff0a544b86_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
