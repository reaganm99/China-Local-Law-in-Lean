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

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文节选
第二十八条（节选）　任何单位和个人不得买卖、加工、随意弃置病死犬只尸体。
普遍禁止
-/
def check_c99f1a381330_28 : Rule := ⟨.publicActors, "任何单位和个人", "买卖、加工、随意弃置病死犬只尸体", true⟩
theorem rule_c99f1a381330_28 (xs : List Entry) :
    review check_c99f1a381330_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c99f1a381330_28 x :=
  witness _ _
example : tests check_c99f1a381330_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文节选
第十四条（节选）　任何单位和个人不得涂污、损毁或者擅自移动、拆除大运河文化遗产保护标志和界桩。
普遍禁止
-/
def check_ac8b46ac042b_14 : Rule := ⟨.publicActors, "任何单位和个人", "涂污、损毁或者擅自移动、拆除大运河文化遗产保护标志和界桩", true⟩
theorem rule_ac8b46ac042b_14 (xs : List Entry) :
    review check_ac8b46ac042b_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ac8b46ac042b_14 x :=
  witness _ _
example : tests check_ac8b46ac042b_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当加强对本辖区内志愿服务工作的指导和支持，协助有关部门做好资金、场地等与志愿服务相关的工作。
乡镇和街道职责
-/
def check_bac16612ad55_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强对本辖区内志愿服务工作的指导和支持，协助有关部门做好资金、场地等与志愿服务相关的工作", false⟩
theorem rule_bac16612ad55_5 (xs : List Entry) :
    review check_bac16612ad55_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bac16612ad55_5 x :=
  witness _ _
example : tests check_bac16612ad55_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当加强对本辖区内户外广告设施和招牌设置的日常巡查，并接受所在地城市管理等部门的指导。
乡镇和街道职责
-/
def check_95b86cd61084_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强对本辖区内户外广告设施和招牌设置的日常巡查，并接受所在地城市管理等部门的指导", false⟩
theorem rule_95b86cd61084_4 (xs : List Entry) :
    review check_95b86cd61084_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_95b86cd61084_4 x :=
  witness _ _
example : tests check_95b86cd61084_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第三十六条（节选）　任何单位和个人不得违法违规收取费用。
普遍禁止
-/
def check_b547e52de0d2_36 : Rule := ⟨.publicActors, "任何单位和个人", "违法违规收取费用", true⟩
theorem rule_b547e52de0d2_36 (xs : List Entry) :
    review check_b547e52de0d2_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b547e52de0d2_36 x :=
  witness _ _
example : tests check_b547e52de0d2_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文节选
第四条（节选）　居民委员会、村民委员会应当配合上级人民政府及有关部门做好风险隐患排查、预警信息传递、人员转移避险、灾情收集上报等工作。
村居委员会职责
-/
def check_64e73dee8304_4 : Rule := ⟨.committees, "居民委员会、村民委员会", "配合上级人民政府及有关部门做好风险隐患排查、预警信息传递、人员转移避险、灾情收集上报等工作", false⟩
theorem rule_64e73dee8304_4 (xs : List Entry) :
    review check_64e73dee8304_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_64e73dee8304_4 x :=
  witness _ _
example : tests check_64e73dee8304_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文节选
第十二条（节选）　任何单位或者个人不得侵占、损毁或者擅自移动暴雨监测设施。
普遍禁止
-/
def check_64e73dee8304_12 : Rule := ⟨.publicActors, "任何单位或者个人", "侵占、损毁或者擅自移动暴雨监测设施", true⟩
theorem rule_64e73dee8304_12 (xs : List Entry) :
    review check_64e73dee8304_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_64e73dee8304_12 x :=
  witness _ _
example : tests check_64e73dee8304_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文节选
第十五条（节选）　任何单位或者个人不得传播虚假的或者通过非法渠道获取的暴雨预警信息和灾害灾情。
普遍禁止
-/
def check_64e73dee8304_15 : Rule := ⟨.publicActors, "任何单位或者个人", "传播虚假的或者通过非法渠道获取的暴雨预警信息和灾害灾情", true⟩
theorem rule_64e73dee8304_15 (xs : List Entry) :
    review check_64e73dee8304_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_64e73dee8304_15 x :=
  witness _ _
example : tests check_64e73dee8304_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文节选
第四条（节选）　各级人民政府应当组织开展水资源节约保护宣传教育，形成依法保护和节约利用水资源的舆论氛围。
各级职责
-/
def check_f8bb4b746ed3_4 : Rule := ⟨.localLevels, "各级人民政府", "组织开展水资源节约保护宣传教育，形成依法保护和节约利用水资源的舆论氛围", false⟩
theorem rule_f8bb4b746ed3_4 (xs : List Entry) :
    review check_f8bb4b746ed3_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8bb4b746ed3_4 x :=
  witness _ _
example : tests check_f8bb4b746ed3_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助上级人民政府有关部门做好水资源保护管理的相关工作。
乡镇和街道职责
-/
def check_f8bb4b746ed3_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助上级人民政府有关部门做好水资源保护管理的相关工作", false⟩
theorem rule_f8bb4b746ed3_5 (xs : List Entry) :
    review check_f8bb4b746ed3_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8bb4b746ed3_5 x :=
  witness _ _
example : tests check_f8bb4b746ed3_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰安市汶阳田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助组织实施汶阳田保护工作，督促农业生产经营者履行汶阳田保护义务。
乡镇和街道职责
-/
def check_cc68abffa4dd_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助组织实施汶阳田保护工作，督促农业生产经营者履行汶阳田保护义务", false⟩
theorem rule_cc68abffa4dd_5 (xs : List Entry) :
    review check_cc68abffa4dd_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc68abffa4dd_5 x :=
  witness _ _
example : tests check_cc68abffa4dd_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
