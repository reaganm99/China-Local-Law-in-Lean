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

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第三十九条（节选）　各级人民政府、有关部门应当健全常态化政企沟通机制，采取企业家恳谈会等方式听取市场主体意见，协调解决市场主体的合理合法诉求。
各级职责
-/
def check_cc0a9c3d7703_39 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "健全常态化政企沟通机制，采取企业家恳谈会等方式听取市场主体意见，协调解决市场主体的合理合法诉求", false⟩
theorem rule_cc0a9c3d7703_39 (xs : List Entry) :
    review check_cc0a9c3d7703_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc0a9c3d7703_39 x :=
  witness _ _
example : tests check_cc0a9c3d7703_39 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第二十六条（节选）　任何单位和个人不得擅自占用城市绿地、广场等公共区域设置停车设施。
普遍禁止
-/
def check_b966712276a8_26 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用城市绿地、广场等公共区域设置停车设施", true⟩
theorem rule_b966712276a8_26 (xs : List Entry) :
    review check_b966712276a8_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b966712276a8_26 x :=
  witness _ _
example : tests check_b966712276a8_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第二十六条（节选）　任何组织和个人不得利用全民健身活动从事封建迷信、色情、暴力、赌博等活动。
普遍禁止
-/
def check_538ab0144956_26 : Rule := ⟨.publicActors, "任何组织和个人", "利用全民健身活动从事封建迷信、色情、暴力、赌博等活动", true⟩
theorem rule_538ab0144956_26 (xs : List Entry) :
    review check_538ab0144956_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_538ab0144956_26 x :=
  witness _ _
example : tests check_538ab0144956_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《石家庄市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
原文节选
第十八条（节选）　县级以上人民政府应当公布不文明行为的举报电话。
县级以上职责
-/
def check_c660a187536d_18 : Rule := ⟨.countyUp, "县级以上人民政府", "公布不文明行为的举报电话", false⟩
theorem rule_c660a187536d_18 (xs : List Entry) :
    review check_c660a187536d_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c660a187536d_18 x :=
  witness _ _
example : tests check_c660a187536d_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第三十五条（节选）　任何单位和个人不得独揽客运业务。
普遍禁止
-/
def check_4f130a964b2d_35 : Rule := ⟨.publicActors, "任何单位和个人", "独揽客运业务", true⟩
theorem rule_4f130a964b2d_35 (xs : List Entry) :
    review check_4f130a964b2d_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f130a964b2d_35 x :=
  witness _ _
example : tests check_4f130a964b2d_35 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第七条（节选）　县级以上人民政府城乡规划主管部门应当健全相关制度，畅通信息渠道，按照规定提供相关信息，认真研究和吸纳公众意见、建议。
县级以上职责
-/
def check_c9f8eb2faa87_7 : Rule := ⟨.countyUp, "县级以上人民政府城乡规划主管部门", "健全相关制度，畅通信息渠道，按照规定提供相关信息，认真研究和吸纳公众意见、建议", false⟩
theorem rule_c9f8eb2faa87_7 (xs : List Entry) :
    review check_c9f8eb2faa87_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c9f8eb2faa87_7 x :=
  witness _ _
example : tests check_c9f8eb2faa87_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第十四条（节选）　县级以上人民政府应当设立专项资金，用于再生水、雨水利用等配套节约用水设施的建设。
县级以上职责
-/
def check_6b8c23510926_14 : Rule := ⟨.countyUp, "县级以上人民政府", "设立专项资金，用于再生水、雨水利用等配套节约用水设施的建设", false⟩
theorem rule_6b8c23510926_14 (xs : List Entry) :
    review check_6b8c23510926_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b8c23510926_14 x :=
  witness _ _
example : tests check_6b8c23510926_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第三十六条（节选）　任何单位、个人不得实施损害古树名木及其生长环境的行为。
普遍禁止
-/
def check_0e413a032353_36 : Rule := ⟨.publicActors, "任何单位、个人", "实施损害古树名木及其生长环境的行为", true⟩
theorem rule_0e413a032353_36 (xs : List Entry) :
    review check_0e413a032353_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0e413a032353_36 x :=
  witness _ _
example : tests check_0e413a032353_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第二十六条（节选）　任何单位和个人不得擅自拆除、改动城市排水、污水处理设施。
普遍禁止
-/
def check_58a254635a00_26 : Rule := ⟨.publicActors, "任何单位和个人", "擅自拆除、改动城市排水、污水处理设施", true⟩
theorem rule_58a254635a00_26 (xs : List Entry) :
    review check_58a254635a00_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_58a254635a00_26 x :=
  witness _ _
example : tests check_58a254635a00_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第四条（节选）　任何单位和个人不得侵犯工会的合法权益。
普遍禁止
-/
def check_43637c5b48e4_4 : Rule := ⟨.publicActors, "任何单位和个人", "侵犯工会的合法权益", true⟩
theorem rule_43637c5b48e4_4 (xs : List Entry) :
    review check_43637c5b48e4_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_43637c5b48e4_4 x :=
  witness _ _
