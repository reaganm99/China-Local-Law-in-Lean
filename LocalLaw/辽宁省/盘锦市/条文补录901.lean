import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第五十二条（节选）　对举报人所举报的内容经查证属实的，可以给予举报人物质奖励。
条件许可行为
-/
def check_7431e7d7edf4_52 : Rule := ⟨.may, some "对举报人所举报的内容经查证属实的", none, "给予举报人物质奖励"⟩
theorem rule_7431e7d7edf4_52 (x : Request) :
    basis check_7431e7d7edf4_52 x = .allowed ↔ established check_7431e7d7edf4_52 x :=
  basis_iff check_7431e7d7edf4_52 x
example : tests check_7431e7d7edf4_52 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文节选
第二十七条（节选）　林业行政主管部门可以就湿地损害赔偿与赔偿义务人达成赔偿协议。
主体许可行为
-/
def check_5cacc39e9402_27 : Rule := ⟨.may, none, some "林业行政主管部门", "就湿地损害赔偿与赔偿义务人达成赔偿协议"⟩
theorem rule_5cacc39e9402_27 (x : Request) :
    basis check_5cacc39e9402_27 x = .allowed ↔ established check_5cacc39e9402_27 x :=
  basis_iff check_5cacc39e9402_27 x
example : tests check_5cacc39e9402_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第二十二条（节选）　生活垃圾处置单位发现接收的生活垃圾不符合分类标准的，可以要求收集运输单位进行分拣；
条件许可行为
-/
def check_89320eefb500_22 : Rule := ⟨.may, some "生活垃圾处置单位发现接收的生活垃圾不符合分类标准的", none, "要求收集运输单位进行分拣"⟩
theorem rule_89320eefb500_22 (x : Request) :
    basis check_89320eefb500_22 x = .allowed ↔ established check_89320eefb500_22 x :=
  basis_iff check_89320eefb500_22 x
example : tests check_89320eefb500_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
