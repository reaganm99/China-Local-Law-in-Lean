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

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第十条（节选）　任何单位和个人不得侵占、哄抢、破坏或者非法查封、扣押、冻结、没收非公有制经济组织的合法财产。
普遍禁止
-/
def check_00995239f6f3_10 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、哄抢、破坏或者非法查封、扣押、冻结、没收非公有制经济组织的合法财产", true⟩
theorem rule_00995239f6f3_10 (xs : List Entry) :
    review check_00995239f6f3_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_00995239f6f3_10 x :=
  witness _ _
example : tests check_00995239f6f3_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第二十六条（节选）　县级以上人民政府应当对符合上市条件的非公有制经济组织给予支持和帮助。
县级以上职责
-/
def check_00995239f6f3_26 : Rule := ⟨.countyUp, "县级以上人民政府", "对符合上市条件的非公有制经济组织给予支持和帮助", false⟩
theorem rule_00995239f6f3_26 (xs : List Entry) :
    review check_00995239f6f3_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_00995239f6f3_26 x :=
  witness _ _
example : tests check_00995239f6f3_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《银川市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02b100939be
原文节选
第六条（节选）　村（居）民委员会应当按照乡（镇）人民政府和街道办事处的安排，做好适龄公民参加义务植树的具体组织工作。
村居委员会职责
-/
def check_dee6175aa738_6 : Rule := ⟨.committees, "村（居）民委员会", "按照乡（镇）人民政府和街道办事处的安排，做好适龄公民参加义务植树的具体组织工作", false⟩
theorem rule_dee6175aa738_6 (xs : List Entry) :
    review check_dee6175aa738_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dee6175aa738_6 x :=
  witness _ _
example : tests check_dee6175aa738_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第十八条（节选）　任何单位和个人不得侵占公共体育设施建设预留用地或者改变其用途。
普遍禁止
-/
def check_4e84499d2e10_18 : Rule := ⟨.publicActors, "任何单位和个人", "侵占公共体育设施建设预留用地或者改变其用途", true⟩
theorem rule_4e84499d2e10_18 (xs : List Entry) :
    review check_4e84499d2e10_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4e84499d2e10_18 x :=
  witness _ _
example : tests check_4e84499d2e10_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第二十二条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁历史文化街区标志牌和历史建筑保护标志。
普遍禁止
-/
def check_c0619fd4103b_22 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁历史文化街区标志牌和历史建筑保护标志", true⟩
theorem rule_c0619fd4103b_22 (xs : List Entry) :
    review check_c0619fd4103b_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c0619fd4103b_22 x :=
  witness _ _
example : tests check_c0619fd4103b_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第二十六条（节选）　任何单位或者个人不得损坏或者擅自迁移、拆除历史建筑。
普遍禁止
-/
def check_c0619fd4103b_26 : Rule := ⟨.publicActors, "任何单位或者个人", "损坏或者擅自迁移、拆除历史建筑", true⟩
theorem rule_c0619fd4103b_26 (xs : List Entry) :
    review check_c0619fd4103b_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c0619fd4103b_26 x :=
  witness _ _
example : tests check_c0619fd4103b_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文节选
第五条（节选）　村（居）民委员会应当协助做好房屋租赁管理工作。
村居委员会职责
-/
def check_a5bef903a226_5 : Rule := ⟨.committees, "村（居）民委员会", "协助做好房屋租赁管理工作", false⟩
theorem rule_a5bef903a226_5 (xs : List Entry) :
    review check_a5bef903a226_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a5bef903a226_5 x :=
  witness _ _
example : tests check_a5bef903a226_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当将文明行为促进工作纳入工作日程，推进具体工作落实，推动基层文明建设。
乡镇和街道职责
-/
def check_c8cd96b0ebe2_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将文明行为促进工作纳入工作日程，推进具体工作落实，推动基层文明建设", false⟩
theorem rule_c8cd96b0ebe2_4 (xs : List Entry) :
    review check_c8cd96b0ebe2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c8cd96b0ebe2_4 x :=
  witness _ _
example : tests check_c8cd96b0ebe2_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第二十一条（节选）　任何单位和个人不得利用数据共享开放从事违法活动。
普遍禁止
-/
def check_92b08fe211a7_21 : Rule := ⟨.publicActors, "任何单位和个人", "利用数据共享开放从事违法活动", true⟩
theorem rule_92b08fe211a7_21 (xs : List Entry) :
    review check_92b08fe211a7_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_92b08fe211a7_21 x :=
  witness _ _
example : tests check_92b08fe211a7_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第四条（节选）　乡（镇）人民政府和街道办事处应当按照职责对本行政区域内燃气安全生产状况进行监督检查，协助有关部门做好燃气管理相关工作。
乡镇和街道职责
-/
def check_874ad26f884a_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "按照职责对本行政区域内燃气安全生产状况进行监督检查，协助有关部门做好燃气管理相关工作", false⟩
theorem rule_874ad26f884a_4 (xs : List Entry) :
    review check_874ad26f884a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_874ad26f884a_4 x :=
  witness _ _
example : tests check_874ad26f884a_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第九条（节选）　村（居）民委员会应当配合有关部门和燃气经营企业进行燃气安全宣传。
村居委员会职责
-/
def check_874ad26f884a_9 : Rule := ⟨.committees, "村（居）民委员会", "配合有关部门和燃气经营企业进行燃气安全宣传", false⟩
theorem rule_874ad26f884a_9 (xs : List Entry) :
    review check_874ad26f884a_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_874ad26f884a_9 x :=
  witness _ _
example : tests check_874ad26f884a_9 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第三十六条（节选）　乡（镇）人民政府、街道办事处应当协调村（居）民委员会和物业服务人等相关单位配合燃气经营企业进行入户安全检查。
乡镇和街道职责
-/
def check_874ad26f884a_36 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协调村（居）民委员会和物业服务人等相关单位配合燃气经营企业进行入户安全检查", false⟩
theorem rule_874ad26f884a_36 (xs : List Entry) :
    review check_874ad26f884a_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_874ad26f884a_36 x :=
  witness _ _
example : tests check_874ad26f884a_36 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《银川市青年志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
原文节选
第二十三条（节选）　任何单位和个人不得侵占、私分或者挪用协会的资产。
普遍禁止
-/
def check_c05034812ede_23 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、私分或者挪用协会的资产", true⟩
theorem rule_c05034812ede_23 (xs : List Entry) :
    review check_c05034812ede_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c05034812ede_23 x :=
  witness _ _
example : tests check_c05034812ede_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
