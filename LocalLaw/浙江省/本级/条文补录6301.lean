import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文节选
第二十八条（节选）　对符合当场处罚规定的，可以按规定填写行政处罚决定书当场交付当事人，
可选办理依据核对
-/
def check_6dd90267e2bc_28 : Rule :=
  ⟨"对符合当场处罚规定的，可以", true, "按规定", "填写行政处罚决定书当场交付当事人", .rules, false⟩
theorem rule_6dd90267e2bc_28 (e : Evidence) :
    review check_6dd90267e2bc_28 e = .met ↔ observed check_6dd90267e2bc_28 e :=
  met_iff check_6dd90267e2bc_28 e
example : tests check_6dd90267e2bc_28 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第十一条（节选）　本省注册登记的营运载客汽车、载货汽车和半挂牵引车的车门上应当按规定喷涂单位名称、核定载客人数、核定载质量等内容，
明示办理依据核对
-/
def check_8466f6c8c5a3_11 : Rule :=
  ⟨"本省注册登记的营运载客汽车、载货汽车和半挂牵引车的车门上应当", false, "按规定", "喷涂单位名称、核定载客人数、核定载质量等内容", .rules, false⟩
theorem rule_8466f6c8c5a3_11 (e : Evidence) :
    review check_8466f6c8c5a3_11 e = .met ↔ observed check_8466f6c8c5a3_11 e :=
  met_iff check_8466f6c8c5a3_11 e
example : tests check_8466f6c8c5a3_11 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第三十八条（节选）　在有方向指示信号灯并设置左转弯待转区的交叉路口，同方向直行信号灯绿灯亮时，左转弯的车辆应当按规定依次进入待转区停车等候。
明示办理依据核对
-/
def check_8466f6c8c5a3_38 : Rule :=
  ⟨"在有方向指示信号灯并设置左转弯待转区的交叉路口，同方向直行信号灯绿灯亮时，左转弯的车辆应当", false, "按规定", "依次进入待转区停车等候", .rules, false⟩
theorem rule_8466f6c8c5a3_38 (e : Evidence) :
    review check_8466f6c8c5a3_38 e = .met ↔ observed check_8466f6c8c5a3_38 e :=
  met_iff check_8466f6c8c5a3_38 e
example : tests check_8466f6c8c5a3_38 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第十七条（节选）　各级人民政府及发展改革、经济和信息化、财政、税务、工商行政管理、国土资源、商务等部门应当按照有关规定采取措施，
明示办理依据核对
-/
def check_adda88e9c657_17 : Rule :=
  ⟨"各级人民政府及发展改革、经济和信息化、财政、税务、工商行政管理、国土资源、商务等部门应当", false, "按照有关规定", "采取措施", .rules, false⟩
theorem rule_adda88e9c657_17 (e : Evidence) :
    review check_adda88e9c657_17 e = .met ↔ observed check_adda88e9c657_17 e :=
  met_iff check_adda88e9c657_17 e
example : tests check_adda88e9c657_17 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第二十三条（节选）　中外合作制作电视剧和其他广播电视节目应当按照规定程序报经国务院广播电视主管部门批准。
明示办理依据核对
-/
def check_572cf33c114c_23 : Rule :=
  ⟨"中外合作制作电视剧和其他广播电视节目应当", false, "按照规定程序", "报经国务院广播电视主管部门批准", .process, false⟩
theorem rule_572cf33c114c_23 (e : Evidence) :
    review check_572cf33c114c_23 e = .met ↔ observed check_572cf33c114c_23 e :=
  met_iff check_572cf33c114c_23 e
example : tests check_572cf33c114c_23 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第十五条（节选）　班主任和其他任课教师应当按照职责共同做好未成年学生的思想教育、日常管理、关心关爱等工作，
明示办理依据核对
-/
def check_ccccba7c81f0_15 : Rule :=
  ⟨"班主任和其他任课教师应当", false, "按照职责", "共同做好未成年学生的思想教育、日常管理、关心关爱等工作", .division, false⟩
theorem rule_ccccba7c81f0_15 (e : Evidence) :
    review check_ccccba7c81f0_15 e = .met ↔ observed check_ccccba7c81f0_15 e :=
  met_iff check_ccccba7c81f0_15 e
example : tests check_ccccba7c81f0_15 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第二十条（节选）　船舶应当按规定要求配备通信设备、自动识别系统，
明示办理依据核对
-/
def check_b99909327e05_20 : Rule :=
  ⟨"船舶应当", false, "按规定要求", "配备通信设备、自动识别系统", .rules, false⟩
theorem rule_b99909327e05_20 (e : Evidence) :
    review check_b99909327e05_20 e = .met ↔ observed check_b99909327e05_20 e :=
  met_iff check_b99909327e05_20 e
example : tests check_b99909327e05_20 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第十四条（节选）　航道沿线县级以上人民政府应当按照规定权限落实航道建设使用土地或者海域（水域），
明示办理依据核对
-/
def check_ca370df2a79b_14 : Rule :=
  ⟨"航道沿线县级以上人民政府应当", false, "按照规定权限", "落实航道建设使用土地或者海域（水域）", .power, false⟩
theorem rule_ca370df2a79b_14 (e : Evidence) :
    review check_ca370df2a79b_14 e = .met ↔ observed check_ca370df2a79b_14 e :=
  met_iff check_ca370df2a79b_14 e
example : tests check_ca370df2a79b_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第二十二条（节选）　巡游出租车应当按照规定喷刷车辆标志色，
明示办理依据核对
-/
def check_d5b278273081_22 : Rule :=
  ⟨"巡游出租车应当", false, "按照规定", "喷刷车辆标志色", .rules, false⟩
theorem rule_d5b278273081_22 (e : Evidence) :
    review check_d5b278273081_22 e = .met ↔ observed check_d5b278273081_22 e :=
  met_iff check_d5b278273081_22 e
example : tests check_d5b278273081_22 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
