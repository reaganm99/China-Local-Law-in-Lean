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

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第六条（节选）　任何单位和个人不得擅自变更布局专项规划。
普遍禁止
-/
def check_7629b2acbbe3_6 : Rule := ⟨.publicActors, "任何单位和个人", "擅自变更布局专项规划", true⟩
theorem rule_7629b2acbbe3_6 (xs : List Entry) :
    review check_7629b2acbbe3_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7629b2acbbe3_6 x :=
  witness _ _
example : tests check_7629b2acbbe3_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第八条（节选）　地方各级人民政府以及其他社会组织、机构应当深入推进农村精神文明建设，持续推进农村移风易俗，培育文明乡风，建设文明乡村。
各级职责
-/
def check_3599a8bb4526_8 : Rule := ⟨.localLevels, "地方各级人民政府以及其他社会组织、机构", "深入推进农村精神文明建设，持续推进农村移风易俗，培育文明乡风，建设文明乡村", false⟩
theorem rule_3599a8bb4526_8 (xs : List Entry) :
    review check_3599a8bb4526_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3599a8bb4526_8 x :=
  witness _ _
example : tests check_3599a8bb4526_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第十八条（节选）　乡镇人民政府、街道办事处应当指导村民委员会发挥村规民约自我管理、自我约束、自我监督的积极作用。
乡镇和街道职责
-/
def check_3599a8bb4526_18 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导村民委员会发挥村规民约自我管理、自我约束、自我监督的积极作用", false⟩
theorem rule_3599a8bb4526_18 (xs : List Entry) :
    review check_3599a8bb4526_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3599a8bb4526_18 x :=
  witness _ _
example : tests check_3599a8bb4526_18 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第二十九条（节选）　乡镇人民政府、街道办事处应当指定或者设置建筑装修垃圾、有毒有害垃圾、废旧农膜、农药肥料包装废弃物等集中回收点，实行集中管理和无害化处理。
乡镇和街道职责
-/
def check_3599a8bb4526_29 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指定或者设置建筑装修垃圾、有毒有害垃圾、废旧农膜、农药肥料包装废弃物等集中回收点，实行集中管理和无害化处理", false⟩
theorem rule_3599a8bb4526_29 (xs : List Entry) :
    review check_3599a8bb4526_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3599a8bb4526_29 x :=
  witness _ _
example : tests check_3599a8bb4526_29 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第三十条（节选）　乡镇人民政府、街道办事处应当根据当地生活垃圾和农业废弃物收集、处理的实际需要，合理配备符合环保要求的垃圾收集、转运的设施设备，并加强对垃圾的收集、处置设施设备的日常管理。
乡镇和街道职责
-/
def check_3599a8bb4526_30 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据当地生活垃圾和农业废弃物收集、处理的实际需要，合理配备符合环保要求的垃圾收集、转运的设施设备，并加强对垃圾的收集、处置设施设备的日常管理", false⟩
theorem rule_3599a8bb4526_30 (xs : List Entry) :
    review check_3599a8bb4526_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3599a8bb4526_30 x :=
  witness _ _
example : tests check_3599a8bb4526_30 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第三十二条（节选）　乡镇人民政府、街道办事处应当指导本辖区的村民委员会建立村庄保洁制度，配备保洁人员，就村庄保洁事项与提供保洁服务的单位或者个人进行约定，并按照约定向提供服务的单位或者个人支付费用，同时对其提供的保洁服务进行监督。
乡镇和街道职责
-/
def check_3599a8bb4526_32 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导本辖区的村民委员会建立村庄保洁制度，配备保洁人员，就村庄保洁事项与提供保洁服务的单位或者个人进行约定，并按照约定向提供服务的单位或者个人支付费用，同时对其提供的保洁服务进行监督", false⟩
theorem rule_3599a8bb4526_32 (xs : List Entry) :
    review check_3599a8bb4526_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3599a8bb4526_32 x :=
  witness _ _
example : tests check_3599a8bb4526_32 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当做好本辖区客家文化保护工作。
乡镇和街道职责
-/
def check_c731c0733e39_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区客家文化保护工作", false⟩
theorem rule_c731c0733e39_5 (xs : List Entry) :
    review check_c731c0733e39_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c731c0733e39_5 x :=
  witness _ _
example : tests check_c731c0733e39_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协助城市管理主管部门和其他有关部门，做好本辖区户外广告和招牌的日常监督管理工作。
乡镇和街道职责
-/
def check_3da722b0da77_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助城市管理主管部门和其他有关部门，做好本辖区户外广告和招牌的日常监督管理工作", false⟩
theorem rule_3da722b0da77_4 (xs : List Entry) :
    review check_3da722b0da77_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3da722b0da77_4 x :=
  witness _ _
