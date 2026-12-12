import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_f3155e3327e6_26 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_f3155e3327e6_26 (e : Evidence) (c : Claim) :
    review check_f3155e3327e6_26 e c = .supported ↔ supported check_f3155e3327e6_26 e c :=
  supported_iff check_f3155e3327e6_26 e c
example : tests check_f3155e3327e6_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第三十三条（节选）　专门委员会审议或者常务委员会工作机构研究法规案时，可以邀请其他有关专门委员会的成员、常务委员会有关工作机构的负责人列席会议，
可选委托、授权及邀请
-/
def check_f3155e3327e6_33 : Rule := ⟨"专门委员会审议或者常务委员会工作机构研究法规案时，", none, none, .entrust, "邀请", "其他有关专门委员会的成员、常务委员会有关工作机构的负责人列席会议"⟩
theorem rule_f3155e3327e6_33 (e : Evidence) (c : Claim) :
    review check_f3155e3327e6_33 e c = .supported ↔ supported check_f3155e3327e6_33 e c :=
  supported_iff check_f3155e3327e6_33 e c
example : tests check_f3155e3327e6_33 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第四十二条（节选）　常务委员会在审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_f3155e3327e6_42 : Rule := ⟨"常务委员会在审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_f3155e3327e6_42 (e : Evidence) (c : Claim) :
    review check_f3155e3327e6_42 e c = .supported ↔ supported check_f3155e3327e6_42 e c :=
  supported_iff check_f3155e3327e6_42 e c
example : tests check_f3155e3327e6_42 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第五十三条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_f3155e3327e6_53 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_f3155e3327e6_53 (e : Evidence) (c : Claim) :
    review check_f3155e3327e6_53 e c = .supported ↔ supported check_f3155e3327e6_53 e c :=
  supported_iff check_f3155e3327e6_53 e c
example : tests check_f3155e3327e6_53 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第七十条（节选）　地方性法规可以采用条例、规定、决定、办法、规则等名称。
可选办理方式
-/
def check_f3155e3327e6_70 : Rule := ⟨"地方性法规", none, none, .method, "采用", "条例、规定、决定、办法、规则等名称"⟩
theorem rule_f3155e3327e6_70 (e : Evidence) (c : Claim) :
    review check_f3155e3327e6_70 e c = .supported ↔ supported check_f3155e3327e6_70 e c :=
  supported_iff check_f3155e3327e6_70 e c
example : tests check_f3155e3327e6_70 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第十五条（节选）　集中供热期为每年11月1日至次年3月31日，市、县（市、区）人民政府可以根据当地气象情况决定提前供热或者延迟停热。
可选决策程序
-/
def check_68e3f826fcbd_15 : Rule := ⟨"集中供热期为每年11月1日至次年3月31日，市、县（市、区）人民政府", none, some "根据当地气象情况", .decision, "决定", "提前供热或者延迟停热"⟩
theorem rule_68e3f826fcbd_15 (e : Evidence) (c : Claim) :
    review check_68e3f826fcbd_15 e c = .supported ↔ supported check_68e3f826fcbd_15 e c :=
  supported_iff check_68e3f826fcbd_15 e c
example : tests check_68e3f826fcbd_15 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文节选
第二十六条（节选）　对公众聚集场所的电梯、既有住宅加装的电梯和投入使用超过十五年的电梯，电梯使用单位可以委托维护保养单位增加维护保养频次和项目。
可选委托、授权及邀请
-/
def check_8d97717d95e4_26 : Rule := ⟨"对公众聚集场所的电梯、既有住宅加装的电梯和投入使用超过十五年的电梯，电梯使用单位", none, none, .entrust, "委托", "维护保养单位增加维护保养频次和项目"⟩
theorem rule_8d97717d95e4_26 (e : Evidence) (c : Claim) :
    review check_8d97717d95e4_26 e c = .supported ↔ supported check_8d97717d95e4_26 e c :=
  supported_iff check_8d97717d95e4_26 e c
example : tests check_8d97717d95e4_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
