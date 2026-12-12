import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《九江市城区烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7ac538a0906
原文节选
第十一条（节选）　任何单位和个人有权对违法燃放烟花爆竹的行为进行劝阻和举报。
主体权利行使
-/
def check_b46401139f2b_11 : Rule := ⟨.right, none, some "任何单位和个人", "对违法燃放烟花爆竹的行为进行劝阻和举报"⟩
theorem rule_b46401139f2b_11 (x : Request) :
    basis check_b46401139f2b_11 x = .entitled ↔ established check_b46401139f2b_11 x :=
  basis_iff check_b46401139f2b_11 x
example : tests check_b46401139f2b_11 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《九江市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a06e1af93bae
原文节选
第四条（节选）　居（村）民委员会、业主委员会可以依法组织制定文明养犬公约。
主体许可行为
-/
def check_b2a8e073894f_4 : Rule := ⟨.may, none, some "居（村）民委员会、业主委员会", "依法组织制定文明养犬公约"⟩
theorem rule_b2a8e073894f_4 (x : Request) :
    basis check_b2a8e073894f_4 x = .allowed ↔ established check_b2a8e073894f_4 x :=
  basis_iff check_b2a8e073894f_4 x
example : tests check_b2a8e073894f_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《九江市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a06e1af93bae
原文节选
第十五条（节选）　公安机关可以对肇事犬只实施扣押。
主体许可行为
-/
def check_b2a8e073894f_15 : Rule := ⟨.may, none, some "公安机关", "对肇事犬只实施扣押"⟩
theorem rule_b2a8e073894f_15 (x : Request) :
    basis check_b2a8e073894f_15 x = .allowed ↔ established check_b2a8e073894f_15 x :=
  basis_iff check_b2a8e073894f_15 x
example : tests check_b2a8e073894f_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第四十五条（节选）　对正在违法建设的，城市管理执法部门可以查封、扣押施工工具和设备。
条件许可行为
-/
def check_61f000019b6e_45 : Rule := ⟨.may, some "对正在违法建设的", some "城市管理执法部门", "查封、扣押施工工具和设备"⟩
theorem rule_61f000019b6e_45 (x : Request) :
    basis check_61f000019b6e_45 x = .allowed ↔ established check_61f000019b6e_45 x :=
  basis_iff check_61f000019b6e_45 x
example : tests check_61f000019b6e_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文节选
第二十一条（节选）　任何单位和个人有权对侵占、损坏水利工程的行为进行制止、检举和控告。
主体权利行使
-/
def check_100dfc0d8cc8_21 : Rule := ⟨.right, none, some "任何单位和个人", "对侵占、损坏水利工程的行为进行制止、检举和控告"⟩
theorem rule_100dfc0d8cc8_21 (x : Request) :
    basis check_100dfc0d8cc8_21 x = .entitled ↔ established check_100dfc0d8cc8_21 x :=
  basis_iff check_100dfc0d8cc8_21 x
example : tests check_100dfc0d8cc8_21 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第八条（节选）　本市的国家机关、政党、社会团体、企事业单位、其他组织和公民可以向市人民代表大会及其常务委员会提出立法建议项目。
主体许可行为
-/
def check_ea03e2b1a720_8 : Rule := ⟨.may, none, some "本市的国家机关、政党、社会团体、企事业单位、其他组织和公民", "向市人民代表大会及其常务委员会提出立法建议项目"⟩
theorem rule_ea03e2b1a720_8 (x : Request) :
    basis check_ea03e2b1a720_8 x = .allowed ↔ established check_ea03e2b1a720_8 x :=
  basis_iff check_ea03e2b1a720_8 x
example : tests check_ea03e2b1a720_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第二十六条（节选）　市人民代表大会常务委员会主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改后再向市人民代表大会常务委员会提出。
条件许可行为
-/
def check_ea03e2b1a720_26 : Rule := ⟨.may, some "市人民代表大会常务委员会主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改后再向市人民代表大会常务委员会提出"⟩
theorem rule_ea03e2b1a720_26 (x : Request) :
    basis check_ea03e2b1a720_26 x = .allowed ↔ established check_ea03e2b1a720_26 x :=
  basis_iff check_ea03e2b1a720_26 x
example : tests check_ea03e2b1a720_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第五十六条（节选）　市人民代表大会有关专门委员会、市人民代表大会常务委员会有关工作机构可以组织或者委托第三方对地方性法规或者地方性法规中的有关规定进行立法后评估。
主体许可行为
-/
def check_ea03e2b1a720_56 : Rule := ⟨.may, none, some "市人民代表大会有关专门委员会、市人民代表大会常务委员会有关工作机构", "组织或者委托第三方对地方性法规或者地方性法规中的有关规定进行立法后评估"⟩
theorem rule_ea03e2b1a720_56 (x : Request) :
    basis check_ea03e2b1a720_56 x = .allowed ↔ established check_ea03e2b1a720_56 x :=
  basis_iff check_ea03e2b1a720_56 x
example : tests check_ea03e2b1a720_56 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
