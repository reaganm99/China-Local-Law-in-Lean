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

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第七条（节选）　各级人民政府应当采取多种形式宣传森林法律、法规，增强公民的绿化意识。
各级职责
-/
def check_1c112990b7c6_7 : Rule := ⟨.localLevels, "各级人民政府", "采取多种形式宣传森林法律、法规，增强公民的绿化意识", false⟩
theorem rule_1c112990b7c6_7 (xs : List Entry) :
    review check_1c112990b7c6_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1c112990b7c6_7 x :=
  witness _ _
example : tests check_1c112990b7c6_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第二十三条（节选）　各级人民政府和文化、体育等有关部门应当有计划地新建、改建、扩建方便残疾人参加的文化、体育、娱乐等公共活动场所。
各级职责
-/
def check_b8ea50ba8504_23 : Rule := ⟨.localLevels, "各级人民政府和文化、体育等有关部门", "有计划地新建、改建、扩建方便残疾人参加的文化、体育、娱乐等公共活动场所", false⟩
theorem rule_b8ea50ba8504_23 (xs : List Entry) :
    review check_b8ea50ba8504_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b8ea50ba8504_23 x :=
  witness _ _
example : tests check_b8ea50ba8504_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第二十四条（节选）　各级人民政府和文化、体育等有关部门应当积极组织、扶持残疾人开展群众性文化、体育、娱乐活动，丰富残疾人的精神文化生活。
各级职责
-/
def check_b8ea50ba8504_24 : Rule := ⟨.localLevels, "各级人民政府和文化、体育等有关部门", "积极组织、扶持残疾人开展群众性文化、体育、娱乐活动，丰富残疾人的精神文化生活", false⟩
theorem rule_b8ea50ba8504_24 (xs : List Entry) :
    review check_b8ea50ba8504_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b8ea50ba8504_24 x :=
  witness _ _
example : tests check_b8ea50ba8504_24 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第二十九条（节选）　各级人民政府应当在规划、立项、建设经费、建设项目用地等方面扶持残疾人服务业发展。
各级职责
-/
def check_b8ea50ba8504_29 : Rule := ⟨.localLevels, "各级人民政府", "在规划、立项、建设经费、建设项目用地等方面扶持残疾人服务业发展", false⟩
theorem rule_b8ea50ba8504_29 (xs : List Entry) :
    review check_b8ea50ba8504_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b8ea50ba8504_29 x :=
  witness _ _
example : tests check_b8ea50ba8504_29 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第二十八条（节选）　县级以上人民政府、人民法院应当建立企业破产联动协调机制，统筹协调破产程序中的企业注销、涉税事项处理、资产处置、职工权益保护等问题，提高企业破产办理便利化程度。
县级以上职责
-/
def check_e1daa62f07b2_28 : Rule := ⟨.countyUp, "县级以上人民政府、人民法院", "建立企业破产联动协调机制，统筹协调破产程序中的企业注销、涉税事项处理、资产处置、职工权益保护等问题，提高企业破产办理便利化程度", false⟩
theorem rule_e1daa62f07b2_28 (xs : List Entry) :
    review check_e1daa62f07b2_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e1daa62f07b2_28 x :=
  witness _ _
example : tests check_e1daa62f07b2_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第五条（节选）　县级以上人民政府有关部门应当按照各自职责，协同气象主管机构做好气象工作。
县级以上职责
-/
def check_7934e130489a_5 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "按照各自职责，协同气象主管机构做好气象工作", false⟩
theorem rule_7934e130489a_5 (xs : List Entry) :
    review check_7934e130489a_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7934e130489a_5 x :=
  witness _ _
example : tests check_7934e130489a_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文节选
第四条（节选）　村（居）民委员会应当协助人民政府、有关部门做好气象灾害防御知识宣传、气象灾害应急演练、气象灾害预警信息传递等工作。
村居委员会职责
-/
def check_97c2d006f5e4_4 : Rule := ⟨.committees, "村（居）民委员会", "协助人民政府、有关部门做好气象灾害防御知识宣传、气象灾害应急演练、气象灾害预警信息传递等工作", false⟩
theorem rule_97c2d006f5e4_4 (xs : List Entry) :
    review check_97c2d006f5e4_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_97c2d006f5e4_4 x :=
  witness _ _
example : tests check_97c2d006f5e4_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文节选
第七条（节选）　各级人民政府、有关部门应当根据气象灾害防御规划，结合当地气象灾害的特点和可能造成的危害，分灾害种类制定本地区和有关行业、领域的气象灾害应急预案，明确交通、通信、供水、排水、供电、供气等基础设施的运行保障和应急处置措施等内容，并定期组织开展气象灾害应急演练。
各级职责
-/
def check_97c2d006f5e4_7 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "根据气象灾害防御规划，结合当地气象灾害的特点和可能造成的危害，分灾害种类制定本地区和有关行业、领域的气象灾害应急预案，明确交通、通信、供水、排水、供电、供气等基础设施的运行保障和应急处置措施等内容，并定期组织开展气象灾害应急演练", false⟩
theorem rule_97c2d006f5e4_7 (xs : List Entry) :
    review check_97c2d006f5e4_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_97c2d006f5e4_7 x :=
  witness _ _
example : tests check_97c2d006f5e4_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文节选
第二十五条（节选）　各级人民政府、有关部门应当根据灾害性天气警报、气象灾害预警信号和气象灾害应急预案启动标准，及时作出启动相应级别应急响应的决定。
各级职责
-/
def check_97c2d006f5e4_25 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "根据灾害性天气警报、气象灾害预警信号和气象灾害应急预案启动标准，及时作出启动相应级别应急响应的决定", false⟩
theorem rule_97c2d006f5e4_25 (xs : List Entry) :
    review check_97c2d006f5e4_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_97c2d006f5e4_25 x :=
  witness _ _
example : tests check_97c2d006f5e4_25 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文节选
第三十条（节选）　各级人民政府、有关部门应当根据气象主管机构提供的灾害性天气变化信息，及时调整气象灾害应急响应级别或者作出解除气象灾害应急响应的决定。
各级职责
-/
def check_97c2d006f5e4_30 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "根据气象主管机构提供的灾害性天气变化信息，及时调整气象灾害应急响应级别或者作出解除气象灾害应急响应的决定", false⟩
theorem rule_97c2d006f5e4_30 (xs : List Entry) :
    review check_97c2d006f5e4_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_97c2d006f5e4_30 x :=
  witness _ _
example : tests check_97c2d006f5e4_30 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第十四条（节选）　县级以上人民政府及有关部门应当加强水上交通安全治理数字化建设，提高船舶管理、通航保障、水上搜救等方面的智慧化、精准化、协同化水平。
县级以上职责
-/
def check_b99909327e05_14 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "加强水上交通安全治理数字化建设，提高船舶管理、通航保障、水上搜救等方面的智慧化、精准化、协同化水平", false⟩
theorem rule_b99909327e05_14 (xs : List Entry) :
    review check_b99909327e05_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b99909327e05_14 x :=
  witness _ _
example : tests check_b99909327e05_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第四十二条（节选）　县级以上人民政府应当对参与水上搜救的社会力量予以经费和设施设备支持，加强相关知识技能培训。
县级以上职责
-/
def check_b99909327e05_42 : Rule := ⟨.countyUp, "县级以上人民政府", "对参与水上搜救的社会力量予以经费和设施设备支持，加强相关知识技能培训", false⟩
theorem rule_b99909327e05_42 (xs : List Entry) :
    review check_b99909327e05_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b99909327e05_42 x :=
  witness _ _
example : tests check_b99909327e05_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第四十五条（节选）　任何单位和个人不得编造、传播有关水上突发事件事态发展或者水上搜救工作的虚假信息。
普遍禁止
-/
def check_b99909327e05_45 : Rule := ⟨.publicActors, "任何单位和个人", "编造、传播有关水上突发事件事态发展或者水上搜救工作的虚假信息", true⟩
theorem rule_b99909327e05_45 (xs : List Entry) :
    review check_b99909327e05_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b99909327e05_45 x :=
  witness _ _
example : tests check_b99909327e05_45 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第四条（节选）　县级以上人民政府其他有关部门应当按照各自职责，做好水利工程监督管理的相关工作。
县级以上职责
-/
def check_5235ea733c1f_4 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，做好水利工程监督管理的相关工作", false⟩
theorem rule_5235ea733c1f_4 (xs : List Entry) :
    review check_5235ea733c1f_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5235ea733c1f_4 x :=
  witness _ _
