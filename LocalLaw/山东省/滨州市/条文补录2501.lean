import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文节选
第十九条（节选）　中小学校、校外配餐机构、校外托管机构应当严格遵守法律、法规和食品安全标准，
办理程度核对
-/
def check_04e56690c44c_19 : Rule := ⟨"中小学校、校外配餐机构、校外托管机构", .quality, "严格", "遵守法律、法规和食品安全标准"⟩
theorem rule_04e56690c44c_19 (e : Evidence) :
    review check_04e56690c44c_19 e = .met ↔ fulfilled check_04e56690c44c_19 e :=
  met_iff check_04e56690c44c_19 e
example : tests check_04e56690c44c_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第十六条（节选）　供热企业与热用户应当依法签订供用热合同，
行动合法性核对
-/
def check_5d7cb166ef77_16 : Rule := ⟨"供热企业与热用户", .lawful, "依法", "签订供用热合同"⟩
theorem rule_5d7cb166ef77_16 (e : Evidence) :
    review check_5d7cb166ef77_16 e = .met ↔ fulfilled check_5d7cb166ef77_16 e :=
  met_iff check_5d7cb166ef77_16 e
example : tests check_5d7cb166ef77_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滨州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0755940d90
原文节选
第十八条（节选）　实行政府定价的停车场，应当合理确定免费停放时长，
办理程度核对
-/
def check_7656ce213235_18 : Rule := ⟨"实行政府定价的停车场，", .quality, "合理", "确定免费停放时长"⟩
theorem rule_7656ce213235_18 (e : Evidence) :
    review check_7656ce213235_18 e = .met ↔ fulfilled check_7656ce213235_18 e :=
  met_iff check_7656ce213235_18 e
example : tests check_7656ce213235_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第十三条（节选）　编制立法规划和年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_de3dc0281809_13 : Rule := ⟨"编制立法规划和年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_de3dc0281809_13 (e : Evidence) :
    review check_de3dc0281809_13 e = .met ↔ fulfilled check_de3dc0281809_13 e :=
  met_iff check_de3dc0281809_13 e
example : tests check_de3dc0281809_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第十四条（节选）　规划建设的地下工程，除因地质等原因不能建设的，建设单位应当按照规划要求进行建设。
行动与明示依据核对
-/
def check_0c9ba6bfcf7f_14 : Rule := ⟨"规划建设的地下工程，除因地质等原因不能建设的，建设单位", .reference, "按照规划要求", "进行建设"⟩
theorem rule_0c9ba6bfcf7f_14 (e : Evidence) :
    review check_0c9ba6bfcf7f_14 e = .met ↔ fulfilled check_0c9ba6bfcf7f_14 e :=
  met_iff check_0c9ba6bfcf7f_14 e
example : tests check_0c9ba6bfcf7f_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第二十二条（节选）　人防、消防、商品房销售管理等部门和施工图审查机构，应当依据城乡规划主管部门审定的建设工程设计方案进行相关审查。
行动与明示依据核对
-/
def check_0c9ba6bfcf7f_22 : Rule := ⟨"人防、消防、商品房销售管理等部门和施工图审查机构，", .reference, "依据城乡规划主管部门审定的建设工程设计方案", "进行相关审查"⟩
theorem rule_0c9ba6bfcf7f_22 (e : Evidence) :
    review check_0c9ba6bfcf7f_22 e = .met ↔ fulfilled check_0c9ba6bfcf7f_22 e :=
  met_iff check_0c9ba6bfcf7f_22 e
example : tests check_0c9ba6bfcf7f_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第二十九条（节选）　负责城区道路及附属设施养护、维修的单位，应当严格执行养护、维修的技术规范，
办理程度核对
-/
def check_ab4a4b09ee0a_29 : Rule := ⟨"负责城区道路及附属设施养护、维修的单位，", .quality, "严格", "执行养护、维修的技术规范"⟩
theorem rule_ab4a4b09ee0a_29 (e : Evidence) :
    review check_ab4a4b09ee0a_29 e = .met ↔ fulfilled check_ab4a4b09ee0a_29 e :=
  met_iff check_ab4a4b09ee0a_29 e
