import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第十二条（节选）　未按期完成整改的，传统村落所在区（县级市）住房城乡建设部门可以向市住房城乡建设部门申请延期验收。
条件许可行为
-/
def check_820066c043cf_12 : Rule := ⟨.may, some "未按期完成整改的", some "传统村落所在区（县级市）住房城乡建设部门", "向市住房城乡建设部门申请延期验收"⟩
theorem rule_820066c043cf_12 (x : Request) :
    basis check_820066c043cf_12 x = .allowed ↔ established check_820066c043cf_12 x :=
  basis_iff check_820066c043cf_12 x
example : tests check_820066c043cf_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第四十二条（节选）　将达到国家强制报废标准的机动车停放在住宅小区非专有位置等场所的，该住宅小区业主、业主委员会、物业服务企业可以要求机动车所有人搬离。
条件许可行为
-/
def check_b1f0c753829c_42 : Rule := ⟨.may, some "将达到国家强制报废标准的机动车停放在住宅小区非专有位置等场所的", some "该住宅小区业主、业主委员会、物业服务企业", "要求机动车所有人搬离"⟩
theorem rule_b1f0c753829c_42 (x : Request) :
    basis check_b1f0c753829c_42 x = .allowed ↔ established check_b1f0c753829c_42 x :=
  basis_iff check_b1f0c753829c_42 x
example : tests check_b1f0c753829c_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文节选
第六条（节选）　任何单位和个人有权举报和制止破坏山体的行为。
主体权利行使
-/
def check_59c3e7be575d_6 : Rule := ⟨.right, none, some "任何单位和个人", "举报和制止破坏山体的行为"⟩
theorem rule_59c3e7be575d_6 (x : Request) :
    basis check_59c3e7be575d_6 x = .entitled ↔ established check_59c3e7be575d_6 x :=
  basis_iff check_59c3e7be575d_6 x
example : tests check_59c3e7be575d_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第五十七条（节选）　在查处违法的不文明行为时，行政执法人员有权要求行为人提供姓名、住址、所在单位、联系方式等基本信息。
条件权利行使
-/
def check_7605d4e0e6dc_57 : Rule := ⟨.right, some "在查处违法的不文明行为时", some "行政执法人员", "要求行为人提供姓名、住址、所在单位、联系方式等基本信息"⟩
theorem rule_7605d4e0e6dc_57 (x : Request) :
    basis check_7605d4e0e6dc_57 x = .entitled ↔ established check_7605d4e0e6dc_57 x :=
  basis_iff check_7605d4e0e6dc_57 x
example : tests check_7605d4e0e6dc_57 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《威海市森林防火规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b
原文节选
第二十二条（节选）　森林消防队伍日常训练时，可以从城市消防设施取水；
条件许可行为
-/
def check_58940e2b3e6b_22 : Rule := ⟨.may, some "森林消防队伍日常训练时", none, "从城市消防设施取水"⟩
theorem rule_58940e2b3e6b_22 (x : Request) :
    basis check_58940e2b3e6b_22 x = .allowed ↔ established check_58940e2b3e6b_22 x :=
  basis_iff check_58940e2b3e6b_22 x
example : tests check_58940e2b3e6b_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《威海市森林防火规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b
原文节选
第三十条（节选）　林业主管部门可以依法委托符合《中华人民共和国行政处罚法》规定条件的组织对违反森林防火有关规定的行为实施行政处罚。
主体许可行为
-/
def check_58940e2b3e6b_30 : Rule := ⟨.may, none, some "林业主管部门", "依法委托符合《中华人民共和国行政处罚法》规定条件的组织对违反森林防火有关规定的行为实施行政处罚"⟩
theorem rule_58940e2b3e6b_30 (x : Request) :
    basis check_58940e2b3e6b_30 x = .allowed ↔ established check_58940e2b3e6b_30 x :=
  basis_iff check_58940e2b3e6b_30 x
example : tests check_58940e2b3e6b_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《威海市气瓶安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3
原文节选
第九条（节选）　任何单位和个人有权对涉及气瓶安全的违法行为进行投诉、举报。
主体权利行使
-/
def check_1dd54055c470_9 : Rule := ⟨.right, none, some "任何单位和个人", "对涉及气瓶安全的违法行为进行投诉、举报"⟩
theorem rule_1dd54055c470_9 (x : Request) :
    basis check_1dd54055c470_9 x = .entitled ↔ established check_1dd54055c470_9 x :=
  basis_iff check_1dd54055c470_9 x
example : tests check_1dd54055c470_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第十条（节选）　任何单位和个人有权对海上交通安全违法行为进行投诉、举报。
主体权利行使
-/
def check_8fc48d1f0467_10 : Rule := ⟨.right, none, some "任何单位和个人", "对海上交通安全违法行为进行投诉、举报"⟩
theorem rule_8fc48d1f0467_10 (x : Request) :
    basis check_8fc48d1f0467_10 x = .entitled ↔ established check_8fc48d1f0467_10 x :=
  basis_iff check_8fc48d1f0467_10 x
example : tests check_8fc48d1f0467_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第九条（节选）　任何单位和个人有权对违反海岸带保护法律、法规的行为进行举报。
主体权利行使
-/
def check_329ec2c4b1d8_9 : Rule := ⟨.right, none, some "任何单位和个人", "对违反海岸带保护法律、法规的行为进行举报"⟩
theorem rule_329ec2c4b1d8_9 (x : Request) :
    basis check_329ec2c4b1d8_9 x = .entitled ↔ established check_329ec2c4b1d8_9 x :=
  basis_iff check_329ec2c4b1d8_9 x
example : tests check_329ec2c4b1d8_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
