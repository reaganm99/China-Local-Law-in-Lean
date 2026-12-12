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

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第六十条（节选）　县级以上地方人民政府发展改革部门和其他相关监督管理部门应当加强对信用服务机构出具报告的规范管理，推动信用报告异地互认、跨行业互认。
县级以上职责
-/
def check_cce8bf4aba01_60 : Rule := ⟨.countyUp, "县级以上地方人民政府发展改革部门和其他相关监督管理部门", "加强对信用服务机构出具报告的规范管理，推动信用报告异地互认、跨行业互认", false⟩
theorem rule_cce8bf4aba01_60 (xs : List Entry) :
    review check_cce8bf4aba01_60 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cce8bf4aba01_60 x :=
  witness _ _
example : tests check_cce8bf4aba01_60 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当明确负责禁毒工作的机构和人员，开展禁毒宣传教育和社区戒毒、社区康复等工作，指导村民委员会、居民委员会落实禁毒防范措施。
乡镇和街道职责
-/
def check_7458e3c7f8a3_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确负责禁毒工作的机构和人员，开展禁毒宣传教育和社区戒毒、社区康复等工作，指导村民委员会、居民委员会落实禁毒防范措施", false⟩
theorem rule_7458e3c7f8a3_7 (xs : List Entry) :
    review check_7458e3c7f8a3_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7458e3c7f8a3_7 x :=
  witness _ _
example : tests check_7458e3c7f8a3_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第十六条（节选）　居民委员会、村民委员会应当在居民公约、村规民约中约定禁毒的内容，加强对居民、村民的禁毒宣传教育。
村居委员会职责
-/
def check_7458e3c7f8a3_16 : Rule := ⟨.committees, "居民委员会、村民委员会", "在居民公约、村规民约中约定禁毒的内容，加强对居民、村民的禁毒宣传教育", false⟩
theorem rule_7458e3c7f8a3_16 (xs : List Entry) :
    review check_7458e3c7f8a3_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7458e3c7f8a3_16 x :=
  witness _ _
example : tests check_7458e3c7f8a3_16 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第四条（节选）　县级以上地方人民政府应当将科学技术进步工作纳入国民经济和社会发展规划，完善科学技术进步工作考核评价体系，保障科学技术进步与经济建设和社会发展相协调。
县级以上职责
-/
def check_f741a7a60715_4 : Rule := ⟨.countyUp, "县级以上地方人民政府", "将科学技术进步工作纳入国民经济和社会发展规划，完善科学技术进步工作考核评价体系，保障科学技术进步与经济建设和社会发展相协调", false⟩
theorem rule_f741a7a60715_4 (xs : List Entry) :
    review check_f741a7a60715_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f741a7a60715_4 x :=
  witness _ _
example : tests check_f741a7a60715_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第二十一条（节选）　县级以上地方人民政府及其有关部门应当支持农业科技园（区）、农业科技基地、农业专业合作社、农业企业、家庭农场开展农业科学技术研究开发、成果转化和产业化，发展高产、优质、高效的现代农业。
县级以上职责
-/
def check_f741a7a60715_21 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门", "支持农业科技园（区）、农业科技基地、农业专业合作社、农业企业、家庭农场开展农业科学技术研究开发、成果转化和产业化，发展高产、优质、高效的现代农业", false⟩
theorem rule_f741a7a60715_21 (xs : List Entry) :
    review check_f741a7a60715_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f741a7a60715_21 x :=
  witness _ _
example : tests check_f741a7a60715_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第二十五条（节选）　县级以上地方人民政府应当建立健全科技型企业梯次培育机制，加强对高新技术企业、科技型中小企业、专精特新企业等的扶持，培育具有核心竞争力的科技领军企业，打造科技创新体集群。
县级以上职责
-/
def check_f741a7a60715_25 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立健全科技型企业梯次培育机制，加强对高新技术企业、科技型中小企业、专精特新企业等的扶持，培育具有核心竞争力的科技领军企业，打造科技创新体集群", false⟩
theorem rule_f741a7a60715_25 (xs : List Entry) :
    review check_f741a7a60715_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f741a7a60715_25 x :=
  witness _ _
example : tests check_f741a7a60715_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第二十六条（节选）　县级以上地方人民政府发展改革、经济和信息化、科学技术等部门应当支持企业设立新兴产业创新中心、制造业创新中心、技术创新中心等创新平台，增强企业自主创新能力。
县级以上职责
-/
def check_f741a7a60715_26 : Rule := ⟨.countyUp, "县级以上地方人民政府发展改革、经济和信息化、科学技术等部门", "支持企业设立新兴产业创新中心、制造业创新中心、技术创新中心等创新平台，增强企业自主创新能力", false⟩
theorem rule_f741a7a60715_26 (xs : List Entry) :
    review check_f741a7a60715_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f741a7a60715_26 x :=
  witness _ _
example : tests check_f741a7a60715_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第三十三条（节选）　县级以上地方人民政府及其有关部门应当按照有关规定在资金、职称评定、人才引进、建设用地、投资融资等方面给予支持。
县级以上职责
-/
def check_f741a7a60715_33 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门", "按照有关规定在资金、职称评定、人才引进、建设用地、投资融资等方面给予支持", false⟩
theorem rule_f741a7a60715_33 (xs : List Entry) :
    review check_f741a7a60715_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f741a7a60715_33 x :=
  witness _ _
