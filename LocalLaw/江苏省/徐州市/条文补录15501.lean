import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文节选
第三十条（节选）　违反本条例第十八条第一款第一项、第二项、第六项、第七项、第八项规定的，由公安部门对养犬人处以五十元以上二百元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_eec5fca10179_30 : Rule :=
  ⟨"违反本条例第十八条第一款第一项、第二项、第六项、第七项、第八项规定的", "由公安部门对养犬人处以五十元以上二百元以下罚款", .impose⟩
theorem rule_eec5fca10179_30 (e : Evidence) :
    inspectCase check_eec5fca10179_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eec5fca10179_30.situation = .yes ∧ e.responseScope check_eec5fca10179_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eec5fca10179_30.branch e = .yes ∧
    e.record check_eec5fca10179_30.branch check_eec5fca10179_30.response = .yes :=
  documented_iff check_eec5fca10179_30 e
example : tests check_eec5fca10179_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文节选
第三十三条（节选）　犬只咬伤他人，养犬人未按规定及时将犬只送至犬只留检场所留检的，由公安部门处以五百元罚款，并将犬只送至留检场所。
明示条件分句·处罚条件及认定核对
-/
def check_eec5fca10179_33 : Rule :=
  ⟨"犬只咬伤他人，养犬人未按规定及时将犬只送至犬只留检场所留检的", "由公安部门处以五百元罚款，并将犬只送至留检场所", .impose⟩
theorem rule_eec5fca10179_33 (e : Evidence) :
    inspectCase check_eec5fca10179_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eec5fca10179_33.situation = .yes ∧ e.responseScope check_eec5fca10179_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eec5fca10179_33.branch e = .yes ∧
    e.record check_eec5fca10179_33.branch check_eec5fca10179_33.response = .yes :=
  documented_iff check_eec5fca10179_33 e
example : tests check_eec5fca10179_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第五十四条（节选）　自然资源和规划主管部门下达停止建设或者限期拆除决定后，当事人拒不执行的，由违法建设所在地县级以上人民政府责令相关部门依法采取查封施工现场、强制拆除等措施。
明示条件分句·责令事项及前提核对
-/
def check_759c76a728db_54 : Rule :=
  ⟨"自然资源和规划主管部门下达停止建设或者限期拆除决定后，当事人拒不执行的", "由违法建设所在地县级以上人民政府责令相关部门依法采取查封施工现场、强制拆除等措施", .rectify⟩
theorem rule_759c76a728db_54 (e : Evidence) :
    inspectCase check_759c76a728db_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_759c76a728db_54.situation = .yes ∧ e.responseScope check_759c76a728db_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_759c76a728db_54.branch e = .yes ∧
    e.record check_759c76a728db_54.branch check_759c76a728db_54.response = .yes :=
  documented_iff check_759c76a728db_54 e
example : tests check_759c76a728db_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
原文节选
第二十七条（节选）　违反本条例，体罚或者变相体罚学龄前儿童，侵占、破坏学前教育设施的，分别由教育行政部门、公安机关依据《中华人民共和国未成年人保护法》、《中华人民共和国治安管理处罚法》处理或者处罚。
明示条件分句·处罚条件及认定核对
-/
def check_1c57a82d2139_27 : Rule :=
  ⟨"违反本条例，体罚或者变相体罚学龄前儿童，侵占、破坏学前教育设施的", "分别由教育行政部门、公安机关依据《中华人民共和国未成年人保护法》、《中华人民共和国治安管理处罚法》处理或者处罚", .impose⟩
theorem rule_1c57a82d2139_27 (e : Evidence) :
    inspectCase check_1c57a82d2139_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c57a82d2139_27.situation = .yes ∧ e.responseScope check_1c57a82d2139_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c57a82d2139_27.branch e = .yes ∧
    e.record check_1c57a82d2139_27.branch check_1c57a82d2139_27.response = .yes :=
  documented_iff check_1c57a82d2139_27 e