example : tests check_5235ea733c1f_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第五条（节选）　县级以上人民政府应当加强对水库、水电站、大中型水闸、堤防、大型泵站、一个流量（每秒一个立方米流水量）以上的渡槽和沟渠等对人民生命财产安全具有重要影响的水利工程的安全监管工作。
县级以上职责
-/
def check_5235ea733c1f_5 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对水库、水电站、大中型水闸、堤防、大型泵站、一个流量（每秒一个立方米流水量）以上的渡槽和沟渠等对人民生命财产安全具有重要影响的水利工程的安全监管工作", false⟩
theorem rule_5235ea733c1f_5 (xs : List Entry) :
    review check_5235ea733c1f_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5235ea733c1f_5 x :=
  witness _ _
example : tests check_5235ea733c1f_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文节选
第五条（节选）　县级以上人民政府其他有关部门应当按照各自职责，做好水土流失预防和治理的相关工作。
县级以上职责
-/
def check_db26658be02c_5 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，做好水土流失预防和治理的相关工作", false⟩
theorem rule_db26658be02c_5 (xs : List Entry) :
    review check_db26658be02c_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_db26658be02c_5 x :=
  witness _ _
example : tests check_db26658be02c_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689489b500a52
原文节选
第三条（节选）　县级以上人民政府应当将水文事业纳入国民经济和社会发展规划，所需经费纳入本级财政预算，加强水文基础设施和专业队伍建设，保证水文事业与经济社会发展相适应。
县级以上职责
-/
def check_611dfddf80fa_3 : Rule := ⟨.countyUp, "县级以上人民政府", "将水文事业纳入国民经济和社会发展规划，所需经费纳入本级财政预算，加强水文基础设施和专业队伍建设，保证水文事业与经济社会发展相适应", false⟩
theorem rule_611dfddf80fa_3 (xs : List Entry) :
    review check_611dfddf80fa_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_611dfddf80fa_3 x :=
  witness _ _
example : tests check_611dfddf80fa_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689489b500a52
原文节选
第四条（节选）　县级以上人民政府其他有关部门应当按照各自职责，做好水文管理的相关工作。
县级以上职责
-/
def check_611dfddf80fa_4 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，做好水文管理的相关工作", false⟩
theorem rule_611dfddf80fa_4 (xs : List Entry) :
    review check_611dfddf80fa_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_611dfddf80fa_4 x :=
  witness _ _
example : tests check_611dfddf80fa_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689489b500a52
原文节选
第十八条（节选）　任何单位和个人不得挤占、干扰或者破坏水文机构使用的无线电频率、有线通信线路。
普遍禁止
-/
def check_611dfddf80fa_18 : Rule := ⟨.publicActors, "任何单位和个人", "挤占、干扰或者破坏水文机构使用的无线电频率、有线通信线路", true⟩
theorem rule_611dfddf80fa_18 (xs : List Entry) :
    review check_611dfddf80fa_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_611dfddf80fa_18 x :=
  witness _ _
example : tests check_611dfddf80fa_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第四条（节选）　县级以上人民政府应当建立健全考核评价制度，将水生态环境保护目标完成情况作为对本级人民政府负有生态环境保护监督管理职责的部门及其负责人和下级人民政府及其负责人考核评价的内容。
县级以上职责
-/
def check_f995474ca4e9_4 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全考核评价制度，将水生态环境保护目标完成情况作为对本级人民政府负有生态环境保护监督管理职责的部门及其负责人和下级人民政府及其负责人考核评价的内容", false⟩
theorem rule_f995474ca4e9_4 (xs : List Entry) :
    review check_f995474ca4e9_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f995474ca4e9_4 x :=
  witness _ _
example : tests check_f995474ca4e9_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助做好辖区内饮用水安全、农业和农村水污染防治、环境基础设施建设等相关工作，并配合生态环境主管部门及其他有关部门做好水污染防治的有关工作。
乡镇和街道职责
-/
def check_f995474ca4e9_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好辖区内饮用水安全、农业和农村水污染防治、环境基础设施建设等相关工作，并配合生态环境主管部门及其他有关部门做好水污染防治的有关工作", false⟩
theorem rule_f995474ca4e9_5 (xs : List Entry) :
    review check_f995474ca4e9_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f995474ca4e9_5 x :=
  witness _ _
example : tests check_f995474ca4e9_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第九条（节选）　县级以上人民政府应当保证本行政区域水体和出境水水质符合规定的水生态环境质量标准。
县级以上职责
-/
def check_f995474ca4e9_9 : Rule := ⟨.countyUp, "县级以上人民政府", "保证本行政区域水体和出境水水质符合规定的水生态环境质量标准", false⟩
theorem rule_f995474ca4e9_9 (xs : List Entry) :
    review check_f995474ca4e9_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f995474ca4e9_9 x :=
  witness _ _
example : tests check_f995474ca4e9_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第四十四条（节选）　县级以上人民政府、生态环境主管部门应当向社会公布水污染事故受理电话。
县级以上职责
-/
def check_f995474ca4e9_44 : Rule := ⟨.countyUp, "县级以上人民政府、生态环境主管部门", "向社会公布水污染事故受理电话", false⟩
theorem rule_f995474ca4e9_44 (xs : List Entry) :
    review check_f995474ca4e9_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f995474ca4e9_44 x :=
  witness _ _
example : tests check_f995474ca4e9_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第四十八条（节选）　县级以上人民政府或者有关部门应当将排污单位遵守水污染防治法律法规的情况纳入企业诚信评价体系，及时公布重大水污染违法情况。
县级以上职责
-/
def check_f995474ca4e9_48 : Rule := ⟨.countyUp, "县级以上人民政府或者有关部门", "将排污单位遵守水污染防治法律法规的情况纳入企业诚信评价体系，及时公布重大水污染违法情况", false⟩
theorem rule_f995474ca4e9_48 (xs : List Entry) :
    review check_f995474ca4e9_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f995474ca4e9_48 x :=
  witness _ _
example : tests check_f995474ca4e9_48 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省水资源条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c36a7600ca
原文节选
第五条（节选）　县级以上人民政府其他有关部门应当按照各自职责，做好水资源开发、利用、节约和保护的相关工作。
县级以上职责
-/
def check_9a4be0f5e2d3_5 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，做好水资源开发、利用、节约和保护的相关工作", false⟩
theorem rule_9a4be0f5e2d3_5 (xs : List Entry) :
    review check_9a4be0f5e2d3_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9a4be0f5e2d3_5 x :=
  witness _ _
example : tests check_9a4be0f5e2d3_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省水资源条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c36a7600ca
原文节选
第十五条（节选）　县级以上人民政府应当建立水资源配置工程水源区的市场化、多元化生态补偿机制。
县级以上职责
-/
def check_9a4be0f5e2d3_15 : Rule := ⟨.countyUp, "县级以上人民政府", "建立水资源配置工程水源区的市场化、多元化生态补偿机制", false⟩
theorem rule_9a4be0f5e2d3_15 (xs : List Entry) :
    review check_9a4be0f5e2d3_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9a4be0f5e2d3_15 x :=
  witness _ _
example : tests check_9a4be0f5e2d3_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省水资源条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c36a7600ca
原文节选
第二十七条（节选）　县级以上人民政府水行政、自然资源、生态环境、城乡供水等主管部门应当按照规定将水量、水质和取水、供水、排水等数据共享至政府公共数据平台。
县级以上职责
-/
def check_9a4be0f5e2d3_27 : Rule := ⟨.countyUp, "县级以上人民政府水行政、自然资源、生态环境、城乡供水等主管部门", "按照规定将水量、水质和取水、供水、排水等数据共享至政府公共数据平台", false⟩
theorem rule_9a4be0f5e2d3_27 (xs : List Entry) :
    review check_9a4be0f5e2d3_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9a4be0f5e2d3_27 x :=
  witness _ _
example : tests check_9a4be0f5e2d3_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第三十八条（节选）　各级人民政府及水行政主管部门应当加强监督、指导和支持。
各级职责
-/
def check_0f4c5c2f849f_38 : Rule := ⟨.localLevels, "各级人民政府及水行政主管部门", "加强监督、指导和支持", false⟩
theorem rule_0f4c5c2f849f_38 (xs : List Entry) :
    review check_0f4c5c2f849f_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0f4c5c2f849f_38 x :=
  witness _ _
example : tests check_0f4c5c2f849f_38 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文节选
第五条（节选）　居民委员会、村民委员会应当协助做好流动人口居住登记和服务管理的相关工作。
村居委员会职责
-/
def check_cd41d87a21bb_5 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助做好流动人口居住登记和服务管理的相关工作", false⟩
theorem rule_cd41d87a21bb_5 (xs : List Entry) :
    review check_cd41d87a21bb_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cd41d87a21bb_5 x :=
  witness _ _
