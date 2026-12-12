import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第十条（节选）　国家机关、社会团体、企业事业组织以及公民可以向市人民代表大会常务委员会提出立法建议。
主体许可行为
-/
def check_2b25cd94db11_10 : Rule := ⟨.may, none, some "国家机关、社会团体、企业事业组织以及公民", "向市人民代表大会常务委员会提出立法建议"⟩
theorem rule_2b25cd94db11_10 (x : Request) :
    basis check_2b25cd94db11_10 x = .allowed ↔ established check_2b25cd94db11_10 x :=
  basis_iff check_2b25cd94db11_10 x
example : tests check_2b25cd94db11_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第六十二条（节选）　市城市管理综合行政执法部门可以向市辖区（含市辖区的乡镇、街道）和市人民政府派出机构派驻执法机构。
主体许可行为
-/
def check_7a4e2b8569ae_62 : Rule := ⟨.may, none, some "市城市管理综合行政执法部门", "向市辖区（含市辖区的乡镇、街道）和市人民政府派出机构派驻执法机构"⟩
theorem rule_7a4e2b8569ae_62 (x : Request) :
    basis check_7a4e2b8569ae_62 x = .allowed ↔ established check_7a4e2b8569ae_62 x :=
  basis_iff check_7a4e2b8569ae_62 x
example : tests check_7a4e2b8569ae_62 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第二十八条（节选）　市、县（市、区）人民政府及有关部门可以组建文明行为劝导员队伍。
主体许可行为
-/
def check_5414b83900be_28 : Rule := ⟨.may, none, some "市、县（市、区）人民政府及有关部门", "组建文明行为劝导员队伍"⟩
theorem rule_5414b83900be_28 (x : Request) :
    basis check_5414b83900be_28 x = .allowed ↔ established check_5414b83900be_28 x :=
  basis_iff check_5414b83900be_28 x
example : tests check_5414b83900be_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
