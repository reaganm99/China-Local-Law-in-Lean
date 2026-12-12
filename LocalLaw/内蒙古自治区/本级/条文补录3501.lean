import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第二十七条（节选）　公路超限检测站点的设置应当经自治区人民政府批准。
必经手续要求
-/
def check_4efbf2d4673e_27 : Rule := ⟨"公路超限检测站点的设置", .duty, "自治区人民政府批准", .approval, ""⟩
theorem rule_4efbf2d4673e_27 (e : Evidence) :
    review check_4efbf2d4673e_27 e = .satisfied ↔ completed check_4efbf2d4673e_27 e :=
  completed_iff check_4efbf2d4673e_27 e
example : tests check_4efbf2d4673e_27 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文节选
第九条（节选）　新建、改建、扩建农村牧区饮用水供水工程应当经旗县级以上人民政府水行政主管部门审查同意，
必经手续要求
-/
def check_0448ab8b6778_9 : Rule := ⟨"新建、改建、扩建农村牧区饮用水供水工程", .duty, "旗县级以上人民政府水行政主管部门审查同意", .examinationConsent, ""⟩
theorem rule_0448ab8b6778_9 (e : Evidence) :
    review check_0448ab8b6778_9 e = .satisfied ↔ completed check_0448ab8b6778_9 e :=
  completed_iff check_0448ab8b6778_9 e
example : tests check_0448ab8b6778_9 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第二十一条（节选）　在江河、湖泊、水库、渠道新建、改建或者扩大排污口，应当经有管辖权的行政主管部门同意。
必经手续要求
-/
def check_f3810f119ebd_21 : Rule := ⟨"在江河、湖泊、水库、渠道新建、改建或者扩大排污口，", .duty, "有管辖权的行政主管部门同意", .consent, ""⟩
theorem rule_f3810f119ebd_21 (e : Evidence) :
    review check_f3810f119ebd_21 e = .satisfied ↔ completed check_f3810f119ebd_21 e :=
  completed_iff check_f3810f119ebd_21 e
example : tests check_f3810f119ebd_21 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第三十二条（节选）　从事考古发掘的单位获取的文物埋藏信息和重要的考古发现，未经自治区人民政府文物行政部门同意，不得公布。
未办手续禁止分支
-/
def check_7a8372014cb8_32 : Rule := ⟨"从事考古发掘的单位获取的文物埋藏信息和重要的考古发现，", .prohibition, "自治区人民政府文物行政部门同意", .consent, "公布"⟩
theorem rule_7a8372014cb8_32 (e : Evidence) :
    review check_7a8372014cb8_32 e = .satisfied ↔ completed check_7a8372014cb8_32 e :=
  completed_iff check_7a8372014cb8_32 e
example : tests check_7a8372014cb8_32 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第四十八条（节选）　边境地区开展边境旅游应当经自治区人民政府同意，
必经手续要求
-/
def check_0a3696357db0_48 : Rule := ⟨"边境地区开展边境旅游", .duty, "自治区人民政府同意", .consent, ""⟩
theorem rule_0a3696357db0_48 (e : Evidence) :
    review check_0a3696357db0_48 e = .satisfied ↔ completed check_0a3696357db0_48 e :=
  completed_iff check_0a3696357db0_48 e
example : tests check_0a3696357db0_48 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第十八条（节选）　各级人民政府主管部门、各行业公开发表本系统有关国民经济、社会和科技的统计资料必须经本级人民政府统计机构核准。
必经手续要求
-/
def check_1ff5b670963e_18 : Rule := ⟨"各级人民政府主管部门、各行业公开发表本系统有关国民经济、社会和科技的统计资料", .duty, "本级人民政府统计机构核准", .confirmation, ""⟩
theorem rule_1ff5b670963e_18 (e : Evidence) :
    review check_1ff5b670963e_18 e = .satisfied ↔ completed check_1ff5b670963e_18 e :=
  completed_iff check_1ff5b670963e_18 e
example : tests check_1ff5b670963e_18 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
