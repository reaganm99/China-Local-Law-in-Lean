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

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当按照规定职责做好辖区内住宅专项维修资金管理工作。
乡镇和街道职责
-/
def check_28d1f0f418bf_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照规定职责做好辖区内住宅专项维修资金管理工作", false⟩
theorem rule_28d1f0f418bf_5 (xs : List Entry) :
    review check_28d1f0f418bf_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_28d1f0f418bf_5 x :=
  witness _ _
example : tests check_28d1f0f418bf_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第六条（节选）　各级人民政府应当对在城市绿化规划、建设、管理、保护和科研工作中做出显著成绩的单位和个人，给予表彰和奖励。
各级职责
-/
def check_6b9dbf899700_6 : Rule := ⟨.localLevels, "各级人民政府", "对在城市绿化规划、建设、管理、保护和科研工作中做出显著成绩的单位和个人，给予表彰和奖励", false⟩
theorem rule_6b9dbf899700_6 (xs : List Entry) :
    review check_6b9dbf899700_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b9dbf899700_6 x :=
  witness _ _
example : tests check_6b9dbf899700_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第二条（节选）　乡（镇）人民政府、街道办事处应当按照市、县（区）人民政府的工作安排，做好大气污染防治工作。
乡镇和街道职责
-/
def check_e7df511470a1_2 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照市、县（区）人民政府的工作安排，做好大气污染防治工作", false⟩
theorem rule_e7df511470a1_2 (xs : List Entry) :
    review check_e7df511470a1_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e7df511470a1_2 x :=
  witness _ _
example : tests check_e7df511470a1_2 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照上级人民政府和精神文明建设指导委员会的要求，推动落实本辖区的文明行为促进工作。
乡镇和街道职责
-/
def check_4a9ba984cbda_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照上级人民政府和精神文明建设指导委员会的要求，推动落实本辖区的文明行为促进工作", false⟩
theorem rule_4a9ba984cbda_6 (xs : List Entry) :
    review check_4a9ba984cbda_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a9ba984cbda_6 x :=
  witness _ _
example : tests check_4a9ba984cbda_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第八条（节选）　任何组织和个人应当积极参与文明行为促进工作。
普遍义务
-/
def check_4a9ba984cbda_8 : Rule := ⟨.publicActors, "任何组织和个人", "积极参与文明行为促进工作", false⟩
theorem rule_4a9ba984cbda_8 (xs : List Entry) :
    review check_4a9ba984cbda_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a9ba984cbda_8 x :=
  witness _ _
example : tests check_4a9ba984cbda_8 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当确定专（兼）职人员负责所属区域的爱国卫生工作。
乡镇和街道职责
-/
def check_3ae52e018cc5_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "确定专（兼）职人员负责所属区域的爱国卫生工作", false⟩
theorem rule_3ae52e018cc5_6 (xs : List Entry) :
    review check_3ae52e018cc5_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3ae52e018cc5_6 x :=
  witness _ _
example : tests check_3ae52e018cc5_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第六条（节选）　居（村）民委员会应当指导和监督业主大会、业主委员会依法履行自治管理职责，协助街道办事处、乡（镇）人民政府做好物业管理的监督管理工作，推进社区治理。
村居委员会职责
-/
def check_464a96bedbd1_6 : Rule := ⟨.committees, "居（村）民委员会", "指导和监督业主大会、业主委员会依法履行自治管理职责，协助街道办事处、乡（镇）人民政府做好物业管理的监督管理工作，推进社区治理", false⟩
theorem rule_464a96bedbd1_6 (xs : List Entry) :
    review check_464a96bedbd1_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_464a96bedbd1_6 x :=
  witness _ _
example : tests check_464a96bedbd1_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当组织落实辖区内电动自行车安全宣传教育和规范停放、安全充电等管理工作，推动基层组织参与电动自行车综合治理。
乡镇和街道职责
-/
def check_6d4f4192b9b5_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "组织落实辖区内电动自行车安全宣传教育和规范停放、安全充电等管理工作，推动基层组织参与电动自行车综合治理", false⟩
theorem rule_6d4f4192b9b5_5 (xs : List Entry) :
    review check_6d4f4192b9b5_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d4f4192b9b5_5 x :=
  witness _ _
example : tests check_6d4f4192b9b5_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当协助做好辖区内红色文化资源保护传承工作。
乡镇和街道职责
-/
def check_c71f2b232db9_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助做好辖区内红色文化资源保护传承工作", false⟩
theorem rule_c71f2b232db9_4 (xs : List Entry) :
    review check_c71f2b232db9_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c71f2b232db9_4 x :=
  witness _ _
example : tests check_c71f2b232db9_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第十三条（节选）　任何单位和个人不得占用道路从事经营、摆摊设点及其他影响道路通行的活动。
普遍禁止
-/
def check_aaa2613985c0_13 : Rule := ⟨.publicActors, "任何单位和个人", "占用道路从事经营、摆摊设点及其他影响道路通行的活动", true⟩
theorem rule_aaa2613985c0_13 (xs : List Entry) :
    review check_aaa2613985c0_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aaa2613985c0_13 x :=
  witness _ _
example : tests check_aaa2613985c0_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第三十九条（节选）　任何单位和个人不得非法干预公安机关交通管理部门及其交通警察依法履行职责。
普遍禁止
-/
def check_aaa2613985c0_39 : Rule := ⟨.publicActors, "任何单位和个人", "非法干预公安机关交通管理部门及其交通警察依法履行职责", true⟩
theorem rule_aaa2613985c0_39 (xs : List Entry) :
    review check_aaa2613985c0_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aaa2613985c0_39 x :=
  witness _ _
example : tests check_aaa2613985c0_39 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《阳泉市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当协助做好非物质文化遗产保护工作。
乡镇和街道职责
-/
def check_3fc70492ab2d_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好非物质文化遗产保护工作", false⟩
theorem rule_3fc70492ab2d_6 (xs : List Entry) :
    review check_3fc70492ab2d_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3fc70492ab2d_6 x :=
  witness _ _
example : tests check_3fc70492ab2d_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
