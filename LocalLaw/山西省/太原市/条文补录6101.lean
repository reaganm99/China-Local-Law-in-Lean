import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《太原市企务公开办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d584a5e9b
原文节选
第五条（节选）　企务公开的主要内容：（一）生产经营与改革发展的重大决策，包括长远规划、年度计划、企业经营和财务收支，大宗物资采购、重大基建项目与技术改造项目招投标情况，改革、改制、兼并、破产、出租、拍卖的方案；（二）涉及职工切身利益的有关事宜，包括工资分配、职工奖惩、劳动保护、安全生产、社会保险、生活福利、职称评定、用工裁员、集体劳动合同的签订和履行情况；
列举前两项归类核对
-/
def check_ed16f8c80978_5 : Rule :=
  ⟨"企务公开的主要内容", .member, "生产经营与改革发展的重大决策，包括长远规划、年度计划、企业经营和财务收支，大宗物资采购、重大基建项目与技术改造项目招投标情况，改革、改制、兼并、破产、出租、拍卖的方案", "涉及职工切身利益的有关事宜，包括工资分配、职工奖惩、劳动保护、安全生产、社会保险、生活福利、职称评定、用工裁员、集体劳动合同的签订和履行情况"⟩
theorem rule_ed16f8c80978_5 (e : Evidence) (i : Position) :
    review check_ed16f8c80978_5 e i = .listed ↔
    e.applies check_ed16f8c80978_5 i (words check_ed16f8c80978_5 i) = .yes ∧
    e.fact check_ed16f8c80978_5 i (words check_ed16f8c80978_5 i) = .yes :=
  positive_iff check_ed16f8c80978_5 e i
example : tests check_ed16f8c80978_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第九条（节选）　其主要职责是：（一）依据有关法律、法规和政策，制定和调整住房公积金的具体管理措施，并监督实施；（二）根据国家规定，拟订住房公积金的具体缴存比例，确定单位提高和降低住房公积金缴存比例的条件，确定单位缓缴住房公积金的条件；
列举前两项归类核对
-/
def check_9910a0d76cfa_9 : Rule :=
  ⟨"其主要职责是", .member, "依据有关法律、法规和政策，制定和调整住房公积金的具体管理措施，并监督实施", "根据国家规定，拟订住房公积金的具体缴存比例，确定单位提高和降低住房公积金缴存比例的条件，确定单位缓缴住房公积金的条件"⟩
theorem rule_9910a0d76cfa_9 (e : Evidence) (i : Position) :
    review check_9910a0d76cfa_9 e i = .listed ↔
    e.applies check_9910a0d76cfa_9 i (words check_9910a0d76cfa_9 i) = .yes ∧
    e.fact check_9910a0d76cfa_9 i (words check_9910a0d76cfa_9 i) = .yes :=
  positive_iff check_9910a0d76cfa_9 e i
example : tests check_9910a0d76cfa_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第十一条（节选）　其主要职责是：（一）编制、执行住房公积金的归集、使用计划；（二）负责记载职工住房公积金的缴存、提取、使用等情况；
列举前两项归类核对
-/
def check_9910a0d76cfa_11 : Rule :=
  ⟨"其主要职责是", .member, "编制、执行住房公积金的归集、使用计划", "负责记载职工住房公积金的缴存、提取、使用等情况"⟩
theorem rule_9910a0d76cfa_11 (e : Evidence) (i : Position) :
    review check_9910a0d76cfa_11 e i = .listed ↔
    e.applies check_9910a0d76cfa_11 i (words check_9910a0d76cfa_11 i) = .yes ∧
    e.fact check_9910a0d76cfa_11 i (words check_9910a0d76cfa_11 i) = .yes :=
  positive_iff check_9910a0d76cfa_11 e i
example : tests check_9910a0d76cfa_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第十三条（节选）　历史文化名城保护对象包括下列内容：（一）不可移动文物和地下文物保护区；（二）历史建筑、工业遗产、红色文化遗址；
列举前两项归类核对
-/
def check_0484d56bea63_13 : Rule :=
  ⟨"历史文化名城保护对象包括下列内容", .member, "不可移动文物和地下文物保护区", "历史建筑、工业遗产、红色文化遗址"⟩
theorem rule_0484d56bea63_13 (e : Evidence) (i : Position) :
    review check_0484d56bea63_13 e i = .listed ↔
    e.applies check_0484d56bea63_13 i (words check_0484d56bea63_13 i) = .yes ∧
    e.fact check_0484d56bea63_13 i (words check_0484d56bea63_13 i) = .yes :=
  positive_iff check_0484d56bea63_13 e i
