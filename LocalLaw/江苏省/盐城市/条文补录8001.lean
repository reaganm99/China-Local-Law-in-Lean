import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第三十一条（节选）　除法律、法规另有规定外，同级公共管理和服务机构以及上下级机构之间应当共享公共数据，公共数据共享权限和流程按照国家和省有关规定执行。
另有规定例外核对
-/
def check_6933ba02e798_31 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，同级公共管理和服务机构以及上下级机构之间应当共享公共数据，公共数据共享权限和流程按照国家和省有关规定执行", .law, [.regulation], false⟩
theorem rule_6933ba02e798_31 (e : Evidence) :
    review check_6933ba02e798_31 e = branch check_6933ba02e798_31 ↔ matched check_6933ba02e798_31 e :=
  branch_iff check_6933ba02e798_31 e
example : tests check_6933ba02e798_31 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第三十二条（节选）　市、县（市、区）人民政府及其有关部门核发的电子证照类材料应当向电子证照库实时全面归集，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_6933ba02e798_32 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门核发的电子证照类材料应当向电子证照库实时全面归集，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_6933ba02e798_32 (e : Evidence) :
    review check_6933ba02e798_32 e = branch check_6933ba02e798_32 ↔ matched check_6933ba02e798_32 e :=
  branch_iff check_6933ba02e798_32 e
example : tests check_6933ba02e798_32 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第三十五条（节选）　除法律、法规另有规定外，已经实施区域评估的，不再对经营主体提出单独评估要求。
另有规定例外核对
-/
def check_6933ba02e798_35 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，已经实施区域评估的，不再对经营主体提出单独评估要求", .law, [.regulation], false⟩
theorem rule_6933ba02e798_35 (e : Evidence) :
    review check_6933ba02e798_35 e = branch check_6933ba02e798_35 ↔ matched check_6933ba02e798_35 e :=
  branch_iff check_6933ba02e798_35 e
example : tests check_6933ba02e798_35 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文节选
第三十四条（节选）　对违反本条例规定行为的处罚，法律、法规已有规定的，按照其规定执行。
另有规定援引核对
-/
def check_4fa7f10b09c5_34 : Rule :=
  ⟨"对违反本条例规定行为的处罚，", "法律、法规已有规定", "的，按照其规定执行", .law, [.regulation], true⟩
theorem rule_4fa7f10b09c5_34 (e : Evidence) :
    review check_4fa7f10b09c5_34 e = branch check_4fa7f10b09c5_34 ↔ matched check_4fa7f10b09c5_34 e :=
  branch_iff check_4fa7f10b09c5_34 e
example : tests check_4fa7f10b09c5_34 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第七十二条（节选）　对违反本条例规定行为的处罚，法律、法规已有规定的，按照其规定执行。
另有规定援引核对
-/
def check_b2f8fe3a0bd9_72 : Rule :=
  ⟨"对违反本条例规定行为的处罚，", "法律、法规已有规定", "的，按照其规定执行", .law, [.regulation], true⟩
theorem rule_b2f8fe3a0bd9_72 (e : Evidence) :
    review check_b2f8fe3a0bd9_72 e = branch check_b2f8fe3a0bd9_72 ↔ matched check_b2f8fe3a0bd9_72 e :=
  branch_iff check_b2f8fe3a0bd9_72 e
example : tests check_b2f8fe3a0bd9_72 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第六十一条（节选）　对违反本条例规定行为的处罚，法律、法规已有规定的，按照其规定执行。
另有规定援引核对
-/
def check_0919c8706069_61 : Rule :=
  ⟨"对违反本条例规定行为的处罚，", "法律、法规已有规定", "的，按照其规定执行", .law, [.regulation], true⟩
theorem rule_0919c8706069_61 (e : Evidence) :
    review check_0919c8706069_61 e = branch check_0919c8706069_61 ↔ matched check_0919c8706069_61 e :=
  branch_iff check_0919c8706069_61 e
example : tests check_0919c8706069_61 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第四十七条（节选）　对违反本条例规定的行为的处罚，法律、法规已有规定的，按照其规定执行。
另有规定援引核对
-/
def check_cee220edd7db_47 : Rule :=
  ⟨"对违反本条例规定的行为的处罚，", "法律、法规已有规定", "的，按照其规定执行", .law, [.regulation], true⟩
theorem rule_cee220edd7db_47 (e : Evidence) :
    review check_cee220edd7db_47 e = branch check_cee220edd7db_47 ↔ matched check_cee220edd7db_47 e :=
  branch_iff check_cee220edd7db_47 e
example : tests check_cee220edd7db_47 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第四十九条（节选）　违反本条例规定的行为，本条例未规定处罚，但法律、法规已有处罚规定的，从其规定。
另有规定援引核对
-/
def check_823df23ae0bf_49 : Rule :=
  ⟨"违反本条例规定的行为，本条例未规定处罚，但", "法律、法规已有处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_823df23ae0bf_49 (e : Evidence) :
    review check_823df23ae0bf_49 e = branch check_823df23ae0bf_49 ↔ matched check_823df23ae0bf_49 e :=
  branch_iff check_823df23ae0bf_49 e
example : tests check_823df23ae0bf_49 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第四十二条（节选）　对违反本条例规定行为的处罚，法律、法规已有规定的，按照其规定执行。
另有规定援引核对
-/
def check_d3e36e1a80fc_42 : Rule :=
  ⟨"对违反本条例规定行为的处罚，", "法律、法规已有规定", "的，按照其规定执行", .law, [.regulation], true⟩
theorem rule_d3e36e1a80fc_42 (e : Evidence) :
    review check_d3e36e1a80fc_42 e = branch check_d3e36e1a80fc_42 ↔ matched check_d3e36e1a80fc_42 e :=
  branch_iff check_d3e36e1a80fc_42 e
example : tests check_d3e36e1a80fc_42 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第四十二条（节选）　对违反本条例规定行为的处罚，法律、法规已有规定的，按照其规定执行。
另有规定援引核对
-/
def check_10e8fa9cbdc0_42 : Rule :=
  ⟨"对违反本条例规定行为的处罚，", "法律、法规已有规定", "的，按照其规定执行", .law, [.regulation], true⟩
theorem rule_10e8fa9cbdc0_42 (e : Evidence) :
    review check_10e8fa9cbdc0_42 e = branch check_10e8fa9cbdc0_42 ↔ matched check_10e8fa9cbdc0_42 e :=
  branch_iff check_10e8fa9cbdc0_42 e
example : tests check_10e8fa9cbdc0_42 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第三十七条（节选）　对违反本条例规定行为的处罚，法律、法规已有规定的，按照其规定执行。
另有规定援引核对
-/
def check_621d53efe274_37 : Rule :=
  ⟨"对违反本条例规定行为的处罚，", "法律、法规已有规定", "的，按照其规定执行", .law, [.regulation], true⟩
theorem rule_621d53efe274_37 (e : Evidence) :
    review check_621d53efe274_37 e = branch check_621d53efe274_37 ↔ matched check_621d53efe274_37 e :=
  branch_iff check_621d53efe274_37 e
example : tests check_621d53efe274_37 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
