import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《贵阳市健康医疗大数据应用发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d4510f76a0
原文节选
第六条（节选）　各级人民政府及其有关部门、街道办事处、卫生健康机构和健康医疗服务企业应当加强健康医疗大数据应用发展的宣传教育。
加强工作
-/
def check_704c7a13bc7c_6 : Rule := ⟨"各级人民政府及其有关部门、街道办事处、卫生健康机构和健康医疗服务企业", .strengthen, "健康医疗大数据应用发展的宣传教育"⟩
theorem rule_704c7a13bc7c_6 (e : Evidence) :
    review check_704c7a13bc7c_6 e = .missing ↔ gap check_704c7a13bc7c_6 e :=
  gap_iff check_704c7a13bc7c_6 e
example : tests check_704c7a13bc7c_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784451609e6320
原文节选
第三十一条（节选）　急救网络医疗机构应当加强医疗急救信息化建设，
加强工作
-/
def check_6f5108229b78_31 : Rule := ⟨"急救网络医疗机构", .strengthen, "医疗急救信息化建设"⟩
theorem rule_6f5108229b78_31 (e : Evidence) :
    review check_6f5108229b78_31 e = .missing ↔ gap check_6f5108229b78_31 e :=
  gap_iff check_6f5108229b78_31 e
example : tests check_6f5108229b78_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第十五条（节选）　农业农村、市场监管、商务等主管部门应当加强对果蔬生产基地、农产品批发市场、农贸市场、商场、超市等的服务管理，
加强工作
-/
def check_2e9920133357_15 : Rule := ⟨"农业农村、市场监管、商务等主管部门", .strengthen, "对果蔬生产基地、农产品批发市场、农贸市场、商场、超市等的服务管理"⟩
theorem rule_2e9920133357_15 (e : Evidence) :
    review check_2e9920133357_15 e = .missing ↔ gap check_2e9920133357_15 e :=
  gap_iff check_2e9920133357_15 e
example : tests check_2e9920133357_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市生态公益林补偿办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d1d6367659
原文节选
第十四条（节选）　县级以上人民政府财政、林业主管部门应当加强森林生态效益补偿基金的监督和管理，
加强工作
-/
def check_171765caf3f5_14 : Rule := ⟨"县级以上人民政府财政、林业主管部门", .strengthen, "森林生态效益补偿基金的监督和管理"⟩
theorem rule_171765caf3f5_14 (e : Evidence) :
    review check_171765caf3f5_14 e = .missing ↔ gap check_171765caf3f5_14 e :=
  gap_iff check_171765caf3f5_14 e
example : tests check_171765caf3f5_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第十四条（节选）　林业、园林绿化主管部门应当加强苗圃、花圃、草圃等林木种苗生产，
加强工作
-/
def check_43158a6b936e_14 : Rule := ⟨"林业、园林绿化主管部门", .strengthen, "苗圃、花圃、草圃等林木种苗生产"⟩
theorem rule_43158a6b936e_14 (e : Evidence) :
    review check_43158a6b936e_14 e = .missing ↔ gap check_43158a6b936e_14 e :=
  gap_iff check_43158a6b936e_14 e
example : tests check_43158a6b936e_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
