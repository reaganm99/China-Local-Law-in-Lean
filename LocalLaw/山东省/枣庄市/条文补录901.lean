import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第五十七条（节选）　任何单位和个人可以向市人民代表大会及其常务委员会书面提出制定、修改或者废止地方性法规的建议项目。
主体许可行为
-/
def check_1a1ff0c24bb8_57 : Rule := ⟨.may, none, some "任何单位和个人", "向市人民代表大会及其常务委员会书面提出制定、修改或者废止地方性法规的建议项目"⟩
theorem rule_1a1ff0c24bb8_57 (x : Request) :
    basis check_1a1ff0c24bb8_57 x = .allowed ↔ established check_1a1ff0c24bb8_57 x :=
  basis_iff check_1a1ff0c24bb8_57 x
example : tests check_1a1ff0c24bb8_57 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第六十六条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中的有关规定进行立法后评估。
主体许可行为
-/
def check_1a1ff0c24bb8_66 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中的有关规定进行立法后评估"⟩
theorem rule_1a1ff0c24bb8_66 (x : Request) :
    basis check_1a1ff0c24bb8_66 x = .allowed ↔ established check_1a1ff0c24bb8_66 x :=
  basis_iff check_1a1ff0c24bb8_66 x
example : tests check_1a1ff0c24bb8_66 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第三十二条（节选）　因不可抗力致使树木倾倒等危及管线、交通安全的，管线管理单位和公安交通管理部门可以先行扶正、修剪；
条件许可行为
-/
def check_51c709f4ad2e_32 : Rule := ⟨.may, some "因不可抗力致使树木倾倒等危及管线、交通安全的", some "管线管理单位和公安交通管理部门", "先行扶正、修剪"⟩
theorem rule_51c709f4ad2e_32 (x : Request) :
    basis check_51c709f4ad2e_32 x = .allowed ↔ established check_51c709f4ad2e_32 x :=
  basis_iff check_51c709f4ad2e_32 x
example : tests check_51c709f4ad2e_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第二十一条（节选）　国土资源部门可以在一般保护范围内依照法律法规规定设立开采区。
主体许可行为
-/
def check_0970d1bafc92_21 : Rule := ⟨.may, none, some "国土资源部门", "在一般保护范围内依照法律法规规定设立开采区"⟩
theorem rule_0970d1bafc92_21 (x : Request) :
    basis check_0970d1bafc92_21 x = .allowed ↔ established check_0970d1bafc92_21 x :=
  basis_iff check_0970d1bafc92_21 x
example : tests check_0970d1bafc92_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第四十二条（节选）　检察机关或者符合条件的社会组织可以依法对破坏山体生态环境的违法行为提起公益诉讼。
主体许可行为
-/
def check_0970d1bafc92_42 : Rule := ⟨.may, none, some "检察机关或者符合条件的社会组织", "依法对破坏山体生态环境的违法行为提起公益诉讼"⟩
theorem rule_0970d1bafc92_42 (x : Request) :
    basis check_0970d1bafc92_42 x = .allowed ↔ established check_0970d1bafc92_42 x :=
  basis_iff check_0970d1bafc92_42 x
example : tests check_0970d1bafc92_42 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第三十四条（节选）　单位和个人有权对有关部门及其工作人员不履行或者不适当履行文明行为促进职责的行为进行批评和投诉。
主体权利行使
-/
def check_47f0f1481999_34 : Rule := ⟨.right, none, some "单位和个人", "对有关部门及其工作人员不履行或者不适当履行文明行为促进职责的行为进行批评和投诉"⟩
theorem rule_47f0f1481999_34 (x : Request) :
    basis check_47f0f1481999_34 x = .entitled ↔ established check_47f0f1481999_34 x :=
  basis_iff check_47f0f1481999_34 x
example : tests check_47f0f1481999_34 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《枣庄市环城绿道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6299a67f0a62
原文节选
第二十条（节选）　通过各种方式参与环城绿道工作的，可以在环城绿道配套设施上设置宣传标识标语。
条件许可行为
-/
def check_dfeeb3f234f6_20 : Rule := ⟨.may, some "通过各种方式参与环城绿道工作的", none, "在环城绿道配套设施上设置宣传标识标语"⟩
theorem rule_dfeeb3f234f6_20 (x : Request) :
    basis check_dfeeb3f234f6_20 x = .allowed ↔ established check_dfeeb3f234f6_20 x :=
  basis_iff check_dfeeb3f234f6_20 x
example : tests check_dfeeb3f234f6_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第三十九条（节选）　有关机关或者符合条件的社会组织可以依法对破坏饮用水水源生态环境的违法行为提起公益诉讼。
主体许可行为
-/
def check_c4070f56d359_39 : Rule := ⟨.may, none, some "有关机关或者符合条件的社会组织", "依法对破坏饮用水水源生态环境的违法行为提起公益诉讼"⟩
theorem rule_c4070f56d359_39 (x : Request) :
    basis check_c4070f56d359_39 x = .allowed ↔ established check_c4070f56d359_39 x :=
  basis_iff check_c4070f56d359_39 x
example : tests check_c4070f56d359_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
