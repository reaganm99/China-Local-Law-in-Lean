import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文节选
第十二条（节选）　劝阻、制止无效的，可以及时报告所在地的镇人民政府、街道办事处或者县（市、区）人民政府市容环境卫生主管部门。
条件许可行为
-/
def check_00aef399f7f7_12 : Rule := ⟨.may, some "劝阻、制止无效的", none, "及时报告所在地的镇人民政府、街道办事处或者县（市、区）人民政府市容环境卫生主管部门"⟩
theorem rule_00aef399f7f7_12 (x : Request) :
    basis check_00aef399f7f7_12 x = .allowed ↔ established check_00aef399f7f7_12 x :=
  basis_iff check_00aef399f7f7_12 x
example : tests check_00aef399f7f7_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第四十五条（节选）　农村生活污水经处理后符合相关水质标准和要求的，可以用于农业灌溉等用途。
条件许可行为
-/
def check_a17d194bf51c_45 : Rule := ⟨.may, some "农村生活污水经处理后符合相关水质标准和要求的", none, "用于农业灌溉等用途"⟩
theorem rule_a17d194bf51c_45 (x : Request) :
    basis check_a17d194bf51c_45 x = .allowed ↔ established check_a17d194bf51c_45 x :=
  basis_iff check_a17d194bf51c_45 x
example : tests check_a17d194bf51c_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第五条（节选）　村（居）民委员会可以依法将暴雨灾害防御要求纳入村规民约、居民公约。
主体许可行为
-/
def check_a3bfdf7b4694_5 : Rule := ⟨.may, none, some "村（居）民委员会", "依法将暴雨灾害防御要求纳入村规民约、居民公约"⟩
theorem rule_a3bfdf7b4694_5 (x : Request) :
    basis check_a3bfdf7b4694_5 x = .allowed ↔ established check_a3bfdf7b4694_5 x :=
  basis_iff check_a3bfdf7b4694_5 x
example : tests check_a3bfdf7b4694_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第九条（节选）　公民、法人和其他组织有权向生态环境等主管部门举报畜禽养殖污染违法行为。
主体权利行使
-/
def check_212ff0d5ddb7_9 : Rule := ⟨.right, none, some "公民、法人和其他组织", "向生态环境等主管部门举报畜禽养殖污染违法行为"⟩
theorem rule_212ff0d5ddb7_9 (x : Request) :
    basis check_212ff0d5ddb7_9 x = .entitled ↔ established check_212ff0d5ddb7_9 x :=
  basis_iff check_212ff0d5ddb7_9 x
example : tests check_212ff0d5ddb7_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
