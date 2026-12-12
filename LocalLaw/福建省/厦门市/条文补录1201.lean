import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第三十六条（节选）　相关单位应当如实向代表说明情况，
如实提供
-/
def check_f8b6c7fc22d6_36 : Rule := ⟨.truthful, "相关单位", "如实", "向代表说明情况"⟩
theorem rule_f8b6c7fc22d6_36 (e : Evidence) :
    review check_f8b6c7fc22d6_36 e = .complete ↔ fulfilled check_f8b6c7fc22d6_36 e :=
  complete_iff check_f8b6c7fc22d6_36 e
example : tests check_f8b6c7fc22d6_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第二十八条（节选）　用人单位在接受检查时，应当如实报告情况，
如实提供
-/
def check_6a04c9e59538_28 : Rule := ⟨.truthful, "用人单位在接受检查时，", "如实", "报告情况"⟩
theorem rule_6a04c9e59538_28 (e : Evidence) :
    review check_6a04c9e59538_28 e = .complete ↔ fulfilled check_6a04c9e59538_28 e :=
  complete_iff check_6a04c9e59538_28 e
example : tests check_6a04c9e59538_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第十七条（节选）　出现破旧、污损，或者存在安全隐患、失去使用价值的，设置者或者管理者应当及时维修、更新或者拆除。
及时办理
-/
def check_d60bbb56fa37_17 : Rule := ⟨.time, "出现破旧、污损，或者存在安全隐患、失去使用价值的，设置者或者管理者", "及时", "维修、更新或者拆除"⟩
theorem rule_d60bbb56fa37_17 (e : Evidence) :
    review check_d60bbb56fa37_17 e = .complete ↔ fulfilled check_d60bbb56fa37_17 e :=
  complete_iff check_d60bbb56fa37_17 e
example : tests check_d60bbb56fa37_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第三十九条（节选）　排水户因意外事故，致使有毒有害或者易燃易爆物质进入排水管道，应当立即采取紧急措施并报告市政行政主管部门。
立即办理
-/
def check_18b1a9e58074_39 : Rule := ⟨.time, "排水户因意外事故，致使有毒有害或者易燃易爆物质进入排水管道，", "立即", "采取紧急措施并报告市政行政主管部门"⟩
theorem rule_18b1a9e58074_39 (e : Evidence) :
    review check_18b1a9e58074_39 e = .complete ↔ fulfilled check_18b1a9e58074_39 e :=
  complete_iff check_18b1a9e58074_39 e
example : tests check_18b1a9e58074_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《厦门市归侨侨眷权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5
原文节选
第十条（节选）　本人应当按照有关规定向原单位提供生存证明。
依指定依据办理
-/
def check_7d9ddf058f06_10 : Rule := ⟨.basis, "本人", "按照有关规定", "向原单位提供生存证明"⟩
theorem rule_7d9ddf058f06_10 (e : Evidence) :
    review check_7d9ddf058f06_10 e = .complete ↔ fulfilled check_7d9ddf058f06_10 e :=
  complete_iff check_7d9ddf058f06_10 e
example : tests check_7d9ddf058f06_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《厦门市归侨侨眷权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5
原文节选
第二十一条（节选）　依法拆除归侨、侨眷的私有房屋，拆迁人应当按照法律、法规的规定给予补偿、安置。
依指定依据办理
-/
def check_7d9ddf058f06_21 : Rule := ⟨.basis, "依法拆除归侨、侨眷的私有房屋，拆迁人", "按照法律、法规的规定", "给予补偿、安置"⟩
theorem rule_7d9ddf058f06_21 (e : Evidence) :
    review check_7d9ddf058f06_21 e = .complete ↔ fulfilled check_7d9ddf058f06_21 e :=
  complete_iff check_7d9ddf058f06_21 e
example : tests check_7d9ddf058f06_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第二十三条（节选）　船舶失控或者遇有沉没危险时，船长以及船舶所有人、经营人应当立即采取有效措施，
立即办理
-/
def check_476dde04e2fc_23 : Rule := ⟨.time, "船舶失控或者遇有沉没危险时，船长以及船舶所有人、经营人", "立即", "采取有效措施"⟩
theorem rule_476dde04e2fc_23 (e : Evidence) :
    review check_476dde04e2fc_23 e = .complete ↔ fulfilled check_476dde04e2fc_23 e :=
  complete_iff check_476dde04e2fc_23 e
example : tests check_476dde04e2fc_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第二十六条（节选）　损坏设施的，应当立即报告海事机构和相关部门，
立即办理
-/
def check_476dde04e2fc_26 : Rule := ⟨.time, "损坏设施的，", "立即", "报告海事机构和相关部门"⟩
theorem rule_476dde04e2fc_26 (e : Evidence) :
    review check_476dde04e2fc_26 e = .complete ↔ fulfilled check_476dde04e2fc_26 e :=
  complete_iff check_476dde04e2fc_26 e
