import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第四十五条（节选）　常务委员会工作机构研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_e85621a53e60_45 : Rule := ⟨"常务委员会工作机构研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_e85621a53e60_45 (e : Evidence) :
    review check_e85621a53e60_45 e = .missing ↔ gap check_e85621a53e60_45 e :=
  gap_iff check_e85621a53e60_45 e
example : tests check_e85621a53e60_45 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
原文节选
第二十三条（节选）　对保护区范围内的保护管理意见、建议等，由保护区管理机构负责研究处理。
办理管理主体
-/
def check_3641c42cccde_23 : Rule := ⟨"对保护区范围内的保护管理意见、建议等，", "保护区管理机构", .administer, "负责研究处理", false, false⟩
theorem rule_3641c42cccde_23 (e : Evidence) :
    review check_3641c42cccde_23 e = .missing ↔ gap check_3641c42cccde_23 e :=
  gap_iff check_3641c42cccde_23 e
example : tests check_3641c42cccde_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文节选
第十四条（节选）　在张湾区、茅箭区申请设置大型户外广告的，由市城市管理执法主管部门受理；
办理管理主体
-/
def check_cc817380cd62_14 : Rule := ⟨"在张湾区、茅箭区申请设置大型户外广告的，", "市城市管理执法主管部门", .administer, "受理", false, false⟩
theorem rule_cc817380cd62_14 (e : Evidence) :
    review check_cc817380cd62_14 e = .missing ↔ gap check_cc817380cd62_14 e :=
  gap_iff check_cc817380cd62_14 e
example : tests check_cc817380cd62_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第四十八条（节选）　生态保护补偿的具体办法由市人民政府另行制定。
制定编制主体
-/
def check_c55f873407d4_48 : Rule := ⟨"生态保护补偿的具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_c55f873407d4_48 (e : Evidence) :
    review check_c55f873407d4_48 e = .missing ↔ gap check_c55f873407d4_48 e :=
  gap_iff check_c55f873407d4_48 e
example : tests check_c55f873407d4_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《十堰市绿松石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74
原文节选
第十条（节选）　历史遗留废弃绿松石矿山名录由市人民政府公布。
公告发布主体
-/
def check_b0528f446874_10 : Rule := ⟨"历史遗留废弃绿松石矿山名录", "市人民政府", .publish, "公布", false, false⟩
theorem rule_b0528f446874_10 (e : Evidence) :
    review check_b0528f446874_10 e = .missing ↔ gap check_b0528f446874_10 e :=
  gap_iff check_b0528f446874_10 e
example : tests check_b0528f446874_10 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