example : tests check_f741a7a60715_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第四十七条（节选）　县级以上地方人民政府应当制定产业等相关扶持政策，鼓励、引导科学技术研究开发机构、高等学校、企业等各类创新主体加大科学技术研究开发投入，推动全社会科学技术研究开发经费持续稳定增长，逐步提高全社会科学技术研究开发经费占地区生产总值的比例。
县级以上职责
-/
def check_f741a7a60715_47 : Rule := ⟨.countyUp, "县级以上地方人民政府", "制定产业等相关扶持政策，鼓励、引导科学技术研究开发机构、高等学校、企业等各类创新主体加大科学技术研究开发投入，推动全社会科学技术研究开发经费持续稳定增长，逐步提高全社会科学技术研究开发经费占地区生产总值的比例", false⟩
theorem rule_f741a7a60715_47 (xs : List Entry) :
    review check_f741a7a60715_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f741a7a60715_47 x :=
  witness _ _
example : tests check_f741a7a60715_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第五十五条（节选）　县级以上地方人民政府财政、科学技术等部门应当加强财政性科学技术资金的监督管理，建立并完善财政性科学技术资金使用机制和绩效管理制度，提高资金配置效率和使用效益，避免重复投入和低效投入。
县级以上职责
-/
def check_f741a7a60715_55 : Rule := ⟨.countyUp, "县级以上地方人民政府财政、科学技术等部门", "加强财政性科学技术资金的监督管理，建立并完善财政性科学技术资金使用机制和绩效管理制度，提高资金配置效率和使用效益，避免重复投入和低效投入", false⟩
theorem rule_f741a7a60715_55 (xs : List Entry) :
    review check_f741a7a60715_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f741a7a60715_55 x :=
  witness _ _
example : tests check_f741a7a60715_55 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019039837eba4f9d
原文节选
第三条（节选）　任何组织和个人不得侵害其隐私权和个人信息权益。
普遍禁止
-/
def check_04f118b6afa8_3 : Rule := ⟨.publicActors, "任何组织和个人", "侵害其隐私权和个人信息权益", true⟩
theorem rule_04f118b6afa8_3 (xs : List Entry) :
    review check_04f118b6afa8_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_04f118b6afa8_3 x :=
  witness _ _
example : tests check_04f118b6afa8_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019039837eba4f9d
原文节选
第十六条（节选）　县级以上地方人民政府网信、广播电视、公安等部门应当加大监管力度，及时发现、清理、查处危害未成年人身心健康的信息和行为。
县级以上职责
-/
def check_04f118b6afa8_16 : Rule := ⟨.countyUp, "县级以上地方人民政府网信、广播电视、公安等部门", "加大监管力度，及时发现、清理、查处危害未成年人身心健康的信息和行为", false⟩
theorem rule_04f118b6afa8_16 (xs : List Entry) :
    review check_04f118b6afa8_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_04f118b6afa8_16 x :=
  witness _ _
example : tests check_04f118b6afa8_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019039837eba4f9d
原文节选
第二十九条（节选）　县级以上地方人民政府及其有关部门、医疗机构、康复机构应当采取措施，加强对精神卫生工作人员的职业保护，提高精神卫生工作人员的待遇水平，并按照规定给予适当的津贴。
县级以上职责
-/
def check_04f118b6afa8_29 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门、医疗机构、康复机构", "采取措施，加强对精神卫生工作人员的职业保护，提高精神卫生工作人员的待遇水平，并按照规定给予适当的津贴", false⟩
theorem rule_04f118b6afa8_29 (xs : List Entry) :
    review check_04f118b6afa8_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_04f118b6afa8_29 x :=
  witness _ _
example : tests check_04f118b6afa8_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第十六条（节选）　乡镇人民政府、街道办事处应当组织、协调辖区内综治中心、公安派出所、司法所、人民法庭、村（居）民委员会和人民调解组织等纠纷化解力量，开展纠纷预防、排查和化解。
乡镇和街道职责
-/
def check_626c251a338b_16 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织、协调辖区内综治中心、公安派出所、司法所、人民法庭、村（居）民委员会和人民调解组织等纠纷化解力量，开展纠纷预防、排查和化解", false⟩
theorem rule_626c251a338b_16 (xs : List Entry) :
    review check_626c251a338b_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_626c251a338b_16 x :=
  witness _ _
example : tests check_626c251a338b_16 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第十六条（节选）　县级以上地方人民政府应当根据实际需要，将红十字会备灾救灾物资储备库建设列入当地国土空间规划、防灾减灾规划，将红十字应急救援工作纳入应急体系建设。
县级以上职责
-/
def check_1228c84fcc44_16 : Rule := ⟨.countyUp, "县级以上地方人民政府", "根据实际需要，将红十字会备灾救灾物资储备库建设列入当地国土空间规划、防灾减灾规划，将红十字应急救援工作纳入应急体系建设", false⟩
theorem rule_1228c84fcc44_16 (xs : List Entry) :
    review check_1228c84fcc44_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1228c84fcc44_16 x :=
  witness _ _
example : tests check_1228c84fcc44_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第十七条（节选）　县级以上地方人民政府及其有关部门应当支持建立红十字应急救护培训基地。
县级以上职责
-/
def check_1228c84fcc44_17 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门", "支持建立红十字应急救护培训基地", false⟩
theorem rule_1228c84fcc44_17 (xs : List Entry) :
    review check_1228c84fcc44_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1228c84fcc44_17 x :=
  witness _ _
