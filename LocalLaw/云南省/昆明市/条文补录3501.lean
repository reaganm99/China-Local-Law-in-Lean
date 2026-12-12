import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第二十二条（节选）　镇村公共汽车客运经营者采取区域经营、循环运行、设置临时发车点等灵活的方式运营，应当经公共汽车客运管理机构同意。
必经手续要求
-/
def check_d63762267307_22 : Rule := ⟨"镇村公共汽车客运经营者采取区域经营、循环运行、设置临时发车点等灵活的方式运营，", .duty, "公共汽车客运管理机构同意", .consent, ""⟩
theorem rule_d63762267307_22 (e : Evidence) :
    review check_d63762267307_22 e = .satisfied ↔ completed check_d63762267307_22 e :=
  completed_iff check_d63762267307_22 e
example : tests check_d63762267307_22 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第三十六条（节选）　历史文化名镇、历史文化名村、历史村镇、历史文化街区、历史地段、历史建筑的名称，未经批准不得更改。
未办手续禁止分支
-/
def check_1fb030bb8a9d_36 : Rule := ⟨"历史文化名镇、历史文化名村、历史村镇、历史文化街区、历史地段、历史建筑的名称，", .prohibition, "批准", .approval, "更改"⟩
theorem rule_1fb030bb8a9d_36 (e : Evidence) :
    review check_1fb030bb8a9d_36 e = .satisfied ↔ completed check_1fb030bb8a9d_36 e :=
  completed_iff check_1fb030bb8a9d_36 e
example : tests check_1fb030bb8a9d_36 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第三十六条（节选）　在城市轨道交通设施范围内拍摄影视作品等，应当经城市轨道交通建设经营单位同意，
必经手续要求
-/
def check_9fe057337e06_36 : Rule := ⟨"在城市轨道交通设施范围内拍摄影视作品等，", .duty, "城市轨道交通建设经营单位同意", .consent, ""⟩
theorem rule_9fe057337e06_36 (e : Evidence) :
    review check_9fe057337e06_36 e = .satisfied ↔ completed check_9fe057337e06_36 e :=
  completed_iff check_9fe057337e06_36 e
example : tests check_9fe057337e06_36 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文节选
第十条（节选）　举办各类展销会、订货会、交易会和大型文化体育活动及庆典等，设置临时性户外广告的，应当经城市管理行政部门批准，
必经手续要求
-/
def check_9ba129a496f0_10 : Rule := ⟨"举办各类展销会、订货会、交易会和大型文化体育活动及庆典等，设置临时性户外广告的，", .duty, "城市管理行政部门批准", .approval, ""⟩
theorem rule_9ba129a496f0_10 (e : Evidence) :
    review check_9ba129a496f0_10 e = .satisfied ↔ completed check_9ba129a496f0_10 e :=
  completed_iff check_9ba129a496f0_10 e
example : tests check_9ba129a496f0_10 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
