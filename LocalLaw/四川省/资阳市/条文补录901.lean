import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《资阳市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
原文节选
第九条（节选）　任何单位和个人可以对损害山体及其生态环境的行为进行举报。
主体许可行为
-/
def check_a770aac2e55d_9 : Rule := ⟨.may, none, some "任何单位和个人", "对损害山体及其生态环境的行为进行举报"⟩
theorem rule_a770aac2e55d_9 (x : Request) :
    basis check_a770aac2e55d_9 x = .allowed ↔ established check_a770aac2e55d_9 x :=
  basis_iff check_a770aac2e55d_9 x
example : tests check_a770aac2e55d_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第十六条（节选）　国家机关、社会组织、企业事业单位以及公民可以向市人民代表大会常务委员会提出制定、修改或者废止地方性法规的建议。
主体许可行为
-/
def check_463c8cd5aa99_16 : Rule := ⟨.may, none, some "国家机关、社会组织、企业事业单位以及公民", "向市人民代表大会常务委员会提出制定、修改或者废止地方性法规的建议"⟩
theorem rule_463c8cd5aa99_16 (x : Request) :
    basis check_463c8cd5aa99_16 x = .allowed ↔ established check_463c8cd5aa99_16 x :=
  basis_iff check_463c8cd5aa99_16 x
example : tests check_463c8cd5aa99_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第七十五条（节选）　市人民代表大会有关专门委员会、常务委员会工作机构可以组织市人民代表大会代表、专家学者、执法部门等对本市重点领域的地方性法规或者地方性法规中的重要制度进行立法后评估。
主体许可行为
-/
def check_463c8cd5aa99_75 : Rule := ⟨.may, none, some "市人民代表大会有关专门委员会、常务委员会工作机构", "组织市人民代表大会代表、专家学者、执法部门等对本市重点领域的地方性法规或者地方性法规中的重要制度进行立法后评估"⟩
theorem rule_463c8cd5aa99_75 (x : Request) :
    basis check_463c8cd5aa99_75 x = .allowed ↔ established check_463c8cd5aa99_75 x :=
  basis_iff check_463c8cd5aa99_75 x
example : tests check_463c8cd5aa99_75 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第七十六条（节选）　常务委员会法制工作机构进行研究时，可以征求有关专门委员会、常务委员会有关工作机构、市人民政府法制工作机构和有关部门等方面的意见。
条件许可行为
-/
def check_463c8cd5aa99_76 : Rule := ⟨.may, some "常务委员会法制工作机构进行研究时", none, "征求有关专门委员会、常务委员会有关工作机构、市人民政府法制工作机构和有关部门等方面的意见"⟩
theorem rule_463c8cd5aa99_76 (x : Request) :
    basis check_463c8cd5aa99_76 x = .allowed ↔ established check_463c8cd5aa99_76 x :=
  basis_iff check_463c8cd5aa99_76 x
example : tests check_463c8cd5aa99_76 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第十五条（节选）　对涉嫌垄断协议、滥用市场支配地位、经营者集中等垄断行为的，任何单位和个人有权依法向反垄断执法机构举报。
条件权利行使
-/
def check_e2b28ad575cd_15 : Rule := ⟨.right, some "对涉嫌垄断协议、滥用市场支配地位、经营者集中等垄断行为的", some "任何单位和个人", "依法向反垄断执法机构举报"⟩
theorem rule_e2b28ad575cd_15 (x : Request) :
    basis check_e2b28ad575cd_15 x = .entitled ↔ established check_e2b28ad575cd_15 x :=
  basis_iff check_e2b28ad575cd_15 x
example : tests check_e2b28ad575cd_15 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文节选
第十五条（节选）　企事业单位、个人的待建土地符合相关法律法规规定的，可以按规定申办临时机动车停车设施。
条件许可行为
-/
def check_be2d2b58c510_15 : Rule := ⟨.may, some "企事业单位、个人的待建土地符合相关法律法规规定的", none, "按规定申办临时机动车停车设施"⟩
theorem rule_be2d2b58c510_15 (x : Request) :
    basis check_be2d2b58c510_15 x = .allowed ↔ established check_be2d2b58c510_15 x :=
  basis_iff check_be2d2b58c510_15 x
example : tests check_be2d2b58c510_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第九条（节选）　因长期未在本物业服务区域居住等原因不能行使业主权利的，可以委托实际居住的成年近亲属、居住权人、承租人、借用人等代为行使业主权利。
条件许可行为
-/
def check_8a1feecfd901_9 : Rule := ⟨.may, some "因长期未在本物业服务区域居住等原因不能行使业主权利的", none, "委托实际居住的成年近亲属、居住权人、承租人、借用人等代为行使业主权利"⟩
theorem rule_8a1feecfd901_9 (x : Request) :
    basis check_8a1feecfd901_9 x = .allowed ↔ established check_8a1feecfd901_9 x :=
  basis_iff check_8a1feecfd901_9 x
example : tests check_8a1feecfd901_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第十条（节选）　物业服务区域内业主人数较多的，业主可以以栋、单元等为单位共同推选业主代表参加业主大会会议。
条件许可行为
-/
def check_8a1feecfd901_10 : Rule := ⟨.may, some "物业服务区域内业主人数较多的", some "业主", "以栋、单元等为单位共同推选业主代表参加业主大会会议"⟩
theorem rule_8a1feecfd901_10 (x : Request) :
    basis check_8a1feecfd901_10 x = .allowed ↔ established check_8a1feecfd901_10 x :=
  basis_iff check_8a1feecfd901_10 x
example : tests check_8a1feecfd901_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