example : tests check_1228c84fcc44_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第三十四条（节选）　县级以上地方人民政府民政部门应当及时调查处理，并将调查处理结果反馈给投诉人或者举报人。
县级以上职责
-/
def check_1228c84fcc44_34 : Rule := ⟨.countyUp, "县级以上地方人民政府民政部门", "及时调查处理，并将调查处理结果反馈给投诉人或者举报人", false⟩
theorem rule_1228c84fcc44_34 (xs : List Entry) :
    review check_1228c84fcc44_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1228c84fcc44_34 x :=
  witness _ _
example : tests check_1228c84fcc44_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第八条（节选）　地方各级人民政府应当加强统计公共信息系统和业务平台建设，实现政府统计数据与其他公共数据的互联互通、共享开放，建立数据决策机制。
各级职责
-/
def check_931a7814ace7_8 : Rule := ⟨.localLevels, "地方各级人民政府", "加强统计公共信息系统和业务平台建设，实现政府统计数据与其他公共数据的互联互通、共享开放，建立数据决策机制", false⟩
theorem rule_931a7814ace7_8 (xs : List Entry) :
    review check_931a7814ace7_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_931a7814ace7_8 x :=
  witness _ _
example : tests check_931a7814ace7_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第四条（节选）　乡（镇）人民政府和街道办事处应当确定专门人员负责本辖区内的老年人权益保障工作。
乡镇和街道职责
-/
def check_8a406e4094cf_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "确定专门人员负责本辖区内的老年人权益保障工作", false⟩
theorem rule_8a406e4094cf_4 (xs : List Entry) :
    review check_8a406e4094cf_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8a406e4094cf_4 x :=
  witness _ _
example : tests check_8a406e4094cf_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第六条（节选）　县级以上地方人民政府应当建立老年人状况和老龄事业发展情况的统计监测与信息发布制度。
县级以上职责
-/
def check_8a406e4094cf_6 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立老年人状况和老龄事业发展情况的统计监测与信息发布制度", false⟩
theorem rule_8a406e4094cf_6 (xs : List Entry) :
    review check_8a406e4094cf_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8a406e4094cf_6 x :=
  witness _ _
example : tests check_8a406e4094cf_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第二十九条（节选）　县级以上地方人民政府应当对符合条件的计划生育特殊家庭老年人发放特别扶助金，并由省人民政府根据经济社会发展水平实行动态调整。
县级以上职责
-/
def check_8a406e4094cf_29 : Rule := ⟨.countyUp, "县级以上地方人民政府", "对符合条件的计划生育特殊家庭老年人发放特别扶助金，并由省人民政府根据经济社会发展水平实行动态调整", false⟩
theorem rule_8a406e4094cf_29 (xs : List Entry) :
    review check_8a406e4094cf_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8a406e4094cf_29 x :=
  witness _ _
example : tests check_8a406e4094cf_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第五十七条（节选）　县级以上地方人民政府应当加快推进坡道、电梯、公厕等与老年人日常生活密切相关设施的无障碍改造，并在公共场所设立无障碍标识，推进符合电梯增设条件的公共场所加装电梯。
县级以上职责
-/
def check_8a406e4094cf_57 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加快推进坡道、电梯、公厕等与老年人日常生活密切相关设施的无障碍改造，并在公共场所设立无障碍标识，推进符合电梯增设条件的公共场所加装电梯", false⟩
theorem rule_8a406e4094cf_57 (xs : List Entry) :
    review check_8a406e4094cf_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8a406e4094cf_57 x :=
  witness _ _
example : tests check_8a406e4094cf_57 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第三条（节选）　地方各级人民政府应当确保职业教育与普通教育得到同等重视、同等支持。
各级职责
-/
def check_3198c03cb11b_3 : Rule := ⟨.localLevels, "地方各级人民政府", "确保职业教育与普通教育得到同等重视、同等支持", false⟩
theorem rule_3198c03cb11b_3 (xs : List Entry) :
    review check_3198c03cb11b_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3198c03cb11b_3 x :=
  witness _ _
example : tests check_3198c03cb11b_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第七条（节选）　县级以上地方人民政府有关部门应当加强沟通配合，共同推进职业教育工作。
县级以上职责
-/
def check_3198c03cb11b_7 : Rule := ⟨.countyUp, "县级以上地方人民政府有关部门", "加强沟通配合，共同推进职业教育工作", false⟩
theorem rule_3198c03cb11b_7 (xs : List Entry) :
    review check_3198c03cb11b_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3198c03cb11b_7 x :=
  witness _ _
example : tests check_3198c03cb11b_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第十二条（节选）　县级以上人民政府应当优化教育结构，科学配置教育资源，在义务教育后的不同阶段因地制宜、统筹推进职业教育与普通教育协调发展，大力发展终身职业教育。
县级以上职责
-/
def check_3198c03cb11b_12 : Rule := ⟨.countyUp, "县级以上人民政府", "优化教育结构，科学配置教育资源，在义务教育后的不同阶段因地制宜、统筹推进职业教育与普通教育协调发展，大力发展终身职业教育", false⟩
theorem rule_3198c03cb11b_12 (xs : List Entry) :
    review check_3198c03cb11b_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3198c03cb11b_12 x :=
  witness _ _
example : tests check_3198c03cb11b_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第二十三条（节选）　县级以上地方人民政府及其教育行政部门、人力资源社会保障行政部门应当加强职业教育研究机构和专家队伍建设，组织开展职业教育的科学技术研究、教材建设、教学资源开发、教学质量提升等工作。
县级以上职责
-/
def check_3198c03cb11b_23 : Rule := ⟨.countyUp, "县级以上地方人民政府及其教育行政部门、人力资源社会保障行政部门", "加强职业教育研究机构和专家队伍建设，组织开展职业教育的科学技术研究、教材建设、教学资源开发、教学质量提升等工作", false⟩
theorem rule_3198c03cb11b_23 (xs : List Entry) :
    review check_3198c03cb11b_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3198c03cb11b_23 x :=
  witness _ _