example : tests check_cd41d87a21bb_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文节选
第二十四条（节选）　任何单位和个人不得伪造、变造、出租、出借、转让、非法扣押《浙江省居住证》。
普遍禁止
-/
def check_cd41d87a21bb_24 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、变造、出租、出借、转让、非法扣押《浙江省居住证》", true⟩
theorem rule_cd41d87a21bb_24 (xs : List Entry) :
    review check_cd41d87a21bb_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cd41d87a21bb_24 x :=
  witness _ _
example : tests check_cd41d87a21bb_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省海塘建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2
原文节选
第五条（节选）　县级以上人民政府其他有关部门应当按照各自职责，做好海塘建设、维护的相关监督管理工作。
县级以上职责
-/
def check_6ee22d207577_5 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，做好海塘建设、维护的相关监督管理工作", false⟩
theorem rule_6ee22d207577_5 (xs : List Entry) :
    review check_6ee22d207577_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6ee22d207577_5 x :=
  witness _ _
example : tests check_6ee22d207577_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省海塘建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2
原文节选
第六条（节选）　县级以上人民政府水行政主管部门应当通过水利工程建设管理应用系统对全省海塘的建设、维护情况进行动态监测和风险研判、预警。
县级以上职责
-/
def check_6ee22d207577_6 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "通过水利工程建设管理应用系统对全省海塘的建设、维护情况进行动态监测和风险研判、预警", false⟩
theorem rule_6ee22d207577_6 (xs : List Entry) :
    review check_6ee22d207577_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6ee22d207577_6 x :=
  witness _ _
example : tests check_6ee22d207577_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文节选
第三十二条（节选）　各级人民政府应当因地制宜建设海铁联运、海江联运、海河联运、海空联运等综合枢纽，根据港口运营需要，科学规划和推动建设集拼中心、港外集装箱堆场和集装箱卡车停车场等项目，促进货物集聚，降低物流成本。
各级职责
-/
def check_b83d6c81f783_32 : Rule := ⟨.localLevels, "各级人民政府", "因地制宜建设海铁联运、海江联运、海河联运、海空联运等综合枢纽，根据港口运营需要，科学规划和推动建设集拼中心、港外集装箱堆场和集装箱卡车停车场等项目，促进货物集聚，降低物流成本", false⟩
theorem rule_b83d6c81f783_32 (xs : List Entry) :
    review check_b83d6c81f783_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b83d6c81f783_32 x :=
  witness _ _
example : tests check_b83d6c81f783_32 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文节选
第三十四条（节选）　县级以上人民政府及有关部门应当推动空港、陆港、海港等物流数据整合，促进不同运输方式信息互联互通，创新多式联运服务模式，丰富多式联运数字化场景，完善联运服务体系。
县级以上职责
-/
def check_b83d6c81f783_34 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "推动空港、陆港、海港等物流数据整合，促进不同运输方式信息互联互通，创新多式联运服务模式，丰富多式联运数字化场景，完善联运服务体系", false⟩
theorem rule_b83d6c81f783_34 (xs : List Entry) :
    review check_b83d6c81f783_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b83d6c81f783_34 x :=
  witness _ _
example : tests check_b83d6c81f783_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第三十一条（节选）　乡镇人民政府、街道办事处应当对住宅小区、住宅小区以外人数较多的出租户设置电动自行车、电动摩托车停放、充电场所和充电设施的情况定期进行监督检查。
乡镇和街道职责
-/
def check_3c86310b273e_31 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "对住宅小区、住宅小区以外人数较多的出租户设置电动自行车、电动摩托车停放、充电场所和充电设施的情况定期进行监督检查", false⟩
theorem rule_3c86310b273e_31 (xs : List Entry) :
    review check_3c86310b273e_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3c86310b273e_31 x :=
  witness _ _
example : tests check_3c86310b273e_31 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第四条（节选）　县级以上人民政府其他有关部门应当按照各自职责，做好渔业管理的相关工作。
县级以上职责
-/
def check_1ff1733f35b3_4 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，做好渔业管理的相关工作", false⟩
theorem rule_1ff1733f35b3_4 (xs : List Entry) :
    review check_1ff1733f35b3_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1ff1733f35b3_4 x :=
  witness _ _
example : tests check_1ff1733f35b3_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第十五条（节选）　县级以上人民政府应当根据渔业资源的可捕捞量，合理调节近海捕捞能力，严格控制沿岸渔场和江河湖泊的捕捞强度。
县级以上职责
-/
def check_1ff1733f35b3_15 : Rule := ⟨.countyUp, "县级以上人民政府", "根据渔业资源的可捕捞量，合理调节近海捕捞能力，严格控制沿岸渔场和江河湖泊的捕捞强度", false⟩
theorem rule_1ff1733f35b3_15 (xs : List Entry) :
    review check_1ff1733f35b3_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1ff1733f35b3_15 x :=
  witness _ _
example : tests check_1ff1733f35b3_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省温州生态园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5
原文节选
第二十六条（节选）　县级以上人民政府有关部门应当按照职责采取措施，推动企业将绿色低碳理念融入供应链全过程，支持供应链主导企业协同上下游企业构建绿色供应链管理体系。
县级以上职责
-/
def check_6b589c75caf0_26 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "按照职责采取措施，推动企业将绿色低碳理念融入供应链全过程，支持供应链主导企业协同上下游企业构建绿色供应链管理体系", false⟩
theorem rule_6b589c75caf0_26 (xs : List Entry) :
    review check_6b589c75caf0_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b589c75caf0_26 x :=
  witness _ _
example : tests check_6b589c75caf0_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省温州生态园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5
原文节选
第三十一条（节选）　县级以上人民政府应当支持大宗固体废弃物综合利用示范基地、工业资源综合利用基地等发展，推动生活垃圾分类网点与废旧物资回收网点融合，培育资源循环利用产业。
县级以上职责
-/
def check_6b589c75caf0_31 : Rule := ⟨.countyUp, "县级以上人民政府", "支持大宗固体废弃物综合利用示范基地、工业资源综合利用基地等发展，推动生活垃圾分类网点与废旧物资回收网点融合，培育资源循环利用产业", false⟩
theorem rule_6b589c75caf0_31 (xs : List Entry) :
    review check_6b589c75caf0_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b589c75caf0_31 x :=
  witness _ _
example : tests check_6b589c75caf0_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第四条（节选）　县级以上人民政府其他有关部门应当按照各自职责做好港口管理的相关工作。
县级以上职责
-/
def check_8c2858cb0fb8_4 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责做好港口管理的相关工作", false⟩
theorem rule_8c2858cb0fb8_4 (xs : List Entry) :
    review check_8c2858cb0fb8_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8c2858cb0fb8_4 x :=
  witness _ _
example : tests check_8c2858cb0fb8_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
原文节选
第三十五条（节选）　县级以上人民政府应当加强重要湿地及其周边的整体协调，建立健全政府、企业、社会组织和公众共同参与的湿地保护与利用协作机制，采取委托管理、定向扶持、产业转移、吸引社会资金、社区共建、片区组团等方式，促进经济发展与湿地保护相协调。
县级以上职责
-/
def check_bb778b941e24_35 : Rule := ⟨.countyUp, "县级以上人民政府", "加强重要湿地及其周边的整体协调，建立健全政府、企业、社会组织和公众共同参与的湿地保护与利用协作机制，采取委托管理、定向扶持、产业转移、吸引社会资金、社区共建、片区组团等方式，促进经济发展与湿地保护相协调", false⟩
theorem rule_bb778b941e24_35 (xs : List Entry) :
    review check_bb778b941e24_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bb778b941e24_35 x :=
  witness _ _
example : tests check_bb778b941e24_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第六条（节选）　县级以上人民政府其他有关部门应当按照各自职责，做好燃气管理的相关工作。
县级以上职责
-/
def check_f8c3d578aea2_6 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，做好燃气管理的相关工作", false⟩
theorem rule_f8c3d578aea2_6 (xs : List Entry) :
    review check_f8c3d578aea2_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8c3d578aea2_6 x :=
  witness _ _
example : tests check_f8c3d578aea2_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第二十九条（节选）　任何单位和个人不得损坏、涂改和擅自移动、拆除、覆盖安全警示标志、安全保护标志牌。
普遍禁止
-/
def check_f8c3d578aea2_29 : Rule := ⟨.publicActors, "任何单位和个人", "损坏、涂改和擅自移动、拆除、覆盖安全警示标志、安全保护标志牌", true⟩
theorem rule_f8c3d578aea2_29 (xs : List Entry) :
    review check_f8c3d578aea2_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8c3d578aea2_29 x :=
  witness _ _
