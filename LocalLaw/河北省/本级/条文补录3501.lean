import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《河北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876f42134e1
原文节选
第十九条（节选）　村民代表的撤换应当经原推选户或者村民小组同意。
必经手续要求
-/
def check_63a381afcc3f_19 : Rule := ⟨"村民代表的撤换", .duty, "原推选户或者村民小组同意", .consent, ""⟩
theorem rule_63a381afcc3f_19 (e : Evidence) :
    review check_63a381afcc3f_19 e = .satisfied ↔ completed check_63a381afcc3f_19 e :=
  completed_iff check_63a381afcc3f_19 e
example : tests check_63a381afcc3f_19 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第二十三条（节选）　图纸确需修改的，必须经原设计单位同意，
必经手续要求
-/
def check_b963c3a0416f_23 : Rule := ⟨"图纸确需修改的，", .duty, "原设计单位同意", .consent, ""⟩
theorem rule_b963c3a0416f_23 (e : Evidence) :
    review check_b963c3a0416f_23 e = .satisfied ↔ completed check_b963c3a0416f_23 e :=
  completed_iff check_b963c3a0416f_23 e
example : tests check_b963c3a0416f_23 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第二十三条（节选）　设计文件中采用的节能新技术、新材料没有国家、行业、地方标准的，应当由具有法定资质的检测机构进行试验、论证，出具检测报告，并经省人民政府建设主管部门组织的建设工程技术专家审定后方可使用。
事前手续条件分支
-/
def check_b8f215997880_23 : Rule := ⟨"设计文件中采用的节能新技术、新材料没有国家、行业、地方标准的，应当由具有法定资质的检测机构进行试验、论证，出具检测报告，并", .prerequisite, "省人民政府建设主管部门组织的建设工程技术专家审定", .decision, "使用"⟩
theorem rule_b8f215997880_23 (e : Evidence) :
    review check_b8f215997880_23 e = .satisfied ↔ completed check_b8f215997880_23 e :=
  completed_iff check_b8f215997880_23 e
example : tests check_b8f215997880_23 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文节选
第三十六条（节选）　在跨行政区域的河道边界上下游十公里范围内和左右岸进行引水、阻水、蓄水、排水、河道整治等工程建设的，未经有关各方达成协议和共同上一级人民政府水行政主管部门批准，不得擅自改变河道水流的现状。
未办手续禁止分支
-/
def check_35e914854612_36 : Rule := ⟨"在跨行政区域的河道边界上下游十公里范围内和左右岸进行引水、阻水、蓄水、排水、河道整治等工程建设的，", .prohibition, "有关各方达成协议和共同上一级人民政府水行政主管部门批准", .approval, "擅自改变河道水流的现状"⟩
theorem rule_35e914854612_36 (e : Evidence) :
    review check_35e914854612_36 e = .satisfied ↔ completed check_35e914854612_36 e :=
  completed_iff check_35e914854612_36 e
example : tests check_35e914854612_36 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《河北省食盐加碘消除碘缺乏危害监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7
原文节选
第七条（节选）　碘盐加工企业由省盐业行政部门指定、经省卫生行政部门卫生许可，方可从事碘盐加工业务。
事前手续条件分支
-/
def check_47ccbc2a936c_7 : Rule := ⟨"碘盐加工企业由省盐业行政部门指定、", .prerequisite, "省卫生行政部门卫生许可", .license, "从事碘盐加工业务"⟩
theorem rule_47ccbc2a936c_7 (e : Evidence) :
    review check_47ccbc2a936c_7 e = .satisfied ↔ completed check_47ccbc2a936c_7 e :=
  completed_iff check_47ccbc2a936c_7 e
example : tests check_47ccbc2a936c_7 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .satisfied] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第二十一条（节选）　自然保护区严格执行土地用途管制，未经批准，不得改变土地用途。
未办手续禁止分支
-/
def check_98953e5f8e97_21 : Rule := ⟨"自然保护区严格执行土地用途管制，", .prohibition, "批准", .approval, "改变土地用途"⟩
theorem rule_98953e5f8e97_21 (e : Evidence) :
    review check_98953e5f8e97_21 e = .satisfied ↔ completed check_98953e5f8e97_21 e :=
  completed_iff check_98953e5f8e97_21 e
example : tests check_98953e5f8e97_21 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
