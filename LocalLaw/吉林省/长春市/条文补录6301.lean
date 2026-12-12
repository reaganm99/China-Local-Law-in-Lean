import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第三十六条（节选）　农业机械驾驶或者操作人员应当按照规定参加审验，
明示办理依据核对
-/
def check_9a302beea501_36 : Rule :=
  ⟨"农业机械驾驶或者操作人员应当", false, "按照规定", "参加审验", .rules, false⟩
theorem rule_9a302beea501_36 (e : Evidence) :
    review check_9a302beea501_36 e = .met ↔ observed check_9a302beea501_36 e :=
  met_iff check_9a302beea501_36 e
example : tests check_9a302beea501_36 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第十一条（节选）　伊通河、火车站等区域的管理机构，应当按照各自职责负责辖区范围内日常城市管理工作，
明示办理依据核对
-/
def check_0b4d06f02c98_11 : Rule :=
  ⟨"伊通河、火车站等区域的管理机构，应当", false, "按照各自职责", "负责辖区范围内日常城市管理工作", .division, false⟩
theorem rule_0b4d06f02c98_11 (e : Evidence) :
    review check_0b4d06f02c98_11 e = .met ↔ observed check_0b4d06f02c98_11 e :=
  met_iff check_0b4d06f02c98_11 e
example : tests check_0b4d06f02c98_11 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第七条（节选）　有植树义务的单位和个人，应当按照规定完成植树任务。
明示办理依据核对
-/
def check_6bf7c35e6774_7 : Rule :=
  ⟨"有植树义务的单位和个人，应当", false, "按照规定", "完成植树任务", .rules, false⟩
theorem rule_6bf7c35e6774_7 (e : Evidence) :
    review check_6bf7c35e6774_7 e = .met ↔ observed check_6bf7c35e6774_7 e :=
  met_iff check_6bf7c35e6774_7 e
example : tests check_6bf7c35e6774_7 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第六十条（节选）　城市新区开发、旧城改造建设，应当按照规定配套建设密闭式垃圾收集站或者垃圾处理站、公共厕所等环境卫生设施，
明示办理依据核对
-/
def check_19bd959a2791_60 : Rule :=
  ⟨"城市新区开发、旧城改造建设，应当", false, "按照规定", "配套建设密闭式垃圾收集站或者垃圾处理站、公共厕所等环境卫生设施", .rules, false⟩
theorem rule_19bd959a2791_60 (e : Evidence) :
    review check_19bd959a2791_60 e = .met ↔ observed check_19bd959a2791_60 e :=
  met_iff check_19bd959a2791_60 e
example : tests check_19bd959a2791_60 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
原文节选
第二十条（节选）　动物饲养场、养殖小区应当按照有关规定，建立动物疫病免疫档案，
明示办理依据核对
-/
def check_415d0b1a74dd_20 : Rule :=
  ⟨"动物饲养场、养殖小区应当", false, "按照有关规定", "建立动物疫病免疫档案", .rules, false⟩
theorem rule_415d0b1a74dd_20 (e : Evidence) :
    review check_415d0b1a74dd_20 e = .met ↔ observed check_415d0b1a74dd_20 e :=
  met_iff check_415d0b1a74dd_20 e
example : tests check_415d0b1a74dd_20 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
