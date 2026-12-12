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

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第五十七条（节选）　县级以上人民政府财政、科技部门应当会同有关部门加强财政性科学技术资金绩效管理，建立完善绩效管理制度，提高资金配置效率和使用效益。
县级以上职责
-/
def check_f2dfcc3c08bb_57 : Rule := ⟨.countyUp, "县级以上人民政府财政、科技部门", "会同有关部门加强财政性科学技术资金绩效管理，建立完善绩效管理制度，提高资金配置效率和使用效益", false⟩
theorem rule_f2dfcc3c08bb_57 (xs : List Entry) :
    review check_f2dfcc3c08bb_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f2dfcc3c08bb_57 x :=
  witness _ _
example : tests check_f2dfcc3c08bb_57 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第二十条（节选）　县级以上人民政府或者有关部门应当对在人道主义事业中作出突出贡献的单位和个人给予表彰奖励。
县级以上职责
-/
def check_1fd4b000f950_20 : Rule := ⟨.countyUp, "县级以上人民政府或者有关部门", "对在人道主义事业中作出突出贡献的单位和个人给予表彰奖励", false⟩
theorem rule_1fd4b000f950_20 (xs : List Entry) :
    review check_1fd4b000f950_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1fd4b000f950_20 x :=
  witness _ _
example : tests check_1fd4b000f950_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第十三条（节选）　县级以上人民政府应当按照分级分类原则对红色资源实施名录管理。
县级以上职责
-/
def check_746700117999_13 : Rule := ⟨.countyUp, "县级以上人民政府", "按照分级分类原则对红色资源实施名录管理", false⟩
theorem rule_746700117999_13 (xs : List Entry) :
    review check_746700117999_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_746700117999_13 x :=
  witness _ _
example : tests check_746700117999_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第三十八条（节选）　县级以上人民政府文化和旅游、交通运输等部门应当因地制宜发展红色旅游，完善道路交通、信息通讯等基础设施和公共服务设施，促进文化消费，助力乡村振兴，打造具有地方特色的红色旅游品牌。
县级以上职责
-/
def check_746700117999_38 : Rule := ⟨.countyUp, "县级以上人民政府文化和旅游、交通运输等部门", "因地制宜发展红色旅游，完善道路交通、信息通讯等基础设施和公共服务设施，促进文化消费，助力乡村振兴，打造具有地方特色的红色旅游品牌", false⟩
theorem rule_746700117999_38 (xs : List Entry) :
    review check_746700117999_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_746700117999_38 x :=
  witness _ _
example : tests check_746700117999_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第六条（节选）　各级人民政府、县级以上人民政府统计机构和有关部门应当根据国家有关规定，明确本单位防范和惩治统计造假、弄虚作假的责任主体，严格执行法律法规的规定。
县级以上职责
-/
def check_2072d20e77dd_6 : Rule := ⟨.countyUp, "各级人民政府、县级以上人民政府统计机构和有关部门", "根据国家有关规定，明确本单位防范和惩治统计造假、弄虚作假的责任主体，严格执行法律法规的规定", false⟩
theorem rule_2072d20e77dd_6 (xs : List Entry) :
    review check_2072d20e77dd_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2072d20e77dd_6 x :=
  witness _ _
example : tests check_2072d20e77dd_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第十八条（节选）　任何单位和个人不得干涉或者阻挠统计调查对象独立报送统计资料。
普遍禁止
-/
def check_2072d20e77dd_18 : Rule := ⟨.publicActors, "任何单位和个人", "干涉或者阻挠统计调查对象独立报送统计资料", true⟩
theorem rule_2072d20e77dd_18 (xs : List Entry) :
    review check_2072d20e77dd_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2072d20e77dd_18 x :=
  witness _ _
example : tests check_2072d20e77dd_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第二十六条（节选）　县级以上人民政府统计机构应当公布举报统计违法行为的方式和途径，依法受理、核实、处理举报，并为举报人保密。
县级以上职责
-/
def check_2072d20e77dd_26 : Rule := ⟨.countyUp, "县级以上人民政府统计机构", "公布举报统计违法行为的方式和途径，依法受理、核实、处理举报，并为举报人保密", false⟩
theorem rule_2072d20e77dd_26 (xs : List Entry) :
    review check_2072d20e77dd_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2072d20e77dd_26 x :=
  witness _ _
