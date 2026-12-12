import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第八条（节选）　市人民代表大会及其常务委员会可以就城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
主体许可行为
-/
def check_5d22049e413e_8 : Rule := ⟨.may, none, some "市人民代表大会及其常务委员会", "就城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规"⟩
theorem rule_5d22049e413e_8 (x : Request) :
    basis check_5d22049e413e_8 x = .allowed ↔ established check_5d22049e413e_8 x :=
  basis_iff check_5d22049e413e_8 x
example : tests check_5d22049e413e_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第二十二条（节选）　专门委员会或者常务委员会工作机构组织起草的，可以成立由人大专门委员会、常务委员会工作机构、市政府部门、专家学者等共同参加的起草小组。
条件许可行为
-/
def check_5d22049e413e_22 : Rule := ⟨.may, some "专门委员会或者常务委员会工作机构组织起草的", none, "成立由人大专门委员会、常务委员会工作机构、市政府部门、专家学者等共同参加的起草小组"⟩
theorem rule_5d22049e413e_22 (x : Request) :
    basis check_5d22049e413e_22 x = .allowed ↔ established check_5d22049e413e_22 x :=
  basis_iff check_5d22049e413e_22 x
example : tests check_5d22049e413e_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第三十七条（节选）　如果主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_5d22049e413e_37 : Rule := ⟨.may, some "如果主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_5d22049e413e_37 (x : Request) :
    basis check_5d22049e413e_37 x = .allowed ↔ established check_5d22049e413e_37 x :=
  basis_iff check_5d22049e413e_37 x
example : tests check_5d22049e413e_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第四十四条（节选）　各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件许可行为
-/
def check_5d22049e413e_44 : Rule := ⟨.may, some "各方面意见比较一致的", none, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_5d22049e413e_44 (x : Request) :
    basis check_5d22049e413e_44 x = .allowed ↔ established check_5d22049e413e_44 x :=
  basis_iff check_5d22049e413e_44 x
example : tests check_5d22049e413e_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第八十四条（节选）　地方性法规实施一段时间后，有关专门委员会、常务委员会工作机构、办事机构可以组织对地方性法规或者地方性法规中的有关规定进行立法后评估。
条件许可行为
-/
def check_5d22049e413e_84 : Rule := ⟨.may, some "地方性法规实施一段时间后", some "有关专门委员会、常务委员会工作机构、办事机构", "组织对地方性法规或者地方性法规中的有关规定进行立法后评估"⟩
theorem rule_5d22049e413e_84 (x : Request) :
    basis check_5d22049e413e_84 x = .allowed ↔ established check_5d22049e413e_84 x :=
  basis_iff check_5d22049e413e_84 x
example : tests check_5d22049e413e_84 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第四十六条（节选）　拒不补交热费、交纳违约金的，供热单位可以根据供用热合同约定停止供热。
条件许可行为
-/
def check_f36863c622a0_46 : Rule := ⟨.may, some "拒不补交热费、交纳违约金的", some "供热单位", "根据供用热合同约定停止供热"⟩
theorem rule_f36863c622a0_46 (x : Request) :
    basis check_f36863c622a0_46 x = .allowed ↔ established check_f36863c622a0_46 x :=
  basis_iff check_f36863c622a0_46 x
example : tests check_f36863c622a0_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第三十七条（节选）　任何单位和公民有权对不文明行为进行劝阻、制止和投诉、举报。
主体权利行使
-/
def check_23b6aaa64ac6_37 : Rule := ⟨.right, none, some "任何单位和公民", "对不文明行为进行劝阻、制止和投诉、举报"⟩
theorem rule_23b6aaa64ac6_37 (x : Request) :
    basis check_23b6aaa64ac6_37 x = .entitled ↔ established check_23b6aaa64ac6_37 x :=
  basis_iff check_23b6aaa64ac6_37 x
example : tests check_23b6aaa64ac6_37 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第九条（节选）　任何单位和个人有权向生态环境、农业农村等有关部门举报畜禽养殖污染行为。
主体权利行使
-/
def check_52fbd9d273eb_9 : Rule := ⟨.right, none, some "任何单位和个人", "向生态环境、农业农村等有关部门举报畜禽养殖污染行为"⟩
theorem rule_52fbd9d273eb_9 (x : Request) :
    basis check_52fbd9d273eb_9 x = .entitled ↔ established check_52fbd9d273eb_9 x :=
  basis_iff check_52fbd9d273eb_9 x
example : tests check_52fbd9d273eb_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第二十三条（节选）　采取公司与农户合作模式进行养殖的，公司可以协助农户对畜禽养殖废弃物进行资源化利用和无害化处理。
条件许可行为
-/
def check_52fbd9d273eb_23 : Rule := ⟨.may, some "采取公司与农户合作模式进行养殖的", some "公司", "协助农户对畜禽养殖废弃物进行资源化利用和无害化处理"⟩
theorem rule_52fbd9d273eb_23 (x : Request) :
    basis check_52fbd9d273eb_23 x = .allowed ↔ established check_52fbd9d273eb_23 x :=
  basis_iff check_52fbd9d273eb_23 x
example : tests check_52fbd9d273eb_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
