import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第三十四条（节选）　公园主管部门可以依法委托符合《中华人民共和国行政处罚法》规定条件的组织实施行政处罚。
主体许可行为
-/
def check_d5c8356ed507_34 : Rule := ⟨.may, none, some "公园主管部门", "依法委托符合《中华人民共和国行政处罚法》规定条件的组织实施行政处罚"⟩
theorem rule_d5c8356ed507_34 (x : Request) :
    basis check_d5c8356ed507_34 x = .allowed ↔ established check_d5c8356ed507_34 x :=
  basis_iff check_d5c8356ed507_34 x
example : tests check_d5c8356ed507_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《焦作市四大怀药保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3592804646c
原文节选
第二十六条（节选）　任何单位和个人有权对冒用怀药区域公用品牌、地理标志、注册商标以及伪造产地、质量安全不达标等违法行为进行投诉或者举报。
主体权利行使
-/
def check_5e700f32e097_26 : Rule := ⟨.right, none, some "任何单位和个人", "对冒用怀药区域公用品牌、地理标志、注册商标以及伪造产地、质量安全不达标等违法行为进行投诉或者举报"⟩
theorem rule_5e700f32e097_26 (x : Request) :
    basis check_5e700f32e097_26 x = .entitled ↔ established check_5e700f32e097_26 x :=
  basis_iff check_5e700f32e097_26 x
example : tests check_5e700f32e097_26 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第五十四条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_2171a2ca3155_54 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_2171a2ca3155_54 (x : Request) :
    basis check_2171a2ca3155_54 x = .allowed ↔ established check_2171a2ca3155_54 x :=
  basis_iff check_2171a2ca3155_54 x
example : tests check_2171a2ca3155_54 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第六十六条（节选）　市人民代表大会常务委员会有权撤销市人民政府制定的不适当的规章。
主体权利行使
-/
def check_2171a2ca3155_66 : Rule := ⟨.right, none, some "市人民代表大会常务委员会", "撤销市人民政府制定的不适当的规章"⟩
theorem rule_2171a2ca3155_66 (x : Request) :
    basis check_2171a2ca3155_66 x = .entitled ↔ established check_2171a2ca3155_66 x :=
  basis_iff check_2171a2ca3155_66 x
example : tests check_2171a2ca3155_66 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第九条（节选）　任何单位和个人有权对损害大沙河水环境、水资源、水生态等违法行为进行劝阻和举报。
主体权利行使
-/
def check_dbc64dfbe1ad_9 : Rule := ⟨.right, none, some "任何单位和个人", "对损害大沙河水环境、水资源、水生态等违法行为进行劝阻和举报"⟩
theorem rule_dbc64dfbe1ad_9 (x : Request) :
    basis check_dbc64dfbe1ad_9 x = .entitled ↔ established check_dbc64dfbe1ad_9 x :=
  basis_iff check_dbc64dfbe1ad_9 x
example : tests check_dbc64dfbe1ad_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
