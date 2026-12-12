import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第三十五条（节选）　市人民代表大会会议期间，新当选的市人民代表大会常务委员会组成人员、市人民代表大会各专门委员会组成人员，市长、副市长，市监察委员会主任，市中级人民法院院长在就职时应当按照有关规定公开进行宪法宣誓。
明示办理依据核对
-/
def check_f5f90def05f0_35 : Rule :=
  ⟨"市人民代表大会会议期间，新当选的市人民代表大会常务委员会组成人员、市人民代表大会各专门委员会组成人员，市长、副市长，市监察委员会主任，市中级人民法院院长在就职时应当", false, "按照有关规定", "公开进行宪法宣誓", .rules, false⟩
theorem rule_f5f90def05f0_35 (e : Evidence) :
    review check_f5f90def05f0_35 e = .met ↔ observed check_f5f90def05f0_35 e :=
  met_iff check_f5f90def05f0_35 e
example : tests check_f5f90def05f0_35 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第二十三条（节选）　城市规划区外集体土地上的房屋，可以按照规定权限提交所在地规划行政主管部门颁发的建设工程规划许可证或者乡（镇）人民政府批准建房文件；
可选办理依据核对
-/
def check_eb81c31c59b4_23 : Rule :=
  ⟨"城市规划区外集体土地上的房屋，可以", true, "按照规定权限", "提交所在地规划行政主管部门颁发的建设工程规划许可证或者乡（镇）人民政府批准建房文件", .power, false⟩
theorem rule_eb81c31c59b4_23 (e : Evidence) :
    review check_eb81c31c59b4_23 e = .met ↔ observed check_eb81c31c59b4_23 e :=
  met_iff check_eb81c31c59b4_23 e
example : tests check_eb81c31c59b4_23 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第五十三条（节选）　法人或者其他组织申请办理房屋权属登记需要上级或者主管部门批准的，应当按照相关规定自行办理各种批准手续，
明示办理依据核对
-/
def check_eb81c31c59b4_53 : Rule :=
  ⟨"法人或者其他组织申请办理房屋权属登记需要上级或者主管部门批准的，应当", false, "按照相关规定", "自行办理各种批准手续", .rules, false⟩
theorem rule_eb81c31c59b4_53 (e : Evidence) :
    review check_eb81c31c59b4_53 e = .met ↔ observed check_eb81c31c59b4_53 e :=
  met_iff check_eb81c31c59b4_53 e
example : tests check_eb81c31c59b4_53 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