example : tests check_f8c3d578aea2_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第十条（节选）　乡镇人民政府、街道办事处应当确定专（兼）职工作人员具体承担爱卫会的日常工作。
乡镇和街道职责
-/
def check_798d0aa54709_10 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "确定专（兼）职工作人员具体承担爱卫会的日常工作", false⟩
theorem rule_798d0aa54709_10 (xs : List Entry) :
    review check_798d0aa54709_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_798d0aa54709_10 x :=
  witness _ _
example : tests check_798d0aa54709_10 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第二十二条（节选）　县级以上人民政府环境保护、建设等部门应当加强城乡生活污水处理设施建设，推进农村因地制宜建立污水处理系统，并采取城镇污水处理管网向农村延伸的方式，提高城乡生活污水处理能力。
县级以上职责
-/
def check_798d0aa54709_22 : Rule := ⟨.countyUp, "县级以上人民政府环境保护、建设等部门", "加强城乡生活污水处理设施建设，推进农村因地制宜建立污水处理系统，并采取城镇污水处理管网向农村延伸的方式，提高城乡生活污水处理能力", false⟩
theorem rule_798d0aa54709_22 (xs : List Entry) :
    review check_798d0aa54709_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_798d0aa54709_22 x :=
  witness _ _
example : tests check_798d0aa54709_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第三十九条（节选）　县级以上人民政府财政、审计、卫生等部门应当依法加强对资金使用情况的监督管理和绩效评价，保证资金使用效益。
县级以上职责
-/
def check_798d0aa54709_39 : Rule := ⟨.countyUp, "县级以上人民政府财政、审计、卫生等部门", "依法加强对资金使用情况的监督管理和绩效评价，保证资金使用效益", false⟩
theorem rule_798d0aa54709_39 (xs : List Entry) :
    review check_798d0aa54709_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_798d0aa54709_39 x :=
  witness _ _
example : tests check_798d0aa54709_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第六条（节选）　村（居）民委员会应当协助做好生态环境保护工作。
村居委员会职责
-/
def check_2f965052cd82_6 : Rule := ⟨.committees, "村（居）民委员会", "协助做好生态环境保护工作", false⟩
theorem rule_2f965052cd82_6 (xs : List Entry) :
    review check_2f965052cd82_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2f965052cd82_6 x :=
  witness _ _
example : tests check_2f965052cd82_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第四十三条（节选）　县级以上人民政府和有关部门应当合理利用洁净水源、清洁空气、适宜气候等自然条件，发展高效、清洁、低碳、循环的绿色产业，推动生态优势转化为产业优势。
县级以上职责
-/
def check_2f965052cd82_43 : Rule := ⟨.countyUp, "县级以上人民政府和有关部门", "合理利用洁净水源、清洁空气、适宜气候等自然条件，发展高效、清洁、低碳、循环的绿色产业，推动生态优势转化为产业优势", false⟩
theorem rule_2f965052cd82_43 (xs : List Entry) :
    review check_2f965052cd82_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2f965052cd82_43 x :=
  witness _ _
example : tests check_2f965052cd82_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第二十条（节选）　各级人民政府和有关部门应当采取措施推广应用可循环、易回收、可降解的替代产品。
各级职责
-/
def check_8356279fe0f8_20 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "采取措施推广应用可循环、易回收、可降解的替代产品", false⟩
theorem rule_8356279fe0f8_20 (xs : List Entry) :
    review check_8356279fe0f8_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8356279fe0f8_20 x :=
  witness _ _
example : tests check_8356279fe0f8_20 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第二十四条（节选）　县级以上人民政府应当制定再生资源回收利用专项扶持政策，推进生活垃圾中低值可回收物的回收利用。
县级以上职责
-/
def check_8356279fe0f8_24 : Rule := ⟨.countyUp, "县级以上人民政府", "制定再生资源回收利用专项扶持政策，推进生活垃圾中低值可回收物的回收利用", false⟩
theorem rule_8356279fe0f8_24 (xs : List Entry) :
    review check_8356279fe0f8_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8356279fe0f8_24 x :=
  witness _ _
example : tests check_8356279fe0f8_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第三十七条（节选）　乡镇人民政府、街道办事处应当根据当地实际，设立大件垃圾存放、中转或者分拣场所。
乡镇和街道职责
-/
def check_8356279fe0f8_37 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据当地实际，设立大件垃圾存放、中转或者分拣场所", false⟩
theorem rule_8356279fe0f8_37 (xs : List Entry) :
    review check_8356279fe0f8_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8356279fe0f8_37 x :=
  witness _ _
example : tests check_8356279fe0f8_37 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第六十四条（节选）　任何单位和个人不得破坏或者擅自移动保护标志和安全警示标志。
普遍禁止
-/
def check_db3c70e51283_64 : Rule := ⟨.publicActors, "任何单位和个人", "破坏或者擅自移动保护标志和安全警示标志", true⟩
theorem rule_db3c70e51283_64 (xs : List Entry) :
    review check_db3c70e51283_64 xs = .conflict ↔ ∃ x ∈ xs, contrary check_db3c70e51283_64 x :=
  witness _ _
example : tests check_db3c70e51283_64 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第五条（节选）　县级以上人民政府其他有关部门应当按照规定职责共同做好管道建设和保护的相关监督管理工作。
县级以上职责
-/
def check_2076f8be197a_5 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照规定职责共同做好管道建设和保护的相关监督管理工作", false⟩
theorem rule_2076f8be197a_5 (xs : List Entry) :
    review check_2076f8be197a_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2076f8be197a_5 x :=
  witness _ _
example : tests check_2076f8be197a_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第七条（节选）　县级以上人民政府有关部门应当按照各自职责，协助地质矿产主管部门做好矿产资源勘查、开发利用和保护的管理、监督工作。
县级以上职责
-/
def check_92bb65534183_7 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "按照各自职责，协助地质矿产主管部门做好矿产资源勘查、开发利用和保护的管理、监督工作", false⟩
theorem rule_92bb65534183_7 (xs : List Entry) :
    review check_92bb65534183_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_92bb65534183_7 x :=
  witness _ _
example : tests check_92bb65534183_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第五条（节选）　各级人民政府应当将社会养老服务事业所需经费列入本级财政预算,建立与社会养老服务发展需求相适应的财政投入增长机制，逐步增加对社会养老服务的投入。
各级职责
-/
def check_cc537830a43c_5 : Rule := ⟨.localLevels, "各级人民政府", "将社会养老服务事业所需经费列入本级财政预算,建立与社会养老服务发展需求相适应的财政投入增长机制，逐步增加对社会养老服务的投入", false⟩
theorem rule_cc537830a43c_5 (xs : List Entry) :
    review check_cc537830a43c_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc537830a43c_5 x :=
  witness _ _
example : tests check_cc537830a43c_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第六条（节选）　县级以上人民政府其他有关部门应当按照职责分工，做好相关社会养老服务工作。
县级以上职责
-/
def check_cc537830a43c_6 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照职责分工，做好相关社会养老服务工作", false⟩
theorem rule_cc537830a43c_6 (xs : List Entry) :
    review check_cc537830a43c_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc537830a43c_6 x :=
  witness _ _
example : tests check_cc537830a43c_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第十三条（节选）　村民委员会、居民委员会应当将社区居家养老服务照料中心与社区文化、体育、教育等公共服务设施的功能相衔接，组织开展适合老年人的群众性文化、体育、娱乐等活动，丰富老年人的精神文化生活。
村居委员会职责
-/
def check_cc537830a43c_13 : Rule := ⟨.committees, "村民委员会、居民委员会", "将社区居家养老服务照料中心与社区文化、体育、教育等公共服务设施的功能相衔接，组织开展适合老年人的群众性文化、体育、娱乐等活动，丰富老年人的精神文化生活", false⟩
theorem rule_cc537830a43c_13 (xs : List Entry) :
    review check_cc537830a43c_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc537830a43c_13 x :=
  witness _ _
example : tests check_cc537830a43c_13 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第四条（节选）　县级以上人民政府应当将社会救助纳入国民经济和社会发展规划，建立健全政府领导、民政部门牵头、有关部门配合、社会力量参与的社会救助工作协调机制，统筹各项社会救助政策和标准，推进社会救助制度城乡一体化。
县级以上职责
-/
def check_f99aa438d81a_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将社会救助纳入国民经济和社会发展规划，建立健全政府领导、民政部门牵头、有关部门配合、社会力量参与的社会救助工作协调机制，统筹各项社会救助政策和标准，推进社会救助制度城乡一体化", false⟩
theorem rule_f99aa438d81a_4 (xs : List Entry) :
    review check_f99aa438d81a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f99aa438d81a_4 x :=
  witness _ _
