import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第九条（节选）　各级国家机关、政党、社会团体、企业事业组织及公民可以向市人民代表大会及其常务委员会提出立法建议。
主体许可行为
-/
def check_650a97aa7304_9 : Rule := ⟨.may, none, some "各级国家机关、政党、社会团体、企业事业组织及公民", "向市人民代表大会及其常务委员会提出立法建议"⟩
theorem rule_650a97aa7304_9 (x : Request) :
    basis check_650a97aa7304_9 x = .allowed ↔ established check_650a97aa7304_9 x :=
  basis_iff check_650a97aa7304_9 x
example : tests check_650a97aa7304_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第三十二条（节选）　各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件许可行为
-/
def check_650a97aa7304_32 : Rule := ⟨.may, some "各方面意见比较一致的", none, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_650a97aa7304_32 (x : Request) :
    basis check_650a97aa7304_32 x = .allowed ↔ established check_650a97aa7304_32 x :=
  basis_iff check_650a97aa7304_32 x
example : tests check_650a97aa7304_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南平市城市绿地管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6754640a76
原文节选
第五条（节选）　捐资、认养的单位和个人可以享有绿地、树木一定期限的冠名权。
主体许可行为
-/
def check_fb5617368fec_5 : Rule := ⟨.may, none, some "捐资、认养的单位和个人", "享有绿地、树木一定期限的冠名权"⟩
theorem rule_fb5617368fec_5 (x : Request) :
    basis check_fb5617368fec_5 x = .allowed ↔ established check_fb5617368fec_5 x :=
  basis_iff check_fb5617368fec_5 x
example : tests check_fb5617368fec_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第三十九条（节选）　在查处不文明行为时，行政执法人员有权要求行为人提供姓名、住址、所在单位、联系方式等基本信息。
条件权利行使
-/
def check_f5323bec3bc2_39 : Rule := ⟨.right, some "在查处不文明行为时", some "行政执法人员", "要求行为人提供姓名、住址、所在单位、联系方式等基本信息"⟩
theorem rule_f5323bec3bc2_39 (x : Request) :
    basis check_f5323bec3bc2_39 x = .entitled ↔ established check_f5323bec3bc2_39 x :=
  basis_iff check_f5323bec3bc2_39 x
example : tests check_f5323bec3bc2_39 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
