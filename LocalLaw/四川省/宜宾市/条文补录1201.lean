import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第六十八条（节选）　市人民代表大会及其常务委员会制定的地方性法规公布后，其公告、法规文本以及法规草案的说明、审议结果报告等，应当及时在宜宾市人民代表大会常务委员会公报、宜宾人大网以及宜宾日报上刊载。
及时办理
-/
def check_6debdb6cee23_68 : Rule := ⟨.time, "市人民代表大会及其常务委员会制定的地方性法规公布后，其公告、法规文本以及法规草案的说明、审议结果报告等，", "及时", "在宜宾市人民代表大会常务委员会公报、宜宾人大网以及宜宾日报上刊载"⟩
theorem rule_6debdb6cee23_68 (e : Evidence) :
    review check_6debdb6cee23_68 e = .complete ↔ fulfilled check_6debdb6cee23_68 e :=
  complete_iff check_6debdb6cee23_68 e
example : tests check_6debdb6cee23_68 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第十五条（节选）　乡（镇）人民政府、街道办事处和村民委员会在巡查监管中，发现农村生活环境污染行为的，应当及时制止并报告相关主管部门。
及时办理
-/
def check_b4f1c5c264b9_15 : Rule := ⟨.time, "乡（镇）人民政府、街道办事处和村民委员会在巡查监管中，发现农村生活环境污染行为的，", "及时", "制止并报告相关主管部门"⟩
theorem rule_b4f1c5c264b9_15 (e : Evidence) :
    review check_b4f1c5c264b9_15 e = .complete ↔ fulfilled check_b4f1c5c264b9_15 e :=
  complete_iff check_b4f1c5c264b9_15 e
example : tests check_b4f1c5c264b9_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第十九条（节选）　责任人应当及时按照规定清扫、投放责任区内的垃圾。
及时办理
-/
def check_b4f1c5c264b9_19 : Rule := ⟨.time, "责任人", "及时", "按照规定清扫、投放责任区内的垃圾"⟩
theorem rule_b4f1c5c264b9_19 (e : Evidence) :
    review check_b4f1c5c264b9_19 e = .complete ↔ fulfilled check_b4f1c5c264b9_19 e :=
  complete_iff check_b4f1c5c264b9_19 e
example : tests check_b4f1c5c264b9_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第十九条（节选）　市人民政府、南广河流域县级人民政府水行政主管部门应当会同有关部门根据南广河流域水资源调度方案、年度预测来水量，
会同办理
-/
def check_3e0cae0666fa_19 : Rule := ⟨.joint, "市人民政府、南广河流域县级人民政府水行政主管部门", "会同有关部门", "根据南广河流域水资源调度方案、年度预测来水量"⟩
theorem rule_3e0cae0666fa_19 (e : Evidence) :
    review check_3e0cae0666fa_19 e = .complete ↔ fulfilled check_3e0cae0666fa_19 e :=
  complete_iff check_3e0cae0666fa_19 e
example : tests check_3e0cae0666fa_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第二十一条（节选）　市人民政府、南广河流域县级人民政府水行政主管部门应当会同有关部门确定南广河流域河流生态流量管控指标，
会同办理
-/
def check_3e0cae0666fa_21 : Rule := ⟨.joint, "市人民政府、南广河流域县级人民政府水行政主管部门", "会同有关部门", "确定南广河流域河流生态流量管控指标"⟩
theorem rule_3e0cae0666fa_21 (e : Evidence) :
    review check_3e0cae0666fa_21 e = .complete ↔ fulfilled check_3e0cae0666fa_21 e :=
  complete_iff check_3e0cae0666fa_21 e
example : tests check_3e0cae0666fa_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第二十二条（节选）　市人民政府、南广河流域县级人民政府水行政主管部门应当会同有关部门加强地下水监测，
会同办理
-/
def check_3e0cae0666fa_22 : Rule := ⟨.joint, "市人民政府、南广河流域县级人民政府水行政主管部门", "会同有关部门", "加强地下水监测"⟩
theorem rule_3e0cae0666fa_22 (e : Evidence) :
    review check_3e0cae0666fa_22 e = .complete ↔ fulfilled check_3e0cae0666fa_22 e :=
  complete_iff check_3e0cae0666fa_22 e