example : tests check_3198c03cb11b_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第三十六条（节选）　县级以上地方人民政府教育行政部门、人力资源社会保障行政部门应当会同行业主管部门、行业组织建立健全职业教育质量评价体系，组织或者委托行业组织、企业和第三方专业机构对职业学校、职业培训机构组织开展评估，编制年度质量报告并及时向社会公开，接受社会监督。
县级以上职责
-/
def check_3198c03cb11b_36 : Rule := ⟨.countyUp, "县级以上地方人民政府教育行政部门、人力资源社会保障行政部门", "会同行业主管部门、行业组织建立健全职业教育质量评价体系，组织或者委托行业组织、企业和第三方专业机构对职业学校、职业培训机构组织开展评估，编制年度质量报告并及时向社会公开，接受社会监督", false⟩
theorem rule_3198c03cb11b_36 (xs : List Entry) :
    review check_3198c03cb11b_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3198c03cb11b_36 x :=
  witness _ _
example : tests check_3198c03cb11b_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第三十八条（节选）　县级以上地方人民政府应当根据本省职业学校教职工配备标准、办学规模等，确定公办职业学校教职工人员规模并动态调整，确保教职工人员足额配备。
县级以上职责
-/
def check_3198c03cb11b_38 : Rule := ⟨.countyUp, "县级以上地方人民政府", "根据本省职业学校教职工配备标准、办学规模等，确定公办职业学校教职工人员规模并动态调整，确保教职工人员足额配备", false⟩
theorem rule_3198c03cb11b_38 (xs : List Entry) :
    review check_3198c03cb11b_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3198c03cb11b_38 x :=
  witness _ _
example : tests check_3198c03cb11b_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第四十三条（节选）　县级以上地方人民政府教育行政部门、人力资源社会保障行政部门以及其他有关部门应当建立校企人员双向流动、相互兼职的常态运行机制，促进职业学校与企业人才合理流动、有效配置。
县级以上职责
-/
def check_3198c03cb11b_43 : Rule := ⟨.countyUp, "县级以上地方人民政府教育行政部门、人力资源社会保障行政部门以及其他有关部门", "建立校企人员双向流动、相互兼职的常态运行机制，促进职业学校与企业人才合理流动、有效配置", false⟩
theorem rule_3198c03cb11b_43 (xs : List Entry) :
    review check_3198c03cb11b_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3198c03cb11b_43 x :=
  witness _ _
example : tests check_3198c03cb11b_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第四十八条（节选）　地方各级人民政府应当创造公平就业环境。
各级职责
-/
def check_3198c03cb11b_48 : Rule := ⟨.localLevels, "地方各级人民政府", "创造公平就业环境", false⟩
theorem rule_3198c03cb11b_48 (xs : List Entry) :
    review check_3198c03cb11b_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3198c03cb11b_48 x :=
  witness _ _
example : tests check_3198c03cb11b_48 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第八条（节选）　县级以上地方人民政府交通运输主管部门应当与毗邻地区交通运输主管部门在航道规划、建设、养护、保护、安全应急等方面加强协作，推进通航建筑物联合调度和航道领域协同执法，协调有关事项。
县级以上职责
-/
def check_ffaa3a4b6ce0_8 : Rule := ⟨.countyUp, "县级以上地方人民政府交通运输主管部门", "与毗邻地区交通运输主管部门在航道规划、建设、养护、保护、安全应急等方面加强协作，推进通航建筑物联合调度和航道领域协同执法，协调有关事项", false⟩
theorem rule_ffaa3a4b6ce0_8 (xs : List Entry) :
    review check_ffaa3a4b6ce0_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ffaa3a4b6ce0_8 x :=
  witness _ _
example : tests check_ffaa3a4b6ce0_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第三条（节选）　地方各级人民政府应当加强对蚕种管理工作的领导，支持蚕种的科学研究，鼓励蚕种生产单位和使用者采用先进的科学技术，保障全省蚕丝业的健康发展。
各级职责
-/
def check_d25c6b33b03c_3 : Rule := ⟨.localLevels, "地方各级人民政府", "加强对蚕种管理工作的领导，支持蚕种的科学研究，鼓励蚕种生产单位和使用者采用先进的科学技术，保障全省蚕丝业的健康发展", false⟩
theorem rule_d25c6b33b03c_3 (xs : List Entry) :
    review check_d25c6b33b03c_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d25c6b33b03c_3 x :=
  witness _ _
example : tests check_d25c6b33b03c_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第十五条（节选）　任何单位或个人不得擅自制作或者伪造、盗用、倒卖计量器具的印、证标志。
普遍禁止
-/
def check_1cb93e0d50bb_15 : Rule := ⟨.publicActors, "任何单位或个人", "擅自制作或者伪造、盗用、倒卖计量器具的印、证标志", true⟩
theorem rule_1cb93e0d50bb_15 (xs : List Entry) :
    review check_1cb93e0d50bb_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1cb93e0d50bb_15 x :=
  witness _ _
example : tests check_1cb93e0d50bb_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9243ead6950
原文节选
第十四条（节选）　县级以上地方人民政府财政部门和有关部门应当建立健全分级管理、上下联动的财会监督工作机制，加强对下级部门财会监督工作的指导。
县级以上职责
-/
def check_5fe52c96f18d_14 : Rule := ⟨.countyUp, "县级以上地方人民政府财政部门和有关部门", "建立健全分级管理、上下联动的财会监督工作机制，加强对下级部门财会监督工作的指导", false⟩
theorem rule_5fe52c96f18d_14 (xs : List Entry) :
    review check_5fe52c96f18d_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5fe52c96f18d_14 x :=
  witness _ _
