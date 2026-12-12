import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文节选
第二十一条（节选）　各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件许可行为
-/
def check_ed2baa808c77_21 : Rule := ⟨.may, some "各方面意见比较一致的", none, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_ed2baa808c77_21 (x : Request) :
    basis check_ed2baa808c77_21 x = .allowed ↔ established check_ed2baa808c77_21 x :=
  basis_iff check_ed2baa808c77_21 x
example : tests check_ed2baa808c77_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文节选
第二十五条（节选）　参与旁听的公民可以向常务委员会法制工作委员会提出修改地方性法规案的意见和建议。
主体许可行为
-/
def check_ed2baa808c77_25 : Rule := ⟨.may, none, some "参与旁听的公民", "向常务委员会法制工作委员会提出修改地方性法规案的意见和建议"⟩
theorem rule_ed2baa808c77_25 (x : Request) :
    basis check_ed2baa808c77_25 x = .allowed ↔ established check_ed2baa808c77_25 x :=
  basis_iff check_ed2baa808c77_25 x
example : tests check_ed2baa808c77_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文节选
第三十一条（节选）　国家机关、社会团体、企业事业组织以及公民可以向市人民代表大会及其常务委员会提出立法建议、立法项目。
主体许可行为
-/
def check_ed2baa808c77_31 : Rule := ⟨.may, none, some "国家机关、社会团体、企业事业组织以及公民", "向市人民代表大会及其常务委员会提出立法建议、立法项目"⟩
theorem rule_ed2baa808c77_31 (x : Request) :
    basis check_ed2baa808c77_31 x = .allowed ↔ established check_ed2baa808c77_31 x :=
  basis_iff check_ed2baa808c77_31 x
example : tests check_ed2baa808c77_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文节选
第四十四条（节选）　法制委员会、有关专门委员会、常务委员会工作机构可以对报送备案的规章进行主动审查。
主体许可行为
-/
def check_ed2baa808c77_44 : Rule := ⟨.may, none, some "法制委员会、有关专门委员会、常务委员会工作机构", "对报送备案的规章进行主动审查"⟩
theorem rule_ed2baa808c77_44 (x : Request) :
    basis check_ed2baa808c77_44 x = .allowed ↔ established check_ed2baa808c77_44 x :=
  basis_iff check_ed2baa808c77_44 x
example : tests check_ed2baa808c77_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文节选
第四十五条（节选）　法制委员会、有关专门委员会、常务委员会工作机构在审查中认为市人民政府制定的规章同宪法、法律、行政法规和本省、市地方性法规相抵触的，可以向市人民政府提出书面审查意见；
条件许可行为
-/
def check_ed2baa808c77_45 : Rule := ⟨.may, some "法制委员会、有关专门委员会、常务委员会工作机构在审查中认为市人民政府制定的规章同宪法、法律、行政法规和本省、市地方性法规相抵触的", none, "向市人民政府提出书面审查意见"⟩
theorem rule_ed2baa808c77_45 (x : Request) :
    basis check_ed2baa808c77_45 x = .allowed ↔ established check_ed2baa808c77_45 x :=
  basis_iff check_ed2baa808c77_45 x
example : tests check_ed2baa808c77_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《株洲市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97aac3c04c8
原文节选
第六条（节选）　任何单位和个人发现有违法养犬行为的，可以通过12345市民服务热线、110报警电话等途径进行举报或者投诉。
条件许可行为
-/
def check_e46247ea50f9_6 : Rule := ⟨.may, some "任何单位和个人发现有违法养犬行为的", none, "通过12345市民服务热线、110报警电话等途径进行举报或者投诉"⟩
theorem rule_e46247ea50f9_6 (x : Request) :
    basis check_e46247ea50f9_6 x = .allowed ↔ established check_e46247ea50f9_6 x :=
  basis_iff check_e46247ea50f9_6 x
example : tests check_e46247ea50f9_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《株洲市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97aac3c04c8
原文节选
第十七条（节选）　公民、法人和非法人组织可以到收留场所领养犬只。
主体许可行为
-/
def check_e46247ea50f9_17 : Rule := ⟨.may, none, some "公民、法人和非法人组织", "到收留场所领养犬只"⟩
theorem rule_e46247ea50f9_17 (x : Request) :
    basis check_e46247ea50f9_17 x = .allowed ↔ established check_e46247ea50f9_17 x :=
  basis_iff check_e46247ea50f9_17 x
example : tests check_e46247ea50f9_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第二十三条（节选）　城市管理部门可以参与设计审查和施工验收。
主体许可行为
-/
def check_28ac0bec9152_23 : Rule := ⟨.may, none, some "城市管理部门", "参与设计审查和施工验收"⟩
theorem rule_28ac0bec9152_23 (x : Request) :
    basis check_28ac0bec9152_23 x = .allowed ↔ established check_28ac0bec9152_23 x :=
  basis_iff check_28ac0bec9152_23 x
example : tests check_28ac0bec9152_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第四十三条（节选）　市城市管理部门可以将本部门管辖的案件委托县（市、区）城市管理部门查处。
主体许可行为
-/
def check_28ac0bec9152_43 : Rule := ⟨.may, none, some "市城市管理部门", "将本部门管辖的案件委托县（市、区）城市管理部门查处"⟩
theorem rule_28ac0bec9152_43 (x : Request) :
    basis check_28ac0bec9152_43 x = .allowed ↔ established check_28ac0bec9152_43 x :=
  basis_iff check_28ac0bec9152_43 x
example : tests check_28ac0bec9152_43 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第六条（节选）　当地人民政府可以在工业遗产保护过程中对工业遗产保护责任人给予必要帮助。
主体许可行为
-/
def check_3914d4ff0e53_6 : Rule := ⟨.may, none, some "当地人民政府", "在工业遗产保护过程中对工业遗产保护责任人给予必要帮助"⟩
theorem rule_3914d4ff0e53_6 (x : Request) :
    basis check_3914d4ff0e53_6 x = .allowed ↔ established check_3914d4ff0e53_6 x :=
  basis_iff check_3914d4ff0e53_6 x
example : tests check_3914d4ff0e53_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文节选
第七条（节选）　举报属实的，可以给予奖励。
条件许可行为
-/
def check_824367abfa9d_7 : Rule := ⟨.may, some "举报属实的", none, "给予奖励"⟩
theorem rule_824367abfa9d_7 (x : Request) :
    basis check_824367abfa9d_7 x = .allowed ↔ established check_824367abfa9d_7 x :=
  basis_iff check_824367abfa9d_7 x
example : tests check_824367abfa9d_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