example : tests check_3e0cae0666fa_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第四十一条（节选）　企业事业单位发生事故或者其他突发性事件，造成或者可能造成水污染事故的，应当立即启动应急预案，
立即办理
-/
def check_3e0cae0666fa_41 : Rule := ⟨.time, "企业事业单位发生事故或者其他突发性事件，造成或者可能造成水污染事故的，", "立即", "启动应急预案"⟩
theorem rule_3e0cae0666fa_41 (e : Evidence) :
    review check_3e0cae0666fa_41 e = .complete ↔ fulfilled check_3e0cae0666fa_41 e :=
  complete_iff check_3e0cae0666fa_41 e
example : tests check_3e0cae0666fa_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第七条（节选）　城镇中的单位和有劳动能力的公民，应当依照国家和省的相关规定履行植树或者其他绿化义务。
依指定依据办理
-/
def check_861b96fa9ff0_7 : Rule := ⟨.basis, "城镇中的单位和有劳动能力的公民，", "依照国家和省的相关规定", "履行植树或者其他绿化义务"⟩
theorem rule_861b96fa9ff0_7 (e : Evidence) :
    review check_861b96fa9ff0_7 e = .complete ↔ fulfilled check_861b96fa9ff0_7 e :=
  complete_iff check_861b96fa9ff0_7 e
example : tests check_861b96fa9ff0_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第四十二条（节选）　市、县级人民政府应当定期向同级人民代表大会常务委员会报告重点绿地的保护情况。
周期办理
-/
def check_861b96fa9ff0_42 : Rule := ⟨.period, "市、县级人民政府", "定期", "向同级人民代表大会常务委员会报告重点绿地的保护情况"⟩
theorem rule_861b96fa9ff0_42 (e : Evidence) :
    review check_861b96fa9ff0_42 e = .complete ↔ fulfilled check_861b96fa9ff0_42 e :=
  complete_iff check_861b96fa9ff0_42 e
example : tests check_861b96fa9ff0_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
原文节选
第三十条（节选）　翠屏区人民政府应当会同李庄古镇景区管理机构加强垃圾站点的标准化建设，
会同办理
-/
def check_d25f127fa427_30 : Rule := ⟨.joint, "翠屏区人民政府", "会同李庄古镇景区管理机构", "加强垃圾站点的标准化建设"⟩
theorem rule_d25f127fa427_30 (e : Evidence) :
    review check_d25f127fa427_30 e = .complete ↔ fulfilled check_d25f127fa427_30 e :=
  complete_iff check_d25f127fa427_30 e
example : tests check_d25f127fa427_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文节选
第七条（节选）　市、县级人民政府公安机关交通管理、市场监督管理、消防救援等相关部门应当向社会公布接受投诉举报的方式，
社会公开
-/
def check_9c7c73fd3ca0_7 : Rule := ⟨.publicNotice, "市、县级人民政府公安机关交通管理、市场监督管理、消防救援等相关部门", "向社会", "公布接受投诉举报的方式"⟩
theorem rule_9c7c73fd3ca0_7 (e : Evidence) :
    review check_9c7c73fd3ca0_7 e = .complete ↔ fulfilled check_9c7c73fd3ca0_7 e :=
  complete_iff check_9c7c73fd3ca0_7 e
example : tests check_9c7c73fd3ca0_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文节选
第十八条（节选）　工程竣工后，应当及时清理施工场地，
及时办理
-/
def check_17c773133541_18 : Rule := ⟨.time, "工程竣工后，", "及时", "清理施工场地"⟩
theorem rule_17c773133541_18 (e : Evidence) :
    review check_17c773133541_18 e = .complete ↔ fulfilled check_17c773133541_18 e :=
  complete_iff check_17c773133541_18 e