example : tests check_2072d20e77dd_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第七条（节选）　居民委员会、村民委员会应当建立老年人信息档案和巡访制度，开展敬老、养老、助老的宣传教育活动和有益于老年人身心健康的文化体育活动。
村居委员会职责
-/
def check_7f384622ee36_7 : Rule := ⟨.committees, "居民委员会、村民委员会", "建立老年人信息档案和巡访制度，开展敬老、养老、助老的宣传教育活动和有益于老年人身心健康的文化体育活动", false⟩
theorem rule_7f384622ee36_7 (xs : List Entry) :
    review check_7f384622ee36_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7f384622ee36_7 x :=
  witness _ _
example : tests check_7f384622ee36_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第三十一条（节选）　县级以上人民政府卫生健康、民政、医疗保障等部门应当建立健全医养结合工作机制，根据老年人口数量和分布等情况，统筹医疗卫生和养老服务设施、资源，发挥互补优势，促进医疗卫生和养老服务融合发展。
县级以上职责
-/
def check_7f384622ee36_31 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、民政、医疗保障等部门", "建立健全医养结合工作机制，根据老年人口数量和分布等情况，统筹医疗卫生和养老服务设施、资源，发挥互补优势，促进医疗卫生和养老服务融合发展", false⟩
theorem rule_7f384622ee36_31 (xs : List Entry) :
    review check_7f384622ee36_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7f384622ee36_31 x :=
  witness _ _
example : tests check_7f384622ee36_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省职业教育发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d0de44d88
原文节选
第四条（节选）　县级以上人民政府应当加强对职业教育的领导、统筹协调和督导评估，将职业教育纳入国民经济和社会发展规划。
县级以上职责
-/
def check_19d7ba6ff740_4 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对职业教育的领导、统筹协调和督导评估，将职业教育纳入国民经济和社会发展规划", false⟩
theorem rule_19d7ba6ff740_4 (xs : List Entry) :
    review check_19d7ba6ff740_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_19d7ba6ff740_4 x :=
  witness _ _
example : tests check_19d7ba6ff740_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省职业教育发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d0de44d88
原文节选
第二十九条（节选）　任何组织和个人不得截留、挪用、克扣职业教育经费和学费。
普遍禁止
-/
def check_19d7ba6ff740_29 : Rule := ⟨.publicActors, "任何组织和个人", "截留、挪用、克扣职业教育经费和学费", true⟩
theorem rule_19d7ba6ff740_29 (xs : List Entry) :
    review check_19d7ba6ff740_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_19d7ba6ff740_29 x :=
  witness _ _
example : tests check_19d7ba6ff740_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第二十条（节选）　县级以上人民政府农业农村、草原行政主管部门应当分别依照各自的职责负责指导草原使用者和承包经营者，采取种植和储备饲草饲料、增加饲草饲料供应量、调剂处理牲畜、改良牲畜品种、优化畜群结构和提高出栏率等措施，合理利用草原。
县级以上职责
-/
def check_5b8b8f54d7cc_20 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、草原行政主管部门", "分别依照各自的职责负责指导草原使用者和承包经营者，采取种植和储备饲草饲料、增加饲草饲料供应量、调剂处理牲畜、改良牲畜品种、优化畜群结构和提高出栏率等措施，合理利用草原", false⟩
theorem rule_5b8b8f54d7cc_20 (xs : List Entry) :
    review check_5b8b8f54d7cc_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5b8b8f54d7cc_20 x :=
  witness _ _
example : tests check_5b8b8f54d7cc_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第二十九条（节选）　任何单位或者个人不得向草原排放工业废水、废气、废渣以及其他有害污染物。
普遍禁止
-/
def check_5b8b8f54d7cc_29 : Rule := ⟨.publicActors, "任何单位或者个人", "向草原排放工业废水、废气、废渣以及其他有害污染物", true⟩
theorem rule_5b8b8f54d7cc_29 (xs : List Entry) :
    review check_5b8b8f54d7cc_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5b8b8f54d7cc_29 x :=
  witness _ _
example : tests check_5b8b8f54d7cc_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d
原文节选
第十六条（节选）　各级人民政府应当将当年依法行政工作情况向同级人民代表大会常务委员会和上级人民政府报告。
各级职责
-/
def check_36cd3de60d74_16 : Rule := ⟨.localLevels, "各级人民政府", "将当年依法行政工作情况向同级人民代表大会常务委员会和上级人民政府报告", false⟩
theorem rule_36cd3de60d74_16 (xs : List Entry) :
    review check_36cd3de60d74_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_36cd3de60d74_16 x :=
  witness _ _