example : tests check_1c57a82d2139_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
原文节选
第二十九条（节选）　教育、卫生、建设、公安等部门工作人员在学前教育管理工作中滥用职权、徇私舞弊、玩忽职守的，依法给予行政处分。
明示条件分句·处分对象及认定核对
-/
def check_1c57a82d2139_29 : Rule :=
  ⟨"教育、卫生、建设、公安等部门工作人员在学前教育管理工作中滥用职权、徇私舞弊、玩忽职守的", "依法给予行政处分", .discipline⟩
theorem rule_1c57a82d2139_29 (e : Evidence) :
    inspectCase check_1c57a82d2139_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c57a82d2139_29.situation = .yes ∧ e.responseScope check_1c57a82d2139_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c57a82d2139_29.branch e = .yes ∧
    e.record check_1c57a82d2139_29.branch check_1c57a82d2139_29.response = .yes :=
  documented_iff check_1c57a82d2139_29 e
example : tests check_1c57a82d2139_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《徐州市山林资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c
原文节选
第二十三条（节选）　违反本条例规定，法律、法规规定应当由其他行政管理部门处罚的，由相关行政管理部门依照有关法律、法规的规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_3c4888a1fbf9_23 : Rule :=
  ⟨"违反本条例规定，法律、法规规定应当由其他行政管理部门处罚的", "由相关行政管理部门依照有关法律、法规的规定处罚", .impose⟩
theorem rule_3c4888a1fbf9_23 (e : Evidence) :
    inspectCase check_3c4888a1fbf9_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3c4888a1fbf9_23.situation = .yes ∧ e.responseScope check_3c4888a1fbf9_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3c4888a1fbf9_23.branch e = .yes ∧
    e.record check_3c4888a1fbf9_23.branch check_3c4888a1fbf9_23.response = .yes :=
  documented_iff check_3c4888a1fbf9_23 e
example : tests check_3c4888a1fbf9_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第二十八条（节选）　违反本条例规定，用人单位未按照规定缴纳残疾人就业保障金的，由财政部门给予警告，责令限期缴纳；
明示条件分句·处罚条件及认定核对
-/
def check_77dfcd2e29d2_28 : Rule :=
  ⟨"违反本条例规定，用人单位未按照规定缴纳残疾人就业保障金的", "由财政部门给予警告，责令限期缴纳", .impose⟩
theorem rule_77dfcd2e29d2_28 (e : Evidence) :
    inspectCase check_77dfcd2e29d2_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_77dfcd2e29d2_28.situation = .yes ∧ e.responseScope check_77dfcd2e29d2_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_77dfcd2e29d2_28.branch e = .yes ∧
    e.record check_77dfcd2e29d2_28.branch check_77dfcd2e29d2_28.response = .yes :=
  documented_iff check_77dfcd2e29d2_28 e
example : tests check_77dfcd2e29d2_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第五十七条（节选）　消防救援机构及其工作人员违反本条例第四十七条规定的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_87418de26d2b_57 : Rule :=
  ⟨"消防救援机构及其工作人员违反本条例第四十七条规定的", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_87418de26d2b_57 (e : Evidence) :
    inspectCase check_87418de26d2b_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_87418de26d2b_57.situation = .yes ∧ e.responseScope check_87418de26d2b_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_87418de26d2b_57.branch e = .yes ∧
    e.record check_87418de26d2b_57.branch check_87418de26d2b_57.response = .yes :=
  documented_iff check_87418de26d2b_57 e
example : tests check_87418de26d2b_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《徐州市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
原文节选
第三十一条（节选）　拒绝、阻碍爱国卫生执法人员执行公务的，由公安部门依照《中华人民共和国治安管理处罚法》进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_e049e6c4dd10_31 : Rule :=
  ⟨"拒绝、阻碍爱国卫生执法人员执行公务的", "由公安部门依照《中华人民共和国治安管理处罚法》进行处罚", .impose⟩
theorem rule_e049e6c4dd10_31 (e : Evidence) :
    inspectCase check_e049e6c4dd10_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e049e6c4dd10_31.situation = .yes ∧ e.responseScope check_e049e6c4dd10_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e049e6c4dd10_31.branch e = .yes ∧
    e.record check_e049e6c4dd10_31.branch check_e049e6c4dd10_31.response = .yes :=
  documented_iff check_e049e6c4dd10_31 e
example : tests check_e049e6c4dd10_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