example : tests check_17c773133541_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜宾市茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95
原文节选
第十一条（节选）　列入名录的茶文化资源濒临损毁、灭失，且确有必要采取抢救性保护措施的，市、县级人民政府应当及时采取抢救性保护措施。
及时办理
-/
def check_e092c89d0bea_11 : Rule := ⟨.time, "列入名录的茶文化资源濒临损毁、灭失，且确有必要采取抢救性保护措施的，市、县级人民政府", "及时", "采取抢救性保护措施"⟩
theorem rule_e092c89d0bea_11 (e : Evidence) :
    review check_e092c89d0bea_11 e = .complete ↔ fulfilled check_e092c89d0bea_11 e :=
  complete_iff check_e092c89d0bea_11 e
example : tests check_e092c89d0bea_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜宾市茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95
原文节选
第二十二条（节选）　市、县级人民政府农业农村主管部门应当会同标准化等主管部门开展茶产业标准化建设，
会同办理
-/
def check_e092c89d0bea_22 : Rule := ⟨.joint, "市、县级人民政府农业农村主管部门", "会同标准化等主管部门", "开展茶产业标准化建设"⟩
theorem rule_e092c89d0bea_22 (e : Evidence) :
    review check_e092c89d0bea_22 e = .complete ↔ fulfilled check_e092c89d0bea_22 e :=
  complete_iff check_e092c89d0bea_22 e
example : tests check_e092c89d0bea_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜宾市茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95
原文节选
第二十五条（节选）　市、县级人民政府农业农村主管部门应当会同人力资源社会保障、教育等相关部门加强人才培育，
会同办理
-/
def check_e092c89d0bea_25 : Rule := ⟨.joint, "市、县级人民政府农业农村主管部门", "会同人力资源社会保障、教育等相关部门", "加强人才培育"⟩
theorem rule_e092c89d0bea_25 (e : Evidence) :
    review check_e092c89d0bea_25 e = .complete ↔ fulfilled check_e092c89d0bea_25 e :=
  complete_iff check_e092c89d0bea_25 e
example : tests check_e092c89d0bea_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文节选
第三十二条（节选）　对现役军人、消防救援人员、残疾人、老年人、在校学生等游客，应当按照有关规定实行票价优惠。
依指定依据办理
-/
def check_f07a1a038f03_32 : Rule := ⟨.basis, "对现役军人、消防救援人员、残疾人、老年人、在校学生等游客，", "按照有关规定", "实行票价优惠"⟩
theorem rule_f07a1a038f03_32 (e : Evidence) :
    review check_f07a1a038f03_32 e = .complete ↔ fulfilled check_f07a1a038f03_32 e :=
  complete_iff check_f07a1a038f03_32 e
example : tests check_f07a1a038f03_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文节选
第四十二条（节选）　长宁县、江安县人民政府应当会同蜀南竹海风景名胜区管理机构统筹使用相关涉农财政资金，
会同办理
-/
def check_f07a1a038f03_42 : Rule := ⟨.joint, "长宁县、江安县人民政府", "会同蜀南竹海风景名胜区管理机构", "统筹使用相关涉农财政资金"⟩
theorem rule_f07a1a038f03_42 (e : Evidence) :
    review check_f07a1a038f03_42 e = .complete ↔ fulfilled check_f07a1a038f03_42 e :=
  complete_iff check_f07a1a038f03_42 e
example : tests check_f07a1a038f03_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文节选
第十八条（节选）　违法建设引发或者可能引发危害公共安全等情形的，查处机关应当立即采取防范措施，
立即办理
-/
def check_dbf9364c4ded_18 : Rule := ⟨.time, "违法建设引发或者可能引发危害公共安全等情形的，查处机关", "立即", "采取防范措施"⟩
theorem rule_dbf9364c4ded_18 (e : Evidence) :
    review check_dbf9364c4ded_18 e = .complete ↔ fulfilled check_dbf9364c4ded_18 e :=
  complete_iff check_dbf9364c4ded_18 e
example : tests check_dbf9364c4ded_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
