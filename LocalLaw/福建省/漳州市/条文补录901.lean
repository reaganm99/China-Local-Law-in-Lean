import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第七条（节选）　任何单位和个人有权对破坏漳州古城的行为进行劝阻、制止和举报。
主体权利行使
-/
def check_ee2e672cd247_7 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏漳州古城的行为进行劝阻、制止和举报"⟩
theorem rule_ee2e672cd247_7 (x : Request) :
    basis check_ee2e672cd247_7 x = .entitled ↔ established check_ee2e672cd247_7 x :=
  basis_iff check_ee2e672cd247_7 x
example : tests check_ee2e672cd247_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第八条（节选）　国家机关、社会团体、企业事业组织以及公民可以向市人民代表大会及其常务委员会提出立法建议。
主体许可行为
-/
def check_a97c2fdcdf8b_8 : Rule := ⟨.may, none, some "国家机关、社会团体、企业事业组织以及公民", "向市人民代表大会及其常务委员会提出立法建议"⟩
theorem rule_a97c2fdcdf8b_8 (x : Request) :
    basis check_a97c2fdcdf8b_8 x = .allowed ↔ established check_a97c2fdcdf8b_8 x :=
  basis_iff check_a97c2fdcdf8b_8 x
example : tests check_a97c2fdcdf8b_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第三十条（节选）　各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件许可行为
-/
def check_a97c2fdcdf8b_30 : Rule := ⟨.may, some "各方面意见比较一致的", none, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_a97c2fdcdf8b_30 (x : Request) :
    basis check_a97c2fdcdf8b_30 x = .allowed ↔ established check_a97c2fdcdf8b_30 x :=
  basis_iff check_a97c2fdcdf8b_30 x
example : tests check_a97c2fdcdf8b_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《漳州市城市公共停车管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5910835306f
原文节选
第七条（节选）　公共停车设施建设用地符合划拨用地目录的，可以划拨方式供应；
条件许可行为
-/
def check_9d8a6119fcd8_7 : Rule := ⟨.may, some "公共停车设施建设用地符合划拨用地目录的", none, "划拨方式供应"⟩
theorem rule_9d8a6119fcd8_7 (x : Request) :
    basis check_9d8a6119fcd8_7 x = .allowed ↔ established check_9d8a6119fcd8_7 x :=
  basis_iff check_9d8a6119fcd8_7 x
example : tests check_9d8a6119fcd8_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《漳州市市容和环境卫生“门前三包”责任区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b
原文节选
第八条（节选）　责任人拒不签订责任书的，所在地的街道办事处、镇人民政府可以向责任人下达责任书。
条件许可行为
-/
def check_9f76b7a09ac8_8 : Rule := ⟨.may, some "责任人拒不签订责任书的", some "所在地的街道办事处、镇人民政府", "向责任人下达责任书"⟩
theorem rule_9f76b7a09ac8_8 (x : Request) :
    basis check_9f76b7a09ac8_8 x = .allowed ↔ established check_9f76b7a09ac8_8 x :=
  basis_iff check_9f76b7a09ac8_8 x
example : tests check_9f76b7a09ac8_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
