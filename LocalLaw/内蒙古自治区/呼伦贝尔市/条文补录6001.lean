import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第二十二条（节选）　旗（市、区）人民政府有关部门应当统一划定公路两侧汽车修理、餐饮住宿等场所的车辆停放区域，保障道路畅通、环境整洁。
并列行动分别核对
-/
def check_23f7c63f326b_22 : Rule :=
  ⟨"旗（市、区）人民政府有关部门应当", "统一划定公路两侧汽车修理、餐饮住宿等场所的车辆停放区域", "", "保障道路畅通、环境整洁", .must⟩
theorem rule_23f7c63f326b_22 (e : Evidence) :
    review check_23f7c63f326b_22 e = .met ↔ complete check_23f7c63f326b_22 e :=
  met_iff check_23f7c63f326b_22 e
example : tests check_23f7c63f326b_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第二十六条（节选）　苏木乡镇、嘎查村应当建立并实施公共卫生保洁、园林绿化养护、基础设施维护等管护机制，配备管护人员。
并列行动分别核对
-/
def check_23f7c63f326b_26 : Rule :=
  ⟨"苏木乡镇、嘎查村应当", "建立并实施公共卫生保洁、园林绿化养护、基础设施维护等管护机制", "", "配备管护人员", .must⟩
theorem rule_23f7c63f326b_26 (e : Evidence) :
    review check_23f7c63f326b_26 e = .met ↔ complete check_23f7c63f326b_26 e :=
  met_iff check_23f7c63f326b_26 e
example : tests check_23f7c63f326b_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第五十五条（节选）　苏木乡镇、嘎查村应当建设具有娱乐、广播、阅读、科普等功能的文化活动场所，建设体育活动设施。
并列行动分别核对
-/
def check_23f7c63f326b_55 : Rule :=
  ⟨"苏木乡镇、嘎查村应当", "建设具有娱乐、广播、阅读、科普等功能的文化活动场所", "", "建设体育活动设施", .must⟩
theorem rule_23f7c63f326b_55 (e : Evidence) :
    review check_23f7c63f326b_55 e = .met ↔ complete check_23f7c63f326b_55 e :=
  met_iff check_23f7c63f326b_55 e
example : tests check_23f7c63f326b_55 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
