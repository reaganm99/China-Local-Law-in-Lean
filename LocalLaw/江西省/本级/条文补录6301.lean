import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第十七条（节选）　对分别办理的代表建议、批评和意见，交办时应当依照职责明确各承办单位办理的内容。
明示办理依据核对
-/
def check_69e05ddb7c53_17 : Rule :=
  ⟨"对分别办理的代表建议、批评和意见，交办时应当", false, "依照职责", "明确各承办单位办理的内容", .division, false⟩
theorem rule_69e05ddb7c53_17 (e : Evidence) :
    review check_69e05ddb7c53_17 e = .met ↔ observed check_69e05ddb7c53_17 e :=
  met_iff check_69e05ddb7c53_17 e
example : tests check_69e05ddb7c53_17 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第三十九条（节选）　货运站场应当按规定对车辆配载，
明示办理依据核对
-/
def check_618dfc6ecd17_39 : Rule :=
  ⟨"货运站场应当", false, "按规定", "对车辆配载", .rules, false⟩
theorem rule_618dfc6ecd17_39 (e : Evidence) :
    review check_618dfc6ecd17_39 e = .met ↔ observed check_618dfc6ecd17_39 e :=
  met_iff check_618dfc6ecd17_39 e
example : tests check_618dfc6ecd17_39 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第二十六条（节选）　省、设区的市人民政府根据开发区的实际需要和承接能力，可以依照法定程序，赋予开发区管理机构行使必要的社会管理、公共服务和市场监管权限。
可选办理依据核对
-/
def check_6acfc96cd556_26 : Rule :=
  ⟨"省、设区的市人民政府根据开发区的实际需要和承接能力，可以", true, "依照法定程序", "赋予开发区管理机构行使必要的社会管理、公共服务和市场监管权限", .process, false⟩
theorem rule_6acfc96cd556_26 (e : Evidence) :
    review check_6acfc96cd556_26 e = .met ↔ observed check_6acfc96cd556_26 e :=
  met_iff check_6acfc96cd556_26 e
example : tests check_6acfc96cd556_26 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第二十九条（节选）　未履行植树义务的部门和单位，应当按照规定交纳绿化费，
明示办理依据核对
-/
def check_793c1186639c_29 : Rule :=
  ⟨"未履行植树义务的部门和单位，应当", false, "按照规定", "交纳绿化费", .rules, false⟩
theorem rule_793c1186639c_29 (e : Evidence) :
    review check_793c1186639c_29 e = .met ↔ observed check_793c1186639c_29 e :=
  met_iff check_793c1186639c_29 e
example : tests check_793c1186639c_29 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第四十五条（节选）　因经济困难原因不能承担或者不能完全承担筹资任务的残疾人家庭，以及因残疾原因不能承担或者不能完全承担筹劳任务的村民，可以按照规定申请减免。
可选办理依据核对
-/
def check_2d81521eaaf1_45 : Rule :=
  ⟨"因经济困难原因不能承担或者不能完全承担筹资任务的残疾人家庭，以及因残疾原因不能承担或者不能完全承担筹劳任务的村民，可以", true, "按照规定", "申请减免", .rules, false⟩
theorem rule_2d81521eaaf1_45 (e : Evidence) :
    review check_2d81521eaaf1_45 e = .met ↔ observed check_2d81521eaaf1_45 e :=
  met_iff check_2d81521eaaf1_45 e
example : tests check_2d81521eaaf1_45 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
