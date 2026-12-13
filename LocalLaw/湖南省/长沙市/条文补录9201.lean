import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第三条（节选）　本条例所称住房公积金，是指在职职工个人及其所在单位按照职工工资一定比例逐月缴存的长期住房储金。
术语与末尾属类同一对象核对
-/
def check_1d3b17c1168b_3 : Rule :=
  ⟨"住房公积金", "在职职工个人及其所在单位按照职工工资一定比例逐月缴存", "长期住房储金", none⟩
theorem rule_1d3b17c1168b_3 (e : Evidence) :
    positive (review check_1d3b17c1168b_3 e) ↔ confirmed check_1d3b17c1168b_3 e :=
  positive_iff check_1d3b17c1168b_3 e
example : tests check_1d3b17c1168b_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第四十七条（节选）　（三）计划生育特殊家庭，是指独生子女发生伤残且伤病残等级被依法鉴定达到三级及以上或者死亡、未再生育或者收养子女的家庭；
分项释义同一对象核对
-/
def check_74641ee329ee_47 : Rule :=
  ⟨"计划生育特殊家庭", "独生子女发生伤残且伤病残等级被依法鉴定达到三级及以上或者死亡、未再生育或者收养子女", "家庭", none⟩
theorem rule_74641ee329ee_47 (e : Evidence) :
    positive (review check_74641ee329ee_47 e) ↔ confirmed check_74641ee329ee_47 e :=
  positive_iff check_74641ee329ee_47 e
example : tests check_74641ee329ee_47 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第三十五条（节选）　（一）道路测试，是指在指定路段、区域对自动驾驶汽车的自动驾驶功能进行测试的活动。
分项释义同一对象核对
-/
def check_4f34282a3343_35 : Rule :=
  ⟨"道路测试", "在指定路段、区域对自动驾驶汽车的自动驾驶功能进行测试", "活动", none⟩
theorem rule_4f34282a3343_35 (e : Evidence) :
    positive (review check_4f34282a3343_35 e) ↔ confirmed check_4f34282a3343_35 e :=
  positive_iff check_4f34282a3343_35 e
example : tests check_4f34282a3343_35 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
