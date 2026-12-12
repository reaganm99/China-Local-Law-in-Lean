import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《萍乡市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddbd1c3220150
原文节选
第十二条（节选）　任何单位和个人有权对违法燃放烟花爆竹的行为进行劝阻或者向公安机关举报。
主体权利行使
-/
def check_ffe1cc57d4f3_12 : Rule := ⟨.right, none, some "任何单位和个人", "对违法燃放烟花爆竹的行为进行劝阻或者向公安机关举报"⟩
theorem rule_ffe1cc57d4f3_12 (x : Request) :
    basis check_ffe1cc57d4f3_12 x = .entitled ↔ established check_ffe1cc57d4f3_12 x :=
  basis_iff check_ffe1cc57d4f3_12 x
example : tests check_ffe1cc57d4f3_12 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第九条（节选）　本市的国家机关、政党、群团组织、企业事业单位、其他组织和公民可以向市人民代表大会及其常务委员会提出立法建议项目。
主体许可行为
-/
def check_918c4982f5e0_9 : Rule := ⟨.may, none, some "本市的国家机关、政党、群团组织、企业事业单位、其他组织和公民", "向市人民代表大会及其常务委员会提出立法建议项目"⟩
theorem rule_918c4982f5e0_9 (x : Request) :
    basis check_918c4982f5e0_9 x = .allowed ↔ established check_918c4982f5e0_9 x :=
  basis_iff check_918c4982f5e0_9 x
example : tests check_918c4982f5e0_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第六十九条（节选）　市人民代表大会专门委员会、常务委员会工作机构可以组织对有关法规或者法规中的有关规定进行立法后评估。
主体许可行为
-/
def check_918c4982f5e0_69 : Rule := ⟨.may, none, some "市人民代表大会专门委员会、常务委员会工作机构", "组织对有关法规或者法规中的有关规定进行立法后评估"⟩
theorem rule_918c4982f5e0_69 (x : Request) :
    basis check_918c4982f5e0_69 x = .allowed ↔ established check_918c4982f5e0_69 x :=
  basis_iff check_918c4982f5e0_69 x
example : tests check_918c4982f5e0_69 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
