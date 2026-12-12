import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第十五条（节选）　确需修改的，规划组织编制机关应当向原审批机关提出专题报告，经同意后，方可编制修改方案。
事前手续条件分支
-/
def check_606fdc3be4c2_15 : Rule := ⟨"确需修改的，规划组织编制机关应当向原审批机关提出专题报告，", .prerequisite, "同意", .consent, "编制修改方案"⟩
theorem rule_606fdc3be4c2_15 (e : Evidence) :
    review check_606fdc3be4c2_15 e = .satisfied ↔ completed check_606fdc3be4c2_15 e :=
  completed_iff check_606fdc3be4c2_15 e
example : tests check_606fdc3be4c2_15 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第五十一条（节选）　任何单位和个人进行可能触及、迁移、拆除城市道路照明设施或者影响其安全运行的地上、地下施工时，应当经城市管理部门审核同意，
必经手续要求
-/
def check_49e1a0e23cd7_51 : Rule := ⟨"任何单位和个人进行可能触及、迁移、拆除城市道路照明设施或者影响其安全运行的地上、地下施工时，", .duty, "城市管理部门审核同意", .reviewConsent, ""⟩
theorem rule_49e1a0e23cd7_51 (e : Evidence) :
    review check_49e1a0e23cd7_51 e = .satisfied ↔ completed check_49e1a0e23cd7_51 e :=
  completed_iff check_49e1a0e23cd7_51 e
example : tests check_49e1a0e23cd7_51 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第三十四条（节选）　城市建成区内禁止饲养鸡、鸭、鹅、兔、羊、猪、牛等家禽家畜，因科研、教学或者其他特殊需要饲养的，须经市市政市容行政管理部门批准。
必经手续要求
-/
def check_6b5b02c7cf71_34 : Rule := ⟨"城市建成区内禁止饲养鸡、鸭、鹅、兔、羊、猪、牛等家禽家畜，因科研、教学或者其他特殊需要饲养的，", .duty, "市市政市容行政管理部门批准", .approval, ""⟩
theorem rule_6b5b02c7cf71_34 (e : Evidence) :
    review check_6b5b02c7cf71_34 e = .satisfied ↔ completed check_6b5b02c7cf71_34 e :=
  completed_iff check_6b5b02c7cf71_34 e
example : tests check_6b5b02c7cf71_34 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《海口市社区居民委员会服务场所建设保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c62144ce2
原文节选
第十八条（节选）　政府出资建设或者购买的社区居委会服务场所未经区人民政府批准不得用于经营、出租、转让、抵押或者挪作他用，
未办手续禁止分支
-/
def check_55762765ede7_18 : Rule := ⟨"政府出资建设或者购买的社区居委会服务场所", .prohibition, "区人民政府批准", .approval, "用于经营、出租、转让、抵押或者挪作他用"⟩
theorem rule_55762765ede7_18 (e : Evidence) :
    review check_55762765ede7_18 e = .satisfied ↔ completed check_55762765ede7_18 e :=
  completed_iff check_55762765ede7_18 e
example : tests check_55762765ede7_18 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