example : tests check_36cd3de60d74_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第二十二条（节选）　任何单位和个人不得收缴、扣留机动车号牌。
普遍禁止
-/
def check_00d78b626194_22 : Rule := ⟨.publicActors, "任何单位和个人", "收缴、扣留机动车号牌", true⟩
theorem rule_00d78b626194_22 (xs : List Entry) :
    review check_00d78b626194_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_00d78b626194_22 x :=
  witness _ _
example : tests check_00d78b626194_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第六条（节选）　县级以上人民政府有关部门应当按照各自职责，共同做好道路运输管理的相关工作。
县级以上职责
-/
def check_1e792596ecdc_6 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "按照各自职责，共同做好道路运输管理的相关工作", false⟩
theorem rule_1e792596ecdc_6 (xs : List Entry) :
    review check_1e792596ecdc_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1e792596ecdc_6 x :=
  witness _ _
example : tests check_1e792596ecdc_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第十八条（节选）　县级以上人民政府应当协调有关部门建立协作机制，完善进出境邮件、快件管理制度，推动落实便捷通关和相关优惠政策。
县级以上职责
-/
def check_8bdce6e75612_18 : Rule := ⟨.countyUp, "县级以上人民政府", "协调有关部门建立协作机制，完善进出境邮件、快件管理制度，推动落实便捷通关和相关优惠政策", false⟩
theorem rule_8bdce6e75612_18 (xs : List Entry) :
    review check_8bdce6e75612_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8bdce6e75612_18 x :=
  witness _ _
example : tests check_8bdce6e75612_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第四条（节选）　县级以上人民政府应当统筹安排资金，主要用于地震监测台网以及地震预警系统建设和运行、地震灾害防御基础工作、防震减灾知识宣传教育、地震应急准备、地震灾害紧急救援队伍建设与培训、防震减灾科技创新与成果应用、地震群测群防等工作。
县级以上职责
-/
def check_6f8d478bc6cb_4 : Rule := ⟨.countyUp, "县级以上人民政府", "统筹安排资金，主要用于地震监测台网以及地震预警系统建设和运行、地震灾害防御基础工作、防震减灾知识宣传教育、地震应急准备、地震灾害紧急救援队伍建设与培训、防震减灾科技创新与成果应用、地震群测群防等工作", false⟩
theorem rule_6f8d478bc6cb_4 (xs : List Entry) :
    review check_6f8d478bc6cb_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6f8d478bc6cb_4 x :=
  witness _ _
example : tests check_6f8d478bc6cb_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第十八条（节选）　任何单位和个人不得侵占、毁损、拆除或者擅自移动地震监测、预警设施。
普遍禁止
-/
def check_6f8d478bc6cb_18 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、毁损、拆除或者擅自移动地震监测、预警设施", true⟩
theorem rule_6f8d478bc6cb_18 (xs : List Entry) :
    review check_6f8d478bc6cb_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6f8d478bc6cb_18 x :=
  witness _ _
example : tests check_6f8d478bc6cb_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第二十八条（节选）　任何单位和个人不得制造、散布地震谣言。
普遍禁止
-/
def check_6f8d478bc6cb_28 : Rule := ⟨.publicActors, "任何单位和个人", "制造、散布地震谣言", true⟩
theorem rule_6f8d478bc6cb_28 (xs : List Entry) :
    review check_6f8d478bc6cb_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6f8d478bc6cb_28 x :=
  witness _ _
example : tests check_6f8d478bc6cb_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第五十九条（节选）　县级以上人民政府卫生健康、市场监管、药品监管等部门应当加强对抗震救灾所需食品、药品、建筑材料等物资的质量、价格的监督检查。
县级以上职责
-/
def check_6f8d478bc6cb_59 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、市场监管、药品监管等部门", "加强对抗震救灾所需食品、药品、建筑材料等物资的质量、价格的监督检查", false⟩
theorem rule_6f8d478bc6cb_59 (xs : List Entry) :
    review check_6f8d478bc6cb_59 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6f8d478bc6cb_59 x :=
  witness _ _
