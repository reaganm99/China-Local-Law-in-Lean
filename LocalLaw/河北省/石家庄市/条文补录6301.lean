import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第二十七条（节选）　教育设施建设需要缴纳的行政事业性收费和经营服务性收费，应当按照有关规定减免。
明示办理依据核对
-/
def check_cf6832bcf45d_27 : Rule :=
  ⟨"教育设施建设需要缴纳的行政事业性收费和经营服务性收费，应当", false, "按照有关规定", "减免", .rules, false⟩
theorem rule_cf6832bcf45d_27 (e : Evidence) :
    review check_cf6832bcf45d_27 e = .met ↔ observed check_cf6832bcf45d_27 e :=
  met_iff check_cf6832bcf45d_27 e
example : tests check_cf6832bcf45d_27 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第二十五条（节选）　县级以上人民政府生态环境主管部门应当按照职责权限对水功能区的水质状况进行监测，
明示办理依据核对
-/
def check_c434f227a4e4_25 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门应当", false, "按照职责权限", "对水功能区的水质状况进行监测", .power, false⟩
theorem rule_c434f227a4e4_25 (e : Evidence) :
    review check_c434f227a4e4_25 e = .met ↔ observed check_c434f227a4e4_25 e :=
  met_iff check_c434f227a4e4_25 e
example : tests check_c434f227a4e4_25 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文节选
第二十七条（节选）　新建建筑应当按照规定标准安装太阳能系统或者其他可再生能源利用设施，
明示办理依据核对
-/
def check_28825b784aff_27 : Rule :=
  ⟨"新建建筑应当", false, "按照规定标准", "安装太阳能系统或者其他可再生能源利用设施", .standard, false⟩
theorem rule_28825b784aff_27 (e : Evidence) :
    review check_28825b784aff_27 e = .met ↔ observed check_28825b784aff_27 e :=
  met_iff check_28825b784aff_27 e
example : tests check_28825b784aff_27 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

end LocalLaw.Supplement
