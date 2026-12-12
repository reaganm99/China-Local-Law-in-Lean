import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第十二条（节选）　定价目录根据国家颁布的价格分工管理目录和本市实际情况，由市物价局会同有关部门拟定或者修订，经市人民政府审核同意，报国务院价格主管部门审定后公布。
报批后单项程序核对
-/
def check_af5ba4684db7_12 : Rule := ⟨"定价目录根据国家颁布的价格分工管理目录和本市实际情况，由市物价局会同有关部门拟定或者修订，经市人民政府审核同意，", "报", "国务院价格主管部门", .decision, .publish, none⟩
theorem rule_af5ba4684db7_12 (e : Evidence) : review check_af5ba4684db7_12 e = .met ↔ inOrder check_af5ba4684db7_12 e :=
  ordered_iff check_af5ba4684db7_12 e
example : tests check_af5ba4684db7_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第三十八条（节选）　企业固定资产投资项目实行告知承诺制，其范围由市发展改革部门拟订，报市人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_9f983cac7d49_38 : Rule := ⟨"企业固定资产投资项目实行告知承诺制，其范围由市发展改革部门拟订，", "报", "市人民政府", .approval, .publicNotice, none⟩
theorem rule_9f983cac7d49_38 (e : Evidence) : review check_9f983cac7d49_38 e = .met ↔ inOrder check_9f983cac7d49_38 e :=
  ordered_iff check_9f983cac7d49_38 e
example : tests check_9f983cac7d49_38 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《上海市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83
原文节选
第四条（节选）　每年住房公积金的缴存比例和月缴存最高限额，由市公积金管委会拟订，报市人民政府批准后执行，
报批后单项程序核对
-/
def check_0ef1299d72aa_4 : Rule := ⟨"每年住房公积金的缴存比例和月缴存最高限额，由市公积金管委会拟订，", "报", "市人民政府", .approval, .execute, none⟩
theorem rule_0ef1299d72aa_4 (e : Evidence) : review check_0ef1299d72aa_4 e = .met ↔ inOrder check_0ef1299d72aa_4 e :=
  ordered_iff check_0ef1299d72aa_4 e
example : tests check_0ef1299d72aa_4 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第二十三条（节选）　本市公共卫生事件应急预案由市卫生健康部门会同相关部门起草，报市人民政府批准后，向社会公布。
报批后单项程序核对
-/
def check_ebc060a6c84f_23 : Rule := ⟨"本市公共卫生事件应急预案由市卫生健康部门会同相关部门起草，", "报", "市人民政府", .approval, .publicNotice, none⟩
theorem rule_ebc060a6c84f_23 (e : Evidence) : review check_ebc060a6c84f_23 e = .met ↔ inOrder check_ebc060a6c84f_23 e :=
  ordered_iff check_ebc060a6c84f_23 e
example : tests check_ebc060a6c84f_23 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第三十四条（节选）　绿化赔偿费和罚款标准由市绿化行政管理部门制定，报市人民政府批准后执行。
报批后单项程序核对
-/
def check_90f9289fdf52_34 : Rule := ⟨"绿化赔偿费和罚款标准由市绿化行政管理部门制定，", "报", "市人民政府", .approval, .execute, none⟩
theorem rule_90f9289fdf52_34 (e : Evidence) : review check_90f9289fdf52_34 e = .met ↔ inOrder check_90f9289fdf52_34 e :=
  ordered_iff check_90f9289fdf52_34 e
example : tests check_90f9289fdf52_34 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第五条（节选）　出租汽车的数量、停车场（库）、营业站和调度网络等的发展规划和计划，由市交通行政管理部门根据城市建设和社会、经济发展的实际情况编制，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_b73823c17155_5 : Rule := ⟨"出租汽车的数量、停车场（库）、营业站和调度网络等的发展规划和计划，由市交通行政管理部门根据城市建设和社会、经济发展的实际情况编制，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_b73823c17155_5 (e : Evidence) : review check_b73823c17155_5 e = .met ↔ inOrder check_b73823c17155_5 e :=
  ordered_iff check_b73823c17155_5 e
example : tests check_b73823c17155_5 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第十六条（节选）　重点大气污染物名录由市生态环境部门根据国家要求和本市实际情况拟订，报市人民政府批准后公布。
报批后单项程序核对
-/
def check_8cf39f0bccc5_16 : Rule := ⟨"重点大气污染物名录由市生态环境部门根据国家要求和本市实际情况拟订，", "报", "市人民政府", .approval, .publish, none⟩
theorem rule_8cf39f0bccc5_16 (e : Evidence) : review check_8cf39f0bccc5_16 e = .met ↔ inOrder check_8cf39f0bccc5_16 e :=
  ordered_iff check_8cf39f0bccc5_16 e
example : tests check_8cf39f0bccc5_16 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《上海市建设工程材料管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955ff6e39c43b0
原文节选
第十六条（节选）　本市禁止或者限制生产和使用的用于建设工程的材料目录，由市建设行政管理部门会同有关部门提出，报市人民政府批准后公布。
报批后单项程序核对
-/
def check_c911e051243c_16 : Rule := ⟨"本市禁止或者限制生产和使用的用于建设工程的材料目录，由市建设行政管理部门会同有关部门提出，", "报", "市人民政府", .approval, .publish, none⟩
theorem rule_c911e051243c_16 (e : Evidence) : review check_c911e051243c_16 e = .met ↔ inOrder check_c911e051243c_16 e :=
  ordered_iff check_c911e051243c_16 e
example : tests check_c911e051243c_16 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第二十条（节选）　市发展改革、粮食物资储备部门会同市财政、规划资源部门按照国务院有关规定，分解本市政府粮食储备总量规模，提出储备品种结构、区域布局的方案，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_184b7bdb6999_20 : Rule := ⟨"市发展改革、粮食物资储备部门会同市财政、规划资源部门按照国务院有关规定，分解本市政府粮食储备总量规模，提出储备品种结构、区域布局的方案，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_184b7bdb6999_20 (e : Evidence) : review check_184b7bdb6999_20 e = .met ↔ inOrder check_184b7bdb6999_20 e :=
  ordered_iff check_184b7bdb6999_20 e
example : tests check_184b7bdb6999_20 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