example : tests check_f99aa438d81a_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当明确社会救助经办机构，落实经办人员，在便民服务场所设置社会救助统一受理窗口，具体承办有关社会救助的申请受理、调查审核等事项。
乡镇和街道职责
-/
def check_f99aa438d81a_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确社会救助经办机构，落实经办人员，在便民服务场所设置社会救助统一受理窗口，具体承办有关社会救助的申请受理、调查审核等事项", false⟩
theorem rule_f99aa438d81a_6 (xs : List Entry) :
    review check_f99aa438d81a_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f99aa438d81a_6 x :=
  witness _ _
example : tests check_f99aa438d81a_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第四十四条（节选）　县级以上人民政府应当制定并公布社会救助政府购买服务目录，建立社会救助项目社会化运作的评估、考核、退出机制。
县级以上职责
-/
def check_f99aa438d81a_44 : Rule := ⟨.countyUp, "县级以上人民政府", "制定并公布社会救助政府购买服务目录，建立社会救助项目社会化运作的评估、考核、退出机制", false⟩
theorem rule_f99aa438d81a_44 (xs : List Entry) :
    review check_f99aa438d81a_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f99aa438d81a_44 x :=
  witness _ _
example : tests check_f99aa438d81a_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第五十四条（节选）　乡镇人民政府、街道办事处应当建立主动发现、及时救助机制，了解掌握本行政区域居民的生活困难情况，组织人员定期对社会救助对象进行入户调查和关怀访问，宣传救助政策，开展救助活动。
乡镇和街道职责
-/
def check_f99aa438d81a_54 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立主动发现、及时救助机制，了解掌握本行政区域居民的生活困难情况，组织人员定期对社会救助对象进行入户调查和关怀访问，宣传救助政策，开展救助活动", false⟩
theorem rule_f99aa438d81a_54 (xs : List Entry) :
    review check_f99aa438d81a_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f99aa438d81a_54 x :=
  witness _ _
example : tests check_f99aa438d81a_54 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第四十五条（节选）　乡镇人民政府、街道办事处应当按照国家和省有关规定，结合当地工作实际，制定吸毒人员管理与服务工作计划，配备禁毒社会工作者等专职人员，落实管理与服务措施。
乡镇和街道职责
-/
def check_45cded9256a2_45 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照国家和省有关规定，结合当地工作实际，制定吸毒人员管理与服务工作计划，配备禁毒社会工作者等专职人员，落实管理与服务措施", false⟩
theorem rule_45cded9256a2_45 (xs : List Entry) :
    review check_45cded9256a2_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_45cded9256a2_45 x :=
  witness _ _
example : tests check_45cded9256a2_45 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第三十条（节选）　县级以上人民政府有关部门应当结合各专业领域宣传日、纪念日和事故灾难、公共卫生、自然灾害等突发事件，开展主题科普活动。
县级以上职责
-/
def check_3d9c7892e2ec_30 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "结合各专业领域宣传日、纪念日和事故灾难、公共卫生、自然灾害等突发事件，开展主题科普活动", false⟩
theorem rule_3d9c7892e2ec_30 (xs : List Entry) :
    review check_3d9c7892e2ec_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3d9c7892e2ec_30 x :=
  witness _ _
example : tests check_3d9c7892e2ec_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第九条（节选）　县级以上人民政府应当结合当地实际，按照战略协同、高地共建、开放共赢、成果共享原则，与长三角区域共建高水平创新高地和重大科技基础设施集群，推动科技政策衔接联动、科技资源开放共享、科技成果普惠共享。
县级以上职责
-/
def check_84498656d85e_9 : Rule := ⟨.countyUp, "县级以上人民政府", "结合当地实际，按照战略协同、高地共建、开放共赢、成果共享原则，与长三角区域共建高水平创新高地和重大科技基础设施集群，推动科技政策衔接联动、科技资源开放共享、科技成果普惠共享", false⟩
theorem rule_84498656d85e_9 (xs : List Entry) :
    review check_84498656d85e_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_84498656d85e_9 x :=
  witness _ _
example : tests check_84498656d85e_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当按照职责做好保护耕地和促进粮食生产等粮食安全保障相关工作。
乡镇和街道职责
-/
def check_eb63b04da706_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照职责做好保护耕地和促进粮食生产等粮食安全保障相关工作", false⟩
theorem rule_eb63b04da706_5 (xs : List Entry) :
    review check_eb63b04da706_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eb63b04da706_5 x :=
  witness _ _
example : tests check_eb63b04da706_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第十五条（节选）　县级以上人民政府粮食行政主管部门应当会同财政等部门，制定推动粮食产销合作和对外合作等措施。
县级以上职责
-/
def check_eb63b04da706_15 : Rule := ⟨.countyUp, "县级以上人民政府粮食行政主管部门", "会同财政等部门，制定推动粮食产销合作和对外合作等措施", false⟩
theorem rule_eb63b04da706_15 (xs : List Entry) :
    review check_eb63b04da706_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eb63b04da706_15 x :=
  witness _ _
example : tests check_eb63b04da706_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01fd8a530724
原文节选
第十五条（节选）　县级以上人民政府卫生健康行政部门应当加强对心理咨询机构提供心理咨询服务的业务指导和监督检查，规范心理咨询机构服务活动，并指导心理咨询行业组织开展行业自律工作。
县级以上职责
-/
def check_66259d4643ca_15 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康行政部门", "加强对心理咨询机构提供心理咨询服务的业务指导和监督检查，规范心理咨询机构服务活动，并指导心理咨询行业组织开展行业自律工作", false⟩
theorem rule_66259d4643ca_15 (xs : List Entry) :
    review check_66259d4643ca_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_66259d4643ca_15 x :=
  witness _ _
example : tests check_66259d4643ca_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01fd8a530724
原文节选
第十六条（节选）　乡（镇）人民政府、街道办事处应当按照国家和省有关规定，做好疑似精神障碍患者日常发现工作，为其就诊或者接受心理健康辅导、心理咨询等提供帮助。
乡镇和街道职责
-/
def check_66259d4643ca_16 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照国家和省有关规定，做好疑似精神障碍患者日常发现工作，为其就诊或者接受心理健康辅导、心理咨询等提供帮助", false⟩
theorem rule_66259d4643ca_16 (xs : List Entry) :
    review check_66259d4643ca_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_66259d4643ca_16 x :=
  witness _ _
example : tests check_66259d4643ca_16 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01fd8a530724
原文节选
第二十八条（节选）　县级以上人民政府及其有关部门、精神卫生医疗机构和康复机构应当采取措施，加强对精神卫生工作人员的职业保护和专业培训，保障并改善工作条件，落实津贴制度。
县级以上职责
-/
def check_66259d4643ca_28 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门、精神卫生医疗机构和康复机构", "采取措施，加强对精神卫生工作人员的职业保护和专业培训，保障并改善工作条件，落实津贴制度", false⟩
theorem rule_66259d4643ca_28 (xs : List Entry) :
    review check_66259d4643ca_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_66259d4643ca_28 x :=
  witness _ _
example : tests check_66259d4643ca_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第十九条（节选）　各级人民政府及有关部门应当采取措施，支持红十字应急救护培训、生命教育等工作与社区教育、老年教育、职业教育、技能培训等融合开展、协同推进。
各级职责
-/
def check_2f95ac4c9517_19 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "采取措施，支持红十字应急救护培训、生命教育等工作与社区教育、老年教育、职业教育、技能培训等融合开展、协同推进", false⟩
theorem rule_2f95ac4c9517_19 (xs : List Entry) :
    review check_2f95ac4c9517_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2f95ac4c9517_19 x :=
  witness _ _
example : tests check_2f95ac4c9517_19 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第二十三条（节选）　任何组织或者个人不得私分、挪用、截留、侵占或者以其他任何方式侵害红十字会的财产。
普遍禁止
-/
def check_2f95ac4c9517_23 : Rule := ⟨.publicActors, "任何组织或者个人", "私分、挪用、截留、侵占或者以其他任何方式侵害红十字会的财产", true⟩
theorem rule_2f95ac4c9517_23 (xs : List Entry) :
    review check_2f95ac4c9517_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2f95ac4c9517_23 x :=
  witness _ _
example : tests check_2f95ac4c9517_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第二十五条（节选）　县级以上人民政府及其有关部门应当予以支持。
县级以上职责
-/
def check_2f95ac4c9517_25 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "予以支持", false⟩
theorem rule_2f95ac4c9517_25 (xs : List Entry) :
    review check_2f95ac4c9517_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2f95ac4c9517_25 x :=
  witness _ _