example : tests check_5fe52c96f18d_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第九条（节选）　县级以上地方人民政府市场监督管理、发展改革、科技等部门应当支持产业计量测试中心建设，建立健全计量科技基础服务体系、产业计量测试体系和区域计量支撑体系，持续提升质量促进保障能力。
县级以上职责
-/
def check_c52b15759124_9 : Rule := ⟨.countyUp, "县级以上地方人民政府市场监督管理、发展改革、科技等部门", "支持产业计量测试中心建设，建立健全计量科技基础服务体系、产业计量测试体系和区域计量支撑体系，持续提升质量促进保障能力", false⟩
theorem rule_c52b15759124_9 (xs : List Entry) :
    review check_c52b15759124_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c52b15759124_9 x :=
  witness _ _
example : tests check_c52b15759124_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第二十六条（节选）　县级以上地方人民政府发展改革、经济和信息化、市场监督管理等部门应当会同金融监管部门构建质量增信融资体系和质量增信融资制度。
县级以上职责
-/
def check_c52b15759124_26 : Rule := ⟨.countyUp, "县级以上地方人民政府发展改革、经济和信息化、市场监督管理等部门", "会同金融监管部门构建质量增信融资体系和质量增信融资制度", false⟩
theorem rule_c52b15759124_26 (xs : List Entry) :
    review check_c52b15759124_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c52b15759124_26 x :=
  witness _ _
example : tests check_c52b15759124_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第三十条（节选）　县级以上地方人民政府教育部门应当会同相关部门将质量教育纳入全民教育体系，通过将质量教育融入相关课程、开展质量教育实践等活动，提高全民质量素质。
县级以上职责
-/
def check_c52b15759124_30 : Rule := ⟨.countyUp, "县级以上地方人民政府教育部门", "会同相关部门将质量教育纳入全民教育体系，通过将质量教育融入相关课程、开展质量教育实践等活动，提高全民质量素质", false⟩
theorem rule_c52b15759124_30 (xs : List Entry) :
    review check_c52b15759124_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c52b15759124_30 x :=
  witness _ _
example : tests check_c52b15759124_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第三十六条（节选）　县级以上地方人民政府农业农村、市场监督管理等部门应当引导市场主体运用现代信息技术提高全生命周期质量追溯能力，建设覆盖全省、先进适用的质量追溯体系。
县级以上职责
-/
def check_c52b15759124_36 : Rule := ⟨.countyUp, "县级以上地方人民政府农业农村、市场监督管理等部门", "引导市场主体运用现代信息技术提高全生命周期质量追溯能力，建设覆盖全省、先进适用的质量追溯体系", false⟩
theorem rule_c52b15759124_36 (xs : List Entry) :
    review check_c52b15759124_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c52b15759124_36 x :=
  witness _ _
example : tests check_c52b15759124_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第十四条（节选）　县级以上地方各级人民政府应急管理部门应当建立本行政区域内通用航空单位参与应急救援机制，掌握通用航空单位在公共服务和生产应用方面情况，并根据需要依法调用通用航空单位参与应急救援。
县级以上职责
-/
def check_1cce285f864f_14 : Rule := ⟨.countyUp, "县级以上地方各级人民政府应急管理部门", "建立本行政区域内通用航空单位参与应急救援机制，掌握通用航空单位在公共服务和生产应用方面情况，并根据需要依法调用通用航空单位参与应急救援", false⟩
theorem rule_1cce285f864f_14 (xs : List Entry) :
    review check_1cce285f864f_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1cce285f864f_14 x :=
  witness _ _
example : tests check_1cce285f864f_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第十七条（节选）　地方各级人民政府应当积极推广政府和社会资本合作模式，吸引社会资本参与通用机场建设和运营。
各级职责
-/
def check_1cce285f864f_17 : Rule := ⟨.localLevels, "地方各级人民政府", "积极推广政府和社会资本合作模式，吸引社会资本参与通用机场建设和运营", false⟩
theorem rule_1cce285f864f_17 (xs : List Entry) :
    review check_1cce285f864f_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1cce285f864f_17 x :=
  witness _ _
example : tests check_1cce285f864f_17 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第二十六条（节选）　县级以上地方各级人民政府及其发展改革、经济和信息化等部门应当引导相邻地区共建共用通用机场，合理布局并加快通用航空油料储运、运营、维修等服务保障设施建设，推动成渝地区双城经济圈通用航空产业一体化发展。
县级以上职责
-/
def check_1cce285f864f_26 : Rule := ⟨.countyUp, "县级以上地方各级人民政府及其发展改革、经济和信息化等部门", "引导相邻地区共建共用通用机场，合理布局并加快通用航空油料储运、运营、维修等服务保障设施建设，推动成渝地区双城经济圈通用航空产业一体化发展", false⟩
theorem rule_1cce285f864f_26 (xs : List Entry) :
    review check_1cce285f864f_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1cce285f864f_26 x :=
  witness _ _
