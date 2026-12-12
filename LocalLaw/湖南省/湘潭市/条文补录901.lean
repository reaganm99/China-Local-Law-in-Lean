import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第三十九条（节选）　本行政区域内的其他国家机关、政党、社会团体、企业事业组织、公民可以向常务委员会、市人民政府、专门委员会提出立法建议。
主体许可行为
-/
def check_465b776b4f52_39 : Rule := ⟨.may, none, some "本行政区域内的其他国家机关、政党、社会团体、企业事业组织、公民", "向常务委员会、市人民政府、专门委员会提出立法建议"⟩
theorem rule_465b776b4f52_39 (x : Request) :
    basis check_465b776b4f52_39 x = .allowed ↔ established check_465b776b4f52_39 x :=
  basis_iff check_465b776b4f52_39 x
example : tests check_465b776b4f52_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第十七条（节选）　县(市、区)人民政府可以将在普查中发现并经专家论证认为具有保护价值且存在损毁危险的建(构)筑物确定为预先保护对象。
主体许可行为
-/
def check_082a4fa46c50_17 : Rule := ⟨.may, none, some "县(市、区)人民政府", "将在普查中发现并经专家论证认为具有保护价值且存在损毁危险的建(构)筑物确定为预先保护对象"⟩
theorem rule_082a4fa46c50_17 (x : Request) :
    basis check_082a4fa46c50_17 x = .allowed ↔ established check_082a4fa46c50_17 x :=
  basis_iff check_082a4fa46c50_17 x
example : tests check_082a4fa46c50_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第二十条（节选）　市、县(市、区)人民政府可以与历史建筑保护责任人签订历史建筑保护协议。
主体许可行为
-/
def check_082a4fa46c50_20 : Rule := ⟨.may, none, some "市、县(市、区)人民政府", "与历史建筑保护责任人签订历史建筑保护协议"⟩
theorem rule_082a4fa46c50_20 (x : Request) :
    basis check_082a4fa46c50_20 x = .allowed ↔ established check_082a4fa46c50_20 x :=
  basis_iff check_082a4fa46c50_20 x
example : tests check_082a4fa46c50_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第三十五条（节选）　任何单位和个人有权对违反有关卫生法律法规、危害公共卫生和公民健康的行为进行劝阻、投诉或者举报。
主体权利行使
-/
def check_5665a8b31a23_35 : Rule := ⟨.right, none, some "任何单位和个人", "对违反有关卫生法律法规、危害公共卫生和公民健康的行为进行劝阻、投诉或者举报"⟩
theorem rule_5665a8b31a23_35 (x : Request) :
    basis check_5665a8b31a23_35 x = .entitled ↔ established check_5665a8b31a23_35 x :=
  basis_iff check_5665a8b31a23_35 x
example : tests check_5665a8b31a23_35 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