example : tests check_6f8d478bc6cb_59 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第六十条（节选）　县级以上人民政府财政、应急、民政、审计等有关部门应当加强对地震应急救援、地震灾后过渡性安置和恢复重建的资金、物资以及社会捐赠款物使用情况的监督管理。
县级以上职责
-/
def check_6f8d478bc6cb_60 : Rule := ⟨.countyUp, "县级以上人民政府财政、应急、民政、审计等有关部门", "加强对地震应急救援、地震灾后过渡性安置和恢复重建的资金、物资以及社会捐赠款物使用情况的监督管理", false⟩
theorem rule_6f8d478bc6cb_60 (xs : List Entry) :
    review check_6f8d478bc6cb_60 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6f8d478bc6cb_60 x :=
  witness _ _
example : tests check_6f8d478bc6cb_60 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文节选
第十五条（节选）　县级以上人民政府及其文化、教育主管部门应当支持陇剧院团、研究机构、高等学校、职业学校等开展陇剧基础研究、理论研究、学术交流，为陇剧保护、传承、创新、发展提供科学依据。
县级以上职责
-/
def check_41afca0ff24d_15 : Rule := ⟨.countyUp, "县级以上人民政府及其文化、教育主管部门", "支持陇剧院团、研究机构、高等学校、职业学校等开展陇剧基础研究、理论研究、学术交流，为陇剧保护、传承、创新、发展提供科学依据", false⟩
theorem rule_41afca0ff24d_15 (xs : List Entry) :
    review check_41afca0ff24d_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_41afca0ff24d_15 x :=
  witness _ _
example : tests check_41afca0ff24d_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当协助县级人民政府文化和旅游主管部门做好辖区内非物质文化遗产保护、保存工作。
乡镇和街道职责
-/
def check_3ff8b573fae6_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助县级人民政府文化和旅游主管部门做好辖区内非物质文化遗产保护、保存工作", false⟩
theorem rule_3ff8b573fae6_6 (xs : List Entry) :
    review check_3ff8b573fae6_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3ff8b573fae6_6 x :=
  witness _ _
example : tests check_3ff8b573fae6_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第四十九条（节选）　县级以上人民政府应当推进财政、发展改革、税务、审计、国资、自然资源和社保等部门数据信息系统与本级人大常委会预算联网监督系统的网络联通，配合本级人大常委会做好预算联网监督工作。
县级以上职责
-/
def check_82d8b8c1f167_49 : Rule := ⟨.countyUp, "县级以上人民政府", "推进财政、发展改革、税务、审计、国资、自然资源和社保等部门数据信息系统与本级人大常委会预算联网监督系统的网络联通，配合本级人大常委会做好预算联网监督工作", false⟩
theorem rule_82d8b8c1f167_49 (xs : List Entry) :
    review check_82d8b8c1f167_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_82d8b8c1f167_49 x :=
  witness _ _
example : tests check_82d8b8c1f167_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第五十条（节选）　任何单位或者个人不得压制和打击报复检举人、控告人。
普遍禁止
-/
def check_82d8b8c1f167_50 : Rule := ⟨.publicActors, "任何单位或者个人", "压制和打击报复检举人、控告人", true⟩
theorem rule_82d8b8c1f167_50 (xs : List Entry) :
    review check_82d8b8c1f167_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_82d8b8c1f167_50 x :=
  witness _ _
example : tests check_82d8b8c1f167_50 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照规定职责，协助上级人民政府、有关部门以及风景名胜区管理机构，做好相关工作。
乡镇和街道职责
-/
def check_32153ea0e1b6_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照规定职责，协助上级人民政府、有关部门以及风景名胜区管理机构，做好相关工作", false⟩
theorem rule_32153ea0e1b6_5 (xs : List Entry) :
    review check_32153ea0e1b6_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_32153ea0e1b6_5 x :=
  witness _ _
example : tests check_32153ea0e1b6_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第十五条（节选）　任何单位和个人不得擅自移动、毁损、拆除风景名胜区的界碑、界桩、安全设施和警示标识。
普遍禁止
-/
def check_d24f97614274_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、毁损、拆除风景名胜区的界碑、界桩、安全设施和警示标识", true⟩
theorem rule_d24f97614274_15 (xs : List Entry) :
    review check_d24f97614274_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d24f97614274_15 x :=
  witness _ _
example : tests check_d24f97614274_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