example : tests check_1cce285f864f_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第三十六条（节选）　县级以上地方各级人民政府公安、应急管理等有关部门应当依法加强民用无人驾驶航空器、滑翔机、动力伞、飞艇、热气球、航空模型等低空慢速小型飞行器的起降、飞行等活动的监督管理。
县级以上职责
-/
def check_1cce285f864f_36 : Rule := ⟨.countyUp, "县级以上地方各级人民政府公安、应急管理等有关部门", "依法加强民用无人驾驶航空器、滑翔机、动力伞、飞艇、热气球、航空模型等低空慢速小型飞行器的起降、飞行等活动的监督管理", false⟩
theorem rule_1cce285f864f_36 (xs : List Entry) :
    review check_1cce285f864f_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1cce285f864f_36 x :=
  witness _ _
example : tests check_1cce285f864f_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第三十八条（节选）　县级以上地方各级人民政府发展改革、经济和信息化、交通运输、财政等有关部门应当为符合条件的通用航空企业享受国家和地方扶持通用航空发展的有关优惠政策提供服务保障。
县级以上职责
-/
def check_1cce285f864f_38 : Rule := ⟨.countyUp, "县级以上地方各级人民政府发展改革、经济和信息化、交通运输、财政等有关部门", "为符合条件的通用航空企业享受国家和地方扶持通用航空发展的有关优惠政策提供服务保障", false⟩
theorem rule_1cce285f864f_38 (xs : List Entry) :
    review check_1cce285f864f_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1cce285f864f_38 x :=
  witness _ _
example : tests check_1cce285f864f_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第四十一条（节选）　县级以上地方各级人民政府及其有关部门应当采取措施，促进现代信息技术在通用航空领域的应用和与通用航空产业的融合发展。
县级以上职责
-/
def check_1cce285f864f_41 : Rule := ⟨.countyUp, "县级以上地方各级人民政府及其有关部门", "采取措施，促进现代信息技术在通用航空领域的应用和与通用航空产业的融合发展", false⟩
theorem rule_1cce285f864f_41 (xs : List Entry) :
    review check_1cce285f864f_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1cce285f864f_41 x :=
  witness _ _
example : tests check_1cce285f864f_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第四十二条（节选）　县级以上地方各级人民政府及其有关部门应当支持通用航空发展急需的高层次专业技术技能人才引进。
县级以上职责
-/
def check_1cce285f864f_42 : Rule := ⟨.countyUp, "县级以上地方各级人民政府及其有关部门", "支持通用航空发展急需的高层次专业技术技能人才引进", false⟩
theorem rule_1cce285f864f_42 (xs : List Entry) :
    review check_1cce285f864f_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1cce285f864f_42 x :=
  witness _ _
example : tests check_1cce285f864f_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第四十三条（节选）　县级以上地方各级人民政府应当支持通用航空行业协会、产业联盟发挥自身作用，促进通用航空产业发展。
县级以上职责
-/
def check_1cce285f864f_43 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "支持通用航空行业协会、产业联盟发挥自身作用，促进通用航空产业发展", false⟩
theorem rule_1cce285f864f_43 (xs : List Entry) :
    review check_1cce285f864f_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1cce285f864f_43 x :=
  witness _ _
example : tests check_1cce285f864f_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第四十四条（节选）　县级以上地方各级人民政府应当加强航空科学技术普及设施和人才队伍建设，支持开展航空科学普及教育和航空文化推广。
县级以上职责
-/
def check_1cce285f864f_44 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "加强航空科学技术普及设施和人才队伍建设，支持开展航空科学普及教育和航空文化推广", false⟩
theorem rule_1cce285f864f_44 (xs : List Entry) :
    review check_1cce285f864f_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1cce285f864f_44 x :=
  witness _ _
example : tests check_1cce285f864f_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第三条（节选）　任何单位和个人不得封锁或者垄断道路运输市场。
普遍禁止
-/
def check_64d4165d6897_3 : Rule := ⟨.publicActors, "任何单位和个人", "封锁或者垄断道路运输市场", true⟩
theorem rule_64d4165d6897_3 (xs : List Entry) :
    review check_64d4165d6897_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_64d4165d6897_3 x :=
  witness _ _
example : tests check_64d4165d6897_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第七条（节选）　地方各级人民政府水行政主管部门应当加强灌区水情监测预警、工程运行安全、供水调度保障等工作，按照职责做好防汛抗旱有关工作。
各级职责
-/
def check_5cd03b01ac95_7 : Rule := ⟨.localLevels, "地方各级人民政府水行政主管部门", "加强灌区水情监测预警、工程运行安全、供水调度保障等工作，按照职责做好防汛抗旱有关工作", false⟩
theorem rule_5cd03b01ac95_7 (xs : List Entry) :
    review check_5cd03b01ac95_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5cd03b01ac95_7 x :=
  witness _ _
example : tests check_5cd03b01ac95_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第三十五条（节选）　任何单位和个人不得拦截和抢占水源、擅自放水，扰乱供水秩序。
普遍禁止
-/
def check_5cd03b01ac95_35 : Rule := ⟨.publicActors, "任何单位和个人", "拦截和抢占水源、擅自放水，扰乱供水秩序", true⟩
theorem rule_5cd03b01ac95_35 (xs : List Entry) :
    review check_5cd03b01ac95_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5cd03b01ac95_35 x :=
  witness _ _
example : tests check_5cd03b01ac95_35 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第三十七条（节选）　任何单位和个人不得截留、侵占或者挪用水费。
普遍禁止
-/
def check_5cd03b01ac95_37 : Rule := ⟨.publicActors, "任何单位和个人", "截留、侵占或者挪用水费", true⟩
theorem rule_5cd03b01ac95_37 (xs : List Entry) :
    review check_5cd03b01ac95_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5cd03b01ac95_37 x :=
  witness _ _
