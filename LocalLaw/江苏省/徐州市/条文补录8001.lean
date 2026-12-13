import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第五条（节选）　法律、法规另有规定的从其规定。
另有规定援引核对
-/
def check_17f102269b67_5 : Rule :=
  ⟨"", "法律、法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_17f102269b67_5 (e : Evidence) :
    review check_17f102269b67_5 e = branch check_17f102269b67_5 ↔ matched check_17f102269b67_5 e :=
  branch_iff check_17f102269b67_5 e
example : tests check_17f102269b67_5 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《徐州市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a8ab70e7344
原文节选
第三条（节选）　法律、法规对文物保护单位、历史建筑以及城市风貌保护区、风景名胜区、历史文化街区内建筑外立面的管理另有规定的，从其规定。
另有规定援引核对
-/
def check_c7341430f932_3 : Rule :=
  ⟨"", "法律、法规对文物保护单位、历史建筑以及城市风貌保护区、风景名胜区、历史文化街区内建筑外立面的管理另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_c7341430f932_3 (e : Evidence) :
    review check_c7341430f932_3 e = branch check_c7341430f932_3 ↔ matched check_c7341430f932_3 e :=
  branch_iff check_c7341430f932_3 e
example : tests check_c7341430f932_3 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第四十五条（节选）　对违反本条例规定的行为，有关法律、法规已有处罚规定的，从其规定。
另有规定援引核对
-/
def check_66676db82969_45 : Rule :=
  ⟨"对违反本条例规定的行为，", "有关法律、法规已有处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_66676db82969_45 (e : Evidence) :
    review check_66676db82969_45 e = branch check_66676db82969_45 ↔ matched check_66676db82969_45 e :=
  branch_iff check_66676db82969_45 e
example : tests check_66676db82969_45 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已经作出处罚规定的，适用其规定。
另有规定援引核对
-/
def check_5de143724a26_44 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已经作出处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_5de143724a26_44 (e : Evidence) :
    review check_5de143724a26_44 e = branch check_5de143724a26_44 ↔ matched check_5de143724a26_44 e :=
  branch_iff check_5de143724a26_44 e
example : tests check_5de143724a26_44 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文节选
第十八条（节选）　装饰装修工程开工前，装修人应当按照规定向工程所在地的县（市、区）住房和城乡建设部门申请领取施工许可证，国家和省另有规定的除外。
另有规定例外核对
-/
def check_b363c780c26b_18 : Rule :=
  ⟨"装饰装修工程开工前，装修人应当按照规定向工程所在地的县（市、区）住房和城乡建设部门申请领取施工许可证，", "国家和省另有规定", "的除外", .stateProvince, [], false⟩
theorem rule_b363c780c26b_18 (e : Evidence) :
    review check_b363c780c26b_18 e = branch check_b363c780c26b_18 ↔ matched check_b363c780c26b_18 e :=
  branch_iff check_b363c780c26b_18 e
example : tests check_b363c780c26b_18 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已经作出处罚规定的，适用其规定。
另有规定援引核对
-/
def check_63d14417e4a3_42 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已经作出处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_63d14417e4a3_42 (e : Evidence) :
    review check_63d14417e4a3_42 e = branch check_63d14417e4a3_42 ↔ matched check_63d14417e4a3_42 e :=
  branch_iff check_63d14417e4a3_42 e
example : tests check_63d14417e4a3_42 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第二条（节选）　法律、法规对农业生产排水和工业废水处理另有规定的，从其规定。
另有规定援引核对
-/
def check_a5a38bfea25f_2 : Rule :=
  ⟨"", "法律、法规对农业生产排水和工业废水处理另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_a5a38bfea25f_2 (e : Evidence) :
    review check_a5a38bfea25f_2 e = branch check_a5a38bfea25f_2 ↔ matched check_a5a38bfea25f_2 e :=
  branch_iff check_a5a38bfea25f_2 e
example : tests check_a5a38bfea25f_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已经作出处罚规定的，适用其规定。
另有规定援引核对
-/
def check_77dfcd2e29d2_27 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已经作出处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_77dfcd2e29d2_27 (e : Evidence) :
    review check_77dfcd2e29d2_27 e = branch check_77dfcd2e29d2_27 ↔ matched check_77dfcd2e29d2_27 e :=
  branch_iff check_77dfcd2e29d2_27 e
example : tests check_77dfcd2e29d2_27 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第十四条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_ce61188afabf_14 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_ce61188afabf_14 (e : Evidence) :
    review check_ce61188afabf_14 e = branch check_ce61188afabf_14 ↔ matched check_ce61188afabf_14 e :=
  branch_iff check_ce61188afabf_14 e
example : tests check_ce61188afabf_14 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第四十二条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_a94ebaa7eec6_42 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_a94ebaa7eec6_42 (e : Evidence) :
    review check_a94ebaa7eec6_42 e = branch check_a94ebaa7eec6_42 ↔ matched check_a94ebaa7eec6_42 e :=
  branch_iff check_a94ebaa7eec6_42 e
example : tests check_a94ebaa7eec6_42 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第五十三条（节选）　对违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
另有规定援引核对
-/
def check_a94ebaa7eec6_53 : Rule :=
  ⟨"对违反本条例规定的行为，", "法律法规已有处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_a94ebaa7eec6_53 (e : Evidence) :
    review check_a94ebaa7eec6_53 e = branch check_a94ebaa7eec6_53 ↔ matched check_a94ebaa7eec6_53 e :=
  branch_iff check_a94ebaa7eec6_53 e
example : tests check_a94ebaa7eec6_53 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第二条（节选）　在本市行政区域内与外省、市相连的轨道交通的规划、建设、运营及相关管理活动，国家和省另有规定的，从其规定。
另有规定援引核对
-/
def check_9394495c249c_2 : Rule :=
  ⟨"在本市行政区域内与外省、市相连的轨道交通的规划、建设、运营及相关管理活动，", "国家和省另有规定", "的，从其规定", .stateProvince, [], true⟩
theorem rule_9394495c249c_2 (e : Evidence) :
    review check_9394495c249c_2 e = branch check_9394495c249c_2 ↔ matched check_9394495c249c_2 e :=
  branch_iff check_9394495c249c_2 e
example : tests check_9394495c249c_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第四十八条（节选）　违反本条例的行为，法律、法规已经作出处罚规定的，适用其规定。
另有规定援引核对
-/
def check_9394495c249c_48 : Rule :=
  ⟨"违反本条例的行为，", "法律、法规已经作出处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_9394495c249c_48 (e : Evidence) :
    review check_9394495c249c_48 e = branch check_9394495c249c_48 ↔ matched check_9394495c249c_48 e :=
  branch_iff check_9394495c249c_48 e
example : tests check_9394495c249c_48 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
