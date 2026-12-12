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

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第十一条（节选）　乡镇人民政府和街道办事处应当根据本地的实际情况，组织开展残疾预防和残疾人康复工作。
乡镇和街道职责
-/
def check_e6dcb20bf463_11 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "根据本地的实际情况，组织开展残疾预防和残疾人康复工作", false⟩
theorem rule_e6dcb20bf463_11 (xs : List Entry) :
    review check_e6dcb20bf463_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6dcb20bf463_11 x :=
  witness _ _
example : tests check_e6dcb20bf463_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当按照职责做好辖区内养犬管理相关工作，建立并落实常态化、网格化的养犬基本信息统计和报送制度。
乡镇和街道职责
-/
def check_c37eababe586_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照职责做好辖区内养犬管理相关工作，建立并落实常态化、网格化的养犬基本信息统计和报送制度", false⟩
theorem rule_c37eababe586_5 (xs : List Entry) :
    review check_c37eababe586_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c37eababe586_5 x :=
  witness _ _
example : tests check_c37eababe586_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第十七条（节选）　各级人民政府应当采取控源截污、清淤疏浚、水系连通、生态修复、水体净化等措施消除黑臭水体，督促各级河长履行对责任河渠的管护责任。
各级职责
-/
def check_863980df5f08_17 : Rule := ⟨.localLevels, "各级人民政府", "采取控源截污、清淤疏浚、水系连通、生态修复、水体净化等措施消除黑臭水体，督促各级河长履行对责任河渠的管护责任", false⟩
theorem rule_863980df5f08_17 (xs : List Entry) :
    review check_863980df5f08_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_863980df5f08_17 x :=
  witness _ _
example : tests check_863980df5f08_17 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第二十七条（节选）　乡（镇）人民政府、街道办事处应当指导村民委员会开展乡村绿化美化行动，在村庄非耕地区域内，利用闲置地等开展村庄小微公园和公共绿地建设，做好维护保养工作。
乡镇和街道职责
-/
def check_863980df5f08_27 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "指导村民委员会开展乡村绿化美化行动，在村庄非耕地区域内，利用闲置地等开展村庄小微公园和公共绿地建设，做好维护保养工作", false⟩
theorem rule_863980df5f08_27 (xs : List Entry) :
    review check_863980df5f08_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_863980df5f08_27 x :=
  witness _ _
example : tests check_863980df5f08_27 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当做好本辖区内的国土绿化工作。
乡镇和街道职责
-/
def check_ed712c418b8c_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区内的国土绿化工作", false⟩
theorem rule_ed712c418b8c_5 (xs : List Entry) :
    review check_ed712c418b8c_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ed712c418b8c_5 x :=
  witness _ _
example : tests check_ed712c418b8c_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文节选
第六条（节选）　本市各级人民政府应当根据本地森林资源保护和发展的需要，建立林长制。
各级职责
-/
def check_ed712c418b8c_6 : Rule := ⟨.localLevels, "本市各级人民政府", "根据本地森林资源保护和发展的需要，建立林长制", false⟩
theorem rule_ed712c418b8c_6 (xs : List Entry) :
    review check_ed712c418b8c_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ed712c418b8c_6 x :=
  witness _ _
example : tests check_ed712c418b8c_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第二十三条（节选）　任何单位和个人不得擅自改变规划确定的停车场（库）用途。
普遍禁止
-/
def check_7b42560fa6aa_23 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变规划确定的停车场（库）用途", true⟩
theorem rule_7b42560fa6aa_23 (xs : List Entry) :
    review check_7b42560fa6aa_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7b42560fa6aa_23 x :=
  witness _ _
example : tests check_7b42560fa6aa_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第二十六条（节选）　任何单位或者个人不得利用快递服务从事危害国家安全、社会公共利益或者他人合法权益的活动。
普遍禁止
-/
def check_f974640b952f_26 : Rule := ⟨.publicActors, "任何单位或者个人", "利用快递服务从事危害国家安全、社会公共利益或者他人合法权益的活动", true⟩
theorem rule_f974640b952f_26 (xs : List Entry) :
    review check_f974640b952f_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f974640b952f_26 x :=
  witness _ _
example : tests check_f974640b952f_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《廊坊市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16
原文节选
第二十条（节选）　任何单位和个人不得转移、侵占、挪用。
普遍禁止
-/
def check_e347f538f52d_20 : Rule := ⟨.publicActors, "任何单位和个人", "转移、侵占、挪用", true⟩
theorem rule_e347f538f52d_20 (xs : List Entry) :
    review check_e347f538f52d_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e347f538f52d_20 x :=
  witness _ _
example : tests check_e347f538f52d_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文节选
第五条（节选）　村（居）民委员会应当加强文明行为的宣传引导，协助做好本辖区文明行为促进工作。
村居委员会职责
-/
def check_f0b9aacd1562_5 : Rule := ⟨.committees, "村（居）民委员会", "加强文明行为的宣传引导，协助做好本辖区文明行为促进工作", false⟩
theorem rule_f0b9aacd1562_5 (xs : List Entry) :
    review check_f0b9aacd1562_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0b9aacd1562_5 x :=
  witness _ _
example : tests check_f0b9aacd1562_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《廊坊市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee63d81a23c67
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当落实餐厨废弃物污染环境防治相关要求，负责本行政区域内餐厨废弃物日常管理工作，按照国家和省有关规定依法在赋权范围内行使餐厨废弃物管理行政执法权，督促、指导村（居）民委员会协助做好餐厨废弃物管理相关工作。
乡镇和街道职责
-/
def check_c3fdeebea18a_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "落实餐厨废弃物污染环境防治相关要求，负责本行政区域内餐厨废弃物日常管理工作，按照国家和省有关规定依法在赋权范围内行使餐厨废弃物管理行政执法权，督促、指导村（居）民委员会协助做好餐厨废弃物管理相关工作", false⟩
theorem rule_c3fdeebea18a_5 (xs : List Entry) :
    review check_c3fdeebea18a_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c3fdeebea18a_5 x :=
  witness _ _
example : tests check_c3fdeebea18a_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