example : tests check_5cd03b01ac95_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7bf7c47474
原文节选
第六条（节选）　县级以上地方人民政府有关主管部门应当开展保护野生植物的宣传教育，普及野生植物知识，增强公民保护野生植物的意识。
县级以上职责
-/
def check_8672e15a2269_6 : Rule := ⟨.countyUp, "县级以上地方人民政府有关主管部门", "开展保护野生植物的宣传教育，普及野生植物知识，增强公民保护野生植物的意识", false⟩
theorem rule_8672e15a2269_6 (xs : List Entry) :
    review check_8672e15a2269_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8672e15a2269_6 x :=
  witness _ _
example : tests check_8672e15a2269_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第二十二条（节选）　地方各级人民政府防震减灾工作主管部门或者机构应当会同公安等有关部门，按照国家有关规定和标准设立地震监测设施和地震观测环境保护标志，标明保护要求。
各级职责
-/
def check_e6dde9287e30_22 : Rule := ⟨.localLevels, "地方各级人民政府防震减灾工作主管部门或者机构", "会同公安等有关部门，按照国家有关规定和标准设立地震监测设施和地震观测环境保护标志，标明保护要求", false⟩
theorem rule_e6dde9287e30_22 (xs : List Entry) :
    review check_e6dde9287e30_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6dde9287e30_22 x :=
  witness _ _
example : tests check_e6dde9287e30_22 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第二十五条（节选）　县级以上地方人民政府防震减灾工作主管部门或者机构应当依照国家有关规定，及时向社会公告有关地震的震情和灾情。
县级以上职责
-/
def check_e6dde9287e30_25 : Rule := ⟨.countyUp, "县级以上地方人民政府防震减灾工作主管部门或者机构", "依照国家有关规定，及时向社会公告有关地震的震情和灾情", false⟩
theorem rule_e6dde9287e30_25 (xs : List Entry) :
    review check_e6dde9287e30_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6dde9287e30_25 x :=
  witness _ _
example : tests check_e6dde9287e30_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第三十五条（节选）　县级以上地方人民政府应当安排专项资金，制定相应政策，支持、鼓励农村村民对住宅采取抗震设防措施，逐步提高农村民居的抗震能力。
县级以上职责
-/
def check_e6dde9287e30_35 : Rule := ⟨.countyUp, "县级以上地方人民政府", "安排专项资金，制定相应政策，支持、鼓励农村村民对住宅采取抗震设防措施，逐步提高农村民居的抗震能力", false⟩
theorem rule_e6dde9287e30_35 (xs : List Entry) :
    review check_e6dde9287e30_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6dde9287e30_35 x :=
  witness _ _
example : tests check_e6dde9287e30_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第四十条（节选）　县级以上地方人民政府防震减灾工作主管部门或者机构应当会同有关部门指导、协助、督促有关单位做好防震减灾知识宣传教育和地震应急避险、救援演练工作。
县级以上职责
-/
def check_e6dde9287e30_40 : Rule := ⟨.countyUp, "县级以上地方人民政府防震减灾工作主管部门或者机构", "会同有关部门指导、协助、督促有关单位做好防震减灾知识宣传教育和地震应急避险、救援演练工作", false⟩
theorem rule_e6dde9287e30_40 (xs : List Entry) :
    review check_e6dde9287e30_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6dde9287e30_40 x :=
  witness _ _
example : tests check_e6dde9287e30_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第六十条（节选）　县级以上地方各级人民政府应当加强对地震灾后恢复重建工作的领导、组织和协调，通过政府投入、社会募集、市场运作等方式筹集地震灾后恢复重建资金。
县级以上职责
-/
def check_e6dde9287e30_60 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "加强对地震灾后恢复重建工作的领导、组织和协调，通过政府投入、社会募集、市场运作等方式筹集地震灾后恢复重建资金", false⟩
theorem rule_e6dde9287e30_60 (xs : List Entry) :
    review check_e6dde9287e30_60 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6dde9287e30_60 x :=
  witness _ _
example : tests check_e6dde9287e30_60 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第四十二条（节选）　县级以上地方人民政府文化主管部门应当会同有关部门，组织相关专家、有代表性的社会人士定期对本级代表性项目保护的实施情况进行评估和监督检查，并向社会公开评估结果。
县级以上职责
-/
def check_250e377c926c_42 : Rule := ⟨.countyUp, "县级以上地方人民政府文化主管部门", "会同有关部门，组织相关专家、有代表性的社会人士定期对本级代表性项目保护的实施情况进行评估和监督检查，并向社会公开评估结果", false⟩
theorem rule_250e377c926c_42 (xs : List Entry) :
    review check_250e377c926c_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_250e377c926c_42 x :=
  witness _ _
example : tests check_250e377c926c_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第八条（节选）　县级以上地方人民政府应当建立全口径国有资产管理制度，每年向本级人民代表大会常务委员会专题报告国有资产管理情况。
县级以上职责
-/
def check_d224da2c6165_8 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立全口径国有资产管理制度，每年向本级人民代表大会常务委员会专题报告国有资产管理情况", false⟩
theorem rule_d224da2c6165_8 (xs : List Entry) :
    review check_d224da2c6165_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d224da2c6165_8 x :=
  witness _ _
example : tests check_d224da2c6165_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第八条（节选）　乡镇人民政府和街道办事处应当建立完善食品安全工作机制，统筹协调食品安全工作，依法开展涉及食品安全的隐患排查、信息报告、宣传教育，支持和协助有关部门开展食品安全执法和突发事件处置等工作。
乡镇和街道职责
-/
def check_d040942681ff_8 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "建立完善食品安全工作机制，统筹协调食品安全工作，依法开展涉及食品安全的隐患排查、信息报告、宣传教育，支持和协助有关部门开展食品安全执法和突发事件处置等工作", false⟩
theorem rule_d040942681ff_8 (xs : List Entry) :
    review check_d040942681ff_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d040942681ff_8 x :=
  witness _ _
