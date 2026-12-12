import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第九条（节选）　举报内容经查证属实的，可以对举报人予以表彰或者奖励。
条件许可行为
-/
def check_a084b2183d8e_9 : Rule := ⟨.may, some "举报内容经查证属实的", none, "对举报人予以表彰或者奖励"⟩
theorem rule_a084b2183d8e_9 (x : Request) :
    basis check_a084b2183d8e_9 x = .allowed ↔ established check_a084b2183d8e_9 x :=
  basis_iff check_a084b2183d8e_9 x
example : tests check_a084b2183d8e_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第二十四条（节选）　自行运送有困难的，可以委托垃圾清运作业单位有偿代运。
条件许可行为
-/
def check_a084b2183d8e_24 : Rule := ⟨.may, some "自行运送有困难的", none, "委托垃圾清运作业单位有偿代运"⟩
theorem rule_a084b2183d8e_24 (x : Request) :
    basis check_a084b2183d8e_24 x = .allowed ↔ established check_a084b2183d8e_24 x :=
  basis_iff check_a084b2183d8e_24 x
example : tests check_a084b2183d8e_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第三十一条（节选）　非机动车驾驶人拒不执行处罚决定的，可以依法扣留车辆。
条件许可行为
-/
def check_8f469c6285a3_31 : Rule := ⟨.may, some "非机动车驾驶人拒不执行处罚决定的", none, "依法扣留车辆"⟩
theorem rule_8f469c6285a3_31 (x : Request) :
    basis check_8f469c6285a3_31 x = .allowed ↔ established check_8f469c6285a3_31 x :=
  basis_iff check_8f469c6285a3_31 x
example : tests check_8f469c6285a3_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文节选
第七条（节选）　投资、捐资、认养的单位和个人可以取得绿地、树木一定期限的冠名权。
主体许可行为
-/
def check_ef3f9f89286a_7 : Rule := ⟨.may, none, some "投资、捐资、认养的单位和个人", "取得绿地、树木一定期限的冠名权"⟩
theorem rule_ef3f9f89286a_7 (x : Request) :
    basis check_ef3f9f89286a_7 x = .allowed ↔ established check_ef3f9f89286a_7 x :=
  basis_iff check_ef3f9f89286a_7 x
example : tests check_ef3f9f89286a_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第四十一条（节选）　对拒不退出或者拒不移交资料的，业主委员会可以请求街道办事处或者乡（镇）人民政府协调解决；
条件许可行为
-/
def check_1e496df3e292_41 : Rule := ⟨.may, some "对拒不退出或者拒不移交资料的", some "业主委员会", "请求街道办事处或者乡（镇）人民政府协调解决"⟩
theorem rule_1e496df3e292_41 (x : Request) :
    basis check_1e496df3e292_41 x = .allowed ↔ established check_1e496df3e292_41 x :=
  basis_iff check_1e496df3e292_41 x
example : tests check_1e496df3e292_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
