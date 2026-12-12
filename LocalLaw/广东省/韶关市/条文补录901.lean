import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第二十四条（节选）　农村村民取得竣工验收证明或者农村宅基地和建房规划许可验收意见材料后，可以依法向不动产登记机构申请办理不动产登记。
条件许可行为
-/
def check_3b9c2e28eaf3_24 : Rule := ⟨.may, some "农村村民取得竣工验收证明或者农村宅基地和建房规划许可验收意见材料后", none, "依法向不动产登记机构申请办理不动产登记"⟩
theorem rule_3b9c2e28eaf3_24 (x : Request) :
    basis check_3b9c2e28eaf3_24 x = .allowed ↔ established check_3b9c2e28eaf3_24 x :=
  basis_iff check_3b9c2e28eaf3_24 x
example : tests check_3b9c2e28eaf3_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文节选
第七条（节选）　市、县(市、区)人民政府及其有关主管部门可以对在农村饮用水水源保护工作中做出显著成绩的单位和个人依法给予表彰奖励。
主体许可行为
-/
def check_8221f45b0d5c_7 : Rule := ⟨.may, none, some "市、县(市、区)人民政府及其有关主管部门", "对在农村饮用水水源保护工作中做出显著成绩的单位和个人依法给予表彰奖励"⟩
theorem rule_8221f45b0d5c_7 (x : Request) :
    basis check_8221f45b0d5c_7 x = .allowed ↔ established check_8221f45b0d5c_7 x :=
  basis_iff check_8221f45b0d5c_7 x
example : tests check_8221f45b0d5c_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第七条（节选）　任何单位和个人有权对破坏、损毁、侵占或者非法利用红色资源的行为予以劝阻、投诉、举报。
主体权利行使
-/
def check_6ed8869a1378_7 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏、损毁、侵占或者非法利用红色资源的行为予以劝阻、投诉、举报"⟩
theorem rule_6ed8869a1378_7 (x : Request) :
    basis check_6ed8869a1378_7 x = .entitled ↔ established check_6ed8869a1378_7 x :=
  basis_iff check_6ed8869a1378_7 x
example : tests check_6ed8869a1378_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第二十六条（节选）　保护责任人不具备修缮、修复能力的，可以向市、县（市、区）人民政府申请维护修缮的资金补助。
条件许可行为
-/
def check_6ed8869a1378_26 : Rule := ⟨.may, some "保护责任人不具备修缮、修复能力的", none, "向市、县（市、区）人民政府申请维护修缮的资金补助"⟩
theorem rule_6ed8869a1378_26 (x : Request) :
    basis check_6ed8869a1378_26 x = .allowed ↔ established check_6ed8869a1378_26 x :=
  basis_iff check_6ed8869a1378_26 x
example : tests check_6ed8869a1378_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
