import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《鹤壁市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed89d353e7b62
原文节选
第十四条（节选）　乡（镇）人民政府、街道办事处应当在传统村落中明确专门人员协助其开展日常工作。
乡镇和街道职责
-/
def check_dae0d98ef92d_14 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "在传统村落中明确专门人员协助其开展日常工作", false⟩
theorem rule_dae0d98ef92d_14 (xs : List Entry) :
    review check_dae0d98ef92d_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dae0d98ef92d_14 x :=
  witness _ _
example : tests check_dae0d98ef92d_14 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鹤壁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444
原文节选
第十五条（节选）　村（居）民委员会应当建立农村人居环境治理日常巡查机制，加强村庄主干道两侧、外墙立面等公共区域的环境卫生治理，督促村（居）民履行农村人居环境治理责任。
村居委员会职责
-/
def check_7695cffe7983_15 : Rule := ⟨.committees, "村（居）民委员会", "建立农村人居环境治理日常巡查机制，加强村庄主干道两侧、外墙立面等公共区域的环境卫生治理，督促村（居）民履行农村人居环境治理责任", false⟩
theorem rule_7695cffe7983_15 (xs : List Entry) :
    review check_7695cffe7983_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7695cffe7983_15 x :=
  witness _ _
example : tests check_7695cffe7983_15 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第十六条（节选）　任何单位和个人不得擅自在城市道路、广场以及其他公共场所从事摆摊设点、兜售物品等经营活动。
普遍禁止
-/
def check_c9df224107f8_16 : Rule := ⟨.publicActors, "任何单位和个人", "擅自在城市道路、广场以及其他公共场所从事摆摊设点、兜售物品等经营活动", true⟩
theorem rule_c9df224107f8_16 (xs : List Entry) :
    review check_c9df224107f8_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c9df224107f8_16 x :=
  witness _ _
example : tests check_c9df224107f8_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鹤壁市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995
原文节选
第十二条（节选）　乡镇人民政府、街道办事处应当依托现有综合养老服务中心、社区养老服务中心、农村幸福院等，建设老年食堂和助餐点，为有需求的老年人提供助餐服务。
乡镇和街道职责
-/
def check_cf4b205d10d3_12 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依托现有综合养老服务中心、社区养老服务中心、农村幸福院等，建设老年食堂和助餐点，为有需求的老年人提供助餐服务", false⟩
theorem rule_cf4b205d10d3_12 (xs : List Entry) :
    review check_cf4b205d10d3_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cf4b205d10d3_12 x :=
  witness _ _
example : tests check_cf4b205d10d3_12 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鹤壁市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995
原文节选
第十九条（节选）　乡镇人民政府、街道办事处应当指导居民委员会、村民委员会探索互助养老模式，支持通过邻里互助、亲友相助、志愿服务等发展互助养老服务。
乡镇和街道职责
-/
def check_cf4b205d10d3_19 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导居民委员会、村民委员会探索互助养老模式，支持通过邻里互助、亲友相助、志愿服务等发展互助养老服务", false⟩
theorem rule_cf4b205d10d3_19 (xs : List Entry) :
    review check_cf4b205d10d3_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cf4b205d10d3_19 x :=
  witness _ _
example : tests check_cf4b205d10d3_19 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当将文明行为促进工作纳入工作日程，做好具体工作落实。
乡镇和街道职责
-/
def check_7ba15b4c85b7_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将文明行为促进工作纳入工作日程，做好具体工作落实", false⟩
theorem rule_7ba15b4c85b7_6 (xs : List Entry) :
    review check_7ba15b4c85b7_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7ba15b4c85b7_6 x :=
  witness _ _
example : tests check_7ba15b4c85b7_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鹤壁市民营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc
原文节选
第二十三条（节选）　县级以上人民政府、人民法院应当建立企业破产处置府院联动机制，统筹解决企业破产处置工作中的财产接管、税收申报、资产处置、变更注销、费用保障等问题，防范化解重大风险。
县级以上职责
-/
def check_ca5b4197d59e_23 : Rule := ⟨.countyUp, "县级以上人民政府、人民法院", "建立企业破产处置府院联动机制，统筹解决企业破产处置工作中的财产接管、税收申报、资产处置、变更注销、费用保障等问题，防范化解重大风险", false⟩
theorem rule_ca5b4197d59e_23 (xs : List Entry) :
    review check_ca5b4197d59e_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ca5b4197d59e_23 x :=
  witness _ _
example : tests check_ca5b4197d59e_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
原文节选
第十二条（节选）　任何单位和个人不得擅自损毁、涂改、移动保护标识。
普遍禁止
-/
def check_a41118621cb2_12 : Rule := ⟨.publicActors, "任何单位和个人", "擅自损毁、涂改、移动保护标识", true⟩
theorem rule_a41118621cb2_12 (xs : List Entry) :
    review check_a41118621cb2_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a41118621cb2_12 x :=
  witness _ _
example : tests check_a41118621cb2_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鹤壁市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d508af1500b2f
原文节选
第十一条（节选）　乡镇人民政府、街道办事处应当按照地域面积、人口分布、产业布局、社会发展等因素划分网格，依托网格核查采集人口、单位、房屋、事件等社会基础信息，开展排查社会治安隐患等工作。
乡镇和街道职责
-/
def check_5b8ddd52f0e3_11 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照地域面积、人口分布、产业布局、社会发展等因素划分网格，依托网格核查采集人口、单位、房屋、事件等社会基础信息，开展排查社会治安隐患等工作", false⟩
theorem rule_5b8ddd52f0e3_11 (xs : List Entry) :
    review check_5b8ddd52f0e3_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5b8ddd52f0e3_11 x :=
  witness _ _
example : tests check_5b8ddd52f0e3_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