example : tests check_0484d56bea63_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第二十六条（节选）　重点保护区域的保护责任人应当按照保护要求履行以下保护责任：（一）整体保护汾河流域自然地貌和景观，保护汾河及其支脉沿线的古村镇、水利设施等文化遗存、非物质文化遗产以及历史性城镇景观；（二）加强西山和东山各类历史文化遗产保护，坚持山水林田湖草一体推进治理，持续修复西山和东山生态环境，加快完善配套服务设施，彰显文化特色，提升品质和活力；
列举前两项分别核对
-/
def check_0484d56bea63_26 : Rule :=
  ⟨"重点保护区域的保护责任人应当按照保护要求履行以下保护责任", .must, "整体保护汾河流域自然地貌和景观，保护汾河及其支脉沿线的古村镇、水利设施等文化遗存、非物质文化遗产以及历史性城镇景观", "加强西山和东山各类历史文化遗产保护，坚持山水林田湖草一体推进治理，持续修复西山和东山生态环境，加快完善配套服务设施，彰显文化特色，提升品质和活力"⟩
theorem rule_0484d56bea63_26 (e : Evidence) (i : Position) :
    review check_0484d56bea63_26 e i = .fulfilled ↔
    e.applies check_0484d56bea63_26 i (words check_0484d56bea63_26 i) = .yes ∧
    e.fact check_0484d56bea63_26 i (words check_0484d56bea63_26 i) = .yes :=
  positive_iff check_0484d56bea63_26 e i
example : tests check_0484d56bea63_26 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第二十七条（节选）　历史文化名镇、名村、传统村落、历史文化街区和历史文化风貌区的保护责任人应当按照保护要求履行以下保护责任：（一）维持保护范围内的传统格局、街巷肌理、历史风貌、空间尺度和历史环境要素的完整性和原真性；（二）加强各类历史文化遗产的保护修缮，制定年度修缮计划，并按照年度修缮计划开展修缮工作；
列举前两项分别核对
-/
def check_0484d56bea63_27 : Rule :=
  ⟨"历史文化名镇、名村、传统村落、历史文化街区和历史文化风貌区的保护责任人应当按照保护要求履行以下保护责任", .must, "维持保护范围内的传统格局、街巷肌理、历史风貌、空间尺度和历史环境要素的完整性和原真性", "加强各类历史文化遗产的保护修缮，制定年度修缮计划，并按照年度修缮计划开展修缮工作"⟩
theorem rule_0484d56bea63_27 (e : Evidence) (i : Position) :
    review check_0484d56bea63_27 e i = .fulfilled ↔
    e.applies check_0484d56bea63_27 i (words check_0484d56bea63_27 i) = .yes ∧
    e.fact check_0484d56bea63_27 i (words check_0484d56bea63_27 i) = .yes :=
  positive_iff check_0484d56bea63_27 e i
example : tests check_0484d56bea63_27 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
原文节选
第八条（节选）　下列城乡建设档案应当报送城乡建设档案管理机构：（一）工业、民用建筑、市政基础设施、公用基础设施、交通基础设施、园林建设、风景名胜建设、市容环境卫生设施建设、城市防洪、抗震工程等建设工程档案；（二）城乡地下建筑物、构筑物以及供水、排水、燃气、热力、电力、通讯、电信、有线电视、工业等各类管线工程档案；
列举前两项分别核对
-/
def check_3241ce50f9c9_8 : Rule :=
  ⟨"下列城乡建设档案应当报送城乡建设档案管理机构", .must, "工业、民用建筑、市政基础设施、公用基础设施、交通基础设施、园林建设、风景名胜建设、市容环境卫生设施建设、城市防洪、抗震工程等建设工程档案", "城乡地下建筑物、构筑物以及供水、排水、燃气、热力、电力、通讯、电信、有线电视、工业等各类管线工程档案"⟩
theorem rule_3241ce50f9c9_8 (e : Evidence) (i : Position) :
    review check_3241ce50f9c9_8 e i = .fulfilled ↔
    e.applies check_3241ce50f9c9_8 i (words check_3241ce50f9c9_8 i) = .yes ∧
    e.fact check_3241ce50f9c9_8 i (words check_3241ce50f9c9_8 i) = .yes :=
  positive_iff check_3241ce50f9c9_8 e i
example : tests check_3241ce50f9c9_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第七条（节选）　主要包括下列情形：（一）买卖；（二）互换；
列举前两项归类核对
-/
def check_e25811167d23_7 : Rule :=
  ⟨"主要包括下列情形", .member, "买卖", "互换"⟩