example : tests check_43637c5b48e4_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第三十四条（节选）　各级人民政府应当根据实际情况，给予同级工会一定经费补助。
各级职责
-/
def check_43637c5b48e4_34 : Rule := ⟨.localLevels, "各级人民政府", "根据实际情况，给予同级工会一定经费补助", false⟩
theorem rule_43637c5b48e4_34 (xs : List Entry) :
    review check_43637c5b48e4_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_43637c5b48e4_34 x :=
  witness _ _
example : tests check_43637c5b48e4_34 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《石家庄市岗南黄壁庄水库饮用水水源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24
原文节选
第十九条（节选）　任何单位和个人不得随意砍伐或毁坏林木、植被和湿地。
普遍禁止
-/
def check_4af2a121340d_19 : Rule := ⟨.publicActors, "任何单位和个人", "随意砍伐或毁坏林木、植被和湿地", true⟩
theorem rule_4af2a121340d_19 (xs : List Entry) :
    review check_4af2a121340d_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4af2a121340d_19 x :=
  witness _ _
example : tests check_4af2a121340d_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第五条（节选）　村（居）民委员会应当建立丧事服务组织，教育、帮助、监督公民文明节俭办理丧事。
村居委员会职责
-/
def check_dca72305f2b7_5 : Rule := ⟨.committees, "村（居）民委员会", "建立丧事服务组织，教育、帮助、监督公民文明节俭办理丧事", false⟩
theorem rule_dca72305f2b7_5 (xs : List Entry) :
    review check_dca72305f2b7_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dca72305f2b7_5 x :=
  witness _ _
example : tests check_dca72305f2b7_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第十六条（节选）　任何组织和个人不得干涉。
普遍禁止
-/
def check_dca72305f2b7_16 : Rule := ⟨.publicActors, "任何组织和个人", "干涉", true⟩
theorem rule_dca72305f2b7_16 (xs : List Entry) :
    review check_dca72305f2b7_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dca72305f2b7_16 x :=
  witness _ _
example : tests check_dca72305f2b7_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第四十三条（节选）　县级以上人民政府水行政、生态环境、税务等主管部门应当建立健全监督检查制度，加强人员培训，提高监督检查和依法行政水平。
县级以上职责
-/
def check_c434f227a4e4_43 : Rule := ⟨.countyUp, "县级以上人民政府水行政、生态环境、税务等主管部门", "建立健全监督检查制度，加强人员培训，提高监督检查和依法行政水平", false⟩
theorem rule_c434f227a4e4_43 (xs : List Entry) :
    review check_c434f227a4e4_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c434f227a4e4_43 x :=
  witness _ _
example : tests check_c434f227a4e4_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第二十三条（节选）　县级以上人民政府农业农村、商务等主管部门应当加强对果蔬生产基地、农贸市场、标准化菜场、超市的管理，积极推行净菜上市。
县级以上职责
-/
def check_675c1008128c_23 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、商务等主管部门", "加强对果蔬生产基地、农贸市场、标准化菜场、超市的管理，积极推行净菜上市", false⟩
theorem rule_675c1008128c_23 (xs : List Entry) :
    review check_675c1008128c_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_675c1008128c_23 x :=
  witness _ _
example : tests check_675c1008128c_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第二十六条（节选）　乡镇人民政府、街道办事处应当加强对生活垃圾分类投放管理责任人履行管理责任情况的监督。
乡镇和街道职责
-/
def check_675c1008128c_26 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强对生活垃圾分类投放管理责任人履行管理责任情况的监督", false⟩
theorem rule_675c1008128c_26 (xs : List Entry) :
    review check_675c1008128c_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_675c1008128c_26 x :=
  witness _ _
example : tests check_675c1008128c_26 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第三十六条（节选）　县级以上人民政府应当对农村生活垃圾的转运给予财政补助和支持。
县级以上职责
-/
def check_675c1008128c_36 : Rule := ⟨.countyUp, "县级以上人民政府", "对农村生活垃圾的转运给予财政补助和支持", false⟩
theorem rule_675c1008128c_36 (xs : List Entry) :
    review check_675c1008128c_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_675c1008128c_36 x :=
  witness _ _
example : tests check_675c1008128c_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第三十七条（节选）　县级以上人民政府及其有关部门应当设立生活垃圾分类科普教育基地，面向社会普及生活垃圾分类知识。
县级以上职责
-/
def check_675c1008128c_37 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "设立生活垃圾分类科普教育基地，面向社会普及生活垃圾分类知识", false⟩
theorem rule_675c1008128c_37 (xs : List Entry) :
    review check_675c1008128c_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_675c1008128c_37 x :=
  witness _ _
example : tests check_675c1008128c_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第十八条（节选）　任何单位和个人不得为未经定点擅自屠宰者提供屠宰场所。
普遍禁止
-/
def check_05399d7e0318_18 : Rule := ⟨.publicActors, "任何单位和个人", "为未经定点擅自屠宰者提供屠宰场所", true⟩
theorem rule_05399d7e0318_18 (xs : List Entry) :
    review check_05399d7e0318_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_05399d7e0318_18 x :=
  witness _ _
example : tests check_05399d7e0318_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
