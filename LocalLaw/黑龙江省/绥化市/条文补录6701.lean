import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第二十六条（节选）　提案人组织起草地方性法规草案，可以邀请市人民代表大会有关专门委员会、常务委员会法制工作机构提前参与。
同一记录可选事项核对
-/
def check_6afa2c987780_26 : Rule :=
  ⟨"提案人组织起草地方性法规草案，可以", true, .actInvite, "市人民代表大会有关专门委员会、常务委员会法制工作机构提前参与"⟩
theorem rule_6afa2c987780_26 (e : Evidence) :
    review check_6afa2c987780_26 e = .matched ↔ backed check_6afa2c987780_26 e :=
  matched_iff check_6afa2c987780_26 e
example : tests check_6afa2c987780_26 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《绥化市保护松花江新发饮用水水源规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a72e57a56e2
原文节选
第十二条（节选）　穿越松花江新发饮用水水源二级保护区的公路、铁路、桥梁以及非排放污染物的地下管道（线），建设单位或者管理单位应当设置警示标志、隔离防护设施和事故应急防护设施，
同一记录办理事项核对
-/
def check_bd0653492104_12 : Rule :=
  ⟨"穿越松花江新发饮用水水源二级保护区的公路、铁路、桥梁以及非排放污染物的地下管道（线），建设单位或者管理单位应当", false, .actSetUp, "警示标志、隔离防护设施和事故应急防护设施"⟩
theorem rule_bd0653492104_12 (e : Evidence) :
    review check_bd0653492104_12 e = .matched ↔ backed check_bd0653492104_12 e :=
  matched_iff check_bd0653492104_12 e
example : tests check_bd0653492104_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第四十二条（节选）　市容环境主管部门或者其他有关行政管理部门应当建立城市市容和环境卫生管理信用制度，
同一记录办理事项核对
-/
def check_210b5451dcb0_42 : Rule :=
  ⟨"市容环境主管部门或者其他有关行政管理部门应当", false, .actBuild, "城市市容和环境卫生管理信用制度"⟩
theorem rule_210b5451dcb0_42 (e : Evidence) :
    review check_210b5451dcb0_42 e = .matched ↔ backed check_210b5451dcb0_42 e :=
  matched_iff check_210b5451dcb0_42 e
example : tests check_210b5451dcb0_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《绥化市小型农田水利设施建设与管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9d148ef4e6f
原文节选
第二十二条（节选）　市、县（市、区）农业农村主管部门以及乡（镇）人民政府应当建立健全违法行为投诉举报制度，
同一记录办理事项核对
-/
def check_eb61a839c594_22 : Rule :=
  ⟨"市、县（市、区）农业农村主管部门以及乡（镇）人民政府应当", false, .actBuildAndImprove, "违法行为投诉举报制度"⟩
theorem rule_eb61a839c594_22 (e : Evidence) :
    review check_eb61a839c594_22 e = .matched ↔ backed check_eb61a839c594_22 e :=
  matched_iff check_eb61a839c594_22 e
example : tests check_eb61a839c594_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第二十四条（节选）　从事停车设施经营的自然人、法人及非法人组织应当办理市场主体登记等手续。
同一记录办理事项核对
-/
def check_ccd3b0747a7a_24 : Rule :=
  ⟨"从事停车设施经营的自然人、法人及非法人组织应当", false, .actProcess, "市场主体登记等手续"⟩
theorem rule_ccd3b0747a7a_24 (e : Evidence) :
    review check_ccd3b0747a7a_24 e = .matched ↔ backed check_ccd3b0747a7a_24 e :=
  matched_iff check_ccd3b0747a7a_24 e
example : tests check_ccd3b0747a7a_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文节选
第四条（节选）　餐厨废弃物管理应当遵循政府主导、社会参与、综合利用的原则，
同一记录办理事项核对
-/
def check_da97ba154304_4 : Rule :=
  ⟨"餐厨废弃物管理应当", false, .actFollow, "政府主导、社会参与、综合利用的原则"⟩
theorem rule_da97ba154304_4 (e : Evidence) :
    review check_da97ba154304_4 e = .matched ↔ backed check_da97ba154304_4 e :=
  matched_iff check_da97ba154304_4 e
example : tests check_da97ba154304_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