example : tests check_476dde04e2fc_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第三十四条（节选）　港口、航道、航标等管理单位和码头经营人应当及时对港口设施、航道、航标、码头设施进行检查，
及时办理
-/
def check_476dde04e2fc_34 : Rule := ⟨.time, "港口、航道、航标等管理单位和码头经营人", "及时", "对港口设施、航道、航标、码头设施进行检查"⟩
theorem rule_476dde04e2fc_34 (e : Evidence) :
    review check_476dde04e2fc_34 e = .complete ↔ fulfilled check_476dde04e2fc_34 e :=
  complete_iff check_476dde04e2fc_34 e
example : tests check_476dde04e2fc_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第四十条（节选）　港口行政管理部门应当定期向社会公告核定的危险货物码头（泊位）。
周期办理
-/
def check_476dde04e2fc_40 : Rule := ⟨.period, "港口行政管理部门", "定期", "向社会公告核定的危险货物码头（泊位）"⟩
theorem rule_476dde04e2fc_40 (e : Evidence) :
    review check_476dde04e2fc_40 e = .complete ↔ fulfilled check_476dde04e2fc_40 e :=
  complete_iff check_476dde04e2fc_40 e
example : tests check_476dde04e2fc_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第二条（节选）　市、区人民政府应当每年向本级人民代表大会或者人民代表大会常务委员会报告本辖区生态环境状况和生态环境保护目标完成情况，
逐年办理
-/
def check_993539fdd7ec_2 : Rule := ⟨.period, "市、区人民政府", "每年", "向本级人民代表大会或者人民代表大会常务委员会报告本辖区生态环境状况和生态环境保护目标完成情况"⟩
theorem rule_993539fdd7ec_2 (e : Evidence) :
    review check_993539fdd7ec_2 e = .complete ↔ fulfilled check_993539fdd7ec_2 e :=
  complete_iff check_993539fdd7ec_2 e
example : tests check_993539fdd7ec_2 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第二十条（节选）　生态环境主管部门应当定期组织对入海、入河排污口出水水质进行监测并向社会公布。
周期办理
-/
def check_993539fdd7ec_20 : Rule := ⟨.period, "生态环境主管部门", "定期", "组织对入海、入河排污口出水水质进行监测并向社会公布"⟩
theorem rule_993539fdd7ec_20 (e : Evidence) :
    review check_993539fdd7ec_20 e = .complete ↔ fulfilled check_993539fdd7ec_20 e :=
  complete_iff check_993539fdd7ec_20 e
example : tests check_993539fdd7ec_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第八条（节选）　社会保障性住房的地段、户型、面积、价格、交付期限及供给对象等信息应当及时向社会公布。
及时办理
-/
def check_8714938a5e45_8 : Rule := ⟨.time, "社会保障性住房的地段、户型、面积、价格、交付期限及供给对象等信息", "及时", "向社会公布"⟩
theorem rule_8714938a5e45_8 (e : Evidence) :
    review check_8714938a5e45_8 e = .complete ↔ fulfilled check_8714938a5e45_8 e :=
  complete_iff check_8714938a5e45_8 e
example : tests check_8714938a5e45_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第三十六条（节选）　社会保障性住房住户应当及时缴纳物业服务费用。
及时办理
-/
def check_8714938a5e45_36 : Rule := ⟨.time, "社会保障性住房住户", "及时", "缴纳物业服务费用"⟩
theorem rule_8714938a5e45_36 (e : Evidence) :
    review check_8714938a5e45_36 e = .complete ↔ fulfilled check_8714938a5e45_36 e :=
  complete_iff check_8714938a5e45_36 e
example : tests check_8714938a5e45_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第十二条（节选）　风景名胜资源保护范围内的林木，应当按照特殊用途林的规定进行抚育管理，
依指定依据办理
-/
def check_7f80dd1bf002_12 : Rule := ⟨.basis, "风景名胜资源保护范围内的林木，", "按照特殊用途林的规定", "进行抚育管理"⟩
theorem rule_7f80dd1bf002_12 (e : Evidence) :
    review check_7f80dd1bf002_12 e = .complete ↔ fulfilled check_7f80dd1bf002_12 e :=
  complete_iff check_7f80dd1bf002_12 e
example : tests check_7f80dd1bf002_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第二十二条（节选）　施工结束后，必须立即清理场地，
立即办理
-/
def check_7f80dd1bf002_22 : Rule := ⟨.time, "施工结束后，", "立即", "清理场地"⟩
theorem rule_7f80dd1bf002_22 (e : Evidence) :
    review check_7f80dd1bf002_22 e = .complete ↔ fulfilled check_7f80dd1bf002_22 e :=
  complete_iff check_7f80dd1bf002_22 e
example : tests check_7f80dd1bf002_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文节选
第二十五条（节选）　厦门老字号相关行业协会发现有违反本办法规定的行为，应当及时向商务主管部门或者市场监督管理部门报告。
及时办理
-/
def check_43d34c56fa59_25 : Rule := ⟨.time, "厦门老字号相关行业协会发现有违反本办法规定的行为，", "及时", "向商务主管部门或者市场监督管理部门报告"⟩
theorem rule_43d34c56fa59_25 (e : Evidence) :
    review check_43d34c56fa59_25 e = .complete ↔ fulfilled check_43d34c56fa59_25 e :=
  complete_iff check_43d34c56fa59_25 e
example : tests check_43d34c56fa59_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
