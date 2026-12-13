import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文节选
第二十一条（节选）　被撤销监护人资格的加害人，应当继续负担相应的赡养、扶养、抚养等费用。
主语或事项与履行记录
-/
def check_e7f397a13336_21 : Rule :=
  ⟨"被撤销监护人资格的加害人，", .subject, "应当继续负担相应的赡养、扶养、抚养等费用"⟩
theorem rule_e7f397a13336_21 (e : Evidence) :
    review check_e7f397a13336_21 e = .supports ↔ e.scope check_e7f397a13336_21.lead = .yes ∧
      e.subject check_e7f397a13336_21.lead = .yes ∧ frameMatches check_e7f397a13336_21 e = .yes ∧ e.excepted = .no ∧
      found check_e7f397a13336_21 e true = true ∧ found check_e7f397a13336_21 e false = false :=
  support_iff check_e7f397a13336_21 e
example : tests check_e7f397a13336_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第二十八条（节选）　具备条件的城市道路，应当设置公交车辆专用车道和港湾式停靠站台。
主语或事项与履行记录
-/
def check_e83476478a4d_28 : Rule :=
  ⟨"具备条件的城市道路，", .subject, "应当设置公交车辆专用车道和港湾式停靠站台"⟩
theorem rule_e83476478a4d_28 (e : Evidence) :
    review check_e83476478a4d_28 e = .supports ↔ e.scope check_e83476478a4d_28.lead = .yes ∧
      e.subject check_e83476478a4d_28.lead = .yes ∧ frameMatches check_e83476478a4d_28 e = .yes ∧ e.excepted = .no ∧
      found check_e83476478a4d_28 e true = true ∧ found check_e83476478a4d_28 e false = false :=
  support_iff check_e83476478a4d_28 e
example : tests check_e83476478a4d_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第二十二条（节选）　商场、超市、宾馆、餐馆等生活场所，公园、旅游景区、运动场所，图书馆、博物馆、美术馆等室内场馆以及影剧院、游艺厅等密闭式娱乐休闲场所，应当作为重点场所加强防控。
主语或事项与履行记录
-/
def check_1e8dbf9f5a46_22 : Rule :=
  ⟨"商场、超市、宾馆、餐馆等生活场所，公园、旅游景区、运动场所，图书馆、博物馆、美术馆等室内场馆以及影剧院、游艺厅等密闭式娱乐休闲场所，", .subject, "应当作为重点场所加强防控"⟩
theorem rule_1e8dbf9f5a46_22 (e : Evidence) :
    review check_1e8dbf9f5a46_22 e = .supports ↔ e.scope check_1e8dbf9f5a46_22.lead = .yes ∧
      e.subject check_1e8dbf9f5a46_22.lead = .yes ∧ frameMatches check_1e8dbf9f5a46_22 e = .yes ∧ e.excepted = .no ∧
      found check_1e8dbf9f5a46_22 e true = true ∧ found check_1e8dbf9f5a46_22 e false = false :=
  support_iff check_1e8dbf9f5a46_22 e
example : tests check_1e8dbf9f5a46_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
