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

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当在县区人民政府及有关部门的指导下，做好本辖区的噪声污染防治工作。
乡镇和街道职责
-/
def check_eddb072bf372_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在县区人民政府及有关部门的指导下，做好本辖区的噪声污染防治工作", false⟩
theorem rule_eddb072bf372_5 (xs : List Entry) :
    review check_eddb072bf372_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eddb072bf372_5 x :=
  witness _ _
example : tests check_eddb072bf372_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《抚顺市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
原文节选
第十九条（节选）　各级人民政府应当协助地方铁路产权或者使用单位，设立铁路线路安全保护区标桩、围墙、栅栏等防护设施。
各级职责
-/
def check_970e82d344b8_19 : Rule := ⟨.localLevels, "各级人民政府", "协助地方铁路产权或者使用单位，设立铁路线路安全保护区标桩、围墙、栅栏等防护设施", false⟩
theorem rule_970e82d344b8_19 (xs : List Entry) :
    review check_970e82d344b8_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_970e82d344b8_19 x :=
  witness _ _
example : tests check_970e82d344b8_19 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第八条（节选）　任何单位和个人不得擅自改变城市规划确定的环境卫生设施用地的使用性质。
普遍禁止
-/
def check_06e405dce61d_8 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变城市规划确定的环境卫生设施用地的使用性质", true⟩
theorem rule_06e405dce61d_8 (xs : List Entry) :
    review check_06e405dce61d_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_06e405dce61d_8 x :=
  witness _ _
example : tests check_06e405dce61d_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第五条（节选）　村（居）民委员会应当协助做好居家养老服务工作。
村居委员会职责
-/
def check_2adb98857260_5 : Rule := ⟨.committees, "村（居）民委员会", "协助做好居家养老服务工作", false⟩
theorem rule_2adb98857260_5 (xs : List Entry) :
    review check_2adb98857260_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2adb98857260_5 x :=
  witness _ _
example : tests check_2adb98857260_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《抚顺市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754
原文节选
第五条（节选）　乡镇人民政府和街道办事处应当确定人员负责未成年人保护工作。
乡镇和街道职责
-/
def check_010531181eae_5 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "确定人员负责未成年人保护工作", false⟩
theorem rule_010531181eae_5 (xs : List Entry) :
    review check_010531181eae_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_010531181eae_5 x :=
  witness _ _
example : tests check_010531181eae_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当加强协调和组织本辖区内机动车停放管理与服务工作，指导村（居）民委员会、业主大会、业主委员会开展停车自治和住宅区停车资源管理与利用工作。
乡镇和街道职责
-/
def check_6ed75a1ca7b4_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强协调和组织本辖区内机动车停放管理与服务工作，指导村（居）民委员会、业主大会、业主委员会开展停车自治和住宅区停车资源管理与利用工作", false⟩
theorem rule_6ed75a1ca7b4_4 (xs : List Entry) :
    review check_6ed75a1ca7b4_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6ed75a1ca7b4_4 x :=
  witness _ _
example : tests check_6ed75a1ca7b4_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第二十四条（节选）　任何单位和个人不得无照从事经营性停车场活动。
普遍禁止
-/
def check_6ed75a1ca7b4_24 : Rule := ⟨.publicActors, "任何单位和个人", "无照从事经营性停车场活动", true⟩
theorem rule_6ed75a1ca7b4_24 (xs : List Entry) :
    review check_6ed75a1ca7b4_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6ed75a1ca7b4_24 x :=
  witness _ _
example : tests check_6ed75a1ca7b4_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《抚顺市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282feaf67370
原文节选
第十七条（节选）　乡(镇)人民政府、街道办事处应当组织、指导村民委员会、居民委员会开展法治宣传教育活动。
乡镇和街道职责
-/
def check_f7b888c6c7c2_17 : Rule := ⟨.townAndStreet, "乡(镇)人民政府、街道办事处", "组织、指导村民委员会、居民委员会开展法治宣传教育活动", false⟩
theorem rule_f7b888c6c7c2_17 (xs : List Entry) :
    review check_f7b888c6c7c2_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f7b888c6c7c2_17 x :=
  witness _ _
example : tests check_f7b888c6c7c2_17 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第五条（节选）　居（村）民委员会应当依法履行职责，支持、指导业主委员会的日常工作。
村居委员会职责
-/
def check_59f22f234ef8_5 : Rule := ⟨.committees, "居（村）民委员会", "依法履行职责，支持、指导业主委员会的日常工作", false⟩
theorem rule_59f22f234ef8_5 (xs : List Entry) :
    review check_59f22f234ef8_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_59f22f234ef8_5 x :=
  witness _ _
example : tests check_59f22f234ef8_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第六条（节选）　居民委员会、村民委员会应当做好生活垃圾减量减排和分类投放的宣传教育、指导、落实等工作，引导居民、村民开展生活垃圾分类投放。
村居委员会职责
-/
def check_5bd3e7a2b4f3_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "做好生活垃圾减量减排和分类投放的宣传教育、指导、落实等工作，引导居民、村民开展生活垃圾分类投放", false⟩
theorem rule_5bd3e7a2b4f3_6 (xs : List Entry) :
    review check_5bd3e7a2b4f3_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5bd3e7a2b4f3_6 x :=
  witness _ _
example : tests check_5bd3e7a2b4f3_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文节选
第十五条（节选）　任何单位和个人不得伪造或者冒用节能产品质量认证证书和节能质量认证标志。
普遍禁止
-/
def check_8cf206011961_15 : Rule := ⟨.publicActors, "任何单位和个人", "伪造或者冒用节能产品质量认证证书和节能质量认证标志", true⟩
theorem rule_8cf206011961_15 (xs : List Entry) :
    review check_8cf206011961_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8cf206011961_15 x :=
  witness _ _
example : tests check_8cf206011961_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