theorem rule_e25811167d23_7 (e : Evidence) (i : Position) :
    review check_e25811167d23_7 e i = .listed ↔
    e.applies check_e25811167d23_7 i (words check_e25811167d23_7 i) = .yes ∧
    e.fact check_e25811167d23_7 i (words check_e25811167d23_7 i) = .yes :=
  positive_iff check_e25811167d23_7 e i
example : tests check_e25811167d23_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《太原市崛山围山景区建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa5d35ba9
原文节选
第六条（节选）　市人民政府应当成立景区建设管理委员会，对景区实行统一领导，其具体职责是：（一）宣传和贯彻有关法律、法规和政策；（二）组织实施景区总体规划和详细规划；
列举前两项归类核对
-/
def check_bf479d4cf2c6_6 : Rule :=
  ⟨"市人民政府应当成立景区建设管理委员会，对景区实行统一领导，其具体职责是", .member, "宣传和贯彻有关法律、法规和政策", "组织实施景区总体规划和详细规划"⟩
theorem rule_bf479d4cf2c6_6 (e : Evidence) (i : Position) :
    review check_bf479d4cf2c6_6 e i = .listed ↔
    e.applies check_bf479d4cf2c6_6 i (words check_bf479d4cf2c6_6 i) = .yes ∧
    e.fact check_bf479d4cf2c6_6 i (words check_bf479d4cf2c6_6 i) = .yes :=
  positive_iff check_bf479d4cf2c6_6 e i
example : tests check_bf479d4cf2c6_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第三十一条（节选）　物业服务企业应当将下列信息在物业管理区域内显著位置公示：（一）物业服务企业项目负责人的基本情况、联系方式、物业服务投诉电话；（二）物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式等；
列举前两项分别核对
-/
def check_a9475638fdb3_31 : Rule :=
  ⟨"物业服务企业应当将下列信息在物业管理区域内显著位置公示", .must, "物业服务企业项目负责人的基本情况、联系方式、物业服务投诉电话", "物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式等"⟩
theorem rule_a9475638fdb3_31 (e : Evidence) (i : Position) :
    review check_a9475638fdb3_31 e i = .fulfilled ↔
    e.applies check_a9475638fdb3_31 i (words check_a9475638fdb3_31 i) = .yes ∧
    e.fact check_a9475638fdb3_31 i (words check_a9475638fdb3_31 i) = .yes :=
  positive_iff check_a9475638fdb3_31 e i
example : tests check_a9475638fdb3_31 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第三十五条（节选）　社会监督员承担下列职责：（一）生活垃圾分类宣传、指导；（二）对生活垃圾分类投放情况进行检查；
列举前两项归类核对
-/
def check_785c70d9d9af_35 : Rule :=
  ⟨"社会监督员承担下列职责", .member, "生活垃圾分类宣传、指导", "对生活垃圾分类投放情况进行检查"⟩
theorem rule_785c70d9d9af_35 (e : Evidence) (i : Position) :
    review check_785c70d9d9af_35 e i = .listed ↔
    e.applies check_785c70d9d9af_35 i (words check_785c70d9d9af_35 i) = .yes ∧
    e.fact check_785c70d9d9af_35 i (words check_785c70d9d9af_35 i) = .yes :=
  positive_iff check_785c70d9d9af_35 e i
example : tests check_785c70d9d9af_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第六条（节选）　科技经费投入主要包括：（一）财政预算安排的科学事业费、科技三项费、科学基本建设费、科学技术普及费、科技专项经费和其他用于科技的费用；（二）国家政策扶持留给企事业单位用于科技的经费；
列举前两项归类核对
-/
def check_7aa0757f96b2_6 : Rule :=
  ⟨"科技经费投入主要包括", .member, "财政预算安排的科学事业费、科技三项费、科学基本建设费、科学技术普及费、科技专项经费和其他用于科技的费用", "国家政策扶持留给企事业单位用于科技的经费"⟩
theorem rule_7aa0757f96b2_6 (e : Evidence) (i : Position) :
    review check_7aa0757f96b2_6 e i = .listed ↔
    e.applies check_7aa0757f96b2_6 i (words check_7aa0757f96b2_6 i) = .yes ∧
    e.fact check_7aa0757f96b2_6 i (words check_7aa0757f96b2_6 i) = .yes :=
  positive_iff check_7aa0757f96b2_6 e i
example : tests check_7aa0757f96b2_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
