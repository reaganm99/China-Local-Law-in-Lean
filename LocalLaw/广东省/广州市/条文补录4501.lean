import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第二十一条（节选）　移交供水单位管理维护的具体实施办法，由市供水行政主管部门制定并报市人民政府批准后实施。
报批后单项程序核对
-/
def check_4e2181b9fd90_21 : Rule := ⟨"移交供水单位管理维护的具体实施办法，由市供水行政主管部门制定并", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_4e2181b9fd90_21 (e : Evidence) : review check_4e2181b9fd90_21 e = .met ↔ inOrder check_4e2181b9fd90_21 e :=
  ordered_iff check_4e2181b9fd90_21 e
example : tests check_4e2181b9fd90_21 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第三十六条（节选）　发展改革行政管理部门在制定价格或者审核供水单位调价申请时，应当依法采取论证会、听证会或者通过网络公开方式，广泛听取专家和公众意见，合理制定价格方案，报同级人民政府批准后，向社会公布并组织实施。
报批后两项程序核对
-/
def check_4e2181b9fd90_36 : Rule := ⟨"发展改革行政管理部门在制定价格或者审核供水单位调价申请时，应当依法采取论证会、听证会或者通过网络公开方式，广泛听取专家和公众意见，合理制定价格方案，", "报", "同级人民政府", .approval, .publicNotice, some .organize⟩
theorem rule_4e2181b9fd90_36 (e : Evidence) : review check_4e2181b9fd90_36 e = .met ↔ inOrder check_4e2181b9fd90_36 e :=
  ordered_iff check_4e2181b9fd90_36 e
example : tests check_4e2181b9fd90_36 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第二十七条（节选）　公共图书馆应当制定与本馆馆藏发展需要相适应的纸质信息资源剔除规定，报文化行政主管部门批准后执行。
报批后单项程序核对
-/
def check_c0555304d246_27 : Rule := ⟨"公共图书馆应当制定与本馆馆藏发展需要相适应的纸质信息资源剔除规定，", "报", "文化行政主管部门", .approval, .execute, none⟩
theorem rule_c0555304d246_27 (e : Evidence) : review check_c0555304d246_27 e = .met ↔ inOrder check_c0555304d246_27 e :=
  ordered_iff check_c0555304d246_27 e
example : tests check_c0555304d246_27 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第二十四条（节选）　工业遗产、农业文化遗产、水务遗产等的保护管理办法由工业和信息化、农业农村、水务等保护对象主管部门制定，报市人民政府批准后公布施行。
报批后两项程序核对
-/
def check_f9130055c8cc_24 : Rule := ⟨"工业遗产、农业文化遗产、水务遗产等的保护管理办法由工业和信息化、农业农村、水务等保护对象主管部门制定，", "报", "市人民政府", .approval, .publish, some .commence⟩
theorem rule_f9130055c8cc_24 (e : Evidence) : review check_f9130055c8cc_24 e = .met ↔ inOrder check_f9130055c8cc_24 e :=
  ordered_iff check_f9130055c8cc_24 e
example : tests check_f9130055c8cc_24 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第二十五条（节选）　市、区文物行政主管部门应当根据文物保护的职责分工，会同规划行政管理部门，自文物保护单位公布之日起二年内提出该文物保护单位的建设控制地带，并依法定程序报省人民政府批准后公布。
报批后单项程序核对
-/
def check_e055e87aa3da_25 : Rule := ⟨"市、区文物行政主管部门应当根据文物保护的职责分工，会同规划行政管理部门，自文物保护单位公布之日起二年内提出该文物保护单位的建设控制地带，并依法定程序", "报", "省人民政府", .approval, .publish, none⟩
theorem rule_e055e87aa3da_25 (e : Evidence) : review check_e055e87aa3da_25 e = .met ↔ inOrder check_e055e87aa3da_25 e :=
  ordered_iff check_e055e87aa3da_25 e
example : tests check_e055e87aa3da_25 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第六十九条（节选）　本条例中旅游价值、功能明显的区域和建筑设施的名录，由旅游行政主管部门会同相关部门和有关专家研究提出，报市人民政府审定后公布。
报批后单项程序核对
-/
def check_f7b9a5611aae_69 : Rule := ⟨"本条例中旅游价值、功能明显的区域和建筑设施的名录，由旅游行政主管部门会同相关部门和有关专家研究提出，", "报", "市人民政府", .decision, .publish, none⟩
theorem rule_f7b9a5611aae_69 (e : Evidence) : review check_f7b9a5611aae_69 e = .met ↔ inOrder check_f7b9a5611aae_69 e :=
  ordered_iff check_f7b9a5611aae_69 e
example : tests check_f7b9a5611aae_69 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