example : tests check_2f95ac4c9517_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第三十四条（节选）　县级以上人民政府及其有关部门应当在数据交互等方面，支持省红十字数字化应用系统建设。
县级以上职责
-/
def check_2f95ac4c9517_34 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "在数据交互等方面，支持省红十字数字化应用系统建设", false⟩
theorem rule_2f95ac4c9517_34 (xs : List Entry) :
    review check_2f95ac4c9517_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2f95ac4c9517_34 x :=
  witness _ _
example : tests check_2f95ac4c9517_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第十六条（节选）　任何单位和个人不得擅自移动、涂污、拆除、损毁红色资源保护标志和纪念标志。
普遍禁止
-/
def check_a0a93f3d2fce_16 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、涂污、拆除、损毁红色资源保护标志和纪念标志", true⟩
theorem rule_a0a93f3d2fce_16 (xs : List Entry) :
    review check_a0a93f3d2fce_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0a93f3d2fce_16 x :=
  witness _ _
example : tests check_a0a93f3d2fce_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第三十八条（节选）　各级人民政府及有关部门应当组织开展形式多样的群众性主题宣传教育活动，运用报告会、座谈会、知识竞赛、主题宣讲、读书活动等形式讲好红色故事，引导公众参与红色资源传承弘扬。
各级职责
-/
def check_a0a93f3d2fce_38 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "组织开展形式多样的群众性主题宣传教育活动，运用报告会、座谈会、知识竞赛、主题宣讲、读书活动等形式讲好红色故事，引导公众参与红色资源传承弘扬", false⟩
theorem rule_a0a93f3d2fce_38 (xs : List Entry) :
    review check_a0a93f3d2fce_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0a93f3d2fce_38 x :=
  witness _ _
example : tests check_a0a93f3d2fce_38 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127
原文节选
第三十三条（节选）　任何组织和个人不得阻挠、妨碍行政执法人员依法执行公务。
普遍禁止
-/
def check_b411474446e1_33 : Rule := ⟨.publicActors, "任何组织和个人", "阻挠、妨碍行政执法人员依法执行公务", true⟩
theorem rule_b411474446e1_33 (xs : List Entry) :
    review check_b411474446e1_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b411474446e1_33 x :=
  witness _ _
example : tests check_b411474446e1_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第二十六条（节选）　县级以上人民政府有关部门应当按照职责采取措施，推动企业将绿色低碳理念融入供应链全过程，支持供应链主导企业协同上下游企业构建绿色供应链管理体系。
县级以上职责
-/
def check_d7b78ac9e847_26 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "按照职责采取措施，推动企业将绿色低碳理念融入供应链全过程，支持供应链主导企业协同上下游企业构建绿色供应链管理体系", false⟩
theorem rule_d7b78ac9e847_26 (xs : List Entry) :
    review check_d7b78ac9e847_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d7b78ac9e847_26 x :=
  witness _ _
example : tests check_d7b78ac9e847_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第三十一条（节选）　县级以上人民政府应当支持大宗固体废弃物综合利用示范基地、工业资源综合利用基地等发展，推动生活垃圾分类网点与废旧物资回收网点融合，培育资源循环利用产业。
县级以上职责
-/
def check_d7b78ac9e847_31 : Rule := ⟨.countyUp, "县级以上人民政府", "支持大宗固体废弃物综合利用示范基地、工业资源综合利用基地等发展，推动生活垃圾分类网点与废旧物资回收网点融合，培育资源循环利用产业", false⟩
theorem rule_d7b78ac9e847_31 (xs : List Entry) :
    review check_d7b78ac9e847_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d7b78ac9e847_31 x :=
  witness _ _
example : tests check_d7b78ac9e847_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第二十五条（节选）　县级以上人民政府应当推动既有民用建筑按照绿色建筑标准进行改造，编制改造计划，并组织实施。
县级以上职责
-/
def check_1084ab218d70_25 : Rule := ⟨.countyUp, "县级以上人民政府", "推动既有民用建筑按照绿色建筑标准进行改造，编制改造计划，并组织实施", false⟩
theorem rule_1084ab218d70_25 (xs : List Entry) :
    review check_1084ab218d70_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1084ab218d70_25 x :=
  witness _ _
example : tests check_1084ab218d70_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第三十七条（节选）　县级以上人民政府科技主管部门应当将绿色建筑关键技术列入科技研发的重点领域，促进绿色建筑科技成果转化，支持绿色建筑公共技术服务平台和研发机构建设。
县级以上职责
-/
def check_1084ab218d70_37 : Rule := ⟨.countyUp, "县级以上人民政府科技主管部门", "将绿色建筑关键技术列入科技研发的重点领域，促进绿色建筑科技成果转化，支持绿色建筑公共技术服务平台和研发机构建设", false⟩
theorem rule_1084ab218d70_37 (xs : List Entry) :
    review check_1084ab218d70_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1084ab218d70_37 x :=
  witness _ _
example : tests check_1084ab218d70_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第四十二条（节选）　县级以上人民政府城乡建设主管部门应当建立绿色建筑技术服务质量监管制度。
县级以上职责
-/
def check_1084ab218d70_42 : Rule := ⟨.countyUp, "县级以上人民政府城乡建设主管部门", "建立绿色建筑技术服务质量监管制度", false⟩
theorem rule_1084ab218d70_42 (xs : List Entry) :
    review check_1084ab218d70_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1084ab218d70_42 x :=
  witness _ _
example : tests check_1084ab218d70_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第三条（节选）　县级以上人民政府应当保障航道建设、养护的资金投入。
县级以上职责
-/
def check_ca370df2a79b_3 : Rule := ⟨.countyUp, "县级以上人民政府", "保障航道建设、养护的资金投入", false⟩
theorem rule_ca370df2a79b_3 (xs : List Entry) :
    review check_ca370df2a79b_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ca370df2a79b_3 x :=
  witness _ _
example : tests check_ca370df2a79b_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第九条（节选）　任何单位和个人不得擅自修改航道规划。
普遍禁止
-/
def check_ca370df2a79b_9 : Rule := ⟨.publicActors, "任何单位和个人", "擅自修改航道规划", true⟩
theorem rule_ca370df2a79b_9 (xs : List Entry) :
    review check_ca370df2a79b_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ca370df2a79b_9 x :=
  witness _ _
example : tests check_ca370df2a79b_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第十四条（节选）　乡镇人民政府、街道办事处应当加强对城乡居民和外来人员的艾滋病防治知识宣传教育。
乡镇和街道职责
-/
def check_c27d52a2c860_14 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强对城乡居民和外来人员的艾滋病防治知识宣传教育", false⟩
theorem rule_c27d52a2c860_14 (xs : List Entry) :
    review check_c27d52a2c860_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c27d52a2c860_14 x :=
  witness _ _
example : tests check_c27d52a2c860_14 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第十九条（节选）　县级以上人民政府卫生健康主管部门应当向社会公布免费提供艾滋病咨询、检测服务的医疗卫生机构的地址及联系方式。
县级以上职责
-/
def check_c27d52a2c860_19 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康主管部门", "向社会公布免费提供艾滋病咨询、检测服务的医疗卫生机构的地址及联系方式", false⟩
theorem rule_c27d52a2c860_19 (xs : List Entry) :
    review check_c27d52a2c860_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c27d52a2c860_19 x :=
  witness _ _
example : tests check_c27d52a2c860_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文节选
第四条（节选）　县级以上人民政府其他有关部门应当按照各自职责，做好蚕种管理的相关工作。
县级以上职责
-/
def check_ea62e8493e30_4 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，做好蚕种管理的相关工作", false⟩
theorem rule_ea62e8493e30_4 (xs : List Entry) :
    review check_ea62e8493e30_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ea62e8493e30_4 x :=
  witness _ _
example : tests check_ea62e8493e30_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文节选
第七条（节选）　县级以上人民政府农业农村、科技主管部门应当组织有关单位开展蚕品种选育、改良工作。
县级以上职责
-/
def check_ea62e8493e30_7 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、科技主管部门", "组织有关单位开展蚕品种选育、改良工作", false⟩
theorem rule_ea62e8493e30_7 (xs : List Entry) :
    review check_ea62e8493e30_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ea62e8493e30_7 x :=
  witness _ _
example : tests check_ea62e8493e30_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第三十六条（节选）　任何单位和个人不得拒绝、阻碍计量主管部门依法进行的计量监督检查。
普遍禁止
-/
def check_1bc26374fed5_36 : Rule := ⟨.publicActors, "任何单位和个人", "拒绝、阻碍计量主管部门依法进行的计量监督检查", true⟩
theorem rule_1bc26374fed5_36 (xs : List Entry) :
    review check_1bc26374fed5_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1bc26374fed5_36 x :=
  witness _ _