example : tests check_d040942681ff_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第三十一条（节选）　县级以上地方人民政府农业农村、市场监督管理等部门应当建立健全食用农产品产地准出和市场准入衔接机制、质量安全全程监督管理协作机制。
县级以上职责
-/
def check_d040942681ff_31 : Rule := ⟨.countyUp, "县级以上地方人民政府农业农村、市场监督管理等部门", "建立健全食用农产品产地准出和市场准入衔接机制、质量安全全程监督管理协作机制", false⟩
theorem rule_d040942681ff_31 (xs : List Entry) :
    review check_d040942681ff_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d040942681ff_31 x :=
  witness _ _
example : tests check_d040942681ff_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第三十九条（节选）　乡镇人民政府、街道办事处应当加强对群体性聚餐活动的管理、宣传教育，防止发生食品安全突发事件。
乡镇和街道职责
-/
def check_d040942681ff_39 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强对群体性聚餐活动的管理、宣传教育，防止发生食品安全突发事件", false⟩
theorem rule_d040942681ff_39 (xs : List Entry) :
    review check_d040942681ff_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d040942681ff_39 x :=
  witness _ _
example : tests check_d040942681ff_39 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第九十条（节选）　县级以上地方人民政府市场监督管理部门应当加强对预制菜生产、运输、贮存、销售、加工等环节的全链条监管，具体监管办法由省人民政府市场监督管理部门制定。
县级以上职责
-/
def check_d040942681ff_90 : Rule := ⟨.countyUp, "县级以上地方人民政府市场监督管理部门", "加强对预制菜生产、运输、贮存、销售、加工等环节的全链条监管，具体监管办法由省人民政府市场监督管理部门制定", false⟩
theorem rule_d040942681ff_90 (xs : List Entry) :
    review check_d040942681ff_90 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d040942681ff_90 x :=
  witness _ _
example : tests check_d040942681ff_90 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第九十二条（节选）　县级以上地方人民政府市场监督管理部门应当建立食品生产经营者、集中交易市场开办者、网络食品交易第三方平台提供者等主体的食品安全信用档案，如实记录并实时更新许可状态、日常监督检查结果、违法行为查处等情况，依法向社会公布，并将食品安全信用档案信息作为日常监管、风险管理的重要参考。
县级以上职责
-/
def check_d040942681ff_92 : Rule := ⟨.countyUp, "县级以上地方人民政府市场监督管理部门", "建立食品生产经营者、集中交易市场开办者、网络食品交易第三方平台提供者等主体的食品安全信用档案，如实记录并实时更新许可状态、日常监督检查结果、违法行为查处等情况，依法向社会公布，并将食品安全信用档案信息作为日常监管、风险管理的重要参考", false⟩
theorem rule_d040942681ff_92 (xs : List Entry) :
    review check_d040942681ff_92 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d040942681ff_92 x :=
  witness _ _
example : tests check_d040942681ff_92 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第九十四条（节选）　县级以上地方人民政府市场监督管理、农业农村等部门应当与公安机关、人民检察院、人民法院加强沟通协调，建立食品安全行政执法与刑事司法相衔接的制度，健全线索通报、案情通报、案件移送、信息共享等工作制度，依照法律规定明确、细化食品安全领域涉嫌犯罪案件的移送标准、程序和证据要求，协调、支持食品安全违法犯罪查处工作。
县级以上职责
-/
def check_d040942681ff_94 : Rule := ⟨.countyUp, "县级以上地方人民政府市场监督管理、农业农村等部门", "与公安机关、人民检察院、人民法院加强沟通协调，建立食品安全行政执法与刑事司法相衔接的制度，健全线索通报、案情通报、案件移送、信息共享等工作制度，依照法律规定明确、细化食品安全领域涉嫌犯罪案件的移送标准、程序和证据要求，协调、支持食品安全违法犯罪查处工作", false⟩
theorem rule_d040942681ff_94 (xs : List Entry) :
    review check_d040942681ff_94 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d040942681ff_94 x :=
  witness _ _
example : tests check_d040942681ff_94 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第七条（节选）　地方各级人民政府和有关部门应当对举报人予以保护。
各级职责
-/
def check_9a7ad601dfb4_7 : Rule := ⟨.localLevels, "地方各级人民政府和有关部门", "对举报人予以保护", false⟩
theorem rule_9a7ad601dfb4_7 (xs : List Entry) :
    review check_9a7ad601dfb4_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9a7ad601dfb4_7 x :=
  witness _ _
example : tests check_9a7ad601dfb4_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第二十八条（节选）　县级以上地方人民政府自然资源、住房城乡建设主管部门应当根据国土空间规划，严格控制饮用水水源保护区内的规划用地和项目建设。
县级以上职责
-/
def check_9a7ad601dfb4_28 : Rule := ⟨.countyUp, "县级以上地方人民政府自然资源、住房城乡建设主管部门", "根据国土空间规划，严格控制饮用水水源保护区内的规划用地和项目建设", false⟩
theorem rule_9a7ad601dfb4_28 (xs : List Entry) :
    review check_9a7ad601dfb4_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9a7ad601dfb4_28 x :=
  witness _ _
example : tests check_9a7ad601dfb4_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