example : tests check_3da722b0da77_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照法律、法规的规定和上级人民政府的要求做好本辖区扬尘污染防治工作。
乡镇和街道职责
-/
def check_87d2ab12bcb9_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照法律、法规的规定和上级人民政府的要求做好本辖区扬尘污染防治工作", false⟩
theorem rule_87d2ab12bcb9_5 (xs : List Entry) :
    review check_87d2ab12bcb9_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87d2ab12bcb9_5 x :=
  witness _ _
example : tests check_87d2ab12bcb9_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照上级人民政府和精神文明建设工作指导机构要求，做好本辖区内的文明行为促进工作。
乡镇和街道职责
-/
def check_6e514d429798_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照上级人民政府和精神文明建设工作指导机构要求，做好本辖区内的文明行为促进工作", false⟩
theorem rule_6e514d429798_6 (xs : List Entry) :
    review check_6e514d429798_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6e514d429798_6 x :=
  witness _ _
example : tests check_6e514d429798_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第十五条（节选）　任何单位或者个人不得传播虚假的或者通过非法渠道获取的暴雨灾害预警信息和灾害灾情。
普遍禁止
-/
def check_26d719a891ec_15 : Rule := ⟨.publicActors, "任何单位或者个人", "传播虚假的或者通过非法渠道获取的暴雨灾害预警信息和灾害灾情", true⟩
theorem rule_26d719a891ec_15 (xs : List Entry) :
    review check_26d719a891ec_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_26d719a891ec_15 x :=
  witness _ _
example : tests check_26d719a891ec_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第三十五条（节选）　任何单位或者个人不得侵占、损毁或者擅自移动暴雨监测和预警设施。
普遍禁止
-/
def check_26d719a891ec_35 : Rule := ⟨.publicActors, "任何单位或者个人", "侵占、损毁或者擅自移动暴雨监测和预警设施", true⟩
theorem rule_26d719a891ec_35 (xs : List Entry) :
    review check_26d719a891ec_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_26d719a891ec_35 x :=
  witness _ _
example : tests check_26d719a891ec_35 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《龙岩市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7fc5150b0d
原文节选
第六条（节选）　乡镇人民政府和街道办事处应当将烟花爆竹燃放管理纳入基层社会治理工作，加强组织协调和指导监督，建立网格化管理机制，明确具体网格责任人，负责本辖区内烟花爆竹安全管理的宣传教育、巡查劝阻等工作。
乡镇和街道职责
-/
def check_8d50c6508339_6 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "将烟花爆竹燃放管理纳入基层社会治理工作，加强组织协调和指导监督，建立网格化管理机制，明确具体网格责任人，负责本辖区内烟花爆竹安全管理的宣传教育、巡查劝阻等工作", false⟩
theorem rule_8d50c6508339_6 (xs : List Entry) :
    review check_8d50c6508339_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d50c6508339_6 x :=
  witness _ _
example : tests check_8d50c6508339_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当做好本辖区内电动自行车安全宣传教育和规范停放、安全充电等管理工作。
乡镇和街道职责
-/
def check_0d4b833aeb67_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区内电动自行车安全宣传教育和规范停放、安全充电等管理工作", false⟩
theorem rule_0d4b833aeb67_4 (xs : List Entry) :
    review check_0d4b833aeb67_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0d4b833aeb67_4 x :=
  witness _ _
example : tests check_0d4b833aeb67_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当依法做好本辖区内饮用水水源保护工作，配合有关主管部门做好饮用水水源保护的监督管理工作。
乡镇和街道职责
-/
def check_c2062644816b_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依法做好本辖区内饮用水水源保护工作，配合有关主管部门做好饮用水水源保护的监督管理工作", false⟩
theorem rule_c2062644816b_5 (xs : List Entry) :
    review check_c2062644816b_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2062644816b_5 x :=
  witness _ _
example : tests check_c2062644816b_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第七条（节选）　村民委员会、居民委员会应当协助当地人民政府和有关部门依法做好饮用水水源保护工作，结合当地实际，在村规民约或者居民公约中规定村民、居民保护饮用水水源的责任和义务，落实保护措施。
村居委员会职责
-/
def check_c2062644816b_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助当地人民政府和有关部门依法做好饮用水水源保护工作，结合当地实际，在村规民约或者居民公约中规定村民、居民保护饮用水水源的责任和义务，落实保护措施", false⟩
theorem rule_c2062644816b_7 (xs : List Entry) :
    review check_c2062644816b_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2062644816b_7 x :=
  witness _ _
example : tests check_c2062644816b_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