example : tests check_1bc26374fed5_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第五条（节选）　县级以上人民政府其他有关部门应当按照各自职责做好道路运输管理的相关工作。
县级以上职责
-/
def check_d5b278273081_5 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责做好道路运输管理的相关工作", false⟩
theorem rule_d5b278273081_5 (xs : List Entry) :
    review check_d5b278273081_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d5b278273081_5 x :=
  witness _ _
example : tests check_d5b278273081_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第二十五条（节选）　任何单位和个人不得向巡游出租车驾驶人员收取候客停车费或者变相收取其他费用。
普遍禁止
-/
def check_d5b278273081_25 : Rule := ⟨.publicActors, "任何单位和个人", "向巡游出租车驾驶人员收取候客停车费或者变相收取其他费用", true⟩
theorem rule_d5b278273081_25 (xs : List Entry) :
    review check_d5b278273081_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d5b278273081_25 x :=
  witness _ _
example : tests check_d5b278273081_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第三十五条（节选）　任何单位和个人不得伪造、涂改、转让、租借经营许可证、车辆营运证、客运标志牌或者使用伪造、涂改、转让、租借的经营许可证、车辆营运证、客运标志牌。
普遍禁止
-/
def check_d5b278273081_35 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、涂改、转让、租借经营许可证、车辆营运证、客运标志牌或者使用伪造、涂改、转让、租借的经营许可证、车辆营运证、客运标志牌", true⟩
theorem rule_d5b278273081_35 (xs : List Entry) :
    review check_d5b278273081_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d5b278273081_35 x :=
  witness _ _
example : tests check_d5b278273081_35 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省钱塘江管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893ce83809f9
原文节选
第六条（节选）　县级以上人民政府其他有关部门应当按照各自职责，做好钱塘江河道管理的相关工作。
县级以上职责
-/
def check_8361e885f9b8_6 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，做好钱塘江河道管理的相关工作", false⟩
theorem rule_8361e885f9b8_6 (xs : List Entry) :
    review check_8361e885f9b8_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8361e885f9b8_6 x :=
  witness _ _
example : tests check_8361e885f9b8_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省钱塘江管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893ce83809f9
原文节选
第十六条（节选）　县级以上人民政府应当加强对本行政区域内钱塘江河道采砂管理工作的领导，建立健全河道采砂管理协调机制，及时处理河道采砂管理中的重大问题。
县级以上职责
-/
def check_8361e885f9b8_16 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对本行政区域内钱塘江河道采砂管理工作的领导，建立健全河道采砂管理协调机制，及时处理河道采砂管理中的重大问题", false⟩
theorem rule_8361e885f9b8_16 (xs : List Entry) :
    review check_8361e885f9b8_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8361e885f9b8_16 x :=
  witness _ _
example : tests check_8361e885f9b8_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8
原文节选
第二十五条（节选）　县级以上人民政府教育主管部门应当将防震减灾知识纳入中小学生公共安全教育内容。
县级以上职责
-/
def check_3c5f1e60fb23_25 : Rule := ⟨.countyUp, "县级以上人民政府教育主管部门", "将防震减灾知识纳入中小学生公共安全教育内容", false⟩
theorem rule_3c5f1e60fb23_25 (xs : List Entry) :
    review check_3c5f1e60fb23_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3c5f1e60fb23_25 x :=
  witness _ _
example : tests check_3c5f1e60fb23_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8
原文节选
第二十七条（节选）　县级以上人民政府应急管理主管部门应当督促、指导有关部门和单位依法制定、适时修订地震应急预案。
县级以上职责
-/
def check_3c5f1e60fb23_27 : Rule := ⟨.countyUp, "县级以上人民政府应急管理主管部门", "督促、指导有关部门和单位依法制定、适时修订地震应急预案", false⟩
theorem rule_3c5f1e60fb23_27 (xs : List Entry) :
    review check_3c5f1e60fb23_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3c5f1e60fb23_27 x :=
  witness _ _
example : tests check_3c5f1e60fb23_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第二十九条（节选）　乡镇人民政府、街道办事处应当组织对村（居）民委员会成员、基层网格员等进行急救培训。
乡镇和街道职责
-/
def check_eadb481e1c82_29 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织对村（居）民委员会成员、基层网格员等进行急救培训", false⟩
theorem rule_eadb481e1c82_29 (xs : List Entry) :
    review check_eadb481e1c82_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eadb481e1c82_29 x :=
  witness _ _
example : tests check_eadb481e1c82_29 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f46d3519
原文节选
第八条（节选）　乡（镇）人民政府、街道办事处应当做好辖区内家庭暴力的预防、调解、制止和对受害人的救助工作。
乡镇和街道职责
-/
def check_87c4c658a4ee_8 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好辖区内家庭暴力的预防、调解、制止和对受害人的救助工作", false⟩
theorem rule_87c4c658a4ee_8 (xs : List Entry) :
    review check_87c4c658a4ee_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87c4c658a4ee_8 x :=
  witness _ _
example : tests check_87c4c658a4ee_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f46d3519
原文节选
第十条（节选）　村（居）民委员会应当做好辖区内的预防和制止家庭暴力工作，开展文明家庭创建活动，宣传家庭暴力防范和自我保护的知识。
村居委员会职责
-/
def check_87c4c658a4ee_10 : Rule := ⟨.committees, "村（居）民委员会", "做好辖区内的预防和制止家庭暴力工作，开展文明家庭创建活动，宣传家庭暴力防范和自我保护的知识", false⟩
theorem rule_87c4c658a4ee_10 (xs : List Entry) :
    review check_87c4c658a4ee_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87c4c658a4ee_10 x :=
  witness _ _
example : tests check_87c4c658a4ee_10 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第四十二条（节选）　县级以上人民政府特种设备安全监督管理部门应当依法加强对风景名胜区内索道、缆车等特种设备的安全监察。
县级以上职责
-/
def check_5e3d94522811_42 : Rule := ⟨.countyUp, "县级以上人民政府特种设备安全监督管理部门", "依法加强对风景名胜区内索道、缆车等特种设备的安全监察", false⟩
theorem rule_5e3d94522811_42 (xs : List Entry) :
    review check_5e3d94522811_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5e3d94522811_42 x :=
  witness _ _
example : tests check_5e3d94522811_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省食品安全数字化追溯规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21
原文节选
第八条（节选）　县级以上人民政府市场监督管理、农业农村（渔业）等部门应当对生产经营者进行系统对接给予技术指导。
县级以上职责
-/
def check_d3d79a263e8a_8 : Rule := ⟨.countyUp, "县级以上人民政府市场监督管理、农业农村（渔业）等部门", "对生产经营者进行系统对接给予技术指导", false⟩
theorem rule_d3d79a263e8a_8 (xs : List Entry) :
    review check_d3d79a263e8a_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d3d79a263e8a_8 x :=
  witness _ _
example : tests check_d3d79a263e8a_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省食品安全数字化追溯规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21
原文节选
第二十二条（节选）　县级以上人民政府市场监督管理、农业农村（渔业）、林业等部门应当采取必要措施保护食品和食用农产品生产经营者录入的数据安全，根据数据分类分级保护的要求设定其工作人员日常监督检查工作中的数据查阅权限，并以电子形式保留查阅痕迹。
县级以上职责
-/
def check_d3d79a263e8a_22 : Rule := ⟨.countyUp, "县级以上人民政府市场监督管理、农业农村（渔业）、林业等部门", "采取必要措施保护食品和食用农产品生产经营者录入的数据安全，根据数据分类分级保护的要求设定其工作人员日常监督检查工作中的数据查阅权限，并以电子形式保留查阅痕迹", false⟩
theorem rule_d3d79a263e8a_22 (xs : List Entry) :
    review check_d3d79a263e8a_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d3d79a263e8a_22 x :=
  witness _ _
example : tests check_d3d79a263e8a_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文节选
第四条（节选）　县级以上人民政府其他有关部门应当按照各自职责做好饮用水水源保护相关工作。
县级以上职责
-/
def check_438db5583ffe_4 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责做好饮用水水源保护相关工作", false⟩
theorem rule_438db5583ffe_4 (xs : List Entry) :
    review check_438db5583ffe_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_438db5583ffe_4 x :=
  witness _ _
