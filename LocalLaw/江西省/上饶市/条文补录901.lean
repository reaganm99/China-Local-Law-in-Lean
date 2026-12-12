import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第二十五条（节选）　业主代表不履行职责的，其所代表楼（幢）、单元或者楼层的业主可以协商决定终止其代表资格。
条件许可行为
-/
def check_59faf37ad97a_25 : Rule := ⟨.may, some "业主代表不履行职责的", some "其所代表楼（幢）、单元或者楼层的业主", "协商决定终止其代表资格"⟩
theorem rule_59faf37ad97a_25 (x : Request) :
    basis check_59faf37ad97a_25 x = .allowed ↔ established check_59faf37ad97a_25 x :=
  basis_iff check_59faf37ad97a_25 x
example : tests check_59faf37ad97a_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第五十七条（节选）　县级以上人民政府城市管理主管部门可以向乡镇和街道派驻执法机构。
主体许可行为
-/
def check_b173d151d448_57 : Rule := ⟨.may, none, some "县级以上人民政府城市管理主管部门", "向乡镇和街道派驻执法机构"⟩
theorem rule_b173d151d448_57 (x : Request) :
    basis check_b173d151d448_57 x = .allowed ↔ established check_b173d151d448_57 x :=
  basis_iff check_b173d151d448_57 x
example : tests check_b173d151d448_57 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第十一条（节选）　市人民代表大会有关专门委员会、市人民代表大会常务委员会有关工作机构可以提前参与法规草案的有关起草工作；
主体许可行为
-/
def check_fd807b6b9127_11 : Rule := ⟨.may, none, some "市人民代表大会有关专门委员会、市人民代表大会常务委员会有关工作机构", "提前参与法规草案的有关起草工作"⟩
theorem rule_fd807b6b9127_11 (x : Request) :
    basis check_fd807b6b9127_11 x = .allowed ↔ established check_fd807b6b9127_11 x :=
  basis_iff check_fd807b6b9127_11 x
example : tests check_fd807b6b9127_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第三十一条（节选）　各方面意见比较一致的，可以经两次市人民代表大会常务委员会会议审议后交付表决；
条件许可行为
-/
def check_fd807b6b9127_31 : Rule := ⟨.may, some "各方面意见比较一致的", none, "经两次市人民代表大会常务委员会会议审议后交付表决"⟩
theorem rule_fd807b6b9127_31 (x : Request) :
    basis check_fd807b6b9127_31 x = .allowed ↔ established check_fd807b6b9127_31 x :=
  basis_iff check_fd807b6b9127_31 x
example : tests check_fd807b6b9127_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第三十七条（节选）　市人民代表大会法制委员会、市人民代表大会常务委员会法制工作机构在立法过程中，可以将法规草案、法规草案修改稿送省人民代表大会常务委员会法制工作机构征求意见。
条件许可行为
-/
def check_fd807b6b9127_37 : Rule := ⟨.may, some "市人民代表大会法制委员会、市人民代表大会常务委员会法制工作机构在立法过程中", none, "将法规草案、法规草案修改稿送省人民代表大会常务委员会法制工作机构征求意见"⟩
theorem rule_fd807b6b9127_37 (x : Request) :
    basis check_fd807b6b9127_37 x = .allowed ↔ established check_fd807b6b9127_37 x :=
  basis_iff check_fd807b6b9127_37 x
example : tests check_fd807b6b9127_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
