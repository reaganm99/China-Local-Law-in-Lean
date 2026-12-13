import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177658d117d0ed3
原文节选
第二十八条（节选）　广播电台、电视台
地方条款列举的两类主体及其身份归属
-/
def listedBodies_2e27e3878e01_28 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "广播电台", check who "电视台")
theorem rule_2e27e3878e01_28 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_2e27e3878e01_28 i r = (some true, some false) ↔
      r i "广播电台" = some true ∧ r i "电视台" = some false := by simp [listedBodies_2e27e3878e01_28]
example : listedBodies_2e27e3878e01_28 2 (fun i s => some (i == 2 && s == "广播电台")) = (some true, some false) := by decide
example : listedBodies_2e27e3878e01_28 2 (fun _ s => some (s == "电视台")) = (some false, some true) := by decide
example : listedBodies_2e27e3878e01_28 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_2e27e3878e01_28 2 (fun _ s => if s == "广播电台" then some true else none) = (some true, none) := by decide

/- 《西藏自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb6a55027
原文节选
第九条（节选）　国家机关、社会团体
地方条款列举的两类主体及其身份归属
-/
def listedBodies_0d8d622ac03a_9 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "国家机关", check who "社会团体")
theorem rule_0d8d622ac03a_9 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_0d8d622ac03a_9 i r = (some true, some false) ↔
      r i "国家机关" = some true ∧ r i "社会团体" = some false := by simp [listedBodies_0d8d622ac03a_9]
example : listedBodies_0d8d622ac03a_9 2 (fun i s => some (i == 2 && s == "国家机关")) = (some true, some false) := by decide
example : listedBodies_0d8d622ac03a_9 2 (fun _ s => some (s == "社会团体")) = (some false, some true) := by decide
example : listedBodies_0d8d622ac03a_9 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_0d8d622ac03a_9 2 (fun _ s => if s == "国家机关" then some true else none) = (some true, none) := by decide

/- 《西藏自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb6a55027
原文节选
第十七条（节选）　国家机关、社会团体
地方条款列举的两类主体及其身份归属
-/
def listedBodies_0d8d622ac03a_17 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "国家机关", check who "社会团体")
theorem rule_0d8d622ac03a_17 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_0d8d622ac03a_17 i r = (some true, some false) ↔
      r i "国家机关" = some true ∧ r i "社会团体" = some false := by simp [listedBodies_0d8d622ac03a_17]
example : listedBodies_0d8d622ac03a_17 2 (fun i s => some (i == 2 && s == "国家机关")) = (some true, some false) := by decide
example : listedBodies_0d8d622ac03a_17 2 (fun _ s => some (s == "社会团体")) = (some false, some true) := by decide
example : listedBodies_0d8d622ac03a_17 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_0d8d622ac03a_17 2 (fun _ s => if s == "国家机关" then some true else none) = (some true, none) := by decide

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第二条（节选）　社会组织以及个人
地方条款列举的两类主体及其身份归属
-/
def listedBodies_2baa97a9bbce_2 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "社会组织", check who "个人")
theorem rule_2baa97a9bbce_2 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_2baa97a9bbce_2 i r = (some true, some false) ↔
      r i "社会组织" = some true ∧ r i "个人" = some false := by simp [listedBodies_2baa97a9bbce_2]
example : listedBodies_2baa97a9bbce_2 2 (fun i s => some (i == 2 && s == "社会组织")) = (some true, some false) := by decide
example : listedBodies_2baa97a9bbce_2 2 (fun _ s => some (s == "个人")) = (some false, some true) := by decide
example : listedBodies_2baa97a9bbce_2 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_2baa97a9bbce_2 2 (fun _ s => if s == "社会组织" then some true else none) = (some true, none) := by decide

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第五十条（节选）　科学技术研究开发机构、高等学校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_54079843570b_50 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "科学技术研究开发机构", check who "高等学校")
theorem rule_54079843570b_50 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_54079843570b_50 i r = (some true, some false) ↔
      r i "科学技术研究开发机构" = some true ∧ r i "高等学校" = some false := by simp [listedBodies_54079843570b_50]
example : listedBodies_54079843570b_50 2 (fun i s => some (i == 2 && s == "科学技术研究开发机构")) = (some true, some false) := by decide
example : listedBodies_54079843570b_50 2 (fun _ s => some (s == "高等学校")) = (some false, some true) := by decide
example : listedBodies_54079843570b_50 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_54079843570b_50 2 (fun _ s => if s == "科学技术研究开发机构" then some true else none) = (some true, none) := by decide

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第十条（节选）　党委、政府
地方条款列举的两类主体及其身份归属
-/
def listedBodies_80f33d97f99c_10 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "党委", check who "政府")
theorem rule_80f33d97f99c_10 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_80f33d97f99c_10 i r = (some true, some false) ↔
      r i "党委" = some true ∧ r i "政府" = some false := by simp [listedBodies_80f33d97f99c_10]
example : listedBodies_80f33d97f99c_10 2 (fun i s => some (i == 2 && s == "党委")) = (some true, some false) := by decide
example : listedBodies_80f33d97f99c_10 2 (fun _ s => some (s == "政府")) = (some false, some true) := by decide
example : listedBodies_80f33d97f99c_10 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_80f33d97f99c_10 2 (fun _ s => if s == "党委" then some true else none) = (some true, none) := by decide

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第二十七条（节选）　机关、学校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_80f33d97f99c_27 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "机关", check who "学校")
theorem rule_80f33d97f99c_27 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_80f33d97f99c_27 i r = (some true, some false) ↔
      r i "机关" = some true ∧ r i "学校" = some false := by simp [listedBodies_80f33d97f99c_27]
example : listedBodies_80f33d97f99c_27 2 (fun i s => some (i == 2 && s == "机关")) = (some true, some false) := by decide
example : listedBodies_80f33d97f99c_27 2 (fun _ s => some (s == "学校")) = (some false, some true) := by decide
example : listedBodies_80f33d97f99c_27 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_80f33d97f99c_27 2 (fun _ s => if s == "机关" then some true else none) = (some true, none) := by decide

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第三条（节选）　主任、副主任
地方条款列举的两类主体及其身份归属
-/
def listedBodies_86caae73d734_3 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "主任", check who "副主任")
theorem rule_86caae73d734_3 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_86caae73d734_3 i r = (some true, some false) ↔
      r i "主任" = some true ∧ r i "副主任" = some false := by simp [listedBodies_86caae73d734_3]
example : listedBodies_86caae73d734_3 2 (fun i s => some (i == 2 && s == "主任")) = (some true, some false) := by decide
example : listedBodies_86caae73d734_3 2 (fun _ s => some (s == "副主任")) = (some false, some true) := by decide
example : listedBodies_86caae73d734_3 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_86caae73d734_3 2 (fun _ s => if s == "主任" then some true else none) = (some true, none) := by decide

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第二十八条（节选）　企业、个人
地方条款列举的两类主体及其身份归属
-/
def listedBodies_c351da1cef2c_28 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "企业", check who "个人")
theorem rule_c351da1cef2c_28 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_c351da1cef2c_28 i r = (some true, some false) ↔
      r i "企业" = some true ∧ r i "个人" = some false := by simp [listedBodies_c351da1cef2c_28]
example : listedBodies_c351da1cef2c_28 2 (fun i s => some (i == 2 && s == "企业")) = (some true, some false) := by decide
example : listedBodies_c351da1cef2c_28 2 (fun _ s => some (s == "个人")) = (some false, some true) := by decide
example : listedBodies_c351da1cef2c_28 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_c351da1cef2c_28 2 (fun _ s => if s == "企业" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