example : tests check_438db5583ffe_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当依法做好本行政区域内的饮用水水源保护工作，配合有关主管部门做好饮用水水源保护的有关工作。
乡镇和街道职责
-/
def check_438db5583ffe_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依法做好本行政区域内的饮用水水源保护工作，配合有关主管部门做好饮用水水源保护的有关工作", false⟩
theorem rule_438db5583ffe_5 (xs : List Entry) :
    review check_438db5583ffe_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_438db5583ffe_5 x :=
  witness _ _
example : tests check_438db5583ffe_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文节选
第七条（节选）　县级以上人民政府及生态环境主管部门应当建立健全饮用水水源保护举报奖励制度，保护举报人的合法权益。
县级以上职责
-/
def check_438db5583ffe_7 : Rule := ⟨.countyUp, "县级以上人民政府及生态环境主管部门", "建立健全饮用水水源保护举报奖励制度，保护举报人的合法权益", false⟩
theorem rule_438db5583ffe_7 (xs : List Entry) :
    review check_438db5583ffe_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_438db5583ffe_7 x :=
  witness _ _
example : tests check_438db5583ffe_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文节选
第十三条（节选）　县级以上人民政府应当根据区域发展规划，将水质良好、水量稳定的大中型水库、重要河道、湖泊作为预留饮用水水源地。
县级以上职责
-/
def check_438db5583ffe_13 : Rule := ⟨.countyUp, "县级以上人民政府", "根据区域发展规划，将水质良好、水量稳定的大中型水库、重要河道、湖泊作为预留饮用水水源地", false⟩
theorem rule_438db5583ffe_13 (xs : List Entry) :
    review check_438db5583ffe_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_438db5583ffe_13 x :=
  witness _ _
example : tests check_438db5583ffe_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省高新技术促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4
原文节选
第四条（节选）　县级以上人民政府应当鼓励、引导和支持企业加强高新技术的研究开发、成果转化和产业化，提高企业的自主创新能力。
县级以上职责
-/
def check_1eb9bd6134b5_4 : Rule := ⟨.countyUp, "县级以上人民政府", "鼓励、引导和支持企业加强高新技术的研究开发、成果转化和产业化，提高企业的自主创新能力", false⟩
theorem rule_1eb9bd6134b5_4 (xs : List Entry) :
    review check_1eb9bd6134b5_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1eb9bd6134b5_4 x :=
  witness _ _
example : tests check_1eb9bd6134b5_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省高新技术促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4
原文节选
第六条（节选）　县级以上人民政府科技、发展改革、经济和信息化、财政、税务、市场监督管理等部门应当按照各自职责，做好高新技术及其产业发展的相关工作。
县级以上职责
-/
def check_1eb9bd6134b5_6 : Rule := ⟨.countyUp, "县级以上人民政府科技、发展改革、经济和信息化、财政、税务、市场监督管理等部门", "按照各自职责，做好高新技术及其产业发展的相关工作", false⟩
theorem rule_1eb9bd6134b5_6 (xs : List Entry) :
    review check_1eb9bd6134b5_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1eb9bd6134b5_6 x :=
  witness _ _
example : tests check_1eb9bd6134b5_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省高新技术促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4
原文节选
第十五条（节选）　县级以上人民政府应当建立和完善信用担保机构的风险补偿机制，鼓励信用担保机构加大对高新技术企业的融资担保力度。
县级以上职责
-/
def check_1eb9bd6134b5_15 : Rule := ⟨.countyUp, "县级以上人民政府", "建立和完善信用担保机构的风险补偿机制，鼓励信用担保机构加大对高新技术企业的融资担保力度", false⟩
theorem rule_1eb9bd6134b5_15 (xs : List Entry) :
    review check_1eb9bd6134b5_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1eb9bd6134b5_15 x :=
  witness _ _
example : tests check_1eb9bd6134b5_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第六条（节选）　县级以上人民政府应当向本级人民代表大会或者其常务委员会报告本行政区域示范区建设工作情况。
县级以上职责
-/
def check_968e59c30dc9_6 : Rule := ⟨.countyUp, "县级以上人民政府", "向本级人民代表大会或者其常务委员会报告本行政区域示范区建设工作情况", false⟩
theorem rule_968e59c30dc9_6 (xs : List Entry) :
    review check_968e59c30dc9_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_968e59c30dc9_6 x :=
  witness _ _
example : tests check_968e59c30dc9_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第十一条（节选）　县级以上人民政府及有关部门应当培育和发展临港先进制造、现代港航物流服务、海洋生物医药、海洋清洁能源等产业，推进海洋经济高质量发展。
县级以上职责
-/
def check_968e59c30dc9_11 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "培育和发展临港先进制造、现代港航物流服务、海洋生物医药、海洋清洁能源等产业，推进海洋经济高质量发展", false⟩
theorem rule_968e59c30dc9_11 (xs : List Entry) :
    review check_968e59c30dc9_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_968e59c30dc9_11 x :=
  witness _ _
example : tests check_968e59c30dc9_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第二十七条（节选）　县级以上人民政府应当推动建立和完善为农民和农业经营主体融资提供担保的政策性融资担保体系，建立健全风险补偿和政府性融资担保公司的资本持续补充机制，鼓励融资担保公司与银行业金融机构建立合作和担保责任风险分担机制。
县级以上职责
-/
def check_968e59c30dc9_27 : Rule := ⟨.countyUp, "县级以上人民政府", "推动建立和完善为农民和农业经营主体融资提供担保的政策性融资担保体系，建立健全风险补偿和政府性融资担保公司的资本持续补充机制，鼓励融资担保公司与银行业金融机构建立合作和担保责任风险分担机制", false⟩
theorem rule_968e59c30dc9_27 (xs : List Entry) :
    review check_968e59c30dc9_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_968e59c30dc9_27 x :=
  witness _ _
example : tests check_968e59c30dc9_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第三十条（节选）　各级人民政府应当建立健全先富带后富、强村帮弱村、企业结村居机制，推进机关、企业事业单位、人民团体、社会组织开展结对帮扶。
各级职责
-/
def check_968e59c30dc9_30 : Rule := ⟨.localLevels, "各级人民政府", "建立健全先富带后富、强村帮弱村、企业结村居机制，推进机关、企业事业单位、人民团体、社会组织开展结对帮扶", false⟩
theorem rule_968e59c30dc9_30 (xs : List Entry) :
    review check_968e59c30dc9_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_968e59c30dc9_30 x :=
  witness _ _
example : tests check_968e59c30dc9_30 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第四十条（节选）　县级以上人民政府应当健全经常居住地提供基本公共服务制度，逐步实现符合条件的非户籍常住人口享受与户籍人口同等基本公共服务。
县级以上职责
-/
def check_968e59c30dc9_40 : Rule := ⟨.countyUp, "县级以上人民政府", "健全经常居住地提供基本公共服务制度，逐步实现符合条件的非户籍常住人口享受与户籍人口同等基本公共服务", false⟩
theorem rule_968e59c30dc9_40 (xs : List Entry) :
    review check_968e59c30dc9_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_968e59c30dc9_40 x :=
  witness _ _
example : tests check_968e59c30dc9_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第六十六条（节选）　各级人民政府和有关单位、人民法院、人民检察院应当建立健全矛盾纠纷多元预防调处化解综合机制，综合运用调解、仲裁、行政裁决、行政复议、诉讼和法律监督等方式，依法及时化解矛盾纠纷。
各级职责
-/
def check_968e59c30dc9_66 : Rule := ⟨.localLevels, "各级人民政府和有关单位、人民法院、人民检察院", "建立健全矛盾纠纷多元预防调处化解综合机制，综合运用调解、仲裁、行政裁决、行政复议、诉讼和法律监督等方式，依法及时化解矛盾纠纷", false⟩
theorem rule_968e59c30dc9_66 (xs : List Entry) :
    review check_968e59c30dc9_66 xs = .conflict ↔ ∃ x ∈ xs, contrary check_968e59c30dc9_66 x :=
  witness _ _
example : tests check_968e59c30dc9_66 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第七十一条（节选）　县级以上人民政府应当围绕示范区建设目标，加强技术技能人才、法治人才、文化人才、经营管理人才以及乡村振兴所需各类人才的引进和培养。
县级以上职责
-/
def check_968e59c30dc9_71 : Rule := ⟨.countyUp, "县级以上人民政府", "围绕示范区建设目标，加强技术技能人才、法治人才、文化人才、经营管理人才以及乡村振兴所需各类人才的引进和培养", false⟩
theorem rule_968e59c30dc9_71 (xs : List Entry) :
    review check_968e59c30dc9_71 xs = .conflict ↔ ∃ x ∈ xs, contrary check_968e59c30dc9_71 x :=
  witness _ _
example : tests check_968e59c30dc9_71 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