example : tests check_ab4a4b09ee0a_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第五条（节选）　市、县（市、区）人民政府应当科学安排城市绿地建设、养护和管理资金，
办理程度核对
-/
def check_2047fc9d98bc_5 : Rule := ⟨"市、县（市、区）人民政府", .quality, "科学", "安排城市绿地建设、养护和管理资金"⟩
theorem rule_2047fc9d98bc_5 (e : Evidence) :
    review check_2047fc9d98bc_5 e = .met ↔ fulfilled check_2047fc9d98bc_5 e :=
  met_iff check_2047fc9d98bc_5 e
example : tests check_2047fc9d98bc_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第六条（节选）　市、县（市）人民政府应当按照规定组织编制重要地段景观、户外广告、照明、停车场、集贸市场、环境卫生等专项规划，
行动与明示依据核对
-/
def check_2db1b8a357d7_6 : Rule := ⟨"市、县（市）人民政府", .reference, "按照规定", "组织编制重要地段景观、户外广告、照明、停车场、集贸市场、环境卫生等专项规划"⟩
theorem rule_2db1b8a357d7_6 (e : Evidence) :
    review check_2db1b8a357d7_6 e = .met ↔ fulfilled check_2db1b8a357d7_6 e :=
  met_iff check_2db1b8a357d7_6 e
example : tests check_2db1b8a357d7_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第四十三条（节选）　产生生活垃圾、建筑垃圾的单位和个人，应当按照市、县（市、区）人民政府物价部门核定的收费标准缴纳处理费用。
行动与明示依据核对
-/
def check_2db1b8a357d7_43 : Rule := ⟨"产生生活垃圾、建筑垃圾的单位和个人，", .reference, "按照市、县（市、区）人民政府物价部门核定的收费标准", "缴纳处理费用"⟩
theorem rule_2db1b8a357d7_43 (e : Evidence) :
    review check_2db1b8a357d7_43 e = .met ↔ fulfilled check_2db1b8a357d7_43 e :=
  met_iff check_2db1b8a357d7_43 e
example : tests check_2db1b8a357d7_43 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第二十九条（节选）　海岸带内海域和陆域建设项目应当依法实行生态环境影响评价制度。
行动合法性核对
-/
def check_f21cdff5701b_29 : Rule := ⟨"海岸带内海域和陆域建设项目", .lawful, "依法", "实行生态环境影响评价制度"⟩
theorem rule_f21cdff5701b_29 (e : Evidence) :
    review check_f21cdff5701b_29 e = .met ↔ fulfilled check_f21cdff5701b_29 e :=
  met_iff check_f21cdff5701b_29 e
example : tests check_f21cdff5701b_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滨州市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e0754dd6d0280
原文节选
第十条（节选）　对需要配套建设岸基设施、渔业码头、游客服务中心等的海洋牧场，市、沿海县（区）人民政府应当依法给予用地用海支持。
行动合法性核对
-/
def check_32e6baa2528e_10 : Rule := ⟨"对需要配套建设岸基设施、渔业码头、游客服务中心等的海洋牧场，市、沿海县（区）人民政府", .lawful, "依法", "给予用地用海支持"⟩
theorem rule_32e6baa2528e_10 (e : Evidence) :
    review check_32e6baa2528e_10 e = .met ↔ fulfilled check_32e6baa2528e_10 e :=
  met_iff check_32e6baa2528e_10 e
example : tests check_32e6baa2528e_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《滨州市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e0754dd6d0280
原文节选
第十七条（节选）　海洋牧场平台应当严格执行安全生产和消防安全管理规定，
办理程度核对
-/
def check_32e6baa2528e_17 : Rule := ⟨"海洋牧场平台", .quality, "严格", "执行安全生产和消防安全管理规定"⟩
theorem rule_32e6baa2528e_17 (e : Evidence) :
    review check_32e6baa2528e_17 e = .met ↔ fulfilled check_32e6baa2528e_17 e :=
  met_iff check_32e6baa2528e_17 e
example : tests check_32e6baa2528e_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
